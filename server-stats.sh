#!/bin/bash

# Print the processes:

top -b -n 1 | awk '
	NR == 3 {
		total_cpu_used = 100 - $8
		printf("TOTAL CPU USED: %s%\n\n", total_cpu_used)
	}
	NR == 4 {
		total_memory = $4
		free_memory = $6
		used_memory = $8
		pct_free = free_memory / total_memory * 100
		pct_used = used_memory / total_memory * 100

		printf("TOTAL MEMORY: %s\n", total)
		printf("FREE MEMORY: %s (%.2f)\n", free_memory, pct_free)
		printf("USED_MEMORY: %s (%.2f)\n\n", used_memory, pct_used)
	}
'

df | awk '/^\/dev\/nvme/ {
	total += $2
	used += $3
	free = total - used
}
	END {
	SIZE = 1024 * 1024
	total /= SIZE
	used /= SIZE
	free /= SIZE

	printf("TOTAL DISK: %.2fGB\nUSED DISK: %.2fGB\nFREE DISK: %.2fGB\n\n\n", total, used, free)
}'

echo TOP PROCESSES BY CPU USAGE:
top -o %CPU -b -n 1 | sed -n 7,12p

echo TOP PROCESSES BY MEMORY USAGE:
top -o %MEM -b -n 1 | sed -n 7,12p
