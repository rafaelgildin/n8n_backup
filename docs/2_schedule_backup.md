# Schedule Monthly Backup

## Setup

```bash
# Make script executable
chmod +x scripts/scheduled_backup.sh

# Test running it
./scripts/scheduled_backup.sh

# Add to crontab
PROJECT_DIR=$(pwd)
(crontab -l 2>/dev/null; echo "0 2 1 * * $PROJECT_DIR/scripts/scheduled_backup.sh") | crontab -

# Verify it was added
crontab -l
```

## Others

### Start Cron

```bash
sudo service cron start
```

### Check Status
```bash
sudo service cron status

```

### Check Logs

```bash
cat data/backup/backup.log
```

### Remove

#### Automatically
```bash
crontab -l | grep -v "scheduled_backup" | crontab -
```

#### Manually

```bash
# open Crontab editor
crontab -e

# remove line (manually)

# Check it
crontab -l
```
