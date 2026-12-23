# pr1027 receipt digest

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
