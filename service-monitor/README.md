![Service Monitor banner](banner.svg)

# Service Monitor

A simple Bash script that checks if a service is running on a Linux host. It works with any systemd service, such as nginx, ssh or docker.

## Table of contents

- [Purpose](#purpose)
- [How it works](#how-it-works)
- [Run it](#run-it)
- [Run it every minute](#run-it-every-minute)

## Purpose

If a service stops, you want to know about it. This script checks the service every minute and saves the result in a log file, so you don't have to check by hand.

I built this project to practice Bash scripting and automation with cron.

## How it works

1. Cron runs the script every minute.
2. You give the script a service name.
3. The script asks `systemctl` if that service is running.
4. The result is added to `status.log`.

## Run it

You need a Linux host with Bash, cron and systemd.

```bash
git clone https://github.com/Hussein-Alattas/Automation.git
cd Automation/service-monitor
chmod +x monitor-service.sh
./monitor-service.sh nginx
```

Replace `nginx` with the service you want to check.

Output when the service is running:

```
Service nginx is up and running
```

Output when the service is down:

```
Service nginx is not running on host: my-server
```

To see the names of your running services:

```bash
systemctl list-units --type=service
```

## Run it every minute

Open the schedule with `crontab -e` and add this line. Change `/path/to` to your folder, and `nginx` to your service.

```
* * * * * /path/to/Automation/service-monitor/monitor-service.sh nginx >> /path/to/Automation/service-monitor/status.log 2>&1
```

To check more services, add one line for each.

See the results:

```bash
cat status.log
```
