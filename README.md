# Linux System Monitor

A Bash-based system monitoring tool designed to collect
and display essential Linux system information.

## Features

- Displays system hostname, date and uptime.
- Monitors disk space usage.
- Displays available disk space.
- Calculates RAM usage percentage.
- Identifies the top 5 CPU-consuming processes.
- Generates timestamped system reports.
- Warns when disk usage exceeds 80%.

## Technologies

- Linux (Ubuntu)
- Bash
- GNU Core Utilities
- Git

## Installation

Clone the repository:

    git clone https://github.com/MataProjekti/linux-system-monitor.git

Navigate to the project directory:

    cd linux-system-monitor

Make the script executable:

    chmod +x system-monitor.sh

## Usage

Run the monitoring script:

    ./system-monitor.sh

Reports are automatically saved in the reports directory.

## Project Structure

    linux-system-monitor/
    ├── system-monitor.sh
    ├── README.md
    ├── .gitignore
    └── reports/
        ├── sample-report.txt
        └── system-report-*.txt

## Learning Objectives

This project demonstrates practical knowledge of:

- Linux command-line operations
- Bash scripting
- System resource monitoring
- Process management
- File permissions
- Output redirection
- Automated report generation
