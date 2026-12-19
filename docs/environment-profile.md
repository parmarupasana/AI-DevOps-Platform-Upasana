# Individual Environment Profile — Upasana Parmar

**Baseline:** M3 environment recorded 12–13 December 2026; M4 environment and recovery verification recorded 13 December 2026. M3 was merged at `cf9877f`; M4 was merged through PR #5 at `b9b7509`, with post-merge regression verified on 13 December 2026; the subsequent M4 closure baseline is `80e1abf`. M5 technical verification through M5.16 was completed on 19 December 2026; documentation and Git closure remain in progress. This is an individual record, not shared configuration for the other member. Update it when the environment changes; retain historical evidence in [verification results](verification-results.md).

## 1. Repository and development environment

| Item | Actual configuration |
|---|---|
| Member | Upasana Parmar |
| Repository | AI-DevOps-Platform-Upasana |
| Git remote (`origin`) | https://github.com/parmarupasana/AI-DevOps-Platform-Upasana.git |
| Project root | `D:\M.SC.it\Sam-9\Project\AI-DevOps-Platform-Upasana` |
| Operating environment | Windows, PowerShell, VS Code, Linux Docker containers |
| M3 feature branch | `feature/m3-jenkins-cicd` |
| Virtual environment | `.venv` |
| Local Python | 3.13.1 |
| Local pytest | 9.1.1 |
| CI Git | 2.47.3 |
| Application Dockerfile | `Dockerfile` (case-sensitive in Linux) |
| Jenkins image definition | `jenkins/Dockerfile` |
| Pipeline definition | `Jenkinsfile` |

## 2. Docker and Jenkins versions

| Component | Observed version |
|---|---|
| Docker Desktop | 4.45.0 |
| Host Docker client / engine | 28.3.3 |
| Host context | `desktop-linux` |
| Engine architecture | linux/amd64 |
| BuildKit | v0.23.2 |
| Jenkins | 2.568.3 |
| Java | Eclipse Temurin 21.0.12.1 LTS |
| Jenkins Docker CLI | 26.1.5+dfsg1 |
| Jenkins Buildx | 0.13.1+ds1 |
| CI Python (builds 14, 19 and 20) | 3.13.18 |
| CI pytest (builds 14, 19 and 20) | 9.2.0 |
| CI Flask (builds 14, 19 and 20) | 3.1.3 |
| CI python-dotenv (builds 14, 19 and 20) | 1.2.4 |

Dependency versions in the CI row are observed installed versions, not pinned requirements. Mutable image tags and unpinned packages can change later builds.

## 3. Jenkins runtime configuration

| Item | Actual configuration |
|---|---|
| Container name | `jenkins` |
| Container ID (short) | `98d94d9ec4bb` |
| Custom image | `ai-devops-jenkins:lts-jdk21-buildx` |
| Image ID (short) | `9fcdbd04404b` |
| Image size (reported) | 942 MB |
| Previous image | `ai-devops-jenkins:lts-jdk21-docker` (`6555fc7fdf24`, 856 MB) |
| Web URL | http://localhost:8081 |
| Web port mapping | Host 8081 → container 8080 |
| Agent port mapping | Host 50000 → container 50000 |
| Bind address | All host interfaces (IPv4 and IPv6 shown) |
| Restart policy | `unless-stopped` |
| Effective execution user | root (uid 0, gid 0) |
| Persistent volume | `jenkins_home` |
| Volume destination | `/var/jenkins_home` (read/write) |
| Volume driver | local |
| Volume creation timestamp | Not established in available evidence |
| Socket source reported by inspect | `/var/run/docker.sock` — independently verified |
| Socket destination | `/var/run/docker.sock` (read/write) |
| Job name | `ai-devops-platform-ci` |
| Workspace | `/var/jenkins_home/workspace/ai-devops-platform-ci` |
| SCM | Git, origin repository above |
| Branch | `feature/m3-jenkins-cicd` |
| Script path | `Jenkinsfile` |
| Trigger verified | Historical manual build requests; earlier consoles report unknown or anonymous initiators. Authentication subsequently enabled and verified. |

Jenkins uses the host Docker engine, not a nested daemon. The recorded startup command mounts `/var/run/docker.sock` to the same container path. Preserve the existing Jenkins home and stopped `jenkins-pre-buildx` controller (`7f1dfa51e9c0`); do not run two controllers against the same volume. The implementation record reports a protected `jenkins_home.tar.gz` backup (252,713,911 bytes), with archive readability checked on 12 December 2026. A full restore has not been demonstrated. Keep the archive and its local location private.

