# pr1029 receipt digest

head `e89a0737b4949f4e845c025576836fff256ef537` · tree `f3a053ef95e8f4694b53034e5f646bce2381c22d` · base `fe35a312d64417b3de53210f93e92073dce9978c` · captured 2026-12-23T07:34:43Z (receipt timestamp)

**targeted: tests/python/assets/test_library_blob_integrity.py**

```
16: == targeted: tests/python/assets/test_library_blob_integrity.py ==
17: ============================= test session starts ==============================
18: platform linux -- Python 3.12.16, pytest-9.1.1, pluggy-1.7.0 -- /home/ubuntu/work/od-prs-1027-1029/venv/bin/python
19: cachedir: .pytest_cache
20: rootdir: /home/ubuntu/work/od-prs-1027-1029/replay/1029
21: configfile: pyproject.toml
22: plugins: anyio-4.15.1, xdist-3.9.0
23: collecting ... collected 5 items
24: 
25: tests/python/assets/test_library_blob_integrity.py::test_damaged_blob_is_repaired_by_the_next_upload PASSED [ 20%]
26: tests/python/assets/test_library_blob_integrity.py::test_damaged_blob_is_not_served_as_library_content PASSED [ 40%]
27: tests/python/assets/test_library_blob_integrity.py::test_healthy_blob_still_serves_its_bytes PASSED [ 60%]
28: tests/python/assets/test_library_blob_integrity.py::test_reupload_after_damage_serves_the_original_bytes PASSED [ 80%]
29: tests/python/assets/test_library_blob_integrity.py::test_damaged_blob_is_rejected_for_a_byte_range_request PASSED [100%]
30: 
31: =============================== warnings summary ===============================
32: ../../venv/lib/python3.12/site-packages/fastapi/testclient.py:1
33:   /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
34:     from starlette.testclient import TestClient as TestClient  # noqa
35: 
36: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
37: ========================= 5 passed, 1 warning in 3.93s =========================
```

**real HTTP walkthrough on this head**

```
39: == real walkthrough on this head ==
40: /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
41:   from starlette.testclient import TestClient as TestClient  # noqa
42: upload #1: {"id": "6e4a86fd-7188-4cb5-baed-9a34215bb887", "kind": "asset", "state": "active", "name": "first.png", "revision": 1, "createdAt": "2026-12-23T07:34:54Z", "trashedAt": null, "blob": "edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b", "subject": null, "mediaKind": "image", "metadata": {"mimeType": "image/png", "size": 446, "width": null, "height": null, "durationSeconds": null}, "preview": null, "origin": {"type": "upload", "projectId": null, "nodeId": null, "assetId": null}}
43: blob on disk: edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b 446 bytes sha256 edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b
44: damaged blob: 223 bytes sha256 7478b6a9ff1ff334a4142d16888cef49aa9d1cdcfafe348100d203fc2e05dd45
45: read the damaged item (zh-CN): 409 {"detail": "库素材内容已损坏，请重新导入。", "code": "library_blob_corrupt"}
46: read the damaged item (en-US): 409 {"detail": "The stored file no longer matches its content hash, so it was not served. Upload the original file again to repair the library item.", "code": "library_blob_corrupt"}
47: upload #2 (same bytes): {"id": "f94402f6-4ee7-463c-aa92-df704a9e9b63", "kind": "asset", "state": "active", "name": "second.png", "revision": 1, "createdAt": "2026-12-23T07:34:54Z", "trashedAt": null, "blob": "edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b", "subject": null, "mediaKind": "image", "metadata": {"mimeType": "image/png", "size": 446, "width": null, "height": null, "durationSeconds": null}, "preview": null, "origin": {"type": "upload", "projectId": null, "nodeId": null, "assetId": null}}
48: blob files: ['edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b']
49: blob sha256 after the re-upload: edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b
50: expected sha256: edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b
51: read item 6e4a86fd-7188-4cb5-baed-9a34215bb887: 200 446 bytes identical to the uploaded file: True
52: read item f94402f6-4ee7-463c-aa92-df704a9e9b63: 200 446 bytes identical to the uploaded file: True
```

**same walkthrough against the base versions of the touched files**

