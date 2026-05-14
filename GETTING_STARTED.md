# Getting Started - Choose Your Path

Welcome! Here's how to use this repository based on where you are:

---

## 🆕 First Time Setup? START HERE

### Path 1: Using Oracle Cloud Free (Recommended - 25+ players)

This is the **best free option** for a public server with 25+ player support.

**Timeline:** 20-30 minutes  
**Cost:** $0 forever  
**Players:** 25-50+  
**Uptime:** 24/7

👉 **Read:** [ORACLE_SETUP.md](ORACLE_SETUP.md)

---

### Path 2: Local Machine (If you have one running 24/7)

Run server on your own PC/server at home.

**Timeline:** 10 minutes  
**Cost:** Electricity only  
**Players:** Depends on your hardware  
**Uptime:** As long as your machine is on

📖 Steps:
1. Install Java 21: `sudo apt install -y openjdk-21-jre-headless`
2. Download Paper: `wget https://api.papermc.io/v2/projects/paper/versions/1.21.1/builds/172/downloads/paper-1.21.1-172.jar`
3. Accept EULA: `echo "eula=true" > eula.txt`
4. Run server: `./paper-server/start.sh`

---

### Path 3: Free Managed Hosting (Easiest, but limited)

Use services like **Aternos** or **Minehut** if you want it super easy but with limitations.

⚠️ **Limitations:**
- 20 player limit (usually)
- Server stops after 30 mins idle
- Limited storage
- Less control

These are easier than Oracle but have trade-offs.

---

## ✅ Already Have Oracle Cloud Instance?

Jump straight to: [QUICK_REFERENCE.md](QUICK_REFERENCE.md)

This has all the commands you need.

---

## 📁 Repository Contents

```
├── README.md                      ← Project overview
├── ORACLE_SETUP.md               ← Step-by-step Oracle setup (MAIN GUIDE)
├── QUICK_REFERENCE.md            ← Command cheat sheet
├── GETTING_STARTED.md            ← This file
├── server.properties.template    ← Configuration template
├── .gitignore                    ← Don't commit large server files
└── paper-server/
    ├── start.sh                  ← Startup script
    ├── eula.txt                  ← EULA acceptance
    └── (server files generated on first run)
```

---

## 🎯 Next Steps

1. **Decide your hosting:**
   - Oracle Cloud (best free option) → Read [ORACLE_SETUP.md](ORACLE_SETUP.md)
   - Local machine → Install Java + run `start.sh`
   - Managed hosting → Use Aternos/Minehut instead

2. **Create Oracle account** (if going that route)
   - [ORACLE_SETUP.md - Step 1](ORACLE_SETUP.md#step-1-create-oracle-cloud-account)

3. **Set up instance** 
   - [ORACLE_SETUP.md - Steps 2-7](ORACLE_SETUP.md#step-2-create-a-compute-instance)

4. **Configure & customize**
   - Edit `server.properties` for gameplay settings
   - Add plugins to `plugins/` folder
   - Invite players with your IP

---

## ❓ Quick Questions

**Q: Which option should I choose?**  
A: Oracle Cloud - it's free forever, no limits, and supports 25+ players.

**Q: Can I change my mind later?**  
A: Yes! Your world data stays the same. Just download it and move to different hosting.

**Q: How do I invite friends?**  
A: Give them your server's public IP address. They add it in Minecraft → Multiplayer → Add Server.

**Q: What if something goes wrong?**  
A: Check [ORACLE_SETUP.md - Troubleshooting](ORACLE_SETUP.md#troubleshooting)

---

## 🚀 Let's Go!

Choose your path above and get started!

**Most popular:** [Oracle Cloud Setup Guide](ORACLE_SETUP.md) ⭐