## 4. Application and CI contract

| Setting | Value |
|---|---|
| Reference workload | Flask (`app/main.py`) |
| Home endpoint | `GET /` |
| Health endpoint | `GET /health` |
| Container base image | `python:3.13-slim` |
| Runtime APP_ENV | `development` by default |
| Runtime APP_PORT | `5000` by default |
| Health-check target | `http://localhost:5000/health` |
| Test inputs | `app/`, `tests/`, `requirements.txt`, `pytest.ini` |
| Test assertion | HTTP 200 and JSON `status` equal to `healthy` |
| Dependency declaration | Flask, pytest, python-dotenv (unpinned) |

| Jenkins parameter | Default | Supported choices/scope |
|---|---|---|
| TEST_IMAGE | `python:3.13-slim` | Python 3.13 or 3.12 slim |
| IMAGE_NAME | `ai-devops-platform` | Restricted local image name |
| DOCKERFILE_PATH | `Dockerfile` | Existing relative file resolving within workspace |
| APP_ENV | `development` | `development` or `testing` |

The environment parameter affects the temporary test container, not the final image runtime defaults. The selected test image does not alter the application base image. The test does not assert the returned environment field. Python 3.12 and alternate Dockerfile selection have not been independently verified. Builds #19 and #20 successfully used uppercase `Dockerfile`. Commit `71121ee` corrected the null-parameter fallback spelling to uppercase `Dockerfile`; both default and fallback are now aligned. Build #20 passed normal-parameter regression; direct null-parameter execution and fresh-job initialization remain untested.

## 5. Read-only environment verification

Run from the project root when refreshing this record. These commands do not install or rebuild anything.

```powershell
git remote -v
git status
python --version
python -m pytest --version
docker version
docker buildx ls
docker exec jenkins java -jar /usr/share/jenkins/jenkins.war --version
docker exec jenkins java -version
docker exec jenkins docker --version
docker exec jenkins docker buildx version
docker exec jenkins id
docker inspect jenkins --format '{{json .Mounts}}'
docker inspect jenkins --format '{{json .HostConfig.PortBindings}}'
docker inspect jenkins --format '{{json .HostConfig.RestartPolicy}}'
docker ps --filter 'name=jenkins'
```

## 6. Security and maintenance boundaries

- Jenkins authentication and authorization were reviewed and corrected on 13 December 2026. Earlier anonymous build initiator messages remain historical evidence. Unauthenticated dashboard and job API requests now return HTTP 403 Forbidden.
- Root Jenkins with a writable Docker socket is a trusted academic lab setup, not production isolation. Restrict access to trusted users and networks.
- Current published ports are not loopback-only. A local-only binding is a proposed fresh-install improvement; do not replace the working controller solely to match the guide.
- Do not commit `.env`, credentials, Jenkins home archives or private logs. The example environment file is non-secret.
- Keep M2 and M3 images and unrelated containers intact. Do not prune resources during documentation work.
- Record subsequent tool upgrades, configuration changes and independently verified backup/restore details here.

### 6.1. Updated Jenkins authentication and authorization

The Jenkins security configuration was reviewed and updated on 13 December 2026 (IST).

| Configuration item | Verified current value |
|---|---|
| Security enabled | `true` |
| Authentication realm | Jenkins' own user database |
| Authorization strategy | Logged-in users can do anything |
| Anonymous read access | Disabled |
| Public user registration | Disabled |
| Remember me | Disabled |
| CSRF protection | DefaultCrumbIssuer |
| Authenticated login | Successfully verified |
| Unauthenticated dashboard request | HTTP 403 Forbidden |
| Unauthenticated job API request | HTTP 403 Forbidden |
| Container execution user | root |
| Privileged container | false |
| Restart policy | unless-stopped |
| Jenkins web port | 8081, published on all interfaces |
| Jenkins agent port | 50000, published on all interfaces |
| Persistent volume | `jenkins_home` |
| Docker socket | `/var/run/docker.sock`, read/write |
| Existing Jenkins job | `ai-devops-platform-ci`, preserved |
| Last successful build | #20, preserved |

The existing Jenkins account password was reset, and authenticated login was verified before restricting anonymous access. No passwords, password hashes or authentication tokens are recorded in this documentation.

