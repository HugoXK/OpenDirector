"""Local API fixture for the #1027 CLI busy/recovery walkthrough.

Serves the real OpenDirector creation + motion routes against a scratch root.
POST /api/demo/hold-slots takes all three Chrome render slots and releases them
after the requested number of seconds, mimicking running exports that occupy
the browser pool while a motion inspect is queued.
"""
import argparse
import threading
import time
from pathlib import Path

import uvicorn
from opendirector.application.motion import motion_web_render as mwr
from opendirector.infrastructure.local_projects import LocalProjects
from opendirector_api.main import create_app

parser = argparse.ArgumentParser()
parser.add_argument("--root", type=Path, required=True)
parser.add_argument("--port", type=int, default=8121)
args = parser.parse_args()
args.root.mkdir(parents=True, exist_ok=True)
app = create_app(LocalProjects(args.root))


@app.get("/api/creation-test-health")
def health():
    return {"ok": True}


@app.post("/api/demo/hold-slots")
def hold_slots(seconds: float = 12.0):
    semaphore = mwr._CHROME_CONCURRENCY_SEMAPHORE
    held = 0
    for _ in range(3):
        if semaphore.acquire(timeout=0.5):
            held += 1

    def release():
        time.sleep(seconds)
        for _ in range(held):
            semaphore.release()

    threading.Thread(target=release, daemon=True).start()
    return {"held": held, "seconds": seconds}


uvicorn.run(app, host="127.0.0.1", port=args.port, log_level="warning")
