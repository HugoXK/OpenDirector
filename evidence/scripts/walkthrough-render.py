"""One-off walkthrough: a real export over HTTP, then the cancel semantics.

Run from the repository root with the core/API sources on PYTHONPATH and a real
ffmpeg binary exported through OPENDIRECTOR_FFMPEG_BIN:
    OPENDIRECTOR_FFMPEG_BIN=/path/to/ffmpeg \
    PYTHONPATH=packages/core/src:apps/api/src python walkthrough-render.py
"""
import json
import tempfile
import time
from pathlib import Path

from fastapi import FastAPI
from fastapi.responses import JSONResponse
from fastapi.testclient import TestClient

from opendirector.application.motion import motion_web_render as mwr
from opendirector.application.motion.motion_generation import MotionGeneration
from opendirector.domain.projects import ProjectError
from opendirector.infrastructure.model_configs import ModelConfigs
from opendirector_api.motion import motion_routes

WEB = {
    "version": 1,
    "baseWidth": 1280,
    "baseHeight": 720,
    "html": '<h1 data-clip-id="t1">Hi</h1>',
    "css": "",
    "script": "",
}
BODY = {"web": WEB, "width": 640, "height": 360, "fps": 30, "duration": 1.0, "mediaBindings": []}


async def _project_error(request, error):
    return JSONResponse({"detail": str(error), "code": error.code}, status_code=error.status)


tmp = Path(tempfile.mkdtemp())
app = FastAPI()
app.add_exception_handler(ProjectError, _project_error)
app.include_router(motion_routes(MotionGeneration(ModelConfigs(tmp), object())))
client = TestClient(app)

print("chrome:", mwr.find_chrome_binary())
print("ffmpeg:", mwr.find_ffmpeg_binary())


def wait(job_id, limit=180.0):
    deadline = time.monotonic() + limit
    status = client.get(f"/api/creation/motion/render-jobs/{job_id}").json()
    while time.monotonic() < deadline and status["status"] == "running":
        time.sleep(0.2)
        status = client.get(f"/api/creation/motion/render-jobs/{job_id}").json()
    return status


started = client.post("/api/creation/motion/render-jobs", json=BODY)
job = started.json()
print("start:", started.status_code, job.get("jobId"), job.get("status"))
begin = time.monotonic()
final = wait(job["jobId"])
print("final:", json.dumps(final, ensure_ascii=False), "elapsed", round(time.monotonic() - begin, 2), "s")
video = client.get(f"/api/creation/motion/render-jobs/{job['jobId']}/video")
print("video:", video.status_code, len(video.content), "bytes")
import hashlib, os
out_path = os.environ.get("EXPORT_VIDEO_PATH")
if out_path:
    path = Path(out_path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(video.content)
    print("video saved:", path, len(video.content), "bytes sha256", hashlib.sha256(video.content).hexdigest())

cancel_done = client.delete(f"/api/creation/motion/render-jobs/{job['jobId']}")
print("cancel a finished job:", cancel_done.status_code, cancel_done.json())
print("still:", client.get(f"/api/creation/motion/render-jobs/{job['jobId']}").json()["status"],
      "video:", client.get(f"/api/creation/motion/render-jobs/{job['jobId']}/video").status_code,
      "internal cancelled flag:",
      mwr.motion_web_render_manager._jobs[job["jobId"]]["cancelled"])

second = client.post("/api/creation/motion/render-jobs", json={**BODY, "duration": 12.0}).json()
time.sleep(1.5)
print("running before cancel:", client.get(f"/api/creation/motion/render-jobs/{second['jobId']}").json()["status"])
cancel_running = client.delete(f"/api/creation/motion/render-jobs/{second['jobId']}")
print("cancel a running job:", cancel_running.status_code, cancel_running.json())
print("after:", client.get(f"/api/creation/motion/render-jobs/{second['jobId']}").json()["status"])

unknown = client.delete("/api/creation/motion/render-jobs/deadbeefdeadbeefdeadbeefdeadbeef")
print("cancel an unknown job:", unknown.status_code, unknown.json())
