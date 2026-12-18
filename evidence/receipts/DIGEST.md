# Receipt digest

Each block quotes the receipt named in its heading verbatim; `N:` is the line
number in that artifact. The full runs, including every core-shard failure, are
in the `.txt` files next to this digest.

## pr1027

head `deea9bfd8fd370c28742004d254490882d65ab31` · base `5e5c5d2c46a623a475487cd6d70d7dae5960a988` · captured 2026-12-18T09:24:38Z

**targeted: tests/python/motion/test_motion_inspect_slot_budget.py** (line 14)

```
33: ========================= 3 passed, 1 warning in 7.07s =========================
```

**real walkthrough on this head** (line 35)

```
38: chrome: /Applications/Google Chrome.app/Contents/MacOS/Google Chrome
39: slots held: [True, True, True]
40: busy: status 200 elapsed 10.09 s
41: busy body: {"ok": false, "errorCode": "motion_inspect_busy", "error": "Frame inspection could not get a browser in time. Wait for the running exports to finish, then try again.", "inputHash": "85a5c45558ceeade"}
42: real: status 200 elapsed 3.22 s
43: real: ok True errorCode None error None
44: real: frames 3 runtimeErrors None
```

**lint-imports (CI core shard)** (line 46)

```
70: Contracts: 4 kept, 0 broken.
```

**python scripts/generate_contracts.py --check (CI core shard)** (line 72)

```
73: Creation contracts verified
```

**layer audit: pytest tests --collect-only -q -m cpu + check_test_layers --check-shards** (line 75)

```
101: {"tests": 6160, "layers": {"ready": 6003, "merge": 135, "nightly": 22}, "unmarked": 5628, "capabilities": 19, "representative_cases": 158, "representative_outcomes": {"not_run": 158}, "browser_gate": 1, "shards": {"core": 146, "agent-cli": 38, "media": 38}}
```

**core shard: pytest -q -ra -m cpu --durations=50 (CI file list)** (line 103)

```
104: shard files: 146
725: FAILED tests/python/desktop/test_installation.py::test_packaged_web_and_motion_render_routes_serve_upstream_threejs_license
726: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[2]
727: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[15]
728: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[9]
729: FAILED tests/python/providers/test_generation_errors.py::test_local_processing_failure_is_distinct_from_provider_failure
730: FAILED tests/python/providers/test_vllm_omni_h3.py::test_h3_guide_upload_preserves_reversed_source_frame_order
731: FAILED tests/python/providers/test_vllm_omni_h3.py::test_fasth3_guided_job_uses_native_multipart_only_with_deployment_opt_in
732: 7 failed, 3561 passed, 100 skipped, 1 warning in 517.13s (0:08:37)
```

**check_test_layers --verify-shard core** (line 734)

```
735: Layer audit failed / 分层核对失败: A completed full CPU shard run is required
```

**node scripts/check-i18n.mjs (frontend lane)** (line 737)

```
738: i18n: 4908 keys, 0 problem(s), 169 Chinese source lines (baseline 170)
```

**node scripts/check-browser-locale.mjs (frontend lane)** (line 740)

```
741: browser locale: 125 page(s), 0 problem(s), 134 script(s)
```

**node scripts/check-browser-manifest.mjs (frontend lane)** (line 743)

```
744: Browser manifest OK: 133 entries, gate=48 extended=50 extendedFixture=13 extendedHttpFixture=3 production=22 perf=2 manual=7 helper=11
```

### base revision, same core shard command

base `5e5c5d2c46a623a475487cd6d70d7dae5960a988` — core shard, same command, same host

```
72: shard files: 145
596: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[2]
597: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[15]
598: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[9]
599: FAILED tests/python/providers/test_vllm_omni_h3.py::test_h3_guide_upload_preserves_reversed_source_frame_order
600: FAILED tests/python/providers/test_vllm_omni_h3.py::test_fasth3_guided_job_uses_native_multipart_only_with_deployment_opt_in
601: 5 failed, 3560 passed, 100 skipped, 1 warning in 457.40s (0:07:37)
```

### static gate (pr1027)

