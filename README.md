# Automated Unix System Vitals & Latency Daemon

A lightweight, production-grade Bash automation script designed for local infrastructure monitoring and proactive alerting.

## 🚀 Core Features
- **Automated Storage Auditing:** Dynamically polls volume disk utilization and flags storage constraints if usage crosses specific capacity thresholds.
- **Proactive Network Gateway Diagnostics:** Performs real-time latency routing checks against the primary local gateway (`192.168.1.1`).
- **Conditional Desktop Alerting:** Automatically compiles detailed diagnostic logs and generates an immediate alert artifact (`ALERT_NETWORK_DOWN.txt`) directly to the user's workspace during live network degradation or WAN outages.
- **Unattended Background Execution:** Fully compatible with standard Unix cron-schedulers for low-overhead, persistent monitoring loops.

## ⚡ Quick Start
Deploying the daemon is fast and straightforward. Run these commands in your terminal:

Make the script executable:
chmod +x sys_monitor.sh

Launch the automated monitor:
./sys_monitor.sh

Requirements
A standard Unix/Linux environment (macOS or Linux distributions).

Standard Bash shell.
<img width="565" height="344" alt="Screenshot 2026-06-12 at 02 17 03" src="https://github.com/user-attachments/assets/662f229a-28ce-4f1a-b6c1-b999da8a7710" />
