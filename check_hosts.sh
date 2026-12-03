#!/bin/bash

verifica_ip() {
    local host=$1
    local ip=$2
    local dns=$3

    dns_ip=$(nslookup "$host" "$dns" 2>/dev/null |
             awk '/^Address: / {ip=$2} END {print ip}')

    if [[ "$ip" != "$dns_ip" ]]; then
        echo "Bogus IP for $host in /etc/hosts!"
    fi
}

while read -r ip host rest
do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi
    verifica_ip "$host" "$ip" "1.1.1.1"

done < /etc/hosts
