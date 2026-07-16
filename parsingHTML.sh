#!/bin/bash

#colors
GREEN="\033[1;32m"
BLUE="\033[1;34m"
RESET="\033[0m"

#verify user domain

if [ "$1" == "" ]
then
        echo -e "${BLUE}Modo de uso:${RESET} $0 ${GREEN}dominio.com"
else
        #this part will grep the user insert
        dominio=$1

        echo -e "${BLUE}[+] buscando links e resolvendo IPs para: ${GREEN} $dominio ${RESET}\n"
        #this part will grep only our filter and keep on the var LISTA
        lista=$(curl -s -L -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" "http://$dominio" | grep -oE 'href="https?://[^"]+"' | cut -d '"' -f 2 | cut -d '/' -f 3 | cut -d '?' -f 1 | sort -u)

        #now it will change into ip address
        for url in $lista; do
        resultado=$(host "$url" | grep "has address" | head -n 1)

                if [ ! -z "$resultado" ]; then
                        ip=$(echo "$resultado" | awk '{print $NF}')
                        echo -e "${BLUE}${url}${RESET} -> ${GREEN}${ip}${RESET}"
                fi
        done | sort -u
fi

