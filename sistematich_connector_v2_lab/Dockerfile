FROM ghcr.io/home-assistant/base:3.24
RUN apk add --no-cache bash ca-certificates curl jq caddy
RUN set -eu; \
    case "$(uname -m)" in \
      aarch64) ARCH=arm64; SHA=b577984c074b37547753266775915340caf31b43893d26f62093bec172b89ae9 ;; \
      x86_64) ARCH=amd64; SHA=0b11d07d65a43a66da5f9a883a8defe8aa5da0d69b4cfcf461601cd32cbf7657 ;; \
      *) exit 1 ;; \
    esac; \
    curl -fSL --retry 3 --connect-timeout 20 "https://github.com/cloudflare/cloudflared/releases/download/2026.12.1/cloudflared-linux-${ARCH}" -o /usr/local/bin/cloudflared; \
    echo "$SHA  /usr/local/bin/cloudflared" | sha256sum -c -; \
    chmod 755 /usr/local/bin/cloudflared
COPY Caddyfile /etc/sm-connector/Caddyfile
COPY run.sh /run.sh
RUN chmod 755 /run.sh && SM_HOSTNAME=sm-build-test.sistematich.com caddy validate --config /etc/sm-connector/Caddyfile --adapter caddyfile
CMD ["/run.sh"]
