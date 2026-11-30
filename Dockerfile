FROM ghcr.io/static-web-server/static-web-server:2.44.2-alpine
COPY .fly/sws.toml /etc/sws.toml
COPY public /srv/blog
EXPOSE 8080
CMD ["static-web-server", "--config-file", "/etc/sws.toml"]
