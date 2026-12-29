
# Linux System Monitoring Automation

A Linux system monitoring and automation project developed using Bash scripting and cron scheduling.

The script monitors CPU, RAM, disk utilization, and Nginx service availability. It uses configurable thresholds to identify high resource consumption and records monitoring results with timestamps.

## Features

- CPU utilization monitoring
- RAM utilization monitoring
- Root filesystem disk monitoring
- Nginx service availability checks
- Configurable monitoring thresholds
- Timestamp-based logging
- Automated execution using Linux cron jobs

## Technologies Used

- Bash Scripting
- Linux (Ubuntu)
- Cron
- vmstat
- free
- df
- awk
- systemctl

## Configuration

The monitoring thresholds can be adjusted inside the script:

```bash
CPU_th=80
RAM_th=85
DISK_th=80
```

## Installation and Usage

Clone the repository:

```bash
git clone https://github.com/disharajput2905/linux-system-monitoring.git
```

Navigate to the project and give execution permission:

```bash
chmod +x system_monitor.sh
```

Run the script:

```bash
./system_monitor.sh
```

## Cron Job Automation

The script can be scheduled to run automatically every five minutes.

Open the cron configuration:

```bash
crontab -e
```

Add the following entry, replacing the my path with your actual project directory:

```bash
*/5 * * * * /bin/bash /home/disha/system_monitoring.sh
```

Verify scheduled jobs:

```bash
crontab -l
```

## Monitoring Logs

The script records monitoring results in `system_monitoring.log`, including timestamps, resource usage, and service status.

## Screenshots

Screenshots demonstrating script execution, monitoring results, and cron scheduling are available in the screenshots directory.

## Learning Outcomes

- Practised Bash scripting and Linux command-line utilities.
- Implemented functions, variables, and conditional statements.
- Automated system resource monitoring.
- Performed Linux service availability checks.
- Configured recurring tasks using cron.
- Implemented timestamp-based monitoring logs.

## Future Improvements

- Email notifications for critical alerts.
- Additional service monitoring.
- Automated service recovery.

## Author

Disha Rajput
