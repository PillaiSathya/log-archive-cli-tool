# Log Archive Tool

A simple CLI tool built with Bash to archive system logs by compressing them into timestamped `.tar.gz` files.

This project was created as part of the roadmap.sh DevOps projects to practice Linux scripting, automation, and log management.

## Features

* Archive logs from any directory
* Compress logs into `.tar.gz` format
* Automatically add date and time to archive name
* Store archives in a dedicated folder
* Maintain an archive activity log
* Clean up archives older than 7 days

## Project Structure

log-archive-tool
├── log-archive.sh
├── archive_log.txt
└── archives/

## Requirements

* Linux or WSL environment
* Bash shell
* tar utility

## Usage

Make the script executable:

```bash
chmod +x log-archive.sh
```

Run the script by providing the log directory:

```bash
./log-archive.sh /var/log
```

If the directory requires elevated permissions:

```bash
sudo ./log-archive.sh /var/log
```

## Example Output

Archive files will be created like this:

```
archives/logs_archive_20260310_222158.tar.gz
```

Archive activity is logged in:

```
archive_log.txt
```

Example log entry:

```
[Tue Mar 10 22:22:02 +04 2026] SUCCESS: Archived /var/log → archives/logs_archive_20260310_222158.tar.gz

```
## Example Output

![Example Output](docs/example-output.png)

## Optional Automation (Cron Job)

You can schedule the script to run automatically every day using cron.

Edit cron jobs:

```bash
crontab -e
```

Add:

```
0 2 * * * /home/sathya/devops-practice/log-archive-tool/log-archive.sh /var/log
```

This runs the script every day at **2:00 AM**.

## Learning Outcomes

This project demonstrates:

* Bash scripting
* Linux file and directory management
* CLI argument handling
* Log management
* File compression using tar
* Automation with cron

## Project Reference

This project is based on the DevOps roadmap project:

https://roadmap.sh/projects/log-archive-tool

