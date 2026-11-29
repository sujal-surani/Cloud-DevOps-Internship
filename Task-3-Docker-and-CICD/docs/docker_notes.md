# Docker Notes & Architecture

## Containers vs. Virtual Machines
| Feature | Docker Containers | Virtual Machines (VMs) |
| :--- | :--- | :--- |
| **OS Layer** | Shares the host Linux kernel | Runs a full guest OS per VM |
| **Startup Time** | Milliseconds to seconds | Minutes |
| **Resource Footprint** | Lightweight (MBs) | Heavy (GBs) |
| **Portability** | Consistent across dev, staging, and prod | Heavier image snapshots |

## Docker Architecture Used in Task 3
- **Docker Client (`docker` CLI):** Sends build, pull, push, and run commands to the daemon.
- **Docker Daemon (`dockerd`):** Builds images and manages running containers, networks, and volumes on both the local machine and the AWS EC2 Ubuntu host.
- **Docker Registry (Docker Hub):** Stores versioned container images (`employee-web:v1`, `:latest`, `:<github-sha>`).
- **Base Image (`nginx:alpine`):** Minimal Linux distribution (~40 MB) serving the static Employee Management Web App on port `80`.

## Dockerfile Breakdown (`docker/Dockerfile`)
- `FROM nginx:alpine` — Lightweight official Nginx base image.
- `WORKDIR /usr/share/nginx/html` — Sets the web root directory.
- `RUN rm -rf ./*` — Clears default Nginx welcome files.
- `COPY app/ .` — Copies `index.html`, `styles.css`, and `app.js` into the image.
- `EXPOSE 80` — Documents the container listening port.
- `CMD ["nginx", "-g", "daemon off;"]` — Keeps Nginx running in the foreground.

## Multi-Container Setup (`docker/docker-compose.yml`)
- **`web` service:** Builds the Employee Management app container and maps host port `8080` to container port `80`.
- **`db` service:** Runs `postgres:16-alpine` with a persistent named volume (`pgdata`) for database storage.
- **`emp-network`:** Isolated bridge network connecting `web` and `db`.

## Useful Docker Commands
```bash
docker ps -a                     # List all containers
docker images                    # List local images
docker logs employee-web         # Inspect container logs
docker exec -it employee-web sh  # Open a shell inside the container
docker compose up -d --build     # Build and start multi-container stack
docker system prune -f           # Remove unused containers/images
```