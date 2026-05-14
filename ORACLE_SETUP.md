# Oracle Cloud Free Tier Minecraft Server Setup

Complete step-by-step guide to run Paper 1.21.1 server on Oracle Cloud (free, forever).

---

## STEP 1: Create Oracle Cloud Account

1. Go to https://www.oracle.com/cloud/free/
2. Click **"Start for free"** button
3. Enter your email and password
4. Fill out account details:
   - Full name
   - Company (can be personal)
   - Phone number
   - Country/Region
5. Complete **identity verification** (upload ID or use phone verification)
6. Add a payment method (won't be charged if you stay in free tier)
7. Confirm - you'll get instant access to Always Free resources

✅ You now have a free Oracle Cloud account with 24GB RAM instance available

---

## STEP 2: Create a Compute Instance

1. Log into [Oracle Cloud Console](https://console.oracle.com/)
2. Click the **hamburger menu** (top left) → **Compute** → **Instances**
3. Click **"Create Instance"**
4. Fill in the form:

   **Name:** `minecraft-server`
   
   **Image:** 
   - Canonical Ubuntu 22.04 (or latest LTS)
   
   **Shape:**
   - Click **"Change Shape"**
   - Select **Ampere** (ARM-based)
   - Choose **VM.Standard.A1.Flex** (4 OCPUs, 24GB RAM) ✅
   - This is always free
   
   **Virtual Cloud Network (VCN):**
   - Use default or create new
   
   **Public IP Address:**
   - ✅ Assign a public IPv4 address (needed for players to connect)
   
   **SSH Key:**
   - Download generated key OR use your own public key
   - **SAVE THIS FILE** - you'll need it to access the server
   
5. Click **"Create"** and wait 2-3 minutes for the instance to start

✅ Your compute instance is now running. Copy the **Public IP Address** shown.

---

## STEP 3: Connect to Your Instance via SSH

### On Mac/Linux/WSL:

```bash
# Replace with your downloaded key file and the IP from Step 2
chmod 600 /path/to/your/key.key
ssh -i /path/to/your/key.key ubuntu@YOUR_PUBLIC_IP
```

### On Windows (without WSL):

Use **PuTTY** or **Windows Terminal**:
```powershell
ssh -i C:\path\to\key.key ubuntu@YOUR_PUBLIC_IP
```

✅ You're now connected to your server remotely

---

## STEP 4: Open Minecraft Port on Firewall

Run these commands on the server:

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Open port 25565 (Minecraft default)
sudo firewall-cmd --permanent --add-port=25565/tcp
sudo firewall-cmd --permanent --add-port=25565/udp
sudo firewall-cmd --reload
```

Or in Oracle Console:
1. Go to **Networking** → **Virtual Cloud Networks**
2. Click your VCN
3. Click **Security Lists** → **Default Security List**
4. Click **"Add Ingress Rule"**
5. Add:
   - Protocol: TCP/UDP
   - Destination Port: 25565
   - Source: 0.0.0.0/0 (allow all)
6. Click **"Add Ingress Rule"**

✅ Port 25565 is now open

---

## STEP 5: Install Java

On your server terminal:

```bash
sudo apt install -y openjdk-21-jre-headless openjdk-21-jdk-headless
java -version  # Verify it worked
```

✅ Java 21 is installed

---

## STEP 6: Download & Run Paper Server

```bash
# Create minecraft directory
mkdir -p ~/minecraft-server
cd ~/minecraft-server

# Download Paper 1.21.1 (latest build)
wget https://api.papermc.io/v2/projects/paper/versions/1.21.1/builds/172/downloads/paper-1.21.1-172.jar

# Accept EULA
echo "eula=true" > eula.txt

# Create startup script
cat > start.sh << 'EOF'
#!/bin/bash
java -Xmx22G -Xms22G -XX:+UseG1GC -XX:+ParallelRefProcEnabled \
  -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions \
  -XX:G1NewCollectionHailOccupancyPercent=30 -XX:G1ReservePercent=20 \
  -XX:InitiatingHeapOccupancyPercent=20 -XX:G1HeapWastePercent=5 \
  -XX:G1MixedGCCountTarget=4 -XX:MaxTenuringThreshold=1 \
  -XX:SurvivorRatio=32 -XX:G1MixedGCLiveThresholdPercent=90 \
  -XX:G1RSetUpdatingPauseTimePercent=5 -XX:MaxMetaspaceSize=256M \
  -Dcom.mojang.eula.agree=true \
  -jar paper-1.21.1-172.jar nogui
EOF

chmod +x start.sh
```

✅ Paper server files are ready

---

## STEP 7: Start the Server

```bash
./start.sh
```

This will:
1. Generate world files
2. Create server.properties
3. Start the server
4. Show logs in real-time

First start takes 30-60 seconds. You'll see:
```
[Server thread/INFO]: Done (X.XXs)! For help, type "help"
```

✅ Server is running! Players can now connect to: `YOUR_PUBLIC_IP:25565`

---

## STEP 8: Keep Server Running (Background)

Stop server: Press `CTRL+C` in terminal

Run in background using **screen** or **tmux**:

```bash
# Install screen
sudo apt install -y screen

# Start in background
screen -S minecraft ./start.sh

# Detach: CTRL+A then D
# Reattach: screen -r minecraft
```

Or use this persistent script:

```bash
cat > run-persistent.sh << 'EOF'
#!/bin/bash
while true; do
    ./start.sh
    echo "Server crashed or stopped. Restarting in 10 seconds..."
    sleep 10
done
EOF

chmod +x run-persistent.sh
screen -S minecraft-server ./run-persistent.sh &
```

✅ Server stays running even if connection drops

---

## STEP 9: Connect from Minecraft Client

1. Open Minecraft Java Edition
2. Click **"Multiplayer"** → **"Add Server"**
3. Enter:
   - **Server Name:** `My Oracle Server`
   - **Server Address:** `YOUR_PUBLIC_IP` (from Step 2)
4. Click **"Done"** → **"Join Server"**

✅ You should see the world loading!

---

## STEP 10: Configure Server Settings

While server is running, modify these files:

**server.properties** (after first run):
```bash
nano server.properties
```

Important settings:
```
max-players=50          # Set your player limit
difficulty=hard         # Set difficulty
pvp=true               # Enable PvP
spawn-protection=0     # Disable spawn protection (optional)
view-distance=10       # Render distance (lower = better performance)
```

Save: `CTRL+X` → `Y` → `Enter`

Then restart server for changes to apply.

---

## STEP 11: Backup to GitHub (Optional)

Back on your local machine:

```bash
cd /workspaces/mc-server
git add -A
git commit -m "Add Oracle setup guide and server configs"
git push
```

To backup world data periodically:
```bash
# On server:
tar -czf world-backup.tar.gz world/
# Then download it locally
```

---

## TROUBLESHOOTING

**Can't connect to server?**
- Check firewall rule (Step 4) is open
- Verify IP address is correct
- Restart server: `CTRL+C` then `./start.sh`

**Server lagging?**
- Lower `view-distance` in server.properties
- Reduce `max-players`
- Check with: `top` command

**Server shuts down randomly?**
- Use `screen` to keep running (Step 8)
- Check server logs for errors

**Port 25565 already in use?**
- Kill process: `sudo lsof -i :25565` then `kill <PID>`

**Out of memory?**
- Reduce `-Xmx22G` in start.sh to lower value
- Or reduce max-players

---

## KEEP ACCOUNT ACTIVE

Oracle will deactivate free instances if unused for 7+ days. To stay active:
- Keep server running, OR
- Connect to console monthly, OR
- Set up a cron job to touch a file

```bash
# Auto-restart server if instance stops
crontab -e
# Add: 0 * * * * ~/minecraft-server/start.sh
```

---

## NEXT STEPS

✅ Server is live!
- Invite players with your IP address
- Add plugins to `plugins/` folder
- Modify `server.properties` for gameplay
- Set up backups to GitHub

Enjoy your free 25+ player Minecraft server! 🎮
