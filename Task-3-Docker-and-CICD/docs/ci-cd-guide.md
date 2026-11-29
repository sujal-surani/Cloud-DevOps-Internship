# GitHub Actions CI/CD Pipeline Guide

## Pipeline Overview
Every push to the `main` branch (or manual trigger via `workflow_dispatch`) executes `.github/workflows/deploy.yml`, automating validation, image building, publishing, and live deployment to AWS EC2.

## Workflow Stages
### Job 1: `validate-build-push` (CI)
1. **Checkout Code:** Clones the repository using `actions/checkout@v4`.
2. **Validate Application Files:** Verifies that `index.html`, `styles.css`, `app.js`, and `Dockerfile` exist before building.
3. **Docker Hub Login:** Authenticates using `docker/login-action@v3` and GitHub Secrets.
4. **Build & Push:** Uses `docker/build-push-action@v6` to build from `./Task-3-Docker-and-CICD` and push two tags:
   * `<DOCKER_USERNAME>/employee-web:latest`
   * `<DOCKER_USERNAME>/employee-web:<github.sha>` (immutable version tag)

### Job 2: `deploy-to-ec2` (CD)
Runs only if `validate-build-push` succeeds (`needs: validate-build-push`).
1. **SSH Connection:** Connects to the AWS EC2 Ubuntu instance via `appleboy/ssh-action@v1.0.3`.
2. **Pull Latest Image:** Downloads `<DOCKER_USERNAME>/employee-web:latest`.
3. **Rollback Backup:** Tags the currently running container image as `:previous` before stopping and removing it.
4. **Start Updated Container:** Launches `employee-web` on port `80` with `--restart unless-stopped`.
5. **Verification:** Prints active container status (`docker ps`) to the GitHub Actions log.

## Security & GitHub Secrets
All sensitive credentials are stored in **Repository Settings → Secrets and variables → Actions** and never committed to Git:
* `DOCKER_USERNAME` — Docker Hub account username
* `DOCKER_PASSWORD` — Docker Hub Personal Access Token
* `EC2_HOST` — Public IP of the Terraform-provisioned EC2 instance
* `EC2_USER` — `ubuntu`
* `EC2_SSH_KEY` — Private ED25519 SSH key matching the AWS EC2 key pair