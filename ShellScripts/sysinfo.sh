echo " Roll Number: 2601010175"
echo " Date: $(date)"
#!/bin/bash

# Author: Sachin Sharma

echo "===================================="
echo " SYSTEM INFORMATION REPORT"
echo " Author: Sachin Sharma"
echo " Roll Number: 2601010175"
echo " Date: $(date)"
echo "===================================="

echo ""

echo "CPU INFORMATION:"
lscpu | grep "Model name" | head -1
lscpu | grep "^CPU(s):" | head -1

echo ""

echo "MEMORY INFORMATION:"
free -h | awk '/^Mem:/ {
    print "Total Memory:", $2
    print "Used Memory:", $3
}'

echo ""

echo "TOP 3 PROCESSES BY CPU USAGE:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."

