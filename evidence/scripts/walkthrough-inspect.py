"""One-off walkthrough: queued inspect over HTTP, then a real Chrome inspect.

Run from the repository root with the core/API sources on PYTHONPATH:
    PYTHONPATH=packages/core/src:apps/api/src python walkthrough-inspect.py
"""
import json
import tempfile
import time
from pathlib import Path

from fastapi import FastAPI
from fastapi.testclient import TestClient

from opendirector.application.motion import motion_web_render as mwr
from opendirector.application.motion.motion_generation import MotionGeneration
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
BODY = {"web": WEB, "width": 640, "height": 360, "fps": 30, "duration": 1.0}

tmp = Path(tempfile.mkdtemp())
app = FastAPI()
app.include_router(motion_routes(MotionGeneration(ModelConfigs(tmp), object())))
client = TestClient(app)

print("chrome:", mwr.find_chrome_binary())

held = [mwr._CHROME_CONCURRENCY_SEMAPHORE.acquire(timeout=2) for _ in range(3)]
print("slots held:", held)
start = time.monotonic()
busy = client.post("/api/creation/motion/inspect-frames", json=BODY,
                   headers={"Accept-Language": "en-US"})
print("busy: status", busy.status_code, "elapsed", round(time.monotonic() - start, 2), "s")
print("busy body:", json.dumps(busy.json(), ensure_ascii=False)[:300])
for _ in held:
    mwr._CHROME_CONCURRENCY_SEMAPHORE.release()

start = time.monotonic()
real = client.post("/api/creation/motion/inspect-frames", json=BODY,
                   headers={"Accept-Language": "en-US"})
payload = real.json()
print("real: status", real.status_code, "elapsed", round(time.monotonic() - start, 2), "s")
print("real: ok", payload.get("ok"), "errorCode", payload.get("errorCode"),
      "error", payload.get("error"))
print("real: frames", len(payload.get("frames") or []),
      "runtimeErrors", payload.get("runtimeErrors"))
