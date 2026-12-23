# Receipt digest

Captured on the remote Ubuntu server (`ssh flybot-linux`, hostname `xuke`, `Linux 7.0.0-44-generic x86_64`), not on the local macOS workstation. Python 3.12.16 / pytest 9.1.1 / Node v22.22.1 / Chromium headless shell 1248 / ffmpeg and ffprobe 8.0.1.

Each block quotes the named artifact verbatim; `N:` is the line number in that file under `evidence/receipts/` (or the named `evidence/pr1029-ui/` log/metadata file). Full logs and binaries sit next to this digest. `pr1027-model-configs-rerun.txt` records the rerun of the one unrelated transient failure from the #1027 core shard.

## pr1027

head `d19fb1c8de98d90d3504068eb49c2c5f27f432c3` · tree `935ae21dd0a7bfab55c0603c52d3686af576892e` · base `fe35a312d64417b3de53210f93e92073dce9978c` · captured 2026-12-23T07:27:46Z (receipt timestamp)

**targeted: tests/python/motion/test_motion_inspect_slot_budget.py**

```
16: == targeted: tests/python/motion/test_motion_inspect_slot_budget.py ==
17: ============================= test session starts ==============================
18: platform linux -- Python 3.12.16, pytest-9.1.1, pluggy-1.7.0 -- /home/ubuntu/work/od-prs-1027-1029/venv/bin/python
19: cachedir: .pytest_cache
20: rootdir: /home/ubuntu/work/od-prs-1027-1029/replay/1027
21: configfile: pyproject.toml
22: plugins: anyio-4.15.1, xdist-3.9.0
23: collecting ... collected 3 items
24: 
25: tests/python/motion/test_motion_inspect_slot_budget.py::test_inspect_budget_survives_the_wait_for_a_chrome_slot PASSED [ 33%]
26: tests/python/motion/test_motion_inspect_slot_budget.py::test_inspect_reports_a_busy_slot_without_starting_chrome PASSED [ 66%]
27: tests/python/motion/test_motion_inspect_slot_budget.py::test_busy_slot_reaches_the_http_response PASSED [100%]
28: 
29: =============================== warnings summary ===============================
30: tests/python/motion/test_motion_inspect_slot_budget.py::test_busy_slot_reaches_the_http_response
31:   /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
32:     from starlette.testclient import TestClient as TestClient  # noqa
33: 
34: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
35: ========================= 3 passed, 1 warning in 2.15s =========================
```

**CI-safe budget regression: tests/python/motion/test_motion_inspect_v2.py::test_chrome_inspect_visible_clip_under_hidden_ancestor**

```
37: == CI-safe budget regression: tests/python/motion/test_motion_inspect_v2.py::test_chrome_inspect_visible_clip_under_hidden_ancestor ==
38: ============================= test session starts ==============================
39: platform linux -- Python 3.12.16, pytest-9.1.1, pluggy-1.7.0 -- /home/ubuntu/work/od-prs-1027-1029/venv/bin/python
40: cachedir: .pytest_cache
41: rootdir: /home/ubuntu/work/od-prs-1027-1029/replay/1027
42: configfile: pyproject.toml
43: plugins: anyio-4.15.1, xdist-3.9.0
44: collecting ... collected 1 item
45: 
46: tests/python/motion/test_motion_inspect_v2.py::test_chrome_inspect_visible_clip_under_hidden_ancestor PASSED [100%]
47: 
48: =============================== warnings summary ===============================
49: ../../venv/lib/python3.12/site-packages/fastapi/testclient.py:1
50:   /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
51:     from starlette.testclient import TestClient as TestClient  # noqa
52: 
53: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
54: ========================= 1 passed, 1 warning in 2.70s =========================
```

**real Chrome/HTTP walkthrough on this head**

