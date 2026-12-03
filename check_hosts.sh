
#!/bin/bash

while read -r ip host rest
do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    dns_ip=$(nslookup "$host" 1.1.1.1 2>/dev/null |
             awk '/^Address: / {ip=$2} END {print ip}')

    if [[ "$ip" != "$dns_ip" ]]; then
        echo "Bogus IP for $host in /etc/hosts!"
    fi

done < /etc/hosts
