#!/bin/bash
## Get the CPU usage percentage using top
## -b: batch mode, -n2: two iterations (the first is since boot), tail -1: last iteration
## The awk script subtracts the idle percentage from 100
cpu_usage=$(top -bn2 | grep '%Cpu' | tail -1 | awk '{print 100 - $8}')
echo "Total CPU Usage: $cpu_usage%"
free | awk '/Mem/ {printf "Total: %.2fGB | Used: %.2fGB (%.2f%%) | Free: %.2fGB (%.2f%%)\n", $2/1024^2, $3/1024^2, $3/$2*100, $4/1024^2, $4/$2*100}'
df -h --total | grep 'total'
echo "Top 5 Processes by CPU Usage:"
echo "-----------------------------------"
ps -Ao user,pid,pcpu,comm --sort=-pcpu | head -n 6
#Display headers
echo -e "PID\t%MEM\tRSS\tCOMMAND"

echo Use ps to get process details:
# # -e: Select all processes
# # -o: Specify output format (pid, pmem, rss, comm)
# # --sort=-%mem: Sort by percentage of memory descending
# # head -n 6: Take the header + top 5 results
 ps -eo pid,pmem,rss,comm --sort=-%mem | head -n 6 | tail -n 5
echo "--- System Report ---"

# 1. OS Version
 echo "OS Version:"
 lsb_release -d | cut -f2-

# # 2. Uptime
 echo -e "\nUptime:"
 uptime -p

# # 3. Load Average
 echo -e "\nLoad Average (1, 5, 15 min):"
 uptime | awk -F'load average:' '{ print $2 }'

#  4. Logged in Users
 echo -e "\nCurrently Logged-in Users:"
 who
#
# # 5. Failed Login Attempts
 echo -e "\nRecent Failed Login Attempts:"
 sudo lastb -n 5
