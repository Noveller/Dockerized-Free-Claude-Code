FROM node:20-bookworm-slim

# System dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Free Claude Code (installs claude + uv + Python 3.14 via its script)
RUN curl -fsSL "https://github.com/Alishahryar1/free-claude-code/blob/main/scripts/install.sh?raw=1" | sh

# Disable admin loopback check — Docker network provides isolation
RUN sed -i 's/if not _is_loopback_host(client_host):/if False: # patched for Docker/' \
    $(find /root/.local -path "*/api/admin_routes.py")

# Add uv-managed tools to PATH (fcc-server, fcc-claude, Python 3.14, etc.)
ENV PATH="/root/.local/bin:$PATH"

WORKDIR /workspace

# Auto-start fcc-server on container launch, then drop into interactive bash
CMD nohup fcc-server >/var/log/fcc-server.log 2>&1 & exec bash
