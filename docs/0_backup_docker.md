## Backup Docker Volumes

### Backup WSL to Windows OneDrive
```bash
# cd to root

# Stop containers
docker-compose down

# Backup postgres_railway_data
docker run --rm -v postgres_railway_data:/source -v $(pwd)/data/backup:/backup alpine tar -czf /backup/postgres_railway_backup.tar.gz -C /source .

# Backup n8n_postgres_railway_data
docker run --rm -v n8n_postgres_railway_data:/source -v $(pwd)/data/backup:/backup alpine tar -czf /backup/n8n_railway_backup.tar.gz -C /source .

# Start containers again
docker-compose up -d
```

### Copy to OneDrive

```bash
# Copy backups to OneDrive
export wsl_folder="data/backup"
export windows_folder="/mnt/c/Users/$USER/OneDrive/code/backup_wsl/backup_data"

# delete old backups
ls $windows_folder
rm -f $windows_folder/*.tar.gz

# copy new ones
cp $wsl_folder/postgres_railway_backup.tar.gz $windows_folder/
cp $wsl_folder/n8n_railway_backup.tar.gz $windows_folder/

# remove backups
rm -f $wsl_folder/*.tar.gz
```

## 🔄 Test Restore Windows to WSL 

```bash
# Stop and remove volumes
docker-compose down
docker volume rm postgres_railway_data n8n_postgres_railway_data

# Recreate volumes
docker volume create postgres_railway_data
docker volume create n8n_postgres_railway_data

# Copy from one drive to wsl
cp $windows_folder/postgres_railway_backup.tar.gz $wsl_folder/
cp $windows_folder/n8n_railway_backup.tar.gz $wsl_folder/

# Restore from backups
docker run --rm -v postgres_railway_data:/target -v $(pwd)/data/backup:/backup alpine tar -xzf /backup/postgres_railway_backup.tar.gz -C /target
docker run --rm -v n8n_postgres_railway_data:/target -v $(pwd)/data/backup:/backup alpine tar -xzf /backup/n8n_railway_backup.tar.gz -C /target

# Start containers
docker-compose up -d

# remove backups
rm -f $wsl_folder/*.tar.gz
```

Done! 🎉