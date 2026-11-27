# syntax=docker/dockerfile:1.7

# Pinned base: REA 6.10.1 requires Node ^22.23.4 || ^24.22.1 || >=26.12.1.
ARG NODE_VERSION=22.23.5
FROM node:${NODE_VERSION}-bookworm-slim AS base

ARG OPENCODE_VERSION=1.17.18
ARG REA_VERSION=6.10.1

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

# System tooling for Node, Python, Chromium (REA browser observation) and git.
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      bash ca-certificates curl git git-lfs gnupg jq less nano \
      openssh-client procps ripgrep fd-find \
      unzip zip xz-utils \
      python3 python3-dev python3-pip python3-venv pipx \
      build-essential pkg-config \
      chromium fonts-liberation fonts-noto-color-emoji \
 && ln -sf /usr/bin/fdfind /usr/local/bin/fd \
 && rm -rf /var/lib/apt/lists/*

# OpenCode (web server + CLI), REA (CLI + MCP server), and pnpm.
RUN npm install --global --no-audit --no-fund \
      "opencode-ai@${OPENCODE_VERSION}" \
      "rea-agents@${REA_VERSION}" \
      "pnpm@12.23.0" \
 && npm cache clean --force \
 && opencode --version \
 && rea --version

ENV HOME=/home/node \
    XDG_CONFIG_HOME=/home/node/.config \
    XDG_DATA_HOME=/home/node/.local/share \
    XDG_STATE_HOME=/home/node/.local/state \
    XDG_CACHE_HOME=/home/node/.cache \
    OPENCODE_DISABLE_AUTOUPDATE=true \
    REA_BROWSER_EXECUTABLE=/usr/bin/chromium \
    REA_BROWSER_NO_SANDBOX=true \
    CHROME_PATH=/usr/bin/chromium \
    PATH=/home/node/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

RUN mkdir -p \
      /home/node/.config/opencode \
      /home/node/.config/opencode/commands \
      /opt/opencode/skills \
      /home/node/.local/share/opencode \
      /home/node/.local/state/opencode \
      /home/node/.cache/opencode \
      /workspace \
 && chown -R node:node /home/node /workspace

# Global OpenCode configuration: REA MCP server + permissions + skill location.
COPY --chown=node:node config/opencode.json /home/node/.config/opencode/opencode.json
COPY --chown=node:node config/commands /home/node/.config/opencode/commands

# Preinstalled Reverse-Engineering-Anything skill (vendored from morluto/rea).
COPY --chown=node:node skill/reverse-engineer-anything /opt/opencode/skills/reverse-engineer-anything

# Install starter workspace dependencies once, then bake the whole starter in.
FROM base AS starter-deps
WORKDIR /src
COPY workspace/package.json workspace/package-lock.json ./
COPY workspace/apps/web/package.json apps/web/package.json
COPY workspace/apps/api/package.json apps/api/package.json
RUN npm ci --no-audit --no-fund
COPY workspace/ ./

FROM base AS final
COPY --from=starter-deps --chown=node:node /src /opt/rea-starter
COPY --chown=node:node scripts/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY --chown=node:node scripts/healthcheck.sh /usr/local/bin/healthcheck.sh
RUN chmod 0755 /usr/local/bin/entrypoint.sh /usr/local/bin/healthcheck.sh

USER node
WORKDIR /workspace
EXPOSE 4096 5173 3001 8000
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
