# 🔓 Post-Exploitation Enumeration Script

A powerful Bash script for **post-exploitation enumeration** on Linux systems, designed to help penetration testers and security researchers quickly gather critical system information after gaining initial access.

> ⚡ Fast, lightweight, and comprehensive — built for real-world pentesting and CTF challenges.

---

## 📖 Overview

After gaining initial access to a Linux target, the first step is always **enumeration**. This script automates the boring part — collecting system, network, user, and privilege information — so you can focus on finding the path to privilege escalation.

It's written in pure **Bash**, requires no external dependencies, and runs cleanly on any **Debian-based** Linux distribution.

---

## ✨ Features

| Category | What it collects |
|---|---|
| 🖥️ **System Info** | OS version, kernel, architecture, hostname, uptime, environment variables |
| 🌐 **Network Info** | Interfaces, IPs, routing table, DNS, ARP cache, active connections |
| 👤 **Users & Groups** | Local users, groups, UID/GID mappings, logged-in users, home directories |
| ⚙️ **Processes** | Running processes, command lines, parent-child relationships |
| 🔌 **Services & Ports** | Listening services, open ports, service banners |
| ⏰ **Cron Jobs** | System & user crontabs, `/etc/cron.*`, scheduled tasks |
| 🔑 **SSH** | `authorized_keys`, `known_hosts`, SSH configs, private keys |
| 🛡️ **SUID/SGID Binaries** | All SUID and SGID executables on the system |
| 📂 **World-Writable Directories** | Directories writable by everyone (potential privilege escalation vectors) |
| 📄 **Interesting Files** | Files with suspicious/interesting names (`password`, `backup`, `config`, `*.bak`, etc.) |
| ⚡ **Capabilities** | Linux capabilities (`getcap`), files with elevated privileges |
| 🪜 **Privilege Escalation Vectors** | `sudo -l`, writable `/etc/passwd`, PATH hijacking, kernel version checks |
| 🔐 **Potential Credentials** | Hardcoded credentials, config files, shell histories, env secrets |

---

## 🧰 Requirements

- **Bash** 4.0+
- Standard Linux utilities (`ps`, `ss`, `find`, `getcap`, `crontab`, etc.)
- No external dependencies — runs out of the box

---

## 🚀 Usage

```bash
# Clone the repository
git clone https://github.com/amirallah313/Postexplation_tools.git
cd NAME_REPO

# Make it executable
chmod +x script.sh

# Run it
./script.sh
```

### Optional: Save output to a file

```bash
./script.sh > enumeration_report.txt 2>&1
```

### Optional: Run and tee output

```bash
./script.sh | tee enumeration_report.txt
```

---

## 🧪 Tested On

- ✅ **Debian** 11 (Bullseye)
- ✅ **Debian** 12 (Bookworm)
- ✅ **Ubuntu** 20.04 LTS
- ✅ **Ubuntu** 22.04 LTS
- ✅ **Ubuntu** 24.04 LTS
- ✅ **Kali Linux** (rolling)

---

## 📸 Sample Output

```
============================================
   POST-EXPLOITATION ENUMERATION
============================================

[+] System Information
    Hostname : target-box
    Kernel   : 5.15.0-91-generic
    OS       : Ubuntu 22.04.3 LTS
    Arch     : x86_64

[+] Network Information
    Interface : eth0
    IP        : 10.10.14.23/24
    Gateway   : 10.10.14.1

[+] SUID Binaries
    /usr/bin/sudo
    /usr/bin/passwd
    /usr/bin/su
    ...

[+] World-Writable Directories
    /tmp
    /var/tmp
    /dev/shm
    ...
```

---

## 📁 Project Structure

```
.
├── script.sh          # Main enumeration script
├── README.md          # This file
└── LICENSE            # License file
```

---

## 🤝 Contributing

Contributions, bug reports, and feature requests are welcome!

1. Fork the repository
2. Create a new branch (`git checkout -b feature/new-check`)
3. Commit your changes (`git commit -am 'Add new check'`)
4. Push to the branch (`git push origin feature/new-check`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## ⭐ Support

If this script helped you, give it a **star** ⭐ — it really helps!

---

## 📬 Contact
- Telegram: [Telegram-channel](t.me/Mrelite_APT)
- GitHub: [@amirallah](https://github.com/amirallah313)
- Issues: [Open an issue](https://github.com/amirallah313/Postexplation_tools/issues)
</｜｜DSML｜｜ parameter>
</｜｜DSML｜｜ invoke>
</｜｜DSML｜｜ calls>
