"""One-off receipt: the real asset-library flow with a damaged stored blob.

Run from a repository worktree with the core/API sources on PYTHONPATH:
    PYTHONPATH=.:packages/core/src:apps/api/src python walkthrough-library.py
"""
import hashlib
import json
import tempfile
from io import BytesIO
from pathlib import Path

from fastapi.testclient import TestClient
from PIL import Image

from opendirector.infrastructure.local_projects import LocalProjects
from opendirector_api.main import create_app

HEADERS = {"X-OpenDirector-Request": "1"}


def png(color: str, size=(240, 135)) -> bytes:
    buffer = BytesIO()
    Image.new("RGB", size, color).save(buffer, format="PNG")
    return buffer.getvalue()


def upload(client, data: bytes, name: str):
    return client.post(
        f"/api/library/items/upload?name={name}",
        content=data,
        headers={**HEADERS, "content-type": "image/png"},
    )


root = Path(tempfile.mkdtemp(prefix="od-library-flow-"))
client = TestClient(create_app(LocalProjects(root)))
blobs = root / ".opendirector" / "library" / "blobs"

payload = png("seagreen")
first = upload(client, payload, "first.png").json()
print("upload #1:", json.dumps(first, ensure_ascii=False))
blob = blobs / first["blob"]
print("blob on disk:", blob.name, blob.stat().st_size, "bytes",
      "sha256", hashlib.sha256(blob.read_bytes()).hexdigest())

blob.write_bytes(payload[: len(payload) // 2])
print("damaged blob:", blob.stat().st_size, "bytes",
      "sha256", hashlib.sha256(blob.read_bytes()).hexdigest())

for language in ("zh-CN", "en-US"):
    response = client.get(f"/api/library/items/{first['id']}/content",
                          headers={**HEADERS, "Accept-Language": language})
    if response.headers.get("content-type", "").startswith("application/json"):
        body = json.dumps(response.json(), ensure_ascii=False)
    else:
        body = (f"<non-JSON {len(response.content)} bytes "
                f"content-type={response.headers.get('content-type')} "
                f"sha256={hashlib.sha256(response.content).hexdigest()}>")
    print(f"read the damaged item ({language}):", response.status_code, body)

second = upload(client, payload, "second.png").json()
print("upload #2 (same bytes):", json.dumps(second, ensure_ascii=False))
print("blob files:", sorted(path.name for path in blobs.iterdir()))
print("blob sha256 after the re-upload:", hashlib.sha256(blob.read_bytes()).hexdigest())
print("expected sha256:", first["blob"])

for item in (first, second):
    served = client.get(f"/api/library/items/{item['id']}/content", headers=HEADERS)
    print(f"read item {item['id']}:", served.status_code, len(served.content), "bytes",
          "identical to the uploaded file:", served.content == payload)