```
# receipt: pre-commit static gate (pr1027)
worktree: /private/var/folders/vh/vy1h_x1105q5pl_wdj84g_140000gn/T/opencode/od-wt-pc1027
head: deea9bfd8fd370c28742004d254490882d65ab31
from-ref: 5e5c5d2c46a623a475487cd6d70d7dae5960a988
date: 2026-12-18T10:33:05Z
pre-commit: pre-commit 4.7.0
changed files:
  apps/api/src/opendirector_api/localization.py
  apps/api/src/opendirector_api/motion.py
  packages/core/src/opendirector/application/motion/motion_web_render.py
  tests/python/motion/test_motion_inspect_slot_budget.py
== python -m pre_commit run --from-ref 5e5c5d2c46a623a475487cd6d70d7dae5960a988 --to-ref HEAD (attempt 1, GOPROXY=https://proxy.golang.org,direct) ==
exit: 3
== python -m pre_commit run --from-ref 5e5c5d2c46a623a475487cd6d70d7dae5960a988 --to-ref HEAD (attempt 2, GOPROXY=https://goproxy.cn,direct) ==
check yaml...........................................(no files to check)Skipped
check json...........................................(no files to check)Skipped
check toml...........................................(no files to check)Skipped
check python ast.........................................................Passed
check for merge conflicts................................................Passed
debug statements (python)................................................Passed
fix end of files.........................................................Passed
mixed line ending........................................................Passed
trim trailing whitespace.................................................Passed
Lint GitHub Actions workflow files...................(no files to check)Skipped
exit: 0
== SKIP=actionlint python -m pre_commit run --from-ref 5e5c5d2c46a623a475487cd6d70d7dae5960a988 --to-ref HEAD --verbose ==
actionlint only matches ^\.github/workflows/.*\.ya?ml$; the changed files above contain none.
check yaml...........................................(no files to check)Skipped
check json...........................................(no files to check)Skipped
check toml...........................................(no files to check)Skipped
check python ast.........................................................Passed
check for merge conflicts................................................Passed
debug statements (python)................................................Passed
fix end of files.........................................................Passed
mixed line ending........................................................Passed
trim trailing whitespace.................................................Passed
Lint GitHub Actions workflow files......................................Skipped
exit: 0
== git status --short after the runs ==
(71 line(s) of tool output omitted; they are in the full artifact)
```

## pr1028

head `df19e3d7e136c35690ce08e4643ccf822bf1153a` · base `5e5c5d2c46a623a475487cd6d70d7dae5960a988` · captured 2026-12-18T10:29:37Z

**targeted: tests/python/motion/test_motion_render_job_state.py** (line 14)

```
38: ========================= 8 passed, 1 warning in 0.49s =========================
```

**real walkthrough on this head** (line 40)

```
43: chrome: /Applications/Google Chrome.app/Contents/MacOS/Google Chrome
44: ffmpeg: /private/var/folders/vh/vy1h_x1105q5pl_wdj84g_140000gn/T/opencode/.venv-od/lib/python3.12/site-packages/imageio_ffmpeg/binaries/ffmpeg-macos-aarch64-v9.0
45: start: 200 4aa67a43dbe44ed39ef95978f921b1b5 running
46: final: {"jobId": "4aa67a43dbe44ed39ef95978f921b1b5", "status": "done", "frame": 30, "totalFrames": 30, "percent": 100, "progress": 1.0, "error": null, "errorCode": null} elapsed 3.71 s
47: video: 200 2707 bytes
48: cancel a finished job: 200 {'ok': True, 'status': 'done'}
49: still: done video: 200 internal cancelled flag: False
50: running before cancel: running
51: cancel a running job: 200 {'ok': True, 'status': 'cancelled'}
52: after: cancelled
53: cancel an unknown job: 404 {'detail': '未找到对应的动效导出任务。', 'code': 'motion_render_not_found'}
```

**lint-imports (CI core shard)** (line 55)

```
79: Contracts: 4 kept, 0 broken.
```

**python scripts/generate_contracts.py --check (CI core shard)** (line 81)

```
82: Creation contracts verified
```

**layer audit: pytest tests --collect-only -q -m cpu + check_test_layers --check-shards** (line 84)

```
110: {"tests": 6165, "layers": {"ready": 6008, "merge": 135, "nightly": 22}, "unmarked": 5633, "capabilities": 19, "representative_cases": 158, "representative_outcomes": {"not_run": 158}, "browser_gate": 1, "shards": {"core": 146, "agent-cli": 38, "media": 38}}
```

**core shard: pytest -q -ra -m cpu --durations=50 (CI file list)** (line 112)

