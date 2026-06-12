# fcc-dev — Dockerized Free Claude Code

A ready-to-use Docker environment for [Free Claude Code (fcc)](https://github.com/Alishahryar1/free-claude-code). Comes with Node.js, Python, and an auto-starting `fcc-server`.

## Quick start

```bash
make up       # build and start the container
make shell    # open a shell inside
make down     # stop the container
```

`fcc-server` starts automatically when the container boots — no manual steps needed.

## fcc admin UI

| URL | Description |
|---|---|
| `localhost:8082/admin` | fcc-server on the **host** (if running there) |
| `localhost:8083/admin` | fcc-server inside the **container** |

Port 8083 on the host maps to port 8082 inside the container. The loopback check is disabled in the container so the admin UI is reachable from the host.

## Available commands

| Command | Description |
|---|---|
| `make up` | Start the container in background |
| `make down` | Stop the container |
| `make restart` | Restart the container |
| `make rebuild` | Rebuild the image and start the container |
| `make shell` | Open an interactive bash session |
| `make logs` | Tail Docker logs |
| `make fcc-logs` | Tail fcc-server logs from inside the container |
| `make status` | Show container status and ports |

## Project layout

```
.
├── Dockerfile          # Image: node:20 + fcc-server + fcc-claude
├── docker-compose.yml  # Port mapping (8083→8082), project mount, claude-cache volume
├── Makefile            # Container management commands
└── README.md
```

## Notes

- The working directory is mounted at `/workspace` — edits on the host are reflected instantly inside the container.
- Claude Code cache is persisted in a Docker volume (`claude-cache`) so authentication survives image rebuilds.
- The loopback check on fcc-server is patched out — Docker bridge networking provides the isolation boundary.
- If fcc-server crashes, check `make fcc-logs`.