```
56: == real walkthrough on this head ==
57: /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
58:   from starlette.testclient import TestClient as TestClient  # noqa
59: chrome: /home/ubuntu/.cache/ms-playwright/chromium_headless_shell-1248/chrome-headless-shell-linux64/chrome-headless-shell
60: slots held: [True, True, True]
61: busy: status 200 elapsed 10.07 s
62: busy body: {"ok": false, "errorCode": "motion_inspect_busy", "error": "Frame inspection could not get a browser in time. Wait for the running exports to finish, then try again.", "inputHash": "85a5c45558ceeade"}
63: real: status 200 elapsed 0.93 s
64: real: ok True errorCode None error None
65: real: frames 3 runtimeErrors None
```

**same walkthrough against the base versions of the touched files**

```
1: # pr1027-fix-motion-inspect-slot-budget: the same walkthrough against the base versions of the touched files
2: base (upstream/main): fe35a312d64417b3de53210f93e92073dce9978c
3: files: packages/core/src/opendirector/application/motion/motion_web_render.py apps/api/src/opendirector_api/motion.py apps/api/src/opendirector_api/localization.py
4: date: 2026-12-23T07:28:11Z
8: slots held: [True, True, True]
9: busy: status 200 elapsed 15.19 s
10: busy body: {"ok": false, "errorCode": "motion_inspect_timeout", "error": "Frame inspection timed out. Please try again.", "inputHash": "85a5c45558ceeade"}
11: real: status 200 elapsed 0.9 s
12: real: ok True errorCode None error None
13: real: frames 3 runtimeErrors None
```

**real CLI user-visible busy/recovery walkthrough on this head**

```
1: # receipt: pr1027 CLI user-visible busy/recovery walkthrough
2: head: d19fb1c8de98d90d3504068eb49c2c5f27f432c3
3: head tree: 935ae21dd0a7bfab55c0603c52d3686af576892e
4: base (upstream/main): fe35a312d64417b3de53210f93e92073dce9978c
5: base tree: 8a6aceae1ffe198ad40f12ad586840cb07978b85
6: server host: xuke
7: date: 2026-12-23T07:41:44Z
8: python: Python 3.12.16
9: node: v22.22.1
10: display/locale: CLI stdout, OPENDIRECTOR_LANGUAGE=zh-CN
11: project: e7f146ee-9cbf-425d-beee-4a9f612cf0e8
12: editor: 8db66349-4385-5a48-b2fe-451976b55992 (motion save-files --create, rc=0; command status 200)
14: == hold all 3 Chrome render slots for 25s (real running exports fixture) ==
15: POST /api/demo/hold-slots?seconds=25 -> {"held":3,"seconds":25.0}
16: 
17: == user runs: opendirector motion inspect --editor-id 8db66349-4385-5a48-b2fe-451976b55992 --count 2 ==
18: exit=1 elapsed=11311ms
19: {"ok":false,"errorCode":"motion_inspect_busy","error":"动效帧检查未能在排队期限内拿到浏览器，请等导出结束后重试。","inputHash":"8f202eaacdf3bd4c"}
20: 
21: == wait for the slot hold to release, then rerun the same CLI ==
22: waiting 14.839s for held slots to release
23: == user runs: opendirector motion inspect --editor-id 8db66349-4385-5a48-b2fe-451976b55992 --count 3 ==
24: exit=0 elapsed=2408ms
25: {"ok":true,"mode":"overview","inputHash":"8f202eaacdf3bd4c","width":640,"height":360,"fps":30,"duration":1.0,"frames":[{"time":0.25,"frame":8,"runtimeErrors":[],"mediaWarnings":[],"activeClips":[{"id":"t1","status":"ok","box":{"x":0,"y":21.4,"w":640,"h":38,"right":640,"bottom":59.4},"visibleRatio":1,"opacity":0.857,"clippedOut":false,"collapsed":false}]},{"time":0.55,"frame":17,"runtimeErrors":[],"mediaWarnings":[],"activeClips":[{"id":"t1","status":"ok","box":{"x":0,"y":21.4,"w":640,"h":38,"right":640,"bottom":59.4},"visibleRatio":1,"opacity":0.999,"clippedOut":false,"collapsed":false}]},{"time":0.85,"frame":26,"runtimeErrors":[],"mediaWarnings":[],"activeClips":[{"id":"t1","status":"ok","box":{"x":0,"y":21.4,"w":640,"h":38,"right":640,"bottom":59.4},"visibleRatio":1,"opacity":1,"clippedOut":false,"collapsed":false}]}],"motionSummary":{"frameCount":3,"spanSeconds":0.6,"isStaticAcrossRange":false,"movingEntityCount":1,"entities":[{"id":"t1","pathPx":0.0,"netPx":0.0,"maxStepPx":0.0,"maxSizeDeltaPx":0.0,"opacitySpan":0.143,"reversals":0}]},"legibility":{"referencePhoneWidth":360,"floorStageFontPx":9.4,"minStageFontPx":32.0,"minEffectiveFontPxAt360":18.0,"minShortSidePct":8.89,"belowFloorCount":0,"belowFloorTexts":[],"textOverflowCount":0,"overflowingClips":[],"safeZoneBleedCount":1,"safeZoneBleedClips":[{"clipId":"t1","text":"Hi","frames":3,"times":[0.25,0.55,0.85],"selector":"#stage > h1:nth-child(1)","box":{"x":0,"y":21.4,"w":640,"h":38,"right":640,"bottom":59.4},"stageFontPx":32.0}],"textOverlapPairs":[]}}
```

