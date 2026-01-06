## Commands

### Dump Railway Postgres and setup locally

```bash

# Dump Postgres from railway
pg_dump "postgresql://user:password@host.railway.app:port/database" -Fc -f railway_backup.dump

# Create volume
docker volume create postgres_railway_data

# Start postgres container
docker-compose up -d postgres-railway

# Restore Dump in new postgres
PGPASSWORD="postgrespassword" pg_restore \
  -h localhost \
  -p 5434 \
  -U postgres \
  -d railway \
  -v \
  railway_backup.dump
```

- Change DB version
```bash
PGPASSWORD="postgrespassword" psql -h localhost -p 5434 -U postgres -d railway << 'EOF'
-- Refresh the collation version
ALTER DATABASE railway REFRESH COLLATION VERSION;

-- Reindex all databases to be safe
REINDEX DATABASE railway;

\q
EOF
```

### Start n8n container
```bash
# Setup volumes
docker volume create n8n_postgres_railway_data

# Start the service
docker-compose up -d
```

### Migrate Credentials 

#### From SQlite
```bash
# access docker container

# export credentials
n8n export:credentials --all --decrypted --output=decrypted_credentials.json

# copy to local machine
docker cp n8n-sqlite:/home/node/decrypted_credentials.json ./decrypted_credentials.json

# copy to new n8n container 
docker cp decrypted_credentials.json n8n-postgres-railway:/tmp/decrypted_credentials.json

# import it
n8n import:credentials --input=/tmp/decrypted_credentials.json
```

#### From Railway

```bash
# Export credentials from Railway and save locally
railway ssh --project=YOUR_PROJECT \
  --environment=YOUR_ENVIRONMENT_ID \
  --service=YOUR_SERVICE_ID \
  -- n8n export:credentials --all --decrypted --output=/tmp/decrypted_credentials.json && \
  cat /tmp/decrypted_credentials.json > railway_decrypted_credentials.json

# copy to new n8n container 
docker cp railway_decrypted_credentials.json n8n-postgres-railway:/tmp/railway_decrypted_credentials.json

# import it
n8n import:credentials --input=/tmp/railway_decrypted_credentials.json
```
