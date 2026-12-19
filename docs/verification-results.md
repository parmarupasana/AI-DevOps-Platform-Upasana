# Individual Verification Results — Upasana Parmar

**Baseline:** 12–19 December 2026. M3 and M4 repository integration completed; M5 practical implementation through M5.16 verified, with documentation and repository closure in progress. Sections 1–26 retain historical checkpoints; Sections 27–36 record M5. This record covers Upasana's repository only. See [environment profile](environment-profile.md) for configuration and [Jenkins guide](jenkins-cicd.md) for shared procedures. Observed results, historical reports, inferred classifications and pending checks are distinguished below.

## 1. Evidence scope and status

The available Upasana build consoles, earlier PowerShell outputs and individual M3 documentation establish the technical CI baseline. The M3.10.6 terminal output additionally establishes successful runtime endpoint checks, deliberate shutdown and a clean synchronized feature branch at `a54bc15`. Build #19 console, independent artifact traceability and current common-documentation fingerprints have now been verified. The fallback spelling was corrected in `71121ee`; Build #20 and its runtime/shutdown regression are verified (Section 15). The final CI-20 addendum and refreshed environment profile were published in commit `ed50e0e`. Pull Request #4 was created on 13 December 2026 and remains open without merging into main. Visual documentation review and final merge approval remain pending. A successful image build alone does not prove runtime endpoint behavior.

## 2. Historical M0–M2 baseline

M0 repository setup and M1 Flask, virtual environment, environment configuration and health testing were completed according to the earlier README and project documentation. M2 historically verified both endpoints, Docker health, runtime environment overrides and controlled container stop/restart. The original README records M2 PR #3; the individual PR number is not independently checked here.

| Historical artifact | Recorded reference |
|---|---|
| Pre-M3 main baseline | `a860fe8` (recorded earlier Git history) |
| M2 image | `ai-devops-platform:m2`, `148c73299fac` |
| M2.10 image | `ai-devops-platform:m2.10`, `ca5d7ba13ab9` |
| M2 runtime verification | Historical HTTP 200 on both endpoints and healthy container |

## 3. M3 source-control baseline

- Branch: `feature/m3-jenkins-cicd`.
- Technical revision: `586d455f0f6fb4764d8fc0c23938edc50c9ec174`.
- The earlier technical verification reported a clean working tree synchronized with origin. The M3.10.6 terminal output separately confirms a clean synchronized working tree at `a54bc15ca24de4700deef9087db5793e028b186a`. The commit message and changed paths were subsequently supplied. The commit a54bc15 itself changes six documentation files; the cumulative comparison with 586d455 also includes filename standardization and the Jenkinsfile default change (Section 11).

| Commit (short) | Recorded purpose |
|---|---|
| `a8b321b` | Add Jenkins Docker setup and deployment strategy |
| `9ea4a87` | Automated test stage |
| `88204a0` | Buildx upgrade and application image build baseline |
| `5f55e15` | Introduce intentional health test failure |
| `00b6c8a` | Restore passing health test |
| `44348a8` | Parameterize CI pipeline |
| `586d455` | Correct parameter environment initialization with defaults |

The table is a selected technical history, not a complete Git log. Source revisions remain historical after documentation commits.

## 4. M3 CI experiments and build history

| Build | Revision | Recorded outcome and evidence qualification |
|---|---|---|
| #7 | `88204a0` | SUCCESS; baseline image and earlier runtime checks |
| #8 (inferred number) | `5f55e15` | Intentional FAILURE; health assertion expected 500 instead of 200, packaging skipped (earlier experiment record) |
| #9 | `00b6c8a` | SUCCESS; restored test; console confirms image build |
| #10 (inferred number) | `44348a8` | FAILURE; initial parameter environment missing (earlier record) |
| #11 | `586d455` | SUCCESS; default parameters; pytest 0.29s |
| #12 | `586d455` | SUCCESS; alternative name `ai-devops-platform-demo`, APP_ENV `testing`, Python 3.13; pytest 0.23s |
| #13 (inferred number) | `586d455` | Intentional FAILURE; invalid image name rejected, later stages skipped (earlier record) |
| #14 | `586d455` | SUCCESS; restored defaults, technical baseline console inspected |
| #19 | `a54bc15` | SUCCESS; all five stages passed, pytest 0.25s; uppercase Dockerfile; image and runtime verified |
| #20 | `71121ee` | SUCCESS; all five stages passed, pytest 0.21s; corrected fallback; image and runtime verified |

Build numbers are local to the job. The inferred numbers require corresponding build history or console confirmation. Earlier failed-run outcomes are retained from Upasana's prior implementation record; the corresponding raw failure consoles were not available for fresh inspection. Recovery was manual, not AI-driven or automated remediation.

## 5. Successful technical baseline build #14 — verified

| Item | Observed value |
|---|---|
| Job | `ai-devops-platform-ci` |
| Trigger | Console: Started by user unknown or anonymous |
| Checked-out revision | `586d455f0f6fb4764d8fc0c23938edc50c9ec174` |
| TEST_IMAGE | `python:3.13-slim` |
| IMAGE_NAME | `ai-devops-platform` |
| DOCKERFILE_PATH | `dockerfile` |
| APP_ENV (test) | `development` |
| Checkout | Passed |
| Validate Configuration | Passed |
| Verify Environment | Passed |
| Automated Tests | 1 passed in 0.18s |
| Test exit code | 0 |
| Build Docker Image | Passed (`docker buildx build --load`) |
| Overall result | `Finished: SUCCESS` |
| Artifact | `ai-devops-platform:ci-14` |
| Full image ID | `sha256:f78ddc3caecfafcbbfaea5d7dba2f59aee7fe9a6a63ba0b7f6bff3561aef5a1f` |

The console shows the temporary test container, four copied inputs, dependency installation, pytest and cleanup via the EXIT trap. Earlier inventory reported no temporary Python 3.13 slim containers. Cleanup is best effort. Review job authentication because the initiator is not identified by the console.

## 6. Local regression and image metadata

| Check | Recorded result |
|---|---|
| Local Python | 3.13.1 |
| Local pytest | 9.1.1 |
| Local result at M3.8 closure | 1 passed in 1.06s; exit 0 (earlier verification record) |
| Later prior documentation regression | 1 passed in 0.65s; exit 0 (earlier verification record) |
| OCI revision label | `586d455f0f6fb4764d8fc0c23938edc50c9ec174` |
| Image runtime APP_ENV | `development` |
| Image runtime APP_PORT | `5000` |

The earlier image inspection reports the matching source revision and runtime defaults. The final health test checks HTTP 200 and JSON status `healthy`, not the environment field. Source traceability does not prove bit-for-bit reproducibility. Compare historical images with their original checkout revisions, not later documentation-only HEAD.

## 7. Preserved images and runtime state

| Image tag | Short image ID | Reported size |
|---|---|---|
| `ai-devops-platform:ci-7` | `676fd29c36c2` | 217 MB |
| `ai-devops-platform:ci-9` | `598d5bd982d3` | 217 MB |
| `ai-devops-platform:ci-11` | `bb21be1ba2d2` | 217 MB |
| `ai-devops-platform-demo:ci-12` | `25691782d7af` | 217 MB |
| `ai-devops-platform:ci-14` | `f78ddc3caecf` | 217 MB |
| `ai-devops-platform:m2.10` | `ca5d7ba13ab9` | 216 MB |
| `ai-devops-platform:m2` | `148c73299fac` | 216 MB |

All seven tags were recorded in earlier verification. Sizes may include shared layers. CI-7 previously returned HTTP 200 on both endpoints, with Docker health checks successful; its container `198e01f9f6ec` was subsequently stopped (exit 137, OOMKilled=false in earlier record). This does not establish graceful shutdown. CI-14 was not independently runtime-tested in the supplied evidence; the later CI-19 runtime test is recorded in Section 13. Jenkins replacement preserved the stopped `jenkins-pre-buildx` container and the named volume. The earlier backup record reports archive readability, not a demonstrated restore.

## 8. Common documentation integrity (M3.9.2–M3.9.5)

