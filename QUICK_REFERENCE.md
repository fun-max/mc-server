# Quick Reference Commands

## Connect to Server
```bash
ssh -i /path/to/key.key ubuntu@YOUR_PUBLIC_IP
```

## Start Server
```bash
cd ~/minecraft-server
./start.sh
```

## Run in Background (won't stop on disconnect)
```bash
screen -S minecraft ./start.sh
# Detach: CTRL+A then D
# Reattach: screen -r minecraft
```

## Stop Server
Press `CTRL+C` in terminal

## Edit Config
```bash
cd ~/minecraft-server
nano server.properties
# Edit then: CTRL+X → Y → Enter to save
```

## Check Server Status
```bash
# See if Java process is running
ps aux | grep java

# Check RAM usage
free -h

# Check disk usage
df -h
```

## View Live Logs
```bash
cd ~/minecraft-server
tail -f logs/latest.log
```

## Backup World
```bash
cd ~/minecraft-server
tar -czf world-backup.tar.gz world/
```

## See Who's Connected
```bash
# In game, type: /list
```

## Server Properties Quick Settings
```
max-players=50          # Max players (your limit)
difficulty=hard         # peaceful/easy/normal/hard
pvp=true               # true/false
spawn-protection=0     # Block radius to protect spawn (0=disabled)
view-distance=10       # 3-32, lower=better performance, higher=better view
```

## Common Issues

**Port not working?**
```bash
sudo firewall-cmd --permanent --add-port=25565/tcp
sudo firewall-cmd --reload
```

**Server crashes repeatedly?**
```bash
# Check logs for errors
tail -50 logs/latest.log

# Restart Java with more memory management
# Edit start.sh and adjust -Xmx value
```

**Out of RAM?**
```bash
# Check current usage
free -h

# In start.sh, reduce -Xmx22G to smaller value (e.g., -Xmx16G)
```

---

**Need help?** See [ORACLE_SETUP.md](ORACLE_SETUP.md) for full guide