**lint-imports**

```
91: Contracts: 4 kept, 0 broken.
```

**python scripts/generate_contracts.py --check**

```
94: Creation contracts verified
```

**layer audit**

```
121: 3631 tests collected in 4.90s
122: {"tests": 3631, "layers": {"ready": 3464, "merge": 145, "nightly": 22}, "unmarked": 3340, "capabilities": 19, "representative_cases": 158, "representative_outcomes": {"not_run": 158}, "browser_gate": 1, "shards": {"core": 30, "creation": 22, "agent-decisions": 19, "agent-cli": 28, "agent-core": 28, "media": 27}}
```

**core shard**

```
125: shard files: 30
264: FAILED tests/python/providers/test_model_configs.py::test_deleting_a_connection_during_a_save_cannot_resurrect_it
265: 1 failed, 719 passed, 41 skipped, 4 warnings in 153.96s (0:02:33)
```

**single failure rerun**

```
8: context: tests/python/providers/test_model_configs.py::test_deleting_a_connection_during_a_save_cannot_resurrect_it failed once in the full core shard (receipt pr1027-fix-motion-inspect-slot-budget.txt); rerun below
10: == command: pytest tests/python/providers/test_model_configs.py::test_deleting_a_connection_during_a_save_cannot_resurrect_it -q -ra ==
11: .                                                                        [100%]
12: =============================== warnings summary ===============================
13: ../../venv/lib/python3.12/site-packages/fastapi/testclient.py:1
14:   /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
15:     from starlette.testclient import TestClient as TestClient  # noqa
16: 
17: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
18: 1 passed, 1 warning in 6.32s
```

**frontend lane**

```
271: i18n: 5092 keys, 0 problem(s), 169 Chinese source lines (baseline 170)
274: browser locale: 146 page(s), 0 problem(s), 96 script(s)
277: Browser manifest OK: 136 entries, gate=51 extended=50 extendedFixture=13 extendedHttpFixture=3 production=22 perf=2 manual=7 helper=11
```

## pr1028

head `6fbff2608d11076dfd415a943882947f93ed9fbd` · tree `96ca0336b891ab1f130d1e3cd022e83c6bf72120` · base `fe35a312d64417b3de53210f93e92073dce9978c` · captured 2026-12-23T07:31:28Z (receipt timestamp)

**targeted: tests/python/motion/test_motion_render_job_state.py**

