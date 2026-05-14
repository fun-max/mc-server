# Minecraft Paper Server - Oracle Cloud Free Tier

A **completely free** Minecraft 1.21.1 Paper server setup using **Oracle Cloud Always Free** resources (24GB RAM, unlimited uptime).

## 📋 Quick Start

**New to Oracle Cloud?**
- Read [ORACLE_SETUP.md](ORACLE_SETUP.md) for complete step-by-step guide
- Takes ~20-30 minutes to set up

**Already have an Oracle instance?**
- See [QUICK_REFERENCE.md](QUICK_REFERENCE.md) for command cheat sheet

## 🚀 What You Get

✅ **24GB RAM** - supports 25-50+ players  
✅ **24/7 Uptime** - server runs forever (no idle shutdown)  
✅ **Free Forever** - no time limits, no credit card charges  
✅ **Full Control** - Paper 1.21.1, no forced updates  
✅ **No Plugin Limits** - run any plugins you want  

## 📊 System Requirements

- **Processor:** 4 ARM vCPUs (Ampere)
- **RAM:** 24GB
- **Storage:** 200GB
- **Network:** Unlimited bandwidth (within fair use)

All provided free by Oracle Cloud.

## 🎮 How to Connect

1. Create your Oracle Cloud free account ([instructions](ORACLE_SETUP.md#step-1-create-oracle-cloud-account))
2. Set up compute instance ([instructions](ORACLE_SETUP.md#step-2-create-a-compute-instance))
3. Run the server ([instructions](ORACLE_SETUP.md#step-5-download--run-paper-server))
4. Players join with: `YOUR_PUBLIC_IP:25565`

## 📁 Project Structure

```
mc-server/
├── README.md                  # This file
├── ORACLE_SETUP.md           # Full setup guide (START HERE)
├── QUICK_REFERENCE.md        # Command cheat sheet
├── paper-server/
│   ├── eula.txt              # Minecraft EULA acceptance
│   ├── server.properties     # Server config (generated on first run)
│   ├── paper-1.21.1-*.jar    # Paper server JAR (download yourself)
│   └── world/                # World data (generated on first run)
└── plugins/                  # Add .jar files here
```

## ⚙️ Configuration

Edit `server.properties` to customize:

```properties
max-players=50              # Number of players (default: 20)
difficulty=hard            # Difficulty: peaceful/easy/normal/hard
pvp=true                   # Enable/disable PvP
spawn-protection=0         # Spawn protection radius (0=disabled)
view-distance=10           # Render distance (3-32)
enable-command-block=false # Command blocks
```

After editing, restart the server for changes to apply.

## 🔧 Common Commands

```bash
# Start server
./start.sh

# Run in background (keep running if you disconnect)
screen -S minecraft ./start.sh

# Stop server
# Press CTRL+C in the terminal

# View server logs
tail -f logs/latest.log

# Check system resources
free -h     # Memory usage
df -h       # Disk usage
```

Full reference: [QUICK_REFERENCE.md](QUICK_REFERENCE.md)

## 🛠️ Add Plugins

1. Download `.jar` plugin files
2. Place in `plugins/` folder
3. Restart server: `CTRL+C` then `./start.sh`

Popular plugins:
- **EssentialsX** - Server management
- **LiteBans** - Anti-grief
- **Citizens** - Custom NPCs
- **WorldEdit** - Terrain editing
- **Vault** - Economy plugin

## 💾 Backups

```bash
# Backup world to .tar.gz
cd ~/minecraft-server
tar -czf world-backup.tar.gz world/

# Back up to GitHub (from local machine)
git add -A
git commit -m "World backup"
git push
```

## 🚨 Troubleshooting

**Can't connect to server?**
- Verify firewall rules are open (port 25565)
- Check server is running: `ps aux | grep java`
- Verify players have correct IP address

**Server lagging?**
- Lower `view-distance` in server.properties
- Reduce `max-players`
- Check RAM: `free -h`

**Server crashes on startup?**
- Check Java is installed: `java -version`
- Check EULA accepted: `cat eula.txt` (should say `eula=true`)
- See logs: `tail -50 logs/latest.log`

**Forgot your IP address?**
- Log into Oracle Console → Compute → Instances
- Copy "Public IP Address" from instance details

## 📖 Full Guide

For detailed setup instructions with screenshots, see: **[ORACLE_SETUP.md](ORACLE_SETUP.md)**

## 💡 Tips

- Keep Oracle account active (log in monthly or keep server running)
- Use `screen` to run server in background (won't stop on disconnect)
- Regularly backup your world to GitHub
- Monitor disk usage with `df -h`
- Keep view-distance reasonable for performance

## ❓ FAQ

**Q: Is this really free?**  
A: Yes! Oracle Cloud Always Free tier never expires or charges you.

**Q: Can I run mods?**  
A: Only plugins with Paper servers (no Forge/Fabric mods). Paper is compatible with Spigot plugins.

**Q: How many players can it handle?**  
A: Typically 25-50+ depending on mods/plugins and view-distance. 24GB RAM is plenty.

**Q: What if Oracle shuts down my instance?**  
A: They deactivate after 7+ days of no use. Keep server running or log in monthly.

**Q: Can I use a custom domain?**  
A: Yes! Use a dynamic DNS service or point a domain to your public IP.

---

**Need help?** Start with [ORACLE_SETUP.md](ORACLE_SETUP.md) or check [QUICK_REFERENCE.md](QUICK_REFERENCE.md)
