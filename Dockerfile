FROM nginx:latest
RUN mkdir -p /var/opt/nginx
COPY default.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