```
16: == targeted: tests/python/motion/test_motion_render_job_state.py ==
17: ============================= test session starts ==============================
18: platform linux -- Python 3.12.16, pytest-9.1.1, pluggy-1.7.0 -- /home/ubuntu/work/od-prs-1027-1029/venv/bin/python
19: cachedir: .pytest_cache
20: rootdir: /home/ubuntu/work/od-prs-1027-1029/replay/1028
21: configfile: pyproject.toml
22: plugins: anyio-4.15.1, xdist-3.9.0
23: collecting ... collected 8 items
24: 
25: tests/python/motion/test_motion_render_job_state.py::test_worker_failure_always_reaches_a_terminal_state PASSED [ 12%]
26: tests/python/motion/test_motion_render_job_state.py::test_thread_start_failure_leaves_no_job_behind PASSED [ 25%]
27: tests/python/motion/test_motion_render_job_state.py::test_cancel_keeps_a_finished_job_finished[done] PASSED [ 37%]
28: tests/python/motion/test_motion_render_job_state.py::test_cancel_keeps_a_finished_job_finished[failed] PASSED [ 50%]
29: tests/python/motion/test_motion_render_job_state.py::test_cancel_keeps_a_finished_job_finished[cancelled] PASSED [ 62%]
30: tests/python/motion/test_motion_render_job_state.py::test_cancel_of_an_unknown_job_reports_not_found PASSED [ 75%]
31: tests/python/motion/test_motion_render_job_state.py::test_cancel_route_answers_404_for_an_unknown_job PASSED [ 87%]
32: tests/python/motion/test_motion_render_job_state.py::test_cancel_route_reports_the_state_it_kept PASSED [100%]
33: 
34: =============================== warnings summary ===============================
35: tests/python/motion/test_motion_render_job_state.py::test_cancel_route_answers_404_for_an_unknown_job
36:   /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
37:     from starlette.testclient import TestClient as TestClient  # noqa
38: 
39: -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
40: ========================= 8 passed, 1 warning in 1.61s =========================
```

**real Chrome/FFmpeg/HTTP walkthrough on this head**

```
42: == real walkthrough on this head ==
43: /home/ubuntu/work/od-prs-1027-1029/venv/lib/python3.12/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
44:   from starlette.testclient import TestClient as TestClient  # noqa
45: chrome: /home/ubuntu/.cache/ms-playwright/chromium_headless_shell-1248/chrome-headless-shell-linux64/chrome-headless-shell
46: ffmpeg: /usr/bin/ffmpeg
47: start: 200 0b6a4292040348a8943cfeb5a6eb37de running
48: final: {"jobId": "0b6a4292040348a8943cfeb5a6eb37de", "status": "done", "frame": 30, "totalFrames": 30, "percent": 100, "progress": 1.0, "error": null, "errorCode": null} elapsed 2.06 s
49: video: 200 2810 bytes
50: video saved: /home/ubuntu/work/od-prs-1027-1029/evidence-work/receipts/pr1028-export.mp4 2810 bytes sha256 e3d89f2cb1ba9dd2585842c69a871e19542ad7d500f43b1ed4122f988a3ccb5e
51: cancel a finished job: 200 {'ok': True, 'status': 'done'}
52: still: done video: 200 internal cancelled flag: False
53: running before cancel: running
54: cancel a running job: 200 {'ok': True, 'status': 'cancelled'}
55: after: cancelled
56: cancel an unknown job: 404 {'detail': '未找到对应的动效导出任务。', 'code': 'motion_render_not_found'}
```

**same walkthrough against the base versions of the touched files**

