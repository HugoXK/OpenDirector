<details>
<summary>Receipt excerpt for this head (verbatim; <code>N:</code> is the line number in the full artifact)</summary>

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

**base revision, same core shard command**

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

**static gate** (`python -m pre_commit run --from-ref 5e5c5d2c --to-ref HEAD`)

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

</details>
