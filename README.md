# Docker Task 3: Custom Nginx Image with Docker Compose

Done on an Ubuntu 24.04 VM (Oracle VirtualBox).

- Docker Hub image: https://hub.docker.com/r/vkeshwam1/custom-nginx
- Output screenshots: see [Docker Task 3 Screenshot.docx](Docker%20Task%203%20Screenshot.docx)

## Files
- `Dockerfile`: builds a custom nginx image on `nginx:latest` and creates `/var/opt/nginx`.
- `default.conf`: nginx config that serves files from `/var/opt/nginx`.
- `docker-compose.yml`: deploys the image on port 8085 and bind-mounts `./html` to `/var/opt/nginx`.
- `html/index.html`: the page that is served.

## Steps
1. Build: `docker build -t vkeshwam1/custom-nginx:1.0 .`
2. Deploy: `docker compose up -d`
3. Test: `curl localhost:8085`
4. Push: `docker login`, then `docker push vkeshwam1/custom-nginx:1.0`

Editing `html/index.html` on the host changes the served page right away, with no rebuild, because of the bind mount.
