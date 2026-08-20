# Linux Server Health Monitoring & Automated Maintenance

A Bash-based Linux server monitoring project that checks system health,
resource usage, running processes, and critical services.

## Project Objective

The goal of this project is to automate basic Linux server health checks
using Bash scripting and Linux system commands.

## Features

- System information collection
- Hostname and OS detection
- Kernel version detection
- Uptime monitoring
- Memory usage monitoring
- Disk usage monitoring
- Process count monitoring
- SSH service monitoring
- Nginx service monitoring
- Automatic health report generation
- Report timestamping
- Basic error handling

## Technologies Used

- Linux
- Bash Shell Scripting
- systemctl
- journalctl
- ps
- df
- free
- awk
- grep
- Linux file permissions

## Project Structure

```text
linux-server-monitor/
│
├── server_health.sh
├── README.md
├── reports/
└── logs/
