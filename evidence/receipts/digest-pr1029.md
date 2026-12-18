<details>
<summary>Receipt excerpt for this head (verbatim; <code>N:</code> is the line number in the full artifact)</summary>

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

</details>
