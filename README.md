# Backup N8N from WSL to Windows OneDrive

A comprehensive backup solution for n8n workflows and PostgreSQL databases running in Docker containers on WSL2, with automated syncing to Windows OneDrive.

## 📋 Overview

This repository provides tools and documentation for backing up your n8n automation workflows and PostgreSQL database volumes. It's designed for users running n8n in Docker containers on WSL2 (Windows Subsystem for Linux) who want to maintain reliable backups synced to Windows OneDrive.

## ✨ Features

- **Docker Volume Backups**: Backup PostgreSQL and n8n data volumes using Alpine Linux containers
- **WSL to OneDrive Sync**: Automatically sync backups from WSL filesystem to Windows OneDrive
- **Scheduled Backups**: Automated monthly backups using cron
- **Migration Support**: Tools and guides for migrating from Railway or SQLite-based n8n installations
- **Restore Capabilities**: Complete restore procedures to recover from backups
- **Docker Compose Setup**: Pre-configured docker-compose.yaml for n8n with PostgreSQL
- **Makefile Commands**: Simple commands for common operations

## 🚀 Quick Start

### Prerequisites

- WSL2 (Windows Subsystem for Linux)
- Docker and Docker Compose installed in WSL
- Windows OneDrive configured
- Access to your n8n instance (local or remote)
- Python 3.13+ (optional, for validation scripts)

### Initial Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/rafaelgildin/n8n_backup.git
   cd n8n_backup
   ```

2. **Add and edit .env**
   ```bash
   cp .env.example .env
   # change the variables
   ```

3. **Create Docker volumes** (if they don't exist)
   ```bash
   make volumes/create
   ```

4. **Start the services**
   ```bash
   make docker/up
   ```

#### Optional Python Setup

1. **Setup Python env**
   ```bash
   make setup
   ```

2. **Validate Database connection**
   ```bash
   make validate-db
   ```

## 📖 Documentation

- **[Backup Docker Volumes](./docs/0_backup_docker.md)**: Complete guide for backing up Docker volumes and syncing to OneDrive
- **[Migration from Railway/SQLite](./docs/1_setup_backup_from_railway_and_sqlite.md)**: Step-by-step instructions for migrating n8n from Railway or SQLite to local PostgreSQL
- **[Schedule Monthly Backups](./docs/2_schedule_backup.md)**: Automate backups with cron scheduling

## 🔧 Usage

### Manual Backup

The easiest way to perform backups is using the commands documented in the [Backup Docker Guide](./docs/0_backup_docker.md).

### Automated Backup

Set up monthly automated backups using the [Scheduling Guide](./docs/2_schedule_backup.md).

### Makefile Commands

See available commands in [Makefile](Makefile):

## 🏗️ Project Structure

```
n8n_backup/
├── docker-compose.yaml                             # n8n and PostgreSQL service definitions
├── Makefile                                        # Common commands
├── README.md                                       # This file
├── scripts/
│   ├── scheduled_backup.sh                         # Automated backup script
│   └── validate_db_connection.py                   # Database connection validator
├── docs/                                           # Documentation
│   ├── 0_backup_docker.md                          # Docker volume backup guide
│   ├── 1_setup_backup_from_railway_and_sqlite.md   # Migration guide
│   └── 2_schedule_backup.md                        # Scheduling guide
└── data/
    └── backup/                                     # Local backup storage (gitignored)
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