```
113: shard files: 146
658: FAILED tests/python/desktop/test_installation.py::test_packaged_web_and_motion_render_routes_serve_upstream_threejs_license
659: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[2]
660: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[15]
661: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[9]
662: FAILED tests/python/providers/test_vllm_omni_h3.py::test_h3_guide_upload_preserves_reversed_source_frame_order
663: FAILED tests/python/providers/test_vllm_omni_h3.py::test_fasth3_guided_job_uses_native_multipart_only_with_deployment_opt_in
664: 6 failed, 3567 passed, 100 skipped, 1 warning in 470.70s (0:07:50)
```

**check_test_layers --verify-shard core** (line 666)

```
667: Layer audit failed / 分层核对失败: A completed full CPU shard run is required
```

**node scripts/check-i18n.mjs (frontend lane)** (line 669)

```
670: i18n: 4908 keys, 0 problem(s), 169 Chinese source lines (baseline 170)
```

**node scripts/check-browser-locale.mjs (frontend lane)** (line 672)

```
673: browser locale: 125 page(s), 0 problem(s), 134 script(s)
```

**node scripts/check-browser-manifest.mjs (frontend lane)** (line 675)

```
676: Browser manifest OK: 133 entries, gate=48 extended=50 extendedFixture=13 extendedHttpFixture=3 production=22 perf=2 manual=7 helper=11
```

### base revision, same core shard command

base `5e5c5d2c46a623a475487cd6d70d7dae5960a988` — core shard, same command, same host

```
72: shard files: 145
596: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[2]
597: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[15]
598: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[9]
599: FAILED tests/python/providers/test_vllm_omni_h3.py::test_h3_guide_upload_preserves_reversed_source_frame_order
600: FAILED tests/python/providers/test_vllm_omni_h3.py::test_fasth3_guided_job_uses_native_multipart_only_with_deployment_opt_in
601: 5 failed, 3560 passed, 100 skipped, 1 warning in 457.40s (0:07:37)
```

### static gate (pr1028)

```
# receipt: pre-commit static gate (pr1028)
worktree: /private/var/folders/vh/vy1h_x1105q5pl_wdj84g_140000gn/T/opencode/od-wt-pc1028
head: df19e3d7e136c35690ce08e4643ccf822bf1153a
from-ref: 5e5c5d2c46a623a475487cd6d70d7dae5960a988
date: 2026-12-18T10:35:27Z
pre-commit: pre-commit 4.7.0
changed files:
  apps/api/src/opendirector_api/motion.py
  packages/core/src/opendirector/application/motion/motion_web_render.py
  tests/python/motion/test_motion_render_job_state.py
== python -m pre_commit run --from-ref 5e5c5d2c46a623a475487cd6d70d7dae5960a988 --to-ref HEAD (attempt 1, GOPROXY=https://proxy.golang.org,direct) ==
check yaml...........................................(no files to check)Skipped
check json...........................................(no files to check)Skipped
check toml...........................................(no files to check)Skipped
check python ast.........................................................Passed
check for merge conflicts................................................Passed
debug statements (python)................................................Passed
fix end of files.........................................................Passed
mixed line ending........................................................Passed
trim trailing whitespace.................................................Passed
Lint GitHub Actions workflow files...................(no files to check)Skipped
exit: 0
== SKIP=actionlint python -m pre_commit run --from-ref 5e5c5d2c46a623a475487cd6d70d7dae5960a988 --to-ref HEAD --verbose ==
actionlint only matches ^\.github/workflows/.*\.ya?ml$; the changed files above contain none.
check yaml...........................................(no files to check)Skipped
check json...........................................(no files to check)Skipped
check toml...........................................(no files to check)Skipped
check python ast.........................................................Passed
check for merge conflicts................................................Passed
debug statements (python)................................................Passed
fix end of files.........................................................Passed
mixed line ending........................................................Passed
trim trailing whitespace.................................................Passed
Lint GitHub Actions workflow files......................................Skipped
exit: 0
== git status --short after the runs ==
(33 line(s) of tool output omitted; they are in the full artifact)
```

## pr1029

head `c2743c2789fb3da103b5502dec5ae346883e9687` · base `5e5c5d2c46a623a475487cd6d70d7dae5960a988` · captured 2026-12-18T13:17:19Z

**targeted: tests/python/assets/test_library_blob_integrity.py** (line 14)