The following shared download fingerprints all matched Upasana’s local files in the M3.10 verification output. Her two original individual files also matched their reference fingerprints before subsequent edits.

| Repository path | Bytes | Lines | SHA256 (download bytes) |
|---|---:|---:|---|
| `README.md` | 49975 | 1847 | `9F03938CD93ADA641BFD62CAEB3EBA18E4B72329D0CFB87ED183BBA0803577D0` |
| `docs/jenkins-cicd.md` | 23659 | 452 | `6ED5C451F0B1AB4CC76070081C1EC21834FB28B70F3CB6CDE66344CB7BB5C275` |
| `docs/architecture.md` | 14212 | 194 | `2AF0C2B6B20D74D31AE8B9E5054AE783673F416A317F403EFAF2AA1C9B6B3526` |
| `docs/project-overview.md` | 15433 | 198 | `B2214A0129B8CAA21DC6203857256F5B4998963746C7B4F4F28D1ED3B346DE26` |

The common files total 103,279 bytes and 2,691 lines. Compare local copies with these fingerprints before staging. Git LF/CRLF normalization may change raw hashes after checkout without changing logical Markdown content. Preserve existing documentation history; check current status before replacement.

## 9. Remaining verification checklist

- [x] Earlier technical baseline and final Build #19 default CI passed.
- [x] Final image ID, revision label, container identity and runtime defaults verified.
- [x] Four common-documentation fingerprints and two original individual fingerprints matched.
- [x] CI-19 runtime smoke testing, deliberate stop and port release verified.
- [x] Eight known image identities matched; ten application tags observed.
- [x] Traceability recheck and shutdown JSON reports supplied and checked against console.
- [x] Reviewed cumulative implementation diff: Dockerfile name and Jenkins parameter default changed; other listed technical paths unchanged.
- [x] Committed whitespace check returned 0.
- [x] Correct Jenkinsfile DOCKERFILE_PATH fallback, commit and push; Build #20 normal-parameter regression passed.
- [x] CI-20 runtime, traceability, shutdown and eleven image identity checks passed.
- [ ] Directly exercise null-parameter fallback/fresh-job initialization (not demonstrated by Build #20).
- [ ] Review Markdown previews, Mermaid rendering, headings and local links.
- [x] Publish initial individual evidence and environment profile (`f113cc4`).
- [x] Commit and push final CI-20 addendum and refreshed environment profile (`ed50e0e`).
- [x] Create Pull Request #4 from `feature/m3-jenkins-cicd` to `main`.
- [x] Verify PR compatibility and post-PR feature branch synchronization.
- [ ] Obtain final approval and merge Pull Request #4 into `main`.
- [ ] Synchronize local `main` after the approved merge.
- [ ] Confirm inferred historical failed-build numbers if consoles are available.

Additional limitations: fresh-job initialization, Python 3.12, alternative Dockerfile selection, another application, automatic webhook triggering, registry publishing and automated deployment have not been independently demonstrated. Integrated monitoring and AI analysis remain future work. Full backup restore is not established.

## 10. Evidence references and update policy

Evidence used: Upasana's available 12 December 2026 controller startup and build consoles (#7, #9, #11, #12, #14, #19), earlier individual Jenkins guide, architecture and project overview, prior implementation and documentation verification records. Historical details not freshly checked against raw output are qualified above. No screenshot or backup archive link is asserted. Preserve private evidence securely and never publish credentials or private logs.

Append milestone-specific results, dates, commands and artifact revisions as work progresses. Preserve historical states and use the same structure in both repositories without mixing individual evidence.

- [Common README](../README.md)
- [Architecture](architecture.md)
- [Project overview](project-overview.md)
- [Jenkins guide](jenkins-cicd.md)
- [Environment profile](environment-profile.md)

## 11. Documentation publication and final source baseline (M3.10)

| Check | Observed result |
|---|---|
| Feature branch | `feature/m3-jenkins-cicd` |
| HEAD during runtime/shutdown verification | `a54bc15ca24de4700deef9087db5793e028b186a` |
| Commit message | `docs(m3): document Jenkins CI/CD setup, architecture and verification` |
| Working tree before final individual edits | Clean |
| Local/remote-tracking branch divergence | 0 ahead / 0 behind |
| Common documentation hashes | 4/4 matched; original individual hashes 2/2 matched |
| Committed whitespace check | Exit code 0 |
| Visual review and Mermaid rendering | Pending |
| Initial individual publication | `f113cc4`, pushed and synchronized |

The Git history after `586d455` contains `c31433d` (Jenkinsfile default update), `5c8609c` (intermediate Dockerfile edit), `c92062c` (rename) and `a54bc15` (six documentation files). The net comparison reports `R100 dockerfile Dockerfile` and a modified Jenkinsfile. The only net Jenkinsfile difference shown is `DOCKERFILE_PATH` defaultValue changing from lowercase `dockerfile` to uppercase `Dockerfile`. Both historical and current application Dockerfile blobs are `f76e984fe147b74ad941b3397e9ff2903ba2ca6c`. The remaining listed technical paths comparison returned 0. Therefore the cumulative diff is not documentation-only, although the final documentation commit itself is. Build #19 successfully used uppercase `Dockerfile`. The subsequent fallback inspection found lowercase `dockerfile`; commit `71121ee` corrected it (Section 15). A successful default-parameter build does not prove fresh-job initialization. The corrected environment profile and CI-19 evidence were published in `f113cc4`.

## 12. Final CI — Build #19 and artifact traceability

| Property | Observed value |
|---|---|
| Job | `ai-devops-platform-ci` |
| Trigger console | Started by user unknown or anonymous |
| Checkout revision | `a54bc15ca24de4700deef9087db5793e028b186a` |
| TEST_IMAGE | `python:3.13-slim` |
| IMAGE_NAME | `ai-devops-platform` |
| DOCKERFILE_PATH | `Dockerfile` |
| APP_ENV (test) | `development` |
| Checkout | Passed |
| Validate Configuration | Passed |
| Verify Environment | Passed; Git 2.47.3, Docker CLI 26.1.5+dfsg1, Engine 28.3.3, Buildx 0.13.1+ds1 |
| Automated Tests | 1 passed in 0.25s; exit code 0 |
| Test container | `66aa31b06be27d9f42fa1f60c88eefa29b7e12d8d0013a9e26a440dc01f065ca` |
| Test cleanup | Removal command executed; later ancestor-filter counts 0/0 |
| Build Docker Image | Passed; Buildx --load, OCI revision label, cached application layers |
| Final result | `Finished: SUCCESS` |
| Application image tag | `ai-devops-platform:ci-19` |
| Full image ID | `sha256:4592930c950c0170ed2d1e63cff9b00ccdb98840ceeac6bc6d990cb52589da7c` |
| Original runtime ImageIDMatch / RevisionMatch | False / False |
| Subsequent traceability comparisons | All six True |

The original comparison failures were retained; the original expected assignments are not available. On 13 December 2026 at 01:02:17 IST, the separate traceability recheck recorded matching local image ID, container image ID, image revision, container revision, local HEAD and remote-tracking revision. The uploaded recheck JSON and shutdown JSON match the independently supplied Build #19 console identifiers. This resolves artifact traceability without rewriting historical evidence. The later evidence-only commit will not change the revision actually tested by Jenkins. Review job authentication; the console does not identify the initiator. The test ran afresh even though the application image layers were cached.

## 13. Final application runtime verification (M3.10.5)

Source: Upasana's terminal output displaying the saved `M3.10.5_Runtime_Verification_Upasana.json`, runtime package inspection and container inspection. The standalone JSON and browser screenshots were not independently supplied in this update.

| Check | Observed result |
|---|---|
| Container | `ai-devops-platform-ci-19` |
| Full container ID | `22ce663fad3fcac90e26ad21fad932c80c5f6b6106d96f4e9febe8fc237d6861` |
| Host binding | `127.0.0.1:5000` to `5000/tcp` |
| Root HTTP response | 200; `AI DevOps Platform is running` |
| Health HTTP response | 200; status `healthy`, environment `development` |
| Docker health | healthy |
| Failing streak / latest check exit code | 0 / 0 |
| Repeated checks | 5/5 |
| Python runtime and image metadata | 3.13.18 |
| Flask / pytest / python-dotenv | 3.1.3 / 9.2.0 / 1.2.4 |
| APP_ENV / APP_PORT | development / 5000 |
| Health-check endpoint / request timeout | `http://localhost:5000/health` / 3 seconds |
| Health-check startup grace period | 5 seconds |

The application was healthy immediately before shutdown, with restart count 0. This is a functional smoke test, not a load test or proof of long-term reliability. The original saved report retains two false traceability flags; the separate recheck and independent console comparison in Section 12 resolve them. Successful HTTP tests alone would not establish traceability.

## 14. Controlled shutdown, resource preservation and closure status (M3.10.6–M3.10.7)

| Check | Observed result |
|---|---|
| Docker stop command exit code | 0 |
| Container running / status after stop | False / exited |
| Container process exit code | 137 |
| OOMKilled / error | False / empty |
| Container and image identities preserved | True / True |
| Started at (UTC) | 2026-12-12T19:07:45.026408175Z |
| Finished at (UTC) | 2026-12-12T19:17:15.509632449Z |
| Observed runtime | Approximately 9 minutes 30.48 seconds |
| Historical HTTP logs | Accessible; HTTP 200 entries |
| Jenkins controller | `98d94d9ec4bb`, running, host port 8081 |
| Previous controller | `7f1dfa51e9c0`, stopped |
| Jenkins storage and socket | `jenkins_home` and `/var/run/docker.sock` mounted read/write |
| Python 3.13 / 3.12 ancestor-filter counts | 0 / 0 |
| Port 5000 listeners after stop | 0 |
| Current complete application image inventory | 10 observed; 8/8 known identities checked |
| Shutdown JSON report | Saved, uploaded, parsed and cross-checked |

Exit 137 indicates SIGKILL termination, possibly after Docker's stop timeout; exact cause is not established. The stop command succeeded and no OOM kill was reported. This is not a graceful process exit. Keep the stopped container and all historical artifacts; do not start both Jenkins controllers simultaneously.

Historical application containers `198e01f9f6ec` (CI-7), `3d15b2f18299` (M2.10) and `d6fe2876f1d3` (M2) remain listed as stopped. The current inventory contains the seven historical tags in Section 7 plus three additional tags:

| Additional image tag | Short image ID | Reported size |
|---|---|---|
| `ai-devops-platform:ci-16` | `69693346cdd1` | 217 MB |
| `ai-devops-platform:ci-18` | `62aeacf2a28c` | 217 MB |
| `ai-devops-platform:ci-19` | `4592930c950c` | 217 MB |

The eight-image automated identity check covered the seven historical tags and CI-19; CI-16 and CI-18 were separately observed in the inventory. Do not describe this as ten automated identity comparisons. Preserve all ten tags. The uploaded shutdown report confirms the same container and revision as the traceability report and console, port release, Jenkins running, clean Git state and zero containers matching both Python ancestor filters.

Subsequent correction and regression evidence are recorded in Section 15. Before final publication, review Markdown and Mermaid rendering and verify the final individual document diff. Preserve the original runtime report and the uploaded traceability and shutdown reports outside Git. Record the actual final evidence commit and Pull Request/merge results only after they occur. M4–M9 remain planned. No automated CD or AI recovery is claimed.

## 15. Final fallback correction and CI-20 regression (M3.10.7 addendum)

On 13 December 2026 (IST), the previously published individual documentation commit `f113cc4` was followed by `71121eeaba39c81f4c0a1454d168fdd18c33a05e` (`fix(m3): align Dockerfile fallback with case-sensitive filename`). The supplied Git diff confirms one insertion and one deletion in `Jenkinsfile` only: the null-parameter fallback changed from `dockerfile` to `Dockerfile`. The parameter default was already uppercase. Both revisions were pushed; local and fetched remote-tracking revisions matched at the technical fix, with zero divergence and a clean working tree. The cumulative diff from CI-19 revision `a54bc15` contains only the Jenkinsfile correction and the two individual documentation files. Committed whitespace check returned 0. The four common documents were unchanged.

### 15.1. Final Jenkins regression

| Check | Observed result |
|---|---|
| Job and build | `ai-devops-platform-ci`, #20 |
| Checkout | `71121eeaba39c81f4c0a1454d168fdd18c33a05e` |
| Parameters | TEST_IMAGE `python:3.13-slim`; IMAGE_NAME `ai-devops-platform`; DOCKERFILE_PATH `Dockerfile`; APP_ENV `development` |
| Five stages | Checkout, Validate Configuration, Verify Environment, Automated Tests, Build Docker Image — passed |
| CI environment | Git 2.47.3; Docker CLI 26.1.5+dfsg1; Docker Desktop 4.45.0; Engine 28.3.3; Buildx 0.13.1+ds1 |
| Installed test dependencies | Python 3.13.18; Flask 3.1.3; pytest 9.2.0; python-dotenv 1.2.4 |
| Automated test | `tests/test_health.py::test_health` passed; 1 passed in 0.21s; exit 0 |
| Temporary test container | `152be73a844713b9bf5c5bb36375ca026d0b39108589cb6b53973f2269efcebe`; cleanup command logged |
| Image build | `docker buildx build --load`, cached application layers, revision label supplied |
| Artifact | `ai-devops-platform:ci-20`, 217 MB reported |
| Full image ID | `sha256:03fd667dd835ceed3cab286b7320ad2d51384372df1a38d66c90d14526b1015b` |
| Result | `Finished: SUCCESS` |

The console reports an unknown or anonymous initiator; review authentication and build authorization. Git default-tool and pip root warnings did not prevent success. This verifies the ordinary parameterized path, not direct null-parameter execution. Dependencies were freshly installed in the test container; application image layers were cached. CI-20 package versions were not independently re-inspected at runtime.

### 15.2. Final runtime and shutdown

| Check | Observed result |
|---|---|
| Container | `ai-devops-platform-ci-20` |
| Full container ID | `cda7b79e805180b212d66c38a2794b72496bd482cb4fc7d82fffa71a70f5a977` |
| Image and revision match | Both true; independently cross-checked with console and both JSON reports |
| Host binding | `127.0.0.1:5000` to `5000/tcp` |
| Root endpoint | HTTP 200; AI DevOps Platform is running |
| Health endpoint | HTTP 200; status healthy; environment development |
| Docker health | healthy; failing streak 0; latest exit 0 |
| Repeated checks | 5/5 |
| Docker stop command | Exit 0 |
| Container and image preserved | True; running false; status exited |
| Process exit / OOMKilled / error | 137 / false / empty |
| Started (UTC) | 2026-12-12T19:54:57.227678102Z |
| Finished (UTC) | 2026-12-12T19:55:58.615962203Z |
| Observed duration | Approximately 61.39 seconds |
| Port 5000 listeners | 0 |
| Jenkins running | True |
| Python 3.13 / 3.12 ancestor-filter counts | 0 / 0 |
| Git working tree | Clean at tested revision |

The runtime and shutdown JSON files were directly parsed and their full container ID, image ID, revision and build number match. The image ID and checkout revision also match the console. Exit 137 is consistent with SIGKILL during deliberate shutdown, possibly after the stop timeout; no OOM kill was reported, and the exact cause is not established. This is not a graceful process exit or a long-duration reliability test.

### 15.3. Final image preservation

All eleven expected tags passed explicit short image ID comparisons after shutdown (not just inventory observation):

| Image tag | Short image ID |
|---|---|
| `ai-devops-platform:ci-20` | `03fd667dd835` |
| `ai-devops-platform:ci-19` | `4592930c950c` |
| `ai-devops-platform:ci-18` | `62aeacf2a28c` |
| `ai-devops-platform:ci-16` | `69693346cdd1` |
| `ai-devops-platform:ci-14` | `f78ddc3caecf` |
| `ai-devops-platform-demo:ci-12` | `25691782d7af` |
| `ai-devops-platform:ci-11` | `bb21be1ba2d2` |
| `ai-devops-platform:ci-9` | `598d5bd982d3` |
| `ai-devops-platform:ci-7` | `676fd29c36c2` |
| `ai-devops-platform:m2.10` | `ca5d7ba13ab9` |
| `ai-devops-platform:m2` | `148c73299fac` |

### 15.4. Evidence and remaining closure

Sources: Build #20 console, CI-20 PowerShell regression output, `M3.10_Final_CI20_Runtime_Upasana.json` and `M3.10_Final_CI20_Shutdown_Upasana.json`. Preserve these outside Git along with the historical CI-19 evidence. The exact temporary test-container ID can be checked separately if desired; the console cleanup command and zero ancestor-filter counts support cleanup. The final CI-20 evidence was committed and pushed in ed50e0e. This documentation-only revision differs from the historical tested technical revision 71121ee. No new build is needed solely for an evidence-only commit. Pull Request #4 has been created and verified as open and unmerged. Markdown/Mermaid rendering, local-link review, final merge approval and main synchronization remain pending. Fresh-job initialization and direct null-parameter execution remain untested. No automated deployment or AI remediation is claimed.

## 16. Pull Request creation and post-PR verification

On 13 December 2026 (IST), Pull Request #4 was successfully created for Upasana's M3 implementation. The pull request remains open for review, and integration into `main` is intentionally deferred.

| Verification item | Observed result |
|---|---|
| Repository | `parmarupasana/AI-DevOps-Platform-Upasana` |
| Pull Request | [#4](https://github.com/parmarupasana/AI-DevOps-Platform-Upasana/pull/4) |
| Base branch | `main` |
| Source branch | `feature/m3-jenkins-cicd` |
| PR status | Open, unmerged |
| Commits at PR creation | 16 |
| Changed files at PR creation | 10 |
| Insertions | 2743 |
| Deletions | 383 |
| GitHub merge compatibility | Able to merge; no conflicts reported |
| Tested technical revision | `71121ee` |
| Evidence revision at PR creation | `ed50e0e` |
| Final recorded Jenkins build | #20 — SUCCESS |
| Local regression test | 1 passed in 0.80s |
| GitHub integrated checks | 0 reported |
| Feature branch ahead of main | 16 commits |
| Feature branch behind main | 0 commits |
| Local/remote feature branch divergence | 0 ahead / 0 behind |
| Git working tree after PR creation | Clean |

### 16.1. Post-PR verification command

```powershell
git fetch origin; git status; git rev-list --left-right --count origin/main...origin/feature/m3-jenkins-cicd; git rev-list --left-right --count origin/feature/m3-jenkins-cicd...HEAD; git log -1 --oneline
```

The post-PR terminal output confirmed a clean working tree, synchronized feature branch and 16 additional commits relative to `origin/main`.

The absence of integrated GitHub checks does not invalidate the independently recorded Jenkins CI-20 result. It does not establish automatic Jenkins-to-GitHub status reporting.

### 16.2. Remaining closure tasks

- [x] Complete technical CI implementation.
- [x] Complete CI-20 regression and runtime verification.
- [x] Publish individual verification evidence.
- [x] Create and verify Pull Request #4.
- [x] Verify post-PR Git synchronization.
- [ ] Complete documentation consistency review.
- [ ] Verify Markdown rendering, Mermaid diagrams and local links.
- [ ] Verify fresh-job initialization and direct null-parameter fallback execution.
- [x] Review and correct Jenkins authentication and authorization; verify authenticated login and anonymous HTTP access restrictions (Section 18).
- [ ] Obtain final merge approval.
- [ ] Merge Pull Request #4 into `main`.
- [ ] Synchronize local `main` after merging.

The commit counts and file statistics above represent the historical state at PR creation. Subsequent documentation corrections may change these values. M3 integration into `main` must not be reported as completed until the merge is actually performed and verified.

## 17. Post-PR documentation consistency and regression verification

On 13 December 2026 (IST), documentation consistency corrections were prepared on the `feature/m3-jenkins-cicd` branch while Pull Request #4 remained open and unmerged.

### 17.1. Documentation corrections

- Updated the individual verification record to reflect the publication of CI-20 evidence and creation of Pull Request #4.
- Updated the Jenkins guide to reflect uppercase Dockerfile naming, CI-19 and CI-20 runtime verification, and current milestone status.
- Preserved the original Jenkins security and reliability guidance.
- Preserved historical verification results and previously recorded documentation fingerprints.
- No technical implementation files were modified.

### 17.2. Documentation verification results

| Verification item | Observed result |
|---|---|
| Markdown files inspected | 6 |
| Code fence markers | 228 before this evidence section |
| Code fence count checks | All six files returned even counts |
| Mermaid diagrams identified | 3 |
| GitHub Mermaid rendering | 3/3 successfully rendered |
| Detected relative file destinations | 53 |
| Missing relative file destinations | 0 |
| Detected heading anchors | 1 |
| Heading anchor static inspection | Passed |
| Git whitespace validation | Passed |
| Modified files | `docs/jenkins-cicd.md`, `docs/verification-results.md` |
| Technical implementation changes | None |
| Local Python | 3.13.1 |
| Local pytest | 9.1.1 |
| Local regression result | 1 passed in 0.66s |
| Pull Request status | Open, unmerged |

The initial code fence counting command produced incorrect results because of PowerShell backtick interpretation. The corrected PowerShell-safe command returned even fence counts for all six Markdown files.

All three architecture diagrams were visually verified using GitHub's Markdown preview. Relative file destinations and the detected heading anchor were checked, but exhaustive visual inspection of every Markdown section and interactive link navigation have not been independently established.

### 17.3. Scope and historical integrity

The historical SHA256 fingerprints recorded during M3.9 remain valid for their original document versions. Subsequent documentation corrections intentionally change the Jenkins guide and individual verification record.

README.md, architecture.md and project-overview.md retained their original common-documentation fingerprints during this verification.

The documentation-only corrections do not change the technical revision tested by Jenkins Build #20 (`71121ee`).

Jenkins authentication and authorization review was subsequently completed, as recorded in Section 18. Fresh-job initialization, direct null-parameter execution and final merge approval remain outstanding.

## 18. Jenkins authentication and authorization verification

On 13 December 2026 (IST), the Jenkins controller security configuration was reviewed and corrected while Pull Request #4 remained open and unmerged.

### 18.1. Initial security observations

| Verification item | Initial observed result |
|---|---|
| Security enabled | `true` |
| Authentication realm | `SecurityRealm$None` |
| Authorization strategy | `AuthorizationStrategy$Unsecured` |
| Anonymous access | Unrestricted |
| CSRF protection | DefaultCrumbIssuer |
| Container execution user | root |
| Privileged container | false |
| Jenkins web port | 8081, all interfaces |
| Jenkins agent port | 50000, all interfaces |
| Docker socket access | Read/write |

The initial authentication and authorization configuration allowed unrestricted access despite the enabled security flag. This configuration provides a likely explanation for the unknown or anonymous initiator messages recorded in earlier Jenkins build consoles.

### 18.2. Security improvements

The existing Jenkins user account was identified and its password configuration was checked without exposing password hashes. The existing account password was reset and authenticated login was successfully verified.

Jenkins' own user database was enabled, authorization was restricted to logged-in users, and anonymous read access and public user registration were disabled. The remember-me feature was also disabled.

### 18.3. Saved configuration verification

| Verification item | Observed result |
|---|---|
| Security enabled | true |
| Authentication realm | `HudsonPrivateSecurityRealm` |
| Authorization strategy | `FullControlOnceLoggedInAuthorizationStrategy` |
| Deny anonymous read access | true |
| Disable public signup | true |
| Disable remember me | true |
| CSRF protection | DefaultCrumbIssuer |
| Authenticated login | Successful |
| Existing Jenkins job | Preserved |
| Last successful build | #20 |
| Last failed build | #17 |
| Last recorded build duration | 41 seconds |
| Build queue | Empty |
| Active executors | 0/2 |

The saved configuration was verified using read-only inspection of the Jenkins configuration file. The existing job and successful build record were also verified through the Jenkins dashboard.

### 18.4. Anonymous HTTP access verification

The following command was executed without supplying authentication credentials or browser session cookies:

```powershell
curl.exe -s -o NUL -w "Anonymous dashboard HTTP status: %{http_code}\n" http://localhost:8081/; curl.exe -s -o NUL -w "Anonymous job API HTTP status: %{http_code}\n" http://localhost:8081/job/ai-devops-platform-ci/api/json
```

Observed output:

```text
Anonymous dashboard HTTP status: 403
Anonymous job API HTTP status: 403
```

Both protected resources rejected unauthenticated requests. This establishes anonymous access restriction for the tested dashboard and job API endpoints.

### 18.5. Preservation and scope

- [x] Existing Jenkins account retained.
- [x] Password recovery completed.
- [x] Authenticated login verified.
- [x] Jenkins internal authentication enabled.
- [x] Anonymous access restrictions configured.
- [x] Public account registration disabled.
- [x] Anonymous dashboard request rejected.
- [x] Anonymous job API request rejected.
- [x] Existing Jenkins job preserved.
- [x] Successful Build #20 record preserved.
- [x] Technical implementation files unchanged.

No new Jenkins build was executed during this security review. The existing CI-20 technical verification remains valid for its historical tested revision (`71121ee`). A new authenticated build has not been independently demonstrated.

### 18.6. Remaining security limitations

The current configuration provides basic access control for a trusted academic development environment, not complete production hardening.

Remaining considerations include root container execution, writable Docker socket access, all-interface port bindings and unrestricted administrator-level permissions for authenticated users.

Fresh-job initialization and direct null-parameter fallback testing remain deferred. Exhaustive Markdown visual inspection remains outside the completed verification scope.

Pull Request #4 remains open and unmerged. No integration into `main` was performed during the Jenkins security review.

---

## 19. M3 merge and M4 baseline (13 December 2026)

The preceding sections retain historical observations, including the then-open PR #4. The subsequent M4 branch baseline is `cf9877f`, the merged M3 commit, observed on `main`, `origin/main` and `feature/m4-infrastructure-automation`. This supersedes the historical pending-merge status. M4 repository closure is not yet complete.

### 19.1. Individual environment and artifact

| Item | Verified value |
|---|---|
| Terraform CLI | 1.14.3, windows_amd64 |
| Docker provider | kreuzwerker/docker 3.6.2 |
| WSL distribution | Ubuntu 24.04.1 LTS, WSL2, non-root user upasana |
| Ansible Core | 2.20.12 |
| WSL Python | 3.12.3 |
| Windows Python | 3.13.1 |
| Application image | `ai-devops-platform:ci-20` |
| Image ID | `sha256:03fd667dd835ceed3cab286b7320ad2d51384372df1a38d66c90d14526b1015b` |
| Git revision | `71121eeaba39c81f4c0a1454d168fdd18c33a05e` |

## 20. M4 infrastructure provisioning and parameterization

Terraform initialized the pinned provider, validated the configuration and provisioned a dedicated bridge network and application container. The image is read through a data source; Terraform does not build or own the image. The endpoint is bound to loopback at port 5001, forwarding to container port 5000.

| Test | Observed result |
|---|---|
| Initial network | `90e674c730375274b8bb96b74b13df026d2475c19001a9dc4240c839fc3fda34` |
| Initial application container | `265e94b459a0eb2dd44bf1e9c0c9867290633b6bc00832e5d22745f6f55d4c04` |
| Invalid port 70000, environment production, invalid container name | Rejected, plan exit 1 |
| Testing environment | Container replaced; HTTP health reported testing |
| Development restoration | Container replaced; HTTP health reported development |
| Restored container | `2b243e531a81acaa0e4d92ebc4e2ce128bb19073b5f778fa503905ad4b79604d` |
| Final parameterization plan | Exit 0, no changes |

The image and network were preserved through environment transitions. The application regression test passed. Local evidence includes `m4-runtime-baseline.json`, `m4-runtime-testing.json`, `m4-runtime-testing-comparison.json`, `m4-runtime-restored.json`, `m4-runtime-final-comparison.json` and `m4-runtime-lifecycle.json`.

## 21. M4 Ansible and integrated deployment

Ansible was installed in an isolated pipx environment under the normal Ubuntu user. Docker connectivity and localhost HTTP access were verified from WSL. The operational manifest is `~/.ai-devops-platform/m4/platform.json`, owned by upasana, with file mode 0600 and directory mode 0700. It is not Flask runtime configuration.

| Verification | Observed result |
|---|---|
| First environment setup | ok=11, changed=2, failed=0 |
| Repeated environment setup | ok=11, changed=0, failed=0 |
| Integrated roles before identity extension | ok=34, changed=0 |
| Terraform output extension | Output-only apply, no resource changes |
| Dynamic export | 14 variables from 13 Terraform outputs and identity flag |
| Integrated identity checks | ok=38, changed=0, failed=0 |
| Incorrect expected container ID | Exit 2, ok=26, failed=1; no premature success summary |
| Correct identity restored | Exit 0, ok=38, changed=0 |
| Bash automation | Syntax and invocation from different working directories verified |
| PowerShell plan-only | Exit 0, no apply |
| Full unified no-change deployment | Exit 0, 38 successful tasks |
| Repeated unified deployment | Container, network, image, manifest checksum and mtime preserved |

Scripts: `export-ansible-vars.ps1`, `run-ansible.sh`, `deploy-platform.ps1`. The last script reviews a saved plan and requires `APPLY` for changes. The no-change path skips apply. Evidence: `m4-integrated-idempotency.json` and `m4-integrated-idempotency.log`.

## 22. M4 controlled failure, drift and reproducibility experiments

### 22.1. Application outage and recovery (M4.9.1–M4.9.3)

The healthy baseline was recorded. `docker stop` returned 0; Docker reported exited (137), HTTP connection failed, and Ansible failed the running-state assertion (ok=6, failed=1, exit 2). Terraform plan returned 2 and proposed one creation. The stopped container disappeared during the planning interval; the precise internal provider removal mechanism was not independently verified. Exit 137 alone does not establish an out-of-memory event.

The operator approved the fresh unified plan. Terraform created one container in 10 seconds (creation time, not total outage duration), with no network or image changes. New container ID: `81039f20f8c75397fa24b065237a6f0593837eb6ec4ed185fca3c2fe4ae5da62`. All 12 recovery comparisons passed; exported identity was updated, manifest checksum and mtime preserved, and Ansible reported 38 successful tasks. Final plan and deployment exit codes were 0. Regression: 1 passed in 0.68s.

### 22.2. Ansible configuration drift (M4.9.4)

The manifest expected environment was intentionally changed from development to testing without changing Flask. Check mode with diff predicted one change, then failed the actual-file content assertion (ok=9, changed=1, failed=1, exit 2). The drifted file remained unchanged by check mode. Normal setup restored the file (ok=11, changed=1, failed=0, exit 0). The original SHA-256 was restored exactly; container and network IDs and mode 0600 were preserved. A repeated integrated execution returned ok=38, changed=0, failed=0. Terraform plan exit 0; regression 1 passed in 0.53s.

| Manifest state | SHA-256 |
|---|---|
| Original and restored | `fd19ce0b7262f5bef9c0ecf9344a5bc2dd65ae29c7dd25da1d5467b1a7a3b7c1` |
| Drifted | `7488caa800f14f4714adfa1629633dd922da6e5fc55ef3391a6acfd40085c364` |

### 22.3. Terraform restart policy drift (M4.9.5)

Manual Docker update changed the restart policy to `no` while HTTP remained healthy. Ansible detected the restart-policy mismatch (ok=8, failed=1, exit 2). Terraform planned an in-place update to `unless-stopped` (0 add, 1 change, 0 destroy, exit 2). The reviewed unified apply restored the policy with the same container ID. All nine Boolean comparisons passed; final Ansible ok=38, changed=0, failed=0; final plan exit 0; regression 1 passed in 0.33s.

### 22.4. Infrastructure reproducibility (M4.9.6)

The reviewed saved destroy plan contained only the M4 container and network. Network membership contained only the application, with no mounts. Apply destroyed two resources, exit 0; state resource list became empty and HTTP was unavailable. The local CI image and Jenkins volume remained present. Unified deployment recreated two resources after operator approval; network creation took 2 seconds and container creation 7 seconds. Both exit codes were 0. All 19 Boolean comparisons passed.

| Inventory | Before and after |
|---|---|
| Other containers | 17 identical ID/name entries |
| Other networks | 5 identical ID/name entries |
| Volumes | 9 identical name entries |
| Images | 37 identical ID/tag entries |

Inventory preservation does not constitute a content-level backup or test of every unrelated service. Reproducibility is scoped to the existing local image, installed tools and configuration, not a fresh-machine installation. Regression: 1 passed in 0.25s.

### 22.5. Final recovery verification (M4.9.7)

| Property | Final verified value |
|---|---|
| Container name | ai-devops-platform-m4 |
| Container ID | `111fddd5f1f4d27151ef35a21985701bdee737db68dd1fd954c479d2d85bb45e` |
| Network name | ai-devops-m4-network |
| Network ID | `79dd7133fa343d0524a29aabf4460b9b687ca0c0f25b68f00af9a75377adb751` |
| URL | http://127.0.0.1:5001 |
| Health URL | http://127.0.0.1:5001/health |
| Environment / health | development / healthy |
| Restart policy | unless-stopped |
| Manifest mtime | 2026-12-13 13:12:42.702877998 +0000 |
| Final Terraform plan | No changes, exit 0 |
| Ansible recap | ok=38 changed=0 unreachable=0 failed=0 skipped=0 rescued=0 ignored=0 |
| Final comparison | All 9 Boolean checks true |
| Final deployment | Exit 0 |
| Regression | 1 passed in 0.24s |

## 23. Recovery evidence inventory

Local files under `infrastructure/evidence/` (not committed):

| File | Bytes |
|---|---:|
| `m4-application-outage.log` | 2062 |
| `m4-application-recovery.json` | 1197 |
| `m4-application-recovery.log` | 6987 |
| `m4-config-drift-comparison.log` | 440 |
| `m4-config-drift-detection.log` | 3023 |
| `m4-config-drift-final.log` | 8094 |
| `m4-config-drift-recovery.log` | 2363 |
| `m4-infrastructure-drift-ansible.log` | 2484 |
| `m4-infrastructure-drift-recovery.json` | 1963 |
| `m4-infrastructure-drift-recovery.log` | 6987 |
| `m4-recovery-baseline.json` | 1041 |
| `m4-recovery-final.json` | 1811 |
| `m4-recovery-final.log` | 6987 |
| `m4-reproducibility-baseline.json` | 851 |
| `m4-reproducibility-results.json` | 23485 |
| `m4-reproducibility.log` | 6987 |

All 16 files were listed in the final verification. Git ignore protection was confirmed for representative evidence and saved plans, including the final recovery files. Raw evidence files remain local.

## 24. M4 documentation and remaining closure

The five common documents were copied and SHA-256 matched their prepared versions in this repository. The individual environment profile was updated and Terraform CLI 1.14.3 confirmed. Cross-member content comparison, actual tracked-source consistency review, final staging/security inspection, commit, push, PR and merge remain pending. No M4 merge is claimed here.

Limitations: local single-host deployment; existing local CI image required; no automatic Jenkins-to-M4 trigger; operator-approved recovery rather than autonomous AI self-healing; check-mode assertion limitation; observed provider refresh side effect; nonblocking Ansible DSA deprecation warning. Kubernetes, monitoring and AI remediation remain future work. The approval cancellation branch was subsequently verified successfully, as recorded in Section 25.

See [infrastructure automation](infrastructure-automation.md) and [environment profile](environment-profile.md) for implementation and local configuration respectively.

## 25. M4 final source review and deployment cancellation

Verification date: 13 December 2026.

### Source-code quality and Git line endings

- Reviewed 25 source files.
- Checked 21 infrastructure source files and normalized 19.
- Added repository-level `.gitattributes` rules.
- Verified LF line-ending protection for infrastructure scripts,
  Terraform configuration, Ansible playbooks and documentation.
- Terraform formatting and validation returned exit code 0.
- Bash syntax validation returned exit code 0.

### Controlled deployment cancellation

| Verification | Actual result |
|---|---|
| Original restart policy | unless-stopped |
| Proposed restart policy | always |
| Terraform proposed actions | 0 add, 1 change, 0 destroy |
| Terraform initial plan exit code | 2 |
| Operator input | CANCLE |
| Deployment cancellation exit code | 3 |
| Terraform apply executed | No |
| Infrastructure preservation comparisons | 8/8 passed |
| Local Terraform variables restored | True |
| Final restart policy | unless-stopped |
| Final Terraform plan exit code | 0 |
| Application environment | development |
| Application health | healthy |
| Regression test | 1 passed in 0.67s |

The experiment verified that input other than the exact case-sensitive
approval value APPLY rejects the proposed deployment.

Container, network and image identities, restart policy, configuration
checksum and modification time remained unchanged. The original local
Terraform variables were restored byte-for-byte.

Evidence: `infrastructure/evidence/m4-deployment-cancellation.json`.

The evidence is excluded from Git. All eight planned unified deployment
execution scenarios have now been verified locally. This does not
represent exhaustive testing of all possible failure conditions.

## 26. M4 GitHub integration and final post-merge verification

Verification date: 13 December 2026.

### Repository integration

| Property | Verified result |
|---|---|
| Pull Request | #5 |
| Pull Request status | Merged |
| Merge method | Squash and merge |
| Original M4 baseline | cf9877f |
| Feature branch final commit | 7a78248 |
| Main integration commit | b9b7509 |
| Original feature commits | 6 |
| Changed files | 31 |
| New files | 23 |
| Modified files | 8 |
| Insertions | 2456 |
| Deletions | 58 |
| Tracked infrastructure files | 21 |
| Source comparison exit code | 0 |
| Feature and main Git trees identical | True |

Verified Git tree:

`ac5244ceed512d1f1a1f169c20e72723c0fb9092`

The squash merge preserved all tracked repository contents.
The original six commits remain available on the feature branch.

### Post-merge regression verification

| Verification | Result |
|---|---|
| Terraform initialization | Passed |
| Terraform validation | Passed |
| Initial Terraform plan exit code | 0 |
| Infrastructure changes | None |
| Terraform apply | Skipped |
| Exported Ansible variables | 14 |
| Ansible successful tasks | 38 |
| Ansible changed tasks | 0 |
| Ansible failed tasks | 0 |
| Ansible unreachable hosts | 0 |
| Ansible execution exit code | 0 |
| Final Terraform plan exit code | 0 |
| Unified deployment exit code | 0 |
| Container identity preserved | True |
| Network identity preserved | True |
| Image identity preserved | True |
| Configuration checksum preserved | True |
| Configuration modification time preserved | True |
| Merged source identical | True |
| Application environment | development |
| Docker health | healthy |
| HTTP health | healthy |
| Regression test | 1 passed in 0.54s |
| Working tree | Clean |

### Deployment logging

PowerShell transcript-based logging was successfully verified.

Direct merging of native error streams into a PowerShell output
pipeline previously interrupted execution because of a non-blocking
Ansible cryptography deprecation warning.

The deployment implementation was not modified. Using
Start-Transcript and Stop-Transcript allowed successful execution.

The separate Ansible execution log is retained because the
PowerShell transcript may not capture all native command output.

### Evidence files

- `infrastructure/evidence/m4-post-merge-deployment.log`
- `infrastructure/evidence/m4-post-merge-verification.json`
- `infrastructure/evidence/m4-post-merge-ansible.log`

All evidence files are excluded from Git.

### Final individual milestone status

Upasana Parmar successfully completed the M4 technical implementation,
controlled failure and recovery experiments, infrastructure
reproducibility, repository integration and post-merge regression
verification on 13 December 2026.

The implementation is ready to serve as the individual baseline
for M5 Kubernetes Orchestration.

Cross-member consistency verification and common M4 guidebook
finalization are tracked separately.
---

## 27. M5 baseline and cluster verification (14–19 December 2026)

M4 implementation was merged through PR #5 (`b9b7509`); the subsequent closure baseline on main was `80e1abf` (PR #6). M5 work started from that baseline on `feature/m5-kubernetes-deployment`. The earlier pending statuses in Sections 1–25 describe historical checkpoints, not current status.

| Check | Recorded result |
|---|---|
| Docker Desktop / Engine | 4.45.0 / 28.3.3 |
| Kubernetes client and server | v1.32.2 |
| Context / provisioner | docker-desktop / kubeadm |
| Node | Single control-plane node, Ready |
| Kustomize | v5.5.0 |
| Node capacity / allocatable memory | 3876520Ki / 3774120Ki |
| System Pods | Nine Ready at baseline |
| Image | `ai-devops-platform:ci-20` |
| Image ID | `sha256:03fd667dd835ceed3cab286b7320ad2d51384372df1a38d66c90d14526b1015b` |
| OCI revision | `71121eeaba39c81f4c0a1454d168fdd18c33a05e` |
| M4 health | Healthy, development, port 5001 |

M5.1–M5.5 verified the existing toolchain, cluster readiness, namespace creation, ignore rules and local image compatibility. A temporary image-test Pod ran the exact retained CI artifact and returned HTTP 200 on both endpoints. It was removed after verification. No new Jenkins build or registry push was required. The M4 container and Jenkins storage were retained. See [environment profile](environment-profile.md) for configuration and [Kubernetes deployment guide](kubernetes-deployment.md) for common procedures.

## 28. M5 deployment, networking and configuration (M5.6–M5.9)

| Experiment | Observed outcome |
|---|---|
| Initial Deployment | 29/29 acceptance checks; one Ready replica, exact runtime image |
| ClusterIP Service | EndpointSlice target matched the application Pod; in-cluster DNS and HTTP passed |
| Windows access | Loopback port-forward 5002; root and health HTTP 200 |
| Concurrent M4 access | Port 5001 healthy while M5 was accessible |
| ConfigMap | 34/34 checks; development to staging and restoration verified |
| Secret | 38/38 checks; local generation, injection, controlled rotation and restoration verified |

Fixed-name ConfigMap and Secret updates did not automatically refresh existing environment variables. Explicit rollout restarts applied the updated configuration. The final environment was development. The synthetic APP_SECRET_KEY was checked for presence and format; the Flask application does not use it for authentication. Secret values and credential fingerprints are deliberately excluded. Port-forward access is not itself proof of ClusterIP routing; separate in-cluster tests verified the Service path.

## 29. M5 health probes and scaling (M5.10–M5.11)

The final Deployment uses startup, readiness and liveness HTTP probes against `/health`, CPU request/limit 100m/250m and memory request/limit 64Mi/128Mi. All 57 probe checks passed. Isolated temporary workloads demonstrated readiness failure without restart, liveness-triggered restart and startup-triggered restart. Corrected workloads recovered and temporary resources were removed.

Scaling acceptance passed 43/43 checks. The application was scaled from one to two to three replicas and restored to one. All tested replicas used the expected image and healthy configuration. Service requests succeeded 20/20 at two replicas and 30/30 at three replicas. This does not prove equal traffic distribution. The original Pod survived the scale-down, and the Deployment revision did not change. Host memory constraints limited testing to three replicas; no HPA or load-capacity benchmark was implemented.

## 30. M5 native self-healing (M5.12)

| Scenario | Recorded outcome |
|---|---|
| Delete sole application Pod | Replacement Ready in approximately 22.18 seconds of waiting; total measured operation 23.04 seconds |
| Minimum Ready replicas during single-Pod experiment | 0 observed |
| Delete one Pod with two replicas | Replacement recovered in approximately 11 seconds; minimum one Ready replica |
| Service monitoring during two-replica experiment | 90/90 successful samples; 11/11 during recovery |
| Final state | One replica restored; all 56 acceptance checks passed |

The ReplicaSet controller recreated deleted Pods without changing the Deployment revision. Single-replica HTTP downtime was not directly measured. Successful samples do not guarantee continuous availability. These are native Kubernetes recovery mechanisms, not AI-driven remediation.

## 31. M5 rolling updates and rollback (M5.13)

| Transition | Observed revision and result |
|---|---|
| Baseline CI-20 | Revision 7 |
| Rollout to CI-19 | Revision 8, successful |
| Missing local image | Revision 9, ErrImageNeverPull; progress deadline observed after approximately 190.39 seconds |
| Operator rollback | Revision 10, CI-19 restored |
| Restore declared CI-20 | Revision 11, successful; approximately 23.67 seconds |

CI-19 image ID was `sha256:4592930c950c0170ed2d1e63cff9b00ccdb98840ceeac6bc6d990cb52589da7c`; its OCI revision was `a54bc15ca24de4700deef9087db5793e028b186a`. The artifacts had matching filesystem layers but distinct identities; this was an artifact transition, not a demonstrated application feature upgrade.

The independent monitoring Pod recorded 240/240 successful samples during the successful rollout, 298/300 recorded samples during the failed rollout, 60/60 supplementary samples and 180/180 rollback samples. Two sequence records were missing in the failed-rollout capture; the concurrent capture flaw was retained rather than silently repaired. All 778 recorded samples succeeded out of 780 expected. Exact rollback duration and continuous zero downtime are not established. The old healthy replica was retained during the failed rollout. Final acceptance passed 24/24 checks; the temporary monitor was removed.

## 32. M5 controlled failure matrix (M5.14)

| ID | Scenario | Detection and recovery | Result |
|---|---|---|---|
| F01 | Invalid readiness endpoint | HTTP 404, not Ready; corrected isolated workload | Pass |
| F02 | Invalid liveness endpoint | HTTP 404, restart; corrected isolated workload | Pass |
| F03 | Invalid startup endpoint | Startup failure, restart; corrected isolated workload | Pass |
| F04 | Single Pod deletion | ReplicaSet replacement | Pass |
| F05 | Two-replica Pod deletion | Replacement with surviving replica | Pass |
| F06 | Missing image rollout | ErrImageNeverPull, stalled rollout | Pass |
| F07 | Rollback of failed rollout | Operator rollback, healthy artifact restored | Pass |
| F08 | Missing ConfigMap | CreateContainerConfigError; create required ConfigMap | Pass |
| F09 | Missing Secret | CreateContainerConfigError; create required Secret securely | Pass |
| F10 | Service selector mismatch | Zero ready endpoints, connection refused; guarded selector repair | Pass |

F06 and F07 are linked phases of one incident. F08 and F09 recovered with the same Pod identity and no restart, with confirmation times of approximately 22.02 and 36.65 seconds respectively. F10 produced six failed HTTP attempts before repair and six successful attempts afterward; endpoint confirmation took approximately 8.98 seconds and HTTP confirmation 36.6 seconds. These are observed confirmation times, not exact outage durations. All temporary resources were removed. Final matrix: 10/10 passed; final acceptance: 17/17. No experiment used AI remediation.

## 33. M5 deployment and verification automation (M5.15)

The common scripts are `kubernetes/scripts/deploy-kubernetes.ps1` and `kubernetes/scripts/verify-kubernetes.ps1`. Windows PowerShell 5.1 was exercised. Deployment supports validation-only mode, local image validation, protected Secret handling and public manifest application. Verification checks 60 conditions including ownership, exact image, probes, endpoints, HTTP and declared configuration drift.

| Test | Result |
|---|---|
| Three normal deployment executions | Exit 0; 5.14, 4.44 and 7.02 seconds |
| Repeated verification | 60/60 passed |
| State preservation | 19/19 compared properties preserved |
| Negative safety tests | 10/10 expected rejections |
| Final corrected deployment / verification | Exit 0; 15.28 / 10.60 seconds |
| Final acceptance | 14/14 |

Negative tests covered unsupported context, invalid image syntax, missing image, placeholder image, invalid timeout, incorrect expected replicas, incorrect environment, excessive historical restart count, missing local Secret and mismatched local Secret. The two Secret tests restored the original local file and did not change the cluster Secret. A narrowly scoped diagnostic allowlist was tested against synthetic sensitive messages. No sensitive values are reproduced here.

A laptop restart caused a historical application restart count of one; the explicit verification allowance was used for that baseline. It did not conceal additional restarts during the measured repeat tests. The final namespace recreation subsequently established a zero-restart baseline.

## 34. M5 deployment reproducibility (M5.16)

With explicit operator approval, only the application namespace `ai-devops` was deleted and recreated. The existing cluster, retained image, local Secret, runtime overlay, M4 infrastructure and Jenkins storage were protected. A temporary DPAPI CurrentUser recovery backup was verified and removed after successful acceptance.

| Operation | Recorded duration / result |
|---|---|
| Namespace deletion | 44.73 seconds |
| Fresh deployment | 25.16 seconds, exit 0 |
| Fresh verification | 16.54 seconds, 60/60 passed |
| Repeat deployment 1 | 8.62 seconds, exit 0 |
| Repeat deployment 2 | 8.59 seconds, exit 0 |
| Repeat state preservation | 19/19 each |
| Final acceptance | 14/14 |

The three initial command durations total 86.43 seconds, not measured service downtime. Namespace recreation intentionally removed live rollout history and changed resource identities. The retained local Secret was used to recreate the cluster Secret. First-time generation with neither local nor cluster Secret present was not independently exercised by this recreation experiment.

### 34.1. Final verified snapshot (19 December 2026)

| Property | Recorded value |
|---|---|
| Namespace UID | `a3021eb1-6ef0-4ee6-8e95-fd154229a892` |
| Deployment UID | `5c623201-e636-43bd-8a0e-0977798210c1` |
| Generation / revision | 1 / 1 |
| ReplicaSet | `ai-devops-platform-565fb66b46` |
| Pod | `ai-devops-platform-565fb66b46-xn8g7` |
| Pod UID | `75318bd9-29a4-4e99-9986-3bb9b2646daf` |
| Pod IP | 10.1.0.56 |
| Service ClusterIP | 10.107.79.7 |
| Ready replicas / restart count | 1 / 0 |
| Environment / health | development / healthy |
| Image | `ai-devops-platform:ci-20`, exact retained image ID |

These identities are observations, not values to hardcode. Subsequent restarts or recreation may change them.

## 35. Cross-milestone regression and evidence integrity

M5.16 regression preserved all 47 original image inventory entries, 10 volumes and six networks. The three Terraform state entries remained present, the M4 container retained its full identity and returned healthy development HTTP responses, and the application pytest regression passed (1 passed in 0.60s at Step 160). Inventory comparisons do not establish content-level backups or full functional testing of unrelated services. Jenkins was not rerun during M5.

The 432 historical M5 evidence files were consolidated into an archive with all 432 entries verified by size and SHA256. The original loose files were removed after explicit approval. The final 13 local evidence files are:

| File | Purpose |
|---|---|
| `m5-configuration-report.json` | Configuration and Secret experiments |
| `m5-deployment-service-report.json` | Workload and networking |
| `m5-evidence-index.json` | Historical inventory and archive integrity |
| `m5-failure-consolidated-matrix.json` | Ten failure scenarios |
| `m5-historical-evidence.zip` | Historical evidence archive |
| `m5-image-report.json` | Image traceability |
| `m5-probes-report.json` | Health probe experiments |
| `m5-rollout-report.json` | Rollout and rollback |
| `m5-scaling-report.json` | Replica scaling |
| `m5-selfhealing-report.json` | Pod replacement |
| `m5-failure-final-acceptance.json` | Final failure acceptance |
| `m5-automation-report.json` | Automation acceptance |
| `m5-reproducibility-report.json` | Namespace recreation and regression |

All are under Git-ignored `kubernetes/evidence/`. Do not publish raw logs, archive contents, Secret values or credential fingerprints. The final reproducibility acceptance verified the archive, evidence count, 11 implementation source files and protected runtime paths.

## 36. M5 documentation and remaining closure

As of Step 167 on 19 December 2026, the common Kubernetes guide was created with 25 sections, README, architecture and project overview were updated, and the individual environment profile was updated. Steps 165, 166 and 167 each passed 7/7 acceptance checks. The environment profile passed 9/9 content checks. The implementation source inventory remained unchanged (11/11), and 13 evidence files were retained. This Section 36 records the state before Step 168 acceptance; it does not claim that the current document has already passed local verification.

- [x] M5.1–M5.16 practical implementation and acceptance.
- [x] Common documentation creation and updates (Steps 165–166).
- [x] Individual environment profile (Step 167).
- [ ] Individual verification record acceptance (Step 168).
- [ ] Documentation accuracy and security review (Step 169).
- [ ] Final documentation acceptance (Step 170).
- [ ] M5.18 staging, commit, push, PR and approved merge/post-merge verification.
- [ ] Cross-member source and common documentation equivalence verification.

Remaining limitations: single-node local deployment; no clean-machine bootstrap or PowerShell 7 execution demonstrated; retained local image required; no registry, HPA, production secret manager, automatic Jenkins deployment, integrated monitoring or AI remediation. Namespace recreation is disruptive and does not preserve rollout history. Sampled HTTP success is not a continuous availability guarantee. M6–M9 remain future work.

This individual record summarizes the supplied M5 terminal results and prior acceptance records; it is not a fresh live cluster inspection or a new independent audit of every archived file. Common procedures are in [Kubernetes deployment guide](kubernetes-deployment.md); local settings are in [environment profile](environment-profile.md).

---

## M5 common reconciliation — verification update (19 December 2026)

### Baseline and scope

Branch `feature/m5-kubernetes-deployment`, original HEAD `dec93287bf930b2e983ef77a7d50de4ed191f228`, explicit image `ai-devops-platform:ci-20`. This section supersedes earlier current-state descriptions without changing historical results.

### Implementation and regression acceptance

| Check | Recorded result |
|---|---|
| Common source preparation | 106/106 consolidated checks |
| Deployment preflight | 30/30 |
| Controlled Secret rotation | Passed |
| Final deployment checks | 7/7 |
| Runtime acceptance wrapper | 22/22 |
| Production verifier | 88/88; actual exit 0 |
| Automation regression | 39/39 |
| Repeated validate-only | Passed |
| Repeat deployment | Passed |
| Missing image protection | Passed |
| Incorrect replica expectation | Rejected as expected |
| Stability | 12/12 samples |
| Safe source export | 12/12 fingerprints |

### Evidence integrity and preservation

All 12 common source fingerprints matched. Two ready Pods and two matching endpoints were verified; M4 identity and health were preserved. Temporary port-forward was cleaned up. Git baseline was unchanged. Local evidence reference: `20261219-182522` under `M5-Common-Reconciliation-Evidence`.

### Limitations and closure status

These are recorded point-in-time results, not a new live audit. Original failure experiments remain historical; the common regression does not repeat every original experiment. Sampled availability does not establish continuous availability. The Secret demonstrates configuration injection, not authentication. Single-node local operation, registry integration, monitoring, AI remediation and production hardening remain limitations or future work. Common documentation installation, team equivalence, Git closure and the common Word guidebook remain pending.

## M5-R.9 final local acceptance

- Common source: 12/12; common documentation: 6/6; individual documentation: 2/2 before this record update.
- Initial Docker and Kubernetes connectivity interruption; M4 and both Pods last terminated with exit 137 at the same recorded second. Exact initiating cause unconfirmed; M4 OOMKilled=false.
- Original M4 container restarted and preserved. Historical Pod restart counts 1 and 2 remained unchanged across 12 observations.
- Approved rolling restart and annotation removal completed two rollouts; replacement Pods had zero restarts across 12 observations. Continuous availability was not independently measured.
- ConfigMap and Secret versions, local Secret fingerprint, approved image and M4 identity preserved; no public configuration drift.
- Production verifier: 88/88, exit 0; pytest: 1 passed in 1.15s; consolidated recovery exit 0.
- Evidence directories: M5-R9-Upasana-Recovery-20261219-225506-363 and M5-R9-Upasana-20261219-225733-116 under the user profile.
- Regression covered existing runtime and image, not fresh Jenkins, Terraform or Ansible execution.
- R.9 team acceptance completed from submitted records; Git integration remains pending.