```
1: # pr1029-fix-library-blob-integrity: the same walkthrough against the base versions of the touched files
2: base (upstream/main): fe35a312d64417b3de53210f93e92073dce9978c
3: files: packages/core/src/opendirector/infrastructure/library_store.py apps/api/src/opendirector_api/localization.py
4: date: 2026-12-23T07:34:55Z
7: upload #1: {"id": "56dd6ed6-c776-4eb6-8ba6-7b3eedb0765e", "kind": "asset", "state": "active", "name": "first.png", "revision": 1, "createdAt": "2026-12-23T07:34:58Z", "trashedAt": null, "blob": "edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b", "subject": null, "mediaKind": "image", "metadata": {"mimeType": "image/png", "size": 446, "width": null, "height": null, "durationSeconds": null}, "preview": null, "origin": {"type": "upload", "projectId": null, "nodeId": null, "assetId": null}}
8: blob on disk: edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b 446 bytes sha256 edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b
9: damaged blob: 223 bytes sha256 7478b6a9ff1ff334a4142d16888cef49aa9d1cdcfafe348100d203fc2e05dd45
10: read the damaged item (zh-CN): 200 <non-JSON 223 bytes content-type=image/png sha256=7478b6a9ff1ff334a4142d16888cef49aa9d1cdcfafe348100d203fc2e05dd45>
11: read the damaged item (en-US): 200 <non-JSON 223 bytes content-type=image/png sha256=7478b6a9ff1ff334a4142d16888cef49aa9d1cdcfafe348100d203fc2e05dd45>
12: upload #2 (same bytes): {"id": "8761a850-b2e4-472f-be67-6c75b5bb098b", "kind": "asset", "state": "active", "name": "second.png", "revision": 1, "createdAt": "2026-12-23T07:34:58Z", "trashedAt": null, "blob": "edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b", "subject": null, "mediaKind": "image", "metadata": {"mimeType": "image/png", "size": 446, "width": null, "height": null, "durationSeconds": null}, "preview": null, "origin": {"type": "upload", "projectId": null, "nodeId": null, "assetId": null}}
13: blob files: ['edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b']
14: blob sha256 after the re-upload: 7478b6a9ff1ff334a4142d16888cef49aa9d1cdcfafe348100d203fc2e05dd45
15: expected sha256: edd572beb6887e6cbd53cf3076a241fa0e04f1d9d0a3322dfff105e144eadc1b
16: read item 56dd6ed6-c776-4eb6-8ba6-7b3eedb0765e: 200 223 bytes identical to the uploaded file: False
17: read item 8761a850-b2e4-472f-be67-6c75b5bb098b: 200 223 bytes identical to the uploaded file: False
```

**real asset-library UI flow — base**

```
1: health: isolated=true root=/tmp/opendirector-creation-tip-Duzn7h
2: project.create: 200
3: uploaded od-ui-asset.png
4: blobs: [{"name":"0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707","size":1287,"sha256":"0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707"}]
5: cards (healthy): [{"title":"od-ui-asset.png","hasImg":true,"naturalWidth":480,"placeholder":false}]
6: screenshot: /home/ubuntu/work/od-prs-1027-1029/evidence-work/pr1029-ui/base-1-healthy.png
7: damaged 0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707: 1287 -> 643 bytes
8: cards (damaged): [{"title":"od-ui-asset.png","hasImg":true,"naturalWidth":480,"placeholder":false}]
9: screenshot: /home/ubuntu/work/od-prs-1027-1029/evidence-work/pr1029-ui/base-2-damaged.png
10: re-uploaded od-ui-asset.png
11: blobs after the re-upload: [{"name":"0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707","size":643,"sha256":"3acc81f71d5bfa5c8b7d84ef2d0bba3a3222186507f66450c1b742a5efdb674f"}]
12: cards (after the re-upload): [{"title":"od-ui-asset.png","hasImg":true,"naturalWidth":480,"placeholder":false},{"title":"od-ui-asset.png","hasImg":true,"naturalWidth":480,"placeholder":false}]
13: screenshot: /home/ubuntu/work/od-prs-1027-1029/evidence-work/pr1029-ui/base-3-after-reupload.png
14: content responses: ["200 library/items/21b6a712-b2ba-4bab-bb2f-b2b60937c616/content","200 library/items/21b6a712-b2ba-4bab-bb2f-b2b60937c616/content","200 library/items/21b6a712-b2ba-4bab-bb2f-b2b60937c616/content","200 library/items/21b6a712-b2ba-4bab-bb2f-b2b60937c616/content","200 library/items/72ac77ba-e5aa-4113-8339-b012bd39a6ac/content","200 library/items/21b6a712-b2ba-4bab-bb2f-b2b60937c616/content","200 library/items/72ac77ba-e5aa-4113-8339-b012bd39a6ac/content","200 library/items/21b6a712-b2ba-4bab-bb2f-b2b60937c616/content","200 library/items/72ac77ba-e5aa-4113-8339-b012bd39a6ac/content","200 library/items/21b6a712-b2ba-4bab-bb2f-b2b60937c616/content","200 library/items/72ac77ba-e5aa-4113-8339-b012bd39a6ac/content"]
```

**real asset-library UI flow — this PR**