```
34: ========================= 4 passed, 1 warning in 1.05s =========================
```

**real walkthrough on this head** (line 36)

```
39: upload #1: {"id": "96823416-11b6-4658-ba2e-0da6d17d4139", "kind": "asset", "state": "active", "name": "first.png", "revision": 1, "createdAt": "2026-12-18T13:17:23Z", "trashedAt": null, "blob": "c29607411741ccfc6005c79d191274fd5759a52b01bf3d49afd9ba8379144f6e", "subject": null, "mediaKind": "image",
40: blob on disk: c29607411741ccfc6005c79d191274fd5759a52b01bf3d49afd9ba8379144f6e 446 bytes sha256 c29607411741ccfc6005c79d191274fd5759a52b01bf3d49afd9ba8379144f6e
41: damaged blob: 223 bytes sha256 db7a3c895989e3dd599776b40f8658036a9f2a2cba6f54b138ef81253de5c67a
44: upload #2 (same bytes): {"id": "dfa217fa-dc8c-4c04-a9b6-905a6ab6b65c", "kind": "asset", "state": "active", "name": "second.png", "revision": 1, "createdAt": "2026-12-18T13:17:23Z", "trashedAt": null, "blob": "c29607411741ccfc6005c79d191274fd5759a52b01bf3d49afd9ba8379144f6e", "subject": null, "mediaK
45: blob files: ['c29607411741ccfc6005c79d191274fd5759a52b01bf3d49afd9ba8379144f6e']
46: blob sha256 after the re-upload: c29607411741ccfc6005c79d191274fd5759a52b01bf3d49afd9ba8379144f6e
```

**lint-imports (CI core shard)** (line 51)

```
75: Contracts: 4 kept, 0 broken.
```

**python scripts/generate_contracts.py --check (CI core shard)** (line 77)

```
78: Creation contracts verified
```

**layer audit: pytest tests --collect-only -q -m cpu + check_test_layers --check-shards** (line 80)

```
106: {"tests": 6161, "layers": {"ready": 6004, "merge": 135, "nightly": 22}, "unmarked": 5629, "capabilities": 19, "representative_cases": 158, "representative_outcomes": {"not_run": 158}, "browser_gate": 1, "shards": {"core": 146, "agent-cli": 38, "media": 38}}
```

**core shard: pytest -q -ra -m cpu --durations=50 (CI file list)** (line 108)

```
109: shard files: 146
653: FAILED tests/python/desktop/test_installation.py::test_packaged_web_and_motion_render_routes_serve_upstream_threejs_license
654: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[2]
655: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[15]
656: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[9]
657: FAILED tests/python/providers/test_vllm_omni_h3.py::test_h3_guide_upload_preserves_reversed_source_frame_order
658: FAILED tests/python/providers/test_vllm_omni_h3.py::test_fasth3_guided_job_uses_native_multipart_only_with_deployment_opt_in
659: 6 failed, 3563 passed, 100 skipped, 1 warning in 439.79s (0:07:19)
```

**check_test_layers --verify-shard core** (line 661)

```
662: Layer audit failed / 分层核对失败: A completed full CPU shard run is required
```

**node scripts/check-i18n.mjs (frontend lane)** (line 664)

```
665: i18n: 4908 keys, 0 problem(s), 169 Chinese source lines (baseline 170)
```

**node scripts/check-browser-locale.mjs (frontend lane)** (line 667)

```
668: browser locale: 125 page(s), 0 problem(s), 134 script(s)
```

**node scripts/check-browser-manifest.mjs (frontend lane)** (line 670)

```
671: Browser manifest OK: 133 entries, gate=48 extended=50 extendedFixture=13 extendedHttpFixture=3 production=22 perf=2 manual=7 helper=11
```

### base revision, same core shard command

base `5e5c5d2c46a623a475487cd6d70d7dae5960a988` — core shard, same command, same host

```
72: shard files: 145
596: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[2]
597: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[15]
598: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[9]
599: FAILED tests/python/providers/test_vllm_omni_h3.py::test_h3_guide_upload_preserves_reversed_source_frame_order
600: FAILED tests/python/providers/test_vllm_omni_h3.py::test_fasth3_guided_job_uses_native_multipart_only_with_deployment_opt_in
601: 5 failed, 3560 passed, 100 skipped, 1 warning in 457.40s (0:07:37)
```

### static gate (pr1029)