The updated configuration establishes basic authentication and authorization for a trusted academic development environment. All authenticated users currently receive full permissions. Root execution, writable Docker socket access and all-interface port bindings remain security limitations requiring further hardening before production use.

No Jenkins container recreation, pipeline modification or new CI build was performed during this security review.

## 7. M4 infrastructure automation environment (13 December 2026)

The following individual settings extend the historical M3 profile. M4 runs locally on the existing Docker Desktop engine; Jenkins is not required to be running during deployment.

### 7.1. Toolchain and control environment

| Item | Observed configuration |
|---|---|
| M4 branch | `feature/m4-infrastructure-automation` |
| Starting commit | `cf9877f` (merged M3, PR #4) |
| Windows shell | PowerShell, `.venv` active |
| Terraform | `1.14.3` (windows_amd64), verified using `terraform version` on 13 December 2026 |
| Docker Terraform provider | `kreuzwerker/docker` 3.6.2, dependency lock file retained |
| Docker Desktop / engine | 4.45.0 / 28.3.3 (recorded environment) |
| Windows Docker context | `desktop-linux` |
| Terraform Docker endpoint | `npipe:////./pipe/dockerDesktopLinuxEngine` |
| WSL | WSL2; recorded WSL version 3.0.5.0 |
| Ansible distribution | Explicitly selected `Ubuntu` (24.04.1 LTS); separate `Ubuntu-22.04` retained |
| WSL execution account | `upasana`, non-root, UID 1000 |
| WSL project root | `/mnt/d/M.SC.it/Sam-9/Project/AI-DevOps-Platform-Upasana` |
| WSL Python | `/usr/bin/python3`, 3.12.3 |
| pipx | 1.4.3 |
| Ansible Core | 2.20.12, installed through pipx |
| Jinja / PyYAML | 3.1.6 / 6.0.4 |
| Ansible executable | `$HOME/.local/bin/ansible-playbook` |
| Ansible inventory | Localhost, local connection, no privilege escalation |

Docker Desktop WSL integration is enabled for the selected Ubuntu distribution. Windows and Ubuntu access the same Docker resources, confirmed through matching resource identities. The Ansible configuration path is explicitly exported because automatic discovery of `ansible.cfg` on the Windows-mounted project directory cannot be relied upon.

### 7.2. Individual Terraform configuration

The following settings are local to this deployment. The actual `infrastructure/terraform/terraform.tfvars` remains Git ignored; use the tracked example when configuring another computer.

| Variable | Actual value |
|---|---|
| `docker_host` | `npipe:////./pipe/dockerDesktopLinuxEngine` |
| `app_image` | `ai-devops-platform:ci-20` |
| `network_name` | `ai-devops-m4-network` |
| `container_name` | `ai-devops-platform-m4` |
| `host_port` | 5001 |
| `app_env` | `development` |
| `restart_policy` | `unless-stopped` |
| `health_wait_timeout` | 120 seconds |

### 7.3. Final verified runtime identities

Snapshot following M4.9.7, 13 December 2026. IDs are historical observations, not values to hardcode into source code.

| Item | Actual value |
|---|---|
| Container ID | `111fddd5f1f4d27151ef35a21985701bdee737db68dd1fd954c479d2d85bb45e` |
| Network ID | `79dd7133fa343d0524a29aabf4460b9b687ca0c0f25b68f00af9a75377adb751` |
| Application image ID | `sha256:03fd667dd835ceed3cab286b7320ad2d51384372df1a38d66c90d14526b1015b` |
| OCI Git revision | `71121eeaba39c81f4c0a1454d168fdd18c33a05e` |
| Network type | Local bridge |
| Published port | `127.0.0.1:5001` to container TCP 5000 |
| Application URL | http://127.0.0.1:5001/ |
| Health URL | http://127.0.0.1:5001/health |
| Docker and HTTP health | healthy |
| Persistent application mounts | None observed before reproducibility teardown |
| Jenkins | Stopped during final M4 verification; `jenkins_home` retained |

The application image is reused from M3; no new Jenkins build was required for M4. Container and network IDs changed during controlled recreation. The final no-change deployment preserved both new IDs. The image, its revision, and unrelated resource inventories were preserved in the reproducibility experiment.

### 7.4. Ansible operational configuration and integration

| Item | Actual value |
|---|---|
| Configuration directory | `/home/upasana/.ai-devops-platform/m4` (mode 0700) |
| Configuration file | `/home/upasana/.ai-devops-platform/m4/platform.json` (mode 0600) |
| Configuration owner | `upasana` |
| Final SHA-256 | `fd19ce0b7262f5bef9c0ecf9344a5bc2dd65ae29c7dd25da1d5467b1a7a3b7c1` |
| Final modification time | `2026-12-13 13:12:42.702877998 +0000` |
| Exported variables | 14 in `infrastructure/evidence/m4-ansible-vars.json` |
| Final Ansible recap | ok=38, changed=0, unreachable=0, failed=0, skipped=0, rescued=0, ignored=0 |
| Final Terraform plan | No changes, exit code 0 |
| Final unified deployment | Exit code 0 |
| Final regression test | 1 passed in 0.24s |

The generated JSON is an operational manifest, not Flask runtime configuration. Terraform manages the network and container; Ansible manages the manifest and verifies the live infrastructure. The manifest was restored byte-for-byte after intentional configuration drift. Its modification time changed during that repair and remained stable in subsequent tests.

### 7.5. Refresh commands

From the repository root in PowerShell:

```powershell
git branch --show-current
terraform version
docker version
docker context show
wsl --version
wsl -l -v
wsl -d Ubuntu --exec id
wsl -d Ubuntu --exec /home/upasana/.local/bin/ansible --version
terraform "-chdir=infrastructure/terraform" state list
docker ps --filter 'name=ai-devops-platform-m4'
Invoke-RestMethod http://127.0.0.1:5001/health
```

### 7.6. Security and maintenance notes

- Keep Terraform state, saved plans, actual tfvars, generated JSON and evidence out of Git. Track source files, example variables and the dependency lock file.
- Keep Docker access restricted to trusted users; Docker access is highly privileged. Do not enable an unauthenticated TCP Docker endpoint.
- M4 publishes the application on loopback only. This does not change historical Jenkins all-interface bindings.
- WSL uses a normal account for Ansible. Linux home permissions protect the manifest; Windows-mounted evidence is not a suitable secret store.
- The Ansible DSA cryptography deprecation warning was observed but did not prevent successful execution. Review dependencies before future upgrades.
- The stopped container disappeared during Terraform planning in the outage experiment; do not assume provider refresh is side-effect-free. Recovery requires operator review and approval, not autonomous AI remediation.
- The configuration drift check-mode assertion failed as expected because check mode did not actually write the proposed correction. Normal recovery and subsequent idempotency passed.
- Reproducibility was demonstrated on this existing toolchain using the retained local image, not a clean-machine bootstrap.

## 8. M5 Kubernetes orchestration environment (14–19 December 2026)

This section records Upasana's individual configuration and the final M5.16 snapshot, not values to hardcode into common manifests. See [Kubernetes deployment guide](kubernetes-deployment.md) for shared procedures and [verification results](verification-results.md) for experiment outcomes.

### 8.1. Host and cluster

| Item | Observed configuration |
|---|---|
| M5 branch | `feature/m5-kubernetes-deployment` |
| Starting commit | `80e1abf` |
| Shell | Windows PowerShell 5.1.26100.10248, `.venv` |
| Docker Desktop / engine | 4.45.0 / 28.3.3 |
| Docker context / architecture | `desktop-linux` / linux/amd64 |
| Backend | WSL2; containerd image store enabled |
| Kubernetes provisioner | Docker Desktop kubeadm |
| Kubernetes client / server | v1.32.2 / v1.32.2 |
| Kubernetes context / node | `docker-desktop` / `docker-desktop` |
| API endpoint | `https://kubernetes.docker.internal:6443` |
| Kustomize | v5.5.0 |
| Node topology / runtime | Single control-plane node / docker://28.3.3 |
| Host RAM / logical CPUs | 7.74 GiB / 8 |
| Node allocatable | 8 CPU, 3774120 Ki memory (approximately 3.60 GiB), recorded baseline |
| Minikube | CLI v1.37.0; existing unavailable profile retained, not used for M5 |
| Jenkins | Stopped during M5; existing controller, images and `jenkins_home` preserved |

Host memory was constrained during testing. One application replica is the normal baseline; two and three replicas were tested temporarily. Four replicas were not tested. Do not interpret allocatable capacity or declared requests as measured resource utilization. Do not reset Kubernetes, switch image stores or prune Docker resources merely to refresh this record.

### 8.2. Workload and networking

| Setting | Actual value |
|---|---|
| Namespace | `ai-devops` |
| Deployment / container | `ai-devops-platform` / `application` |
| Service | `ai-devops-platform-service` |
| Service type | ClusterIP |
| Service DNS | `ai-devops-platform-service.ai-devops.svc.cluster.local` |
| Service / container port | TCP 5000 / named port `http` (5000) |
| Local access | `127.0.0.1:5002` via temporary kubectl port-forward |
| M4 access (separate) | `http://127.0.0.1:5001/health` |
| Default replicas | 1 |
| Tested replica range | 1–3 |
| CPU request / limit | 100m / 250m per container |
| Memory request / limit | 64Mi / 128Mi per container |
| Rollout | RollingUpdate, maxSurge 1, maxUnavailable 0 |
| Revision history / progress deadline | 5 / 180 seconds |
| Minimum ready time / termination grace | 5 / 30 seconds |
| Service account token automount | false |
| ConfigMap | `ai-devops-platform-config` |
| APP_ENV / APP_PORT | development / 5000 |
| Secret | `ai-devops-platform-secret`, Opaque |
| Secret key | `APP_SECRET_KEY` (synthetic local credential; not consumed by Flask authentication) |

All three probes use HTTP `/health` on named port `http`, timeout 2 seconds, initial delay 0 and success threshold 1.

| Probe | Period | Failure threshold |
|---|---:|---:|
| Startup | 5 seconds | 12 |
| Readiness | 5 seconds | 3 |
| Liveness | 10 seconds | 3 |

### 8.3. Image identity and automation

| Item | Actual configuration |
|---|---|
| Default image | `ai-devops-platform:ci-20` |
| Image ID | `sha256:03fd667dd835ceed3cab286b7320ad2d51384372df1a38d66c90d14526b1015b` |
| OCI revision | `71121eeaba39c81f4c0a1454d168fdd18c33a05e` |
| Pull policy | Never |
| Image selection | Existing Terraform outputs `application_image` and `application_image_id` by default |
| Common base / overlay | `kubernetes/base/` / `kubernetes/overlays/local/` |
| Generated runtime overlay | `kubernetes/overlays/local-runtime/` (ignored) |
| Local Secret manifest | `kubernetes/overlays/local-runtime/secret.yaml` (ignored) |
| Deployment script | `kubernetes/scripts/deploy-kubernetes.ps1` |
| Verification script | `kubernetes/scripts/verify-kubernetes.ps1` |
| Evidence directory | `kubernetes/evidence/` (ignored; 13 files at M5.16 closure) |

The existing CI-20 image is reused without rebuilding or publishing to a registry. The common Deployment placeholder is replaced at deployment time. CI-19 was temporarily used for rollout testing and CI-20 restored. Deployment is operator-initiated, not triggered automatically by Jenkins. PowerShell 5.1 was tested; PowerShell 7 and a clean-machine bootstrap remain unverified.

### 8.4. Final runtime snapshot after namespace recreation

Observed on 19 December 2026 at M5.16 closure. Resource identities are dynamic and may change after later recreation or restart.

| Item | Observed value |
|---|---|
| Namespace UID | `a3021eb1-6ef0-4ee6-8e95-fd154229a892` |
| Deployment UID | `5c623201-e636-43bd-8a0e-0977798210c1` |
| Deployment generation / revision | 1 / 1 |
| ReplicaSet | `ai-devops-platform-565fb66b46` |
| ReplicaSet UID | `bda30eda-5936-4907-ac4e-ef87e49e8553` |
| Pod | `ai-devops-platform-565fb66b46-xn8g7` |
| Pod UID | `75318bd9-29a4-4e99-9986-3bb9b2646daf` |
| Pod IP | `10.1.0.56` |
| Container ID | `docker://5fda6fa450b8cd1d1219d93e28f46360dfedf8defd73bd09b2be67904d0bf5f5` |
| Ready replicas / restarts | 1 / 0 |
| Service UID | `a8649305-42d0-4d0a-bba5-67bf4ff0d273` |
| ClusterIP | `10.107.79.7` |
| ConfigMap UID | `41062efc-a8b8-414f-a512-f3e761e0b0b8` |
| Secret UID | `0add2101-e309-4ef1-8a18-6978669d5d58` |
| Application health | HTTP 200, healthy, development |

The previous namespace and live rollout history were intentionally removed with operator approval. The local credential and runtime overlay were preserved, and M4 retained its existing container identity. This was application namespace recreation, not cluster recreation.

### 8.5. Refresh and access commands

Run from the repository root. These inspection commands do not deploy or change manifests.

```powershell
git branch --show-current
$PSVersionTable.PSVersion
docker context show
kubectl config current-context
kubectl --context=docker-desktop version
kubectl --context=docker-desktop get nodes
kubectl --context=docker-desktop -n ai-devops get deployment,replicaset,pod,service,configmap
kubectl --context=docker-desktop -n ai-devops get secret ai-devops-platform-secret -o name
terraform '-chdir=infrastructure/terraform' output -raw application_image
terraform '-chdir=infrastructure/terraform' output -raw application_image_id
Invoke-RestMethod http://127.0.0.1:5001/health
```

For temporary local access, run in a separate terminal and stop with Ctrl+C when finished:

```powershell
kubectl --context=docker-desktop -n ai-devops port-forward --address=127.0.0.1 service/ai-devops-platform-service 5002:5000
```

Then request `http://127.0.0.1:5002/health` from another terminal. Port-forwarding is not a permanent host binding and does not itself establish ClusterIP routing.

### 8.6. Security and maintenance boundaries

- Keep the actual Secret, generated overlay and evidence outside Git tracking. Track only the placeholder example. Never apply the example directly.
- The synthetic credential is generated from 32 random bytes and represented as 44 printable base64 characters. Base64 is not encryption. Do not publish the value, credential fingerprints, raw Secret YAML, full rendered runtime overlay or Secret-containing diffs.
- The deployment script refuses missing-local/existing-cluster or mismatched credentials. Rotation requires a separate intentional procedure. Public-only manifest comparison avoids exposing Secret data.
- The temporary Windows DPAPI recovery backup used for M5.16 was verified and removed after successful recreation. No persistent encrypted backup or external secret manager is established by this test.
- Docker daemon TCP without TLS was disabled in the recorded setup. Keep Docker and Kubernetes access restricted to trusted users.
- Preserve M4 resources, historical images and Jenkins storage. Native Kubernetes recovery and operator rollback are not AI remediation. Monitoring and AI integration remain future milestones.

## 9. Related documentation

- [Common README](../README.md)
- [Project overview](project-overview.md)
- [Architecture](architecture.md)
- [Jenkins guide](jenkins-cicd.md)
- [Individual verification results](verification-results.md)
- [Infrastructure automation guide](infrastructure-automation.md)
- [Kubernetes deployment guide](kubernetes-deployment.md)

---

## M5 common reconciliation — current environment (19 December 2026)

### Environment and runtime

| Item | Accepted value |
|---|---|
| Docker Desktop | 4.45.0 |
| Docker Engine | 28.3.3 |
| Kubernetes | v1.32.2 |
| Docker context | `desktop-linux` |
| Kubernetes context | `docker-desktop` |
| Namespace | `ai-devops` |
| Deployment / container | `ai-devops-platform` / `application` |
| Service | `ai-devops-platform-service` |
| ConfigMap / Secret | `ai-devops-platform-config` / `ai-devops-platform-secret` |
| Ready replicas / endpoints | 2 / 2 |
| Environment / application port | development / 5000 |
| M4 host port / temporary M5 host port | 5001 / 5002 |
| Generated overlay | `kubernetes/overlays/local-runtime` |

### Image and Git identity

- Image: `ai-devops-platform:ci-20`.
- Image ID: `sha256:03fd667dd835ceed3cab286b7320ad2d51384372df1a38d66c90d14526b1015b`.
- Reconciliation branch: `feature/m5-kubernetes-deployment`.
- Pre-commit baseline: `dec93287bf930b2e983ef77a7d50de4ed191f228` (not a final reconciliation commit).

### Evidence and security boundaries

Local reconciliation evidence is retained outside Git under `M5-Common-Reconciliation-Evidence`; acceptance reference: `20261219-182522`. Actual Secret values, generated runtime manifests, kubeconfig and Terraform state must not be published. M4 and M5 remain independent. Host access is temporary and loopback-only. Current procedures are in [Kubernetes deployment](kubernetes-deployment.md). Earlier sections are historical, including old replica counts, namespace names and script names. Documentation acceptance, team equivalence and Git closure remain pending.
