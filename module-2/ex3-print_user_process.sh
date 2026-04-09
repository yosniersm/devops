#!/bin/bash
# Sorting process by memory = 1 or CPU = 2

read -p "Enter the sorting process by Memory (1) or CPU (2): " sorting

read -p "Enter how many processes do you want to see: " num_processes

if [ $sorting -eq 1 ] ; then
	result=$(ps aux --sort -pmem |awk '{print $1, $2, $3, $4, $11}'|grep $USER)
elif [ $sorting -eq 2 ] ; then
	result=$(ps aux --sort -pcpu |awk '{print $1, $2, $3, $4, $11}'|grep $USER)
else
	echo "Enter a valid sorting value: Memory (1), CPU (2)"
fi

printf "%-10s %-8s %-5s %-5s %-5s \n" USER PID CPU MEM PROGRAM 
printf "%-10s %-8s %-5s %-5s %-5s \n" $result | head -n $num_processes
