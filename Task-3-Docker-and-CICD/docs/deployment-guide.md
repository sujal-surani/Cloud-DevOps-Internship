# Deployment & Rollback Guide

## 1. Infrastructure Provisioning (Terraform)
The AWS EC2 host is provisioned using `Task-3-Docker-and-CICD/terraform/`:
- Generates/registers an ED25519 SSH key pair (`aws_key_pair`).
- Creates Security Group `task3-docker-ec2-sg` allowing inbound TCP ports `22` (SSH), `80` (HTTP), and `8080` (testing).
- Launches an Ubuntu 24.04 LTS `t2.micro` EC2 instance.

```bash
cd Task-3-Docker-and-CICD/terraform
terraform init
terraform apply -auto-approve
```

## 2. One-Time EC2 Server Setup
SSH into the provisioned EC2 instance and install Docker:

```bash
sudo apt update && sudo apt install -y docker.io docker-compose-v2
sudo usermod -aG docker $USER
newgrp docker
```

## 3. Automated Deployment (Production Flow)
1. Modify application code inside `Task-3-Docker-and-CICD/app/`.
2. Commit and push to `main`:

```bash
git add .
git commit -m "Update application"
git push origin main
```

3. Monitor execution under the **GitHub Actions** tab.
4. Verify the live application at `http://<EC2_PUBLIC_IP>`.

## 4. Rollback Procedure
If a newly deployed container introduces a bug, SSH into EC2 and run `scripts/rollback.sh` to restore the `:previous` image tagged automatically before deployment:

```bash
./rollback.sh <DOCKER_USERNAME>
```