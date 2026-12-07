# Replaces Zeabur's zbpack static build: the repo root is the site, served by Caddy on :8080.
# Caddyfile copied from the running image, minus Zeabur's proprietary `zeaburextension` directive.
FROM caddy:2.11.2 AS caddy

FROM busybox:1.37-glibc
WORKDIR /usr/share/caddy
COPY --from=caddy /usr/bin/caddy /usr/bin/caddy
COPY Caddyfile /etc/caddy/Caddyfile
COPY index.html privacy.html ./
COPY assets ./assets
EXPOSE 8080
ENTRYPOINT ["caddy"]
CMD ["run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]
