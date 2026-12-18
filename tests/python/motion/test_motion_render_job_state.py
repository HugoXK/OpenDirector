"""A render job must always reach a terminal state, and cancel must not lie.

The worker only catches `Exception`, so a `BaseException` leaves the job in
`running` forever: the client polls without end, `_prune_locked` never reclaims
the entry, and its temp directory keeps the staged media. `cancel_job` has no
terminal-state guard and no unknown-id answer, so cancelling a finished export
rewrites its state and cancelling an id that never existed reports success.
"""
from __future__ import annotations

from pathlib import Path
import threading
import time
from uuid import uuid4

import pytest

from opendirector.application.motion import motion_web_render as mwr
from opendirector.domain.projects import ProjectError

pytestmark = pytest.mark.cpu

_WEB = {
    "version": 1,
    "baseWidth": 1280,
    "baseHeight": 720,
    "html": '<h1 data-clip-id="t1">Hi</h1>',
    "css": "",
    "script": "",
}


class _InterruptingChrome:
    """Chrome dies with a BaseException the worker does not catch."""

    def __init__(self, *args, **kwargs) -> None:
        self.session_id = "fake-session"
        self.cancel_event = None

    def start(self) -> None:
        raise KeyboardInterrupt("simulated hard stop")

    def configure_network_policy(self, **kwargs) -> None:
        return None

    def pump_events(self, timeout) -> None:
        return None

    def send(self, *args, **kwargs):
        return {"result": {"value": True}}

    def close(self) -> None:
        return None


def _start(mgr):
    return mgr.start_job(
        web=_WEB,
        width=1280,
        height=720,
        fps=30,
        duration=1.0,
        media_bindings=[],
        audio_sources=[],
        audio_volume=1.0,
        video_audio_volume=1.0,
        base_url=None,
    )


def test_worker_failure_always_reaches_a_terminal_state(monkeypatch):
    monkeypatch.setattr(mwr, "find_chrome_binary", lambda: "/fake/chrome")
    monkeypatch.setattr(mwr, "find_ffmpeg_binary", lambda: "/fake/ffmpeg")
    monkeypatch.setattr(mwr, "_ChromePipeSession", _InterruptingChrome)

    mgr = mwr.MotionWebRenderManager()
    job_id = _start(mgr)["jobId"]

    deadline = time.monotonic() + 3.0
    while time.monotonic() < deadline and mgr.get_status(job_id)["status"] == "running":
        time.sleep(0.02)

    status = mgr.get_status(job_id)
    assert status["status"] == "failed", status
    assert status["errorCode"], status
    assert not Path(mgr._jobs[job_id]["tmpDir"]).exists(), "the temp directory outlived the job"


def _finished_job(mgr, tmp_path) -> str:
    job_id = uuid4().hex
    output = tmp_path / "done.mp4"
    output.write_bytes(b"\x00\x00\x00\x18ftypmp42")
    with mgr._lock:
        mgr._jobs[job_id] = {
            "jobId": job_id,
            "projectId": None,
            "status": "done",
            "frame": 1,
            "totalFrames": 1,
            "percent": 100,
            "error": None,
            "errorCode": None,
            "cancelled": False,
            "cancelEvent": threading.Event(),
            "doneEvent": threading.Event(),
            "chrome": None,
            "ffmpegProc": None,
            "tmpDir": str(tmp_path),
            "outputPath": str(output),
            "updatedAt": time.monotonic(),
        }
    return job_id


def test_cancel_keeps_a_finished_job_finished(tmp_path):
    mgr = mwr.MotionWebRenderManager()
    job_id = _finished_job(mgr, tmp_path)

    mgr.cancel_job(job_id)

    job = mgr._jobs[job_id]
    assert job["status"] == "done", job["status"]
    assert job["cancelled"] is False, "cancelling a finished export rewrote its state"
    assert job["cancelEvent"].is_set() is False
    assert mgr.get_video_path(job_id) == Path(job["outputPath"])


def test_cancel_of_an_unknown_job_reports_not_found():
    mgr = mwr.MotionWebRenderManager()

    with pytest.raises(ProjectError) as failure:
        mgr.cancel_job(uuid4().hex)

    assert failure.value.status == 404
    assert failure.value.code == "motion_render_not_found"
