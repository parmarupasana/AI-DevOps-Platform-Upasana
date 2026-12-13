# Individual Environment Profile — Upasana Parmar

**Baseline:** 12–13 December 2026, M3 technical environment; refreshed for M3.10 using Builds #19 and #20 and verified uppercase Dockerfile configuration; final closure pending. This is an individual record, not shared configuration for the other member. Update it when the environment changes; retain historical evidence in [verification results](verification-results.md).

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

## 7. Related documentation

- [Common README](../README.md)
- [Project overview](project-overview.md)
- [Architecture](architecture.md)
- [Jenkins guide](jenkins-cicd.md)
- [Individual verification results](verification-results.md)
