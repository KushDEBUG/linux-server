Here’s a polished **GitHub-ready README.md** with better structure, badges, and formatting:

---

# 📊 Server Stats Script

![Bash](https://img.shields.io/badge/Shell-Bash-green)
![Platform](https://img.shields.io/badge/Platform-Linux-blue)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

A lightweight Bash script to quickly monitor system performance and health directly from the terminal.

---

## 🚀 Overview

`server-stats.sh` provides a concise snapshot of your system, including CPU, memory, disk usage, running processes, and system activity.

Perfect for:

* 🔧 Sysadmins
* 🖥️ Developers
* ⚡ Quick server diagnostics

---

## ✨ Features

* 🧠 **CPU Usage** – Real-time CPU utilization
* 💾 **Memory Stats** – Total, used, and free memory with percentages
* 📦 **Disk Usage** – Aggregated disk usage
* 🔝 **Top Processes**

  * Top 5 by CPU
  * Top 5 by Memory
* 🖥️ **System Info**

  * OS version
  * Uptime
  * Load averages
* 👥 **User Activity**

  * Logged-in users
  * Recent failed login attempts

---

## 📂 Project Structure

```
.
├── server-stats.sh
└── README.md
```

---

## ⚙️ Requirements

Make sure your system has:

* Bash shell
* `top`, `free`, `df`, `ps`
* `awk`, `grep`
* `lsb_release`
* `uptime`, `who`
* `lastb` *(requires sudo)*

---

## 🛠️ Installation

Clone the repository:

```bash
git clone https://github.com/your-username/server-stats.git
cd server-stats
```

Make the script executable:

```bash
chmod +x server-stats.sh
```

---

## ▶️ Usage

Run the script:

```bash
./server-stats.sh
```

For full functionality (failed login attempts):

```bash
sudo ./server-stats.sh
```

---

## 📸 Sample Output

```bash
Total CPU Usage: 18.7%

Total: 7.68GB | Used: 2.95GB (38.4%) | Free: 4.73GB (61.6%)

Filesystem      Size  Used Avail Use%
total           50G   20G   28G   42%

Top 5 Processes by CPU Usage:
-----------------------------------
USER       PID %CPU COMMAND
root      1234 22.1 python

PID   %MEM   RSS   COMMAND
2345  12.3  250000 chrome

--- System Report ---

OS Version:
Ubuntu 22.04 LTS

Uptime:
up 3 hours, 10 minutes

Load Average (1, 5, 15 min):
 0.45, 0.30, 0.25

Currently Logged-in Users:
user1 pts/0

Recent Failed Login Attempts:
...
```

---

## 🔐 Permissions

Some features require elevated privileges:

* `lastb` (failed login attempts)

Run with:

```bash
sudo ./server-stats.sh
```

---

## 🧩 Customization

You can easily extend the script to include:

* Network stats (`netstat`, `ss`)
* Docker/container stats
* Alerts & logging
* Cron-based monitoring

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repo
2. Create a new branch
3. Make your changes
4. Submit a pull request 🚀

---

## 📜 License

This project is licensed under the MIT License.

---

## ⭐ Support

If you find this useful, consider giving it a ⭐ on GitHub!

---

If you want, I can also:

* Generate a **repo name + description**
* Add **GitHub Actions CI**
* Or make it look like a **top-tier trending repo** (with gifs, banners, etc.)
PROJECT URL: https://roadmap.sh/projects/server-stats
