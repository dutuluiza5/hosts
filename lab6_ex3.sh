#!/bin/bash

verifica() {
    nume=$1
    ip=$2
    dns=$3

    ip_nou=$(nslookup $nume $dns | grep "Address" | tail -n 1 | awk '{print $2}')

    if [ "$ip_nou" != "$ip" ]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
}

cat /etc/hosts | while read ip nume restul
do
    if [ -z "$ip" ]; then
        continue
    fi

    case "$ip" in
        \#*) continue ;;
    esac

    if [ -z "$nume" ]; then
        continue
    fi

    verifica $nume $ip 8.8.8.8
done
echo "Modificat de Studentul A (Voiculescu Adina)"
