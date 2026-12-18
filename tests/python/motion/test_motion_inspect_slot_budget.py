"""Waiting for a Chrome slot must not spend the inspect budget.

`inspect_web_motion_frames` shares three Chrome slots with MP4 exports. Its
deadline used to start at function entry, so a busy slot burned the whole
budget and the call answered `motion_inspect_timeout` without ever launching
Chrome. The queue wait is now bounded on its own, and the work budget starts
when the slot is granted.

The clock is faked so both cases are deterministic: the slot is granted 2.9 s
into a 3 s work budget and the page needs three readiness polls, or the slot is
never granted at all.
"""
from __future__ import annotations

import time as real_time

import pytest

from opendirector.application.motion import motion_web_render as mwr

pytestmark = pytest.mark.cpu

_WEB = {
    "version": 1,
    "baseWidth": 1280,
    "baseHeight": 720,
    "html": '<h1 data-clip-id="t1">Hi</h1>',
    "css": "",
    "script": "",
}

_BUDGET_SECONDS = 1.0  # the implementation clamps the work budget to a 3 s floor
_SLOT_WAIT_SECONDS = 2.9  # the slot frees up just before that budget ends
_POLLS_UNTIL_READY = 3


class _Clock:
    """A deterministic stand-in for the module clock."""

    def __init__(self, now: float = 1000.0) -> None:
        self.now = now

    def monotonic(self) -> float:
        return self.now

    def __getattr__(self, name: str):
        return getattr(real_time, name)


class _OccupiedSlots:
    """Every Chrome slot is busy; one is granted only after a long wait."""

    def __init__(self, clock: _Clock) -> None:
        self._clock = clock
        self.granted = 0
        self.released = 0

    def acquire(self, timeout=None) -> bool:
        self.granted += 1
        self._clock.now += _SLOT_WAIT_SECONDS
        return True

    def release(self) -> None:
        self.released += 1


class _NeverFreeSlots:
    """Exports hold every Chrome slot for longer than the queue wait."""

    def __init__(self, clock: _Clock) -> None:
        self._clock = clock
        self.attempts = 0

    def acquire(self, timeout=None) -> bool:
        self.attempts += 1
        self._clock.now += 0.1
        return False

    def release(self) -> None:
        return None


class _CaptureReached(Exception):
    """Stops the inspect as soon as it reaches frame capture."""


class _FakeChrome:
    def __init__(self, clock: _Clock) -> None:
        self._clock = clock
        self.session_id = "fake-session"
        self.proc = None
        self.cancel_event = None
        self.started = False
        self.closed = False
        self.polls = 0
        self.reached_capture = False

    def start(self) -> None:
        self.started = True

    def configure_network_policy(self, **kwargs) -> None:
        return None

    def pump_events(self, timeout) -> None:
        return None

    def send(self, method, params=None, session_id=None):
        params = params or {}
        expression = str(params.get("expression") or "")
        self._clock.now += 0.05
        if "getTimelineSummary" in expression:
            self.reached_capture = True
            raise _CaptureReached("frame capture started")
        if "inspectFrame" in expression:
            self.polls += 1
            self._clock.now += 0.15
            return {"result": {"value": self.polls >= _POLLS_UNTIL_READY}}
        return {"result": {"value": True}}

    def close(self) -> None:
        self.closed = True


def _inspect_with(monkeypatch, slots, chrome):
    monkeypatch.setattr(mwr, "time", slots._clock)
    monkeypatch.setattr(mwr, "_CHROME_CONCURRENCY_SEMAPHORE", slots)
    monkeypatch.setattr(mwr, "find_chrome_binary", lambda: "/fake/chrome")
    monkeypatch.setattr(mwr, "_ChromePipeSession", lambda *args, **kwargs: chrome)
    return mwr.inspect_web_motion_frames(web=_WEB, deadline_seconds=_BUDGET_SECONDS)


def test_inspect_budget_survives_the_wait_for_a_chrome_slot(monkeypatch):
    clock = _Clock()
    slots = _OccupiedSlots(clock)
    chrome = _FakeChrome(clock)

    result = _inspect_with(monkeypatch, slots, chrome)

    assert chrome.started, result
    assert chrome.reached_capture, (
        "the inspect never reached frame capture: "
        f"{result.get('errorCode')} {result.get('error')}"
    )
    assert result.get("errorCode") != "motion_inspect_timeout", result


def test_inspect_reports_a_busy_slot_without_starting_chrome(monkeypatch):
    clock = _Clock()
    slots = _NeverFreeSlots(clock)
    chrome = _FakeChrome(clock)

    result = _inspect_with(monkeypatch, slots, chrome)

    assert result.get("ok") is False, result
    assert result.get("errorCode") == "motion_inspect_busy", result
    assert chrome.started is False, "a queued inspect must not launch Chrome"
    assert chrome.polls == 0
    assert slots.attempts > 1, "the queue wait must be bounded by a deadline, not by one attempt"


def test_busy_code_survives_the_http_boundary():
    """The route collapses unknown codes into motion_inspect_failed."""
    from opendirector_api.localization import ENGLISH_BY_CODE
    from opendirector_api.motion import _CHINESE_MOTION_ERROR_BY_CODE, _SAFE_MOTION_ERROR_CODES

    assert _SAFE_MOTION_ERROR_CODES.get("motion_inspect_busy") == "motion_inspect_busy"
    assert _CHINESE_MOTION_ERROR_BY_CODE["motion_inspect_busy"]
    assert ENGLISH_BY_CODE["motion_inspect_busy"]
