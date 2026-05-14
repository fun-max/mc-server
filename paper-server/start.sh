#!/bin/bash

# Minecraft Paper Server Startup Script
# Place this in ~/minecraft-server/ and run: ./start.sh

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
SERVER_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAR_FILE="paper-1.21.1-172.jar"
SERVER_JAR="$SERVER_DIR/$JAR_FILE"
EULA_FILE="$SERVER_DIR/eula.txt"

# JVM Arguments
# Adjust -Xmx and -Xms based on your available RAM:
# - For 24GB system: -Xmx22G -Xms22G (use 22GB, keep 2GB for OS)
# - For 16GB system: -Xmx14G -Xms14G
# - For 8GB system: -Xmx6G -Xms6G
# - For 4GB system: -Xmx2G -Xms2G

HEAP_SIZE="22G"

# Advanced GC settings for better performance
JVM_ARGS=(
    "-Xmx${HEAP_SIZE}"
    "-Xms${HEAP_SIZE}"
    "-XX:+UseG1GC"
    "-XX:+ParallelRefProcEnabled"
    "-XX:MaxGCPauseMillis=200"
    "-XX:+UnlockExperimentalVMOptions"
    "-XX:G1NewCollectionHailOccupancyPercent=30"
    "-XX:G1ReservePercent=20"
    "-XX:InitiatingHeapOccupancyPercent=20"
    "-XX:G1HeapWastePercent=5"
    "-XX:G1MixedGCCountTarget=4"
    "-XX:MaxTenuringThreshold=1"
    "-XX:SurvivorRatio=32"
    "-XX:G1MixedGCLiveThresholdPercent=90"
    "-XX:G1RSetUpdatingPauseTimePercent=5"
    "-XX:MaxMetaspaceSize=256M"
    "-Dcom.mojang.eula.agree=true"
)

# ============================================================
# STARTUP CHECKS
# ============================================================

echo -e "${YELLOW}================================${NC}"
echo -e "${YELLOW}Minecraft Paper Server Launcher${NC}"
echo -e "${YELLOW}================================${NC}"
echo ""

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo -e "${RED}❌ ERROR: Java is not installed${NC}"
    echo "Install Java 21 with: sudo apt install -y openjdk-21-jre-headless"
    exit 1
fi

JAVA_VERSION=$(java -version 2>&1 | head -1)
echo -e "${GREEN}✓ Java found: $JAVA_VERSION${NC}"

# Check if server JAR exists
if [ ! -f "$SERVER_JAR" ]; then
    echo -e "${RED}❌ ERROR: $JAR_FILE not found${NC}"
    echo "Download Paper server with:"
    echo "  cd $SERVER_DIR"
    echo "  wget https://api.papermc.io/v2/projects/paper/versions/1.21.1/builds/172/downloads/$JAR_FILE"
    exit 1
fi

echo -e "${GREEN}✓ Paper server JAR found${NC}"

# Check if EULA is accepted
if [ ! -f "$EULA_FILE" ] || ! grep -q "eula=true" "$EULA_FILE"; then
    echo -e "${RED}❌ ERROR: EULA not accepted${NC}"
    echo "Accept EULA by creating eula.txt with: echo 'eula=true' > $EULA_FILE"
    exit 1
fi

echo -e "${GREEN}✓ EULA accepted${NC}"

# Check available disk space
DISK_SPACE=$(df "$SERVER_DIR" | awk 'NR==2 {print $4}')
if [ "$DISK_SPACE" -lt 5242880 ]; then  # 5GB in KB
    echo -e "${YELLOW}⚠ WARNING: Low disk space ($(($DISK_SPACE / 1048576))GB free)${NC}"
fi

# Check available RAM
AVAILABLE_RAM=$(free -m | awk 'NR==2 {print $7}')
if [ "$AVAILABLE_RAM" -lt 4000 ]; then  # Less than 4GB
    echo -e "${YELLOW}⚠ WARNING: Low available RAM (${AVAILABLE_RAM}MB)${NC}"
fi

echo ""
echo -e "${YELLOW}Starting server in 3 seconds...${NC}"
echo -e "${YELLOW}Press CTRL+C to stop${NC}"
sleep 3

# ============================================================
# START SERVER
# ============================================================

cd "$SERVER_DIR"
echo -e "${GREEN}[$(date '+%Y-%m-%d %H:%M:%S')] Starting Paper server...${NC}"
echo ""

# Run server with JVM arguments
java "${JVM_ARGS[@]}" -jar "$SERVER_JAR" nogui

echo ""
echo -e "${YELLOW}[$(date '+%Y-%m-%d %H:%M:%S')] Server stopped${NC}"