```
1: # pr1028-fix-motion-render-job-terminal-state: the same walkthrough against the base versions of the touched files
2: base (upstream/main): fe35a312d64417b3de53210f93e92073dce9978c
3: files: packages/core/src/opendirector/application/motion/motion_web_render.py apps/api/src/opendirector_api/motion.py
4: date: 2026-12-23T07:31:40Z
8: ffmpeg: /usr/bin/ffmpeg
9: start: 200 6a3eedeedcf5476eb355e0b647332394 running
10: final: {"jobId": "6a3eedeedcf5476eb355e0b647332394", "status": "done", "frame": 30, "totalFrames": 30, "percent": 100, "progress": 1.0, "error": null, "errorCode": null} elapsed 1.85 s
11: video: 200 2810 bytes
12: video saved: /home/ubuntu/work/od-prs-1027-1029/evidence-work/receipts/pr1028-export-before.mp4 2810 bytes sha256 e3d89f2cb1ba9dd2585842c69a871e19542ad7d500f43b1ed4122f988a3ccb5e
13: cancel a finished job: 200 {'ok': True}
14: still: cancelled video: 409 internal cancelled flag: True
15: running before cancel: running
16: cancel a running job: 200 {'ok': True}
17: after: cancelled
18: cancel an unknown job: 200 {'ok': True}
```

**exported MP4 validation**

```
1: # receipt: pr1028 exported MP4 validation
2: head: 6fbff2608d11076dfd415a943882947f93ed9fbd
3: head tree: 96ca0336b891ab1f130d1e3cd022e83c6bf72120
4: date: 2026-12-23T07:42:54Z
5: file: pr1028-export.mp4
6: 
7: == sha256sum ==
8: e3d89f2cb1ba9dd2585842c69a871e19542ad7d500f43b1ed4122f988a3ccb5e  pr1028-export.mp4
9: 
10: == ffprobe -count_frames ==
11: codec_name=h264
12: profile=High
13: width=640
14: height=360
15: pix_fmt=yuv420p
16: r_frame_rate=30/1
17: nb_frames=30
18: nb_read_frames=30
19: format_name=mov,mp4,m4a,3gp,3g2,mj2
20: duration=1.000000
21: size=2810
22: 
23: == ffmpeg full decode ==
24: decode_exit=0
25: 
26: == poster extraction ==
27: poster_exit=0
```

**ffprobe JSON (pr1028-export-probe.txt)**

```
9:         {
10:             "index": 0,
11:             "codec_name": "h264",
12:             "profile": "High",
13:             "codec_type": "video",
14:             "width": 640,
15:             "height": 360,
16:             "pix_fmt": "yuv420p",
17:             "r_frame_rate": "30/1",
18:             "avg_frame_rate": "30/1",
19:             "nb_frames": "30"
20:         }
21:     ],
22:     "format": {
23:         "format_name": "mov,mp4,m4a,3gp,3g2,mj2",
24:         "duration": "1.000000",
25:         "size": "2810",
26:         "bit_rate": "22480"
27:     }
```

**lint-imports**

```
82: Contracts: 4 kept, 0 broken.
```

**python scripts/generate_contracts.py --check**

```
85: Creation contracts verified
```

**layer audit**

```
112: 3636 tests collected in 4.95s
113: {"tests": 3636, "layers": {"ready": 3469, "merge": 145, "nightly": 22}, "unmarked": 3345, "capabilities": 19, "representative_cases": 158, "representative_outcomes": {"not_run": 158}, "browser_gate": 1, "shards": {"core": 30, "creation": 22, "agent-decisions": 19, "agent-cli": 28, "agent-core": 28, "media": 27}}
```

**core shard and verify-shard**

```
116: shard files: 30
213: 725 passed, 41 skipped, 4 warnings in 151.49s (0:02:31)
216: {"representative_cases": 16}
```

**frontend lane**

```
219: i18n: 5092 keys, 0 problem(s), 169 Chinese source lines (baseline 170)
222: browser locale: 146 page(s), 0 problem(s), 96 script(s)
225: Browser manifest OK: 136 entries, gate=51 extended=50 extendedFixture=13 extendedHttpFixture=3 production=22 perf=2 manual=7 helper=11
```

## pr1029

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
