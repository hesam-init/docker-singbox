# ═══════════════════════════════════════════════════════════════════════════════
# BASE STAGE - Common dependencies and configurations
# ═══════════════════════════════════════════════════════════════════════════════
FROM hub.atlantiscloud.ir/alpine:3.23 AS base

RUN echo "https://mirror.arvancloud.ir/alpine/v3.23/main" > /etc/apk/repositories && \
    echo "https://mirror.arvancloud.ir/alpine/v3.23/community" >> /etc/apk/repositories

RUN apk update
RUN apk add --no-cache openssh sing-box

RUN rm -rf /var/cache/apk/*

# ═══════════════════════════════════════════════════════════════════════════════
# Singbox STAGE - Proxy Server
# ═══════════════════════════════════════════════════════════════════════════════
FROM base AS singbox

EXPOSE 2080

RUN ln -s /usr/bin/sing-box /root/singbox

ENTRYPOINT ["/root/singbox"]
