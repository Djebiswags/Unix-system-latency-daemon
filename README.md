# Automated Unix System Vitals & Latency Daemon

A lightweight, production-grade Bash automation script designed for local infrastructure monitoring and proactive alerting.

## 🚀 Core Features
- **Automated Storage Auditing:** Dynamically polls volume disk utilization and flags storage constraints if usage crosses specific capacity thresholds.
- **Proactive Network Gateway Diagnostics:** Performs real-time latency routing checks against the primary local gateway (`192.168.1.1`).
- **Conditional Desktop Alerting:** Automatically compiles detailed diagnostic logs and generates an immediate alert artifact (`ALERT_NETWORK_DOWN.txt`) directly to the user's workspace during live network degradation or WAN outages.
- **Unattended Background Execution:** Fully compatible with standard Unix cron-schedulers for low-overhead, persistent monitoring loops.

## 🛠️ Infrastructure Environment
- **Shell:** Bash (Bourne-Again SHell)
- **Target OS:** Unix / macOS / Linux
- **Privilege Level:** Standard / Root Admin (`sudo`)
