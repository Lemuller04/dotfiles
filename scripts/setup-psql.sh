#!/usr/bin/env bash

# Exit on error
set -e

# Colors for flair
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}--- PostgreSQL Setup for CachyOS ---${NC}"

# 1. Initialize the Database Cluster
if [ ! -d "/var/lib/postgres/data/base" ]; then
    echo -e "${GREEN}[*] Initializing PostgreSQL cluster...${NC}"
    sudo -u postgres initdb -D /var/lib/postgres/data
else
    echo -e "${BLUE}[!] Data directory already initialized. Skipping.${NC}"
fi

# 2. Start and Enable Service
echo -e "${GREEN}[*] Enabling and starting PostgreSQL service...${NC}"
sudo systemctl enable --now postgresql

# 3. Create a User Role matching your Linux Username
# This allows you to run 'psql' without sudo or switching users.
echo -e "${GREEN}[*] Creating superuser role for $USER...${NC}"
# Check if user exists first to prevent errors
USER_EXISTS=$(sudo -u postgres psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='$USER'")

if [ "$USER_EXISTS" != "1" ]; then
    sudo -u postgres createuser --superuser "$USER"
    createdb "$USER"
    echo -e "${GREEN}[*] Role and default database '$USER' created.${NC}"
else
    echo -e "${BLUE}[!] Role '$USER' already exists.${NC}"
fi

# 4. Prompt for the 'postgres' superuser password
echo -e "${BLUE}--- SECURITY ---${NC}"
echo "It is recommended to set a password for the 'postgres' system role."
read -p "Would you like to set/change the 'postgres' password now? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    sudo -u postgres psql -c "\password postgres"
fi

# 5. Create .psql_history to save command history
if [ ! -f "$HOME/.psql_history" ]; then
    touch "$HOME/.psql_history"
    chmod 600 "$HOME/.psql_history"
fi

echo -e "${GREEN}--- Setup Complete! ---${NC}"
echo -e "You can now access your database by simply typing: ${BLUE}psql${NC}"
