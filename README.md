# linux-devops-lab

Linux and Bash scripting practice repo on Ubuntu (WSL).

## Scripts

- **`netcheck.sh`**: Checks DNS, ping, and HTTP status for one or more domains and logs the result to `netcheck.log`.
  - Usage: `./netcheck.sh google.com github.com`
- **`warn_filter.sh`**: Filters `WARN` lines for a specific service from a log file and prints the count.
  - Usage: `./warn_filter.sh <service> <logfile>`
- **`count_servers.sh`**: Scans `*.log` files in the current folder for `error` lines and flags any file with more than 2.
  - Usage: `./count_servers.sh`
- **`sys_check.sh`**: Prints the current user and hostname.
  - Usage: `./sys_check.sh`

## Run Locally

```bash
git clone https://github.com/joe2620/linux-devops-lab.git
cd linux-devops-lab
chmod +x *.sh
```

Log files (`*.log`) stay local and are excluded via `.gitignore`.
