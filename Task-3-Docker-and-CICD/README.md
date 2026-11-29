# Task 3 — Docker Containerization, GitHub Actions CI/CD & Automated Application Deployment

**Internship Program:** Sumerix Global — Cloud Computing & DevOps Internship  
**Mini Project:** Containerized Employee Management Web Application  
**Docker Hub Repository:** `https://hub.docker.com/r/sujalsurani/employee-web`

---

## 1. Objective
Transform a manually deployed web application into an automated, containerized delivery pipeline. In this task, an **Employee Management Web Application** is packaged using Docker, tested locally as a multi-container stack with Docker Compose, published to Docker Hub, and automatically deployed to a Terraform-provisioned AWS EC2 Ubuntu instance via GitHub Actions on every push to `main`.

---

## 2. Architecture Overview
![CI/CD & AWS EC2 Deployment Architecture](diagrams/architecture-diagram.jpg)

1. **Developer** pushes code updates to the `main` branch of the GitHub repository.
2. **GitHub Actions (`validate-build-push`)** validates application files, builds the `nginx:alpine`-based Docker image, and pushes both `:latest` and `:<github.sha>` tags to **Docker Hub**.
3. **GitHub Actions (`deploy-to-ec2`)** connects to the **AWS EC2 (Ubuntu 24.04)** host over SSH, tags the currently running image as `:previous` for rollback safety, pulls the new `:latest` image, and restarts the `employee-web` container on port `80`.
4. **End Users** access the live updated application over HTTP (`http://<EC2_PUBLIC_IP>`).

---

## 3. Repository Structure

```text
Cloud-DevOps-Internship/
├── .github/
│   └── workflows/
│       └── deploy.yml                  # Automated CI/CD pipeline
└── Task-3-Docker-and-CICD/
    ├── app/
    │   ├── index.html                  # Employee Management UI
    │   ├── styles.css                  # Application styling
    │   └── app.js                      # Client-side employee CRUD logic
    ├── docker/
    │   ├── Dockerfile                  # Lightweight nginx:alpine container definition
    │   └── docker-compose.yml          # Multi-container web + PostgreSQL stack
    ├── terraform/
    │   ├── main.tf                     # AWS EC2, Security Group & SSH key pair
    │   ├── variables.tf                # Region configuration
    │   └── outputs.tf                  # Public IP & SSH command outputs
    ├── scripts/
    │   └── rollback.sh                 # Restores :previous container image on EC2
    ├── docs/
    │   ├── docker-notes.md             # Docker architecture & command notes
    │   ├── ci-cd-guide.md              # GitHub Actions & Secrets guide
    │   ├── deployment-guide.md         # Provisioning, deployment & rollback steps
    │   └── troubleshooting.md          # Issues encountered & resolutions
    ├── diagrams/
    │   └── architecture-diagram.jpg    # End-to-end CI/CD architecture diagram
    ├── screenshots/
    │   ├── 01-docker-install-verify.png
    │   ├── 02-nginx-container-live.png
    │   ├── 03-docker-compose-running.png
    │   ├── 04-employee-app-local.png
    │   ├── 05-docker-hub-repo.png
    │   ├── 06-github-actions-pipeline.png
    │   ├── 07-ec2-live-deployment.png
    │   └── 08-cicd-auto-update-v2.png
    ├── .dockerignore
    ├── Deployment_Report.pdf
    └── README.md
```

---

## 4. Tech Stack & Tools
- **Containerization:** Docker Engine, Docker Compose (`nginx:alpine`, `postgres:16-alpine`)
- **Container Registry:** Docker Hub
- **CI/CD Automation:** GitHub Actions (`actions/checkout@v4`, `docker/login-action@v3`, `docker/build-push-action@v6`, `appleboy/ssh-action@v1.0.3`)
- **Cloud & IaC:** AWS EC2 (Ubuntu 24.04 LTS `t2.micro`), Terraform
- **Security:** ED25519 SSH Key Pair, GitHub Repository Secrets

---

## 5. Quick Start

### Provision EC2 with Terraform
```bash
cd Task-3-Docker-and-CICD/terraform
terraform init
terraform apply -auto-approve
```

### Run Multi-Container Stack Locally
```bash
cd Task-3-Docker-and-CICD
docker compose -f docker/docker-compose.yml up -d --build
# Open http://localhost:8080
```

### Trigger Automated Deployment
Push any change under `Task-3-Docker-and-CICD/app/` or `Task-3-Docker-and-CICD/docker/` to `main`, or trigger manually from the **Actions** tab (`workflow_dispatch`).

### Rollback on EC2
```bash
./scripts/rollback.sh sujalsurani
```

---

## 6. Documentation & Evidence
- [Docker Notes & Architecture](docs/docker-notes.md)
- [GitHub Actions CI/CD Guide](docs/ci-cd-guide.md)
- [Deployment & Rollback Guide](docs/deployment-guide.md)
- [Troubleshooting & Lessons Learned](docs/troubleshooting.md)
- [Deployment Report (PDF)](Deployment_Report.pdf)