```
1: health: isolated=true root=/tmp/opendirector-creation-tip-ZGk871
2: project.create: 200
3: uploaded od-ui-asset.png
4: blobs: [{"name":"0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707","size":1287,"sha256":"0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707"}]
5: cards (healthy): [{"title":"od-ui-asset.png","hasImg":true,"naturalWidth":480,"placeholder":false}]
6: screenshot: /home/ubuntu/work/od-prs-1027-1029/evidence-work/pr1029-ui/tip-1-healthy.png
7: damaged 0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707: 1287 -> 643 bytes
8: cards (damaged): [{"title":"od-ui-asset.png","hasImg":false,"naturalWidth":null,"placeholder":false}]
9: screenshot: /home/ubuntu/work/od-prs-1027-1029/evidence-work/pr1029-ui/tip-2-damaged.png
10: re-uploaded od-ui-asset.png
11: blobs after the re-upload: [{"name":"0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707","size":1287,"sha256":"0cc6251603d2619bedb8dae94971a300ad3926c14970e06a0fcfbda498b44707"}]
12: cards (after the re-upload): [{"title":"od-ui-asset.png","hasImg":true,"naturalWidth":480,"placeholder":false},{"title":"od-ui-asset.png","hasImg":true,"naturalWidth":480,"placeholder":false}]
13: screenshot: /home/ubuntu/work/od-prs-1027-1029/evidence-work/pr1029-ui/tip-3-after-reupload.png
14: content responses: ["200 library/items/e306957a-df69-4fd5-b0c2-571445102651/content","200 library/items/e306957a-df69-4fd5-b0c2-571445102651/content","409 library/items/e306957a-df69-4fd5-b0c2-571445102651/content","409 library/items/e306957a-df69-4fd5-b0c2-571445102651/content","200 library/items/7ddffeb9-fee9-4def-8113-c67b15e9bf7e/content","200 library/items/e306957a-df69-4fd5-b0c2-571445102651/content","200 library/items/7ddffeb9-fee9-4def-8113-c67b15e9bf7e/content","200 library/items/7ddffeb9-fee9-4def-8113-c67b15e9bf7e/content","200 library/items/e306957a-df69-4fd5-b0c2-571445102651/content","200 library/items/7ddffeb9-fee9-4def-8113-c67b15e9bf7e/content","200 library/items/e306957a-df69-4fd5-b0c2-571445102651/content"]
```

**UI walkthrough metadata (pr1029-ui/run-metadata.txt)**

```
1: # metadata: pr1029 library blob integrity UI walkthrough
2: date: 2026-12-23T07:41:07Z
3: host: xuke (Linux 7.0.0-44-generic x86_64)
4: base head: fe35a312d64417b3de53210f93e92073dce9978c
5: base tree: 8a6aceae1ffe198ad40f12ad586840cb07978b85
6: tip head: e89a0737b4949f4e845c025576836fff256ef537
7: tip tree: f3a053ef95e8f4694b53034e5f646bce2381c22d
8: driver script: evidence/scripts/run-library-ui-evidence.sh
9: driver sha256: 5d7809639a17f7d60618009eabe9609a18093baacdfe56e8e104e36b00c21c69
10: browser script: evidence/scripts/ui-library-flow.mjs
11: browser script sha256: e9424533f7e9b78fa4fc6920b37e13572e771345bbdc9861a63bb926c5288cd9
12: asset: evidence/pr1029-ui/od-ui-asset.png (480x320 PNG, 1287 bytes)
13: capture: Chromium headless shell 1248 via Playwright, viewport 1500x1000; detail crops (320,60)-(1195,400) = 875x340
```

**lint-imports**

```
78: Contracts: 4 kept, 0 broken.
```

**python scripts/generate_contracts.py --check**

```
81: Creation contracts verified
```

**layer audit**

```
108: 3633 tests collected in 4.58s
109: {"tests": 3633, "layers": {"ready": 3466, "merge": 145, "nightly": 22}, "unmarked": 3342, "capabilities": 19, "representative_cases": 158, "representative_outcomes": {"not_run": 158}, "browser_gate": 1, "shards": {"core": 30, "creation": 22, "agent-decisions": 19, "agent-cli": 28, "agent-core": 28, "media": 27}}
```

**core shard and verify-shard**

```
112: shard files: 30
209: 722 passed, 41 skipped, 4 warnings in 177.44s (0:02:57)
212: {"representative_cases": 16}
```

**frontend lane**

```
215: i18n: 5092 keys, 0 problem(s), 169 Chinese source lines (baseline 170)
218: browser locale: 146 page(s), 0 problem(s), 96 script(s)
221: Browser manifest OK: 136 entries, gate=51 extended=50 extendedFixture=13 extendedHttpFixture=3 production=22 perf=2 manual=7 helper=11
```