```
# receipt: pre-commit static gate (pr1029)
worktree: /private/var/folders/vh/vy1h_x1105q5pl_wdj84g_140000gn/T/opencode/od-wt-1029
head: c2743c2789fb3da103b5502dec5ae346883e9687
from-ref: 5e5c5d2c46a623a475487cd6d70d7dae5960a988
date: 2026-12-18T13:17:11Z
pre-commit: pre-commit 4.7.0
changed files:
  apps/api/src/opendirector_api/localization.py
  packages/core/src/opendirector/infrastructure/library_store.py
  tests/python/assets/test_library_blob_integrity.py
== python -m pre_commit run --from-ref 5e5c5d2c46a623a475487cd6d70d7dae5960a988 --to-ref HEAD (attempt 1, GOPROXY=https://proxy.golang.org,direct) ==
check yaml...........................................(no files to check)Skipped
check json...........................................(no files to check)Skipped
check toml...........................................(no files to check)Skipped
check python ast.........................................................Passed
check for merge conflicts................................................Passed
debug statements (python)................................................Passed
fix end of files.........................................................Passed
mixed line ending........................................................Passed
trim trailing whitespace.................................................Passed
Lint GitHub Actions workflow files...................(no files to check)Skipped
exit: 0
== SKIP=actionlint python -m pre_commit run --from-ref 5e5c5d2c46a623a475487cd6d70d7dae5960a988 --to-ref HEAD --verbose ==
actionlint only matches ^\.github/workflows/.*\.ya?ml$; the changed files above contain none.
check yaml...........................................(no files to check)Skipped
check json...........................................(no files to check)Skipped
check toml...........................................(no files to check)Skipped
check python ast.........................................................Passed
check for merge conflicts................................................Passed
debug statements (python)................................................Passed
fix end of files.........................................................Passed
mixed line ending........................................................Passed
trim trailing whitespace.................................................Passed
Lint GitHub Actions workflow files......................................Skipped
exit: 0
== git status --short after the runs ==
(33 line(s) of tool output omitted; they are in the full artifact)
```

## base-5e5c5d2c

head `5e5c5d2c46a623a475487cd6d70d7dae5960a988` · base `5e5c5d2c46a623a475487cd6d70d7dae5960a988` · captured 2026-12-18T10:46:01Z

**lint-imports (CI core shard)** (line 14)

```
38: Contracts: 4 kept, 0 broken.
```

**python scripts/generate_contracts.py --check (CI core shard)** (line 40)

```
41: Creation contracts verified
```

**layer audit: pytest tests --collect-only -q -m cpu + check_test_layers --check-shards** (line 43)

```
69: {"tests": 6157, "layers": {"ready": 6000, "merge": 135, "nightly": 22}, "unmarked": 5625, "capabilities": 19, "representative_cases": 158, "representative_outcomes": {"not_run": 158}, "browser_gate": 1, "shards": {"core": 145, "agent-cli": 38, "media": 38}}
```

**core shard: pytest -q -ra -m cpu --durations=50 (CI file list)** (line 71)

```
72: shard files: 145
596: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[2]
597: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[15]
598: FAILED tests/python/desktop/test_launcher.py::test_cli_exit_and_abrupt_parent_death_release_api_port_and_runtime_lock[9]
599: FAILED tests/python/providers/test_vllm_omni_h3.py::test_h3_guide_upload_preserves_reversed_source_frame_order
600: FAILED tests/python/providers/test_vllm_omni_h3.py::test_fasth3_guided_job_uses_native_multipart_only_with_deployment_opt_in
601: 5 failed, 3560 passed, 100 skipped, 1 warning in 457.40s (0:07:37)
```

**check_test_layers --verify-shard core** (line 603)

```
604: Layer audit failed / 分层核对失败: A completed full CPU shard run is required
```

**node scripts/check-i18n.mjs (frontend lane)** (line 606)

```
607: i18n: 4908 keys, 0 problem(s), 169 Chinese source lines (baseline 170)
```

**node scripts/check-browser-locale.mjs (frontend lane)** (line 609)

```
610: browser locale: 125 page(s), 0 problem(s), 134 script(s)
```

**node scripts/check-browser-manifest.mjs (frontend lane)** (line 612)

```
613: Browser manifest OK: 133 entries, gate=48 extended=50 extendedFixture=13 extendedHttpFixture=3 production=22 perf=2 manual=7 helper=11
```

