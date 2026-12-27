# MinIO Standalone

Single-node MinIO (S3-compatible object storage) with Docker Compose.

## Structure

```
minio-standalone/
├── compose.yaml
├── .env.example
├── Makefile
└── README.md
```

## Run

```bash
make up          # creates .env and ./data, starts MinIO
```

Edit `.env` first and set a strong `MINIO_ROOT_PASSWORD` (min 8 characters).
Then run `make restart` if it was already started.

| Service     | URL                    |
|-------------|------------------------|
| S3 API      | http://localhost:9000  |
| Web console | http://localhost:9001  |

## Commands

```bash
make ps       # container status
make health   # healthy / unhealthy
make logs     # follow logs
make down     # stop
```

## Podman

```bash
make up COMPOSE="podman compose"
```

The `:Z` on the data volume handles SELinux labels.

## Test with mc

```bash
docker exec file-storage mc alias set local http://localhost:9000 "$MINIO_ROOT_USER" "$MINIO_ROOT_PASSWORD"
docker exec file-storage mc mb local/test-bucket
docker exec file-storage mc ls local
```

## Notes

- Image is pinned via `MINIO_IMAGE`. Update the tag when you want to upgrade.
- Healthcheck uses `mc ready local` because newer MinIO images do not ship `curl`.
- For anything public, put it behind a reverse proxy with TLS.
- Create separate access keys per app instead of using the root user.
