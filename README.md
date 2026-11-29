# Cloud Computing & DevOps Internship

A hands-on DevOps & Cloud Engineering portfolio documenting the progressive build of an **Enterprise Cloud-Native Web Application Deployment Platform** 

---

## Internship Roadmap & Progress

| Task | Module | Key Technologies | Status |
| :--- | :--- | :--- | :--- |
| **Task 1** | [Linux, Networking & Git](./Task-1-Linux-and-Git/) | Ubuntu Linux, Bash Scripting, SSH, Git, GitHub | Completed |
| **Task 2** | [AWS Cloud Infrastructure](./Task-2-AWS-Infrastructure/) | AWS IAM, VPC, Subnets, EC2, Security Groups, Nginx, S3, CloudWatch | Completed |
| **Task 3** | [Docker Containerization & GitHub Actions CI/CD](./Task-3-Docker-and-CICD/) | Docker, Docker Compose, Docker Hub, GitHub Actions, Terraform, AWS EC2 | Completed |
---

## Completed Tasks Overview

### Task 1 — Linux, Networking & Git
- Configured Ubuntu Linux development environment, SSH authentication, and Git workflows.
- Built Bash automation scripts (`project_setup.sh`, `deploy.sh`) for environment initialization and deployments.
- Documented setup procedures, troubleshooting notes, and CLI verification screenshots.
- **Directory:** [`Task-1-Linux-and-Git/`](./Task-1-Linux-and-Git/)

### Task 2 — AWS Cloud Infrastructure
- Architected a secure AWS environment using IAM least-privilege users, custom VPC, public/private subnets, Internet Gateway, and Route Tables.
- Provisioned and configured an Ubuntu EC2 web server running Nginx, hosted a versioned S3 static site, and set up CloudWatch dashboards and alarms.
- Delivered architecture diagrams, cost estimation, and a full `Infrastructure_Report.pdf`.
- **Directory:** [`Task-2-AWS-Infrastructure/`](./Task-2-AWS-Infrastructure/)

### Task 3 — Docker Containerization & GitHub Actions CI/CD
- Containerized the **Employee Management Web Application** using a lightweight `nginx:alpine` Dockerfile and multi-container `docker-compose.yml` (Web + PostgreSQL).
- Provisioned the target AWS EC2 Ubuntu 24.04 server and ED25519 SSH key pair using **Terraform**.
- Built an automated **GitHub Actions CI/CD pipeline** (`.github/workflows/deploy.yml`) that validates code, builds and pushes versioned images (`:latest` and `:<sha>`) to **Docker Hub**, and deploys to EC2 via SSH with automatic `:previous` rollback tagging.
- Included rollback automation (`scripts/rollback.sh`), architecture diagram, full documentation, 8 verification screenshots, and `Deployment_Report.pdf`.
- **Directory:** [`Task-3-Docker-and-CICD/`](./Task-3-Docker-and-CICD/)

---

## Repository Structure

```text
Cloud-DevOps-Internship/
├── .github/
│   └── workflows/
│       └── deploy.yml                # GitHub Actions CI/CD pipeline (Task 3)
├── Task-1-Linux-and-Git/
│   ├── docs/
│   ├── scripts/
│   ├── screenshots/
│   └── README.md
├── Task-2-AWS-Infrastructure/
│   ├── diagrams/
│   ├── docs/
│   ├── scripts/
│   ├── screenshots/
│   ├── Infrastructure_Report.pdf
│   └── README.md
├── Task-3-Docker-and-CICD/
│   ├── app/                          # Employee Management Web Application
│   ├── docker/                       # Dockerfile & docker-compose.yml
│   ├── terraform/                    # EC2 & Security Group IaC
│   ├── scripts/                      # Rollback automation script
│   ├── docs/                         # Docker, CI/CD, Deployment & Troubleshooting guides
│   ├── diagrams/                     # CI/CD Architecture Diagram
│   ├── screenshots/                  # 8 end-to-end verification screenshots
│   ├── Deployment_Report.pdf
│   └── README.md
├── .gitignore
└── README.md
```

---

## Core Tech Stack

- **OS & Scripting:** Ubuntu Linux, Bash
- **Cloud & IaC:** AWS (IAM, VPC, EC2, S3, CloudWatch), Terraform
- **Containers:** Docker Engine, Docker Compose, Docker Hub, Nginx
- **CI/CD & Version Control:** Git, GitHub, GitHub Actions

---

## Author

**Sujal Surani**  
