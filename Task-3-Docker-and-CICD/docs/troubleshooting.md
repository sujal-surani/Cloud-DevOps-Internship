# Troubleshooting & Lessons Learned

## 1. GitHub Actions Did Not Trigger on Push
- **Symptom:** Changes pushed to `main` did not start a workflow run.
- **Cause:** Path filters in `on.push.paths` are exact and case-sensitive; editing files outside the declared paths or having a branch mismatch prevents the workflow from triggering.
- **Fix:** Verified exact folder paths (`Task-3-Docker-and-CICD/app/**`), confirmed the branch was `main`, and included `workflow_dispatch:` for manual runs.

## 2. Pipeline Passed, but EC2 Still Served `v1.0`
- **Symptom:** Both CI and CD jobs succeeded with green checkmarks, yet `http://<EC2_PUBLIC_IP>` continued displaying `v1.0 — Dockerized`.
- **Cause:** Image repository name mismatch inside `.github/workflows/deploy.yml` — the build job pushed `<DOCKER_USERNAME>/employee-app:latest`, while the EC2 deploy job pulled `<DOCKER_USERNAME>/employee-web:latest` (which still held the manually pushed `v1.0` image).
- **Fix:** Standardized both jobs to use `<DOCKER_USERNAME>/employee-web:latest`, re-ran the pipeline, and verified `v2.0 — Auto-Deployed via CI/CD` live on EC2.

## 3. Browser Showing Stale Content After Deployment
- **Symptom:** `curl http://<EC2_PUBLIC_IP>` returned updated HTML, but the browser still showed the previous version.
- **Cause:** Browser static asset caching.
- **Fix:** Performed a hard refresh (`Ctrl+Shift+R`) or verified in an Incognito window.
