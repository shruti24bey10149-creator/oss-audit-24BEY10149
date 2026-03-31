# oss-audit-24BEY10149

**Open Source Software — Capstone Project**
**Student:** Shruti
**Registration Number:** 24BEY10149
**Chosen Software:** VLC Media Player

---

## About This Project

This repository contains five shell scripts written as part of The Open Source Audit capstone project for the Open Source Software (OSS NGMC) course. The scripts demonstrate practical Linux skills and relate directly to the analysis of VLC Media Player as an open-source project.

---

## Scripts Overview

| Script | Filename | Description |
|--------|----------|-------------|
| Script 1 | `script1_system_identity.sh` | Displays a system welcome screen with kernel, distro, user, uptime, and license info |
| Script 2 | `script2_package_inspector.sh` | Checks if VLC is installed, shows version info, and prints a philosophy note using a case statement |
| Script 3 | `script3_disk_auditor.sh` | Audits permissions and disk usage for key directories; checks VLC's installation footprint |
| Script 4 | `script4_log_analyzer.sh` | Reads a log file line by line, counts keyword matches, and shows the last 5 matching lines |
| Script 5 | `script5_manifesto_generator.sh` | Asks three interactive questions and generates a personalised open-source manifesto as a .txt file |

---

## How to Run Each Script on Linux

### Prerequisites
- A Linux system (Ubuntu, Debian, Fedora, or any major distribution)
- Bash shell (pre-installed on all Linux distributions)
- VLC installed for full Script 2 and Script 3 output: `sudo apt install vlc`

### Step 1: Clone the Repository
```bash
git clone https://github.com/<your-username>/oss-audit-24BEY10149.git
cd oss-audit-24BEY10149
```

### Step 2: Make Scripts Executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3: Run Each Script

**Script 1 — System Identity Report**
```bash
./script1_system_identity.sh
```
No arguments needed. Displays system information automatically.

**Script 2 — FOSS Package Inspector**
```bash
./script2_package_inspector.sh
```
No arguments needed. Checks for VLC by default. To check a different package, edit the `PACKAGE` variable on line 11.

**Script 3 — Disk and Permission Auditor**
```bash
./script3_disk_auditor.sh
```
No arguments needed. Audits `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/usr/lib`, and VLC directories.

**Script 4 — Log File Analyzer**
```bash
./script4_log_analyzer.sh /var/log/syslog error
```
Arguments:
- `$1` — Path to the log file (required)
- `$2` — Keyword to search for (optional, defaults to `error`)

Other examples:
```bash
./script4_log_analyzer.sh /var/log/syslog warning
./script4_log_analyzer.sh /var/log/kern.log fail
```

**Script 5 — Open Source Manifesto Generator**
```bash
./script5_manifesto_generator.sh
```
No arguments needed. The script will prompt you interactively for three answers. The generated manifesto is saved as `manifesto_<username>.txt` in the current directory.

---

## Dependencies

| Dependency | Purpose | Pre-installed? |
|------------|---------|----------------|
| `bash` | Shell interpreter | Yes, on all Linux |
| `uname`, `whoami`, `uptime`, `date` | System info commands | Yes |
| `dpkg` or `rpm` | Package manager query | Depends on distro |
| `grep`, `awk`, `cut`, `du`, `ls` | Text processing and file info | Yes |
| `vlc` | For full Script 2/3 output | Install with apt/dnf |

---

## Project Report

The full written report (Parts A–D) is submitted separately as a PDF on the VITyarthi portal.

---

*Open Source Software Course | VIT | 2026*
