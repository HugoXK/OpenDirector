# pr1028 receipt digest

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
