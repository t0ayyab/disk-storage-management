# System Services and Processes Lab

**Date:** 2026-06-13
**Project:** 13 – System Services and Processes
**Certification Objective:** CompTIA A+ 220-1202 1.6 / Linux+ XK0-006 1.3

---

## Project Overview

This project focused on Linux processes, background jobs, process priority, and system services. I practiced using commands such as `ps`, `top`, `htop`, `jobs`, `kill`, `nice`, `renice`, and `systemctl`.

I also created a Bash script that lists running services and saves the output into a timestamped log file.

---

## What is a Process?

A process is a running program on a Linux system.

Examples:

* Terminal shell
* SSH server
* fail2ban service
* sleep command
* background jobs

Every process has a PID, which stands for Process ID.

---

## Process Commands Practiced

| Command       | Purpose                                        |
| ------------- | ---------------------------------------------- |
| `ps aux`      | Shows running processes                        |
| `top`         | Live process and resource monitor              |
| `htop`        | Interactive process viewer                     |
| `sleep 300 &` | Starts a background process                    |
| `jobs`        | Shows background jobs                          |
| `kill %1`     | Kills a background job by job number           |
| `pkill sleep` | Kills processes by name                        |
| `nice`        | Starts a process with changed priority         |
| `renice`      | Changes priority of an already running process |

---

## Background Job Practice

I started a safe background process using:

```bash
sleep 300 &
```

Then I checked it using:

```bash
jobs
ps aux | grep sleep
```

The system showed the `sleep` process running in the background.

Then I terminated it using:

```bash
kill %2
```

I also used:

```bash
pkill sleep
```

to safely remove any remaining sleep processes.

---

## nice and renice Practice

I started a process with lower priority using:

```bash
nice -n 10 sleep 300 &
```

Then I checked the process priority using:

```bash
ps -o pid,ni,comm | grep sleep
```

Example result:

```text
8155  10 sleep
```

This means the `sleep` process had a nice value of `10`.

To change the priority of a running process, the correct command format is:

```bash
renice -n 5 -p 8155
```

In my practice, I learned that `PID_HERE` must be replaced with the real process ID.

---

## System Services Practiced

I checked the status of three services using `systemctl`:

```bash
systemctl status ssh --no-pager
systemctl status fail2ban --no-pager
systemctl status ufw --no-pager
```

---

## Service Status Results

| Service    | Status   | Meaning                               |
| ---------- | -------- | ------------------------------------- |
| `ssh`      | active   | SSH server was running                |
| `fail2ban` | active   | fail2ban service was running          |
| `ufw`      | inactive | firewall was installed but not active |

---

## SSH Service

The SSH service was active and running. This service allows secure remote login using SSH.

Observed status:

```text
ssh.service - OpenBSD Secure Shell server
Active: active (running)
```

---

## fail2ban Service

The fail2ban service was also active. It helps protect services such as SSH from repeated failed login attempts.

Observed status:

```text
fail2ban.service - Fail2Ban Service
Active: active (running)
```

---

## UFW Service

The UFW service was inactive. This was expected because UFW was installed but not enabled in the WSL2 environment.

Observed status:

```text
ufw.service - Uncomplicated firewall
Active: inactive (dead)
```

---

## Service Monitor Script

I created a script named:

```text
service-monitor.sh
```

The script creates a timestamped log file and saves the list of running services.

Script content:

```bash
#!/bin/bash

# Project 13 - Service Monitor Script
# This script lists active system services and saves them to a timestamped log file.

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOGFILE="services-log-$TIMESTAMP.txt"

echo "Service Monitor Report" > "$LOGFILE"
echo "Generated on: $(date)" >> "$LOGFILE"
echo "Hostname: $(hostname)" >> "$LOGFILE"
echo "User: $(whoami)" >> "$LOGFILE"
echo "----------------------------------------" >> "$LOGFILE"

systemctl list-units --type=service --state=running >> "$LOGFILE"

echo "----------------------------------------" >> "$LOGFILE"
echo "Report saved to $LOGFILE"
```

---

## Script Permissions

I made the script executable using:

```bash
chmod +x service-monitor.sh
```

Then I ran it using:

```bash
./service-monitor.sh
```

The script created a log file similar to:

```text
services-log-2026-06-13_02-48-56.txt
```

---

## Why This Matters in Cybersecurity

Understanding services and processes is important because attackers often hide malware as running processes or services.

A cybersecurity analyst must know how to:

* View running processes
* Identify suspicious services
* Stop unsafe processes
* Check service status
* Read system behavior
* Create scripts for monitoring

---

## What I Learned

In this project, I learned how Linux manages processes and services. I practiced viewing running processes, managing background jobs, changing process priority, checking system services, and writing a Bash script to monitor running services.

This project was useful because process and service monitoring is a real skill used in Linux administration, cybersecurity investigation, and incident response.
