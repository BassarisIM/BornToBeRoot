#!/bin/bash

# Architecture de l'OS :
archi=$(uname -a)

# Nombre de coeurs physiques :
cpup=$(lscpu | awk -F: '$1 ~ /ur\(s\) par socket/ {gsub(/[ \t]+/, "", $2); print $2}')

# Nombre de coeurs logiques :
cpuv=$(lscpu | awk -F: '$1 ~ /Processeur\(s\)/ {gsub(/[ \t]+/, "", $2); print $2}')

# Occupation de la RAM :
ramtot=$(free --mega | awk '$1 == "Mem:" {print $2}')
ramocc=$(free --mega | awk '$1 == "Mem:" {print $3}')
rampourcent=$(free --mega | awk '$1 == "Mem:" {printf("%.2f", $3/$2*100)}')

# Occupation de la memoire :
memtot=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{total += $2} END {printf("%.1fGb\n", total/1024)}')
memuse=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{use += $3} END {print use}')
mempourcent=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{use += $3} {total += $2} END {printf("%d\n", use/total*100)}')

# Charge du CPU :
cpuidle=$(vmstat 1 4 | tail -1 | awk '{print $15}')
cpuload=$(expr 100 - $cpuidle)
cpupourcent=$(printf "%.1f" $cpuload)

# Derniere connexion :
lastboot=$(who -b | awk '{print $3 " " $4}')

# Utilisation de Volumes Logiques :
lvmuse=$(if [ $(lsblk | grep "lvm" | wc -l) -gt 0 ]; then echo yes; else echo no; fi)

# Nombre de connexions TCP :
tcpco=$(ss -ta | grep "ESTAB" | wc -l)

# Nombre de users connectes :
numload=$(uptime | awk '{for (i=1; i<=NF; i++) if ($i == "load") printf("%d\n", i-2)}')
nbusers=$(uptime | awk -v col="$numload" '{print $col}')
#Autre solution : nbusers=$(who | grep -v "seat0" | wc -l)

# Adresse IPv4 :
tcpip=$(hostname -I)

# Adresse MAC :
mac=$(ip link | grep "ether" | awk '{print $2}')

# Nombre de commandes sudo :
sudo=$(journalctl _COMM=sudo | grep "COMMAND" | wc -l)

# Execution du script :
wall "	Architecture :		$archi
	CPU Physical :		$cpup
	vCPU :			$cpuv
	Memory Usage :		$ramocc/${ramtot}MB ($rampourcent%)
	Disk Usage :		$memuse/$memtot ($mempourcent%)
	CPU load :		$cpupourcent%
	Last boot :		$lastboot
	LVM use :		$lvmuse
	Connections TCP :	$tcpco ESTABLISHED
	User log :		$nbusers
	Network :		IP $tcpip ($mac)
	Sudo :			$sudo cmd"
