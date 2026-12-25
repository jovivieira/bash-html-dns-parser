#!/bin/bash
if [ "$1" == "" ]
then
        echo "PARSING HTML"
        echo "Modo de uso: $0 DOMAIN"
        echo "Exemplo: grandbusiness.com"
else
        printf "\e[35m=============================================================================================>"
        printf "\n\n"
        printf "\e[34m[+] Resolvendo URLs em: \e[31m$1\e[0m"
        printf "\n\n"
        printf "\e[35m=============================================================================================>"
        printf "\n\n"

        domains=$(wget -q -O - "$1" 2>/dev/null |
                grep href |
                tr ' "' '\n' |
                tr " '" '\n' |
                grep -E "^https|^http" |
                cut -d "/" -f 3 | 
                tr -d '\\' |
                sort -u)
        i=1
        {
                printf "\e[34m%-5s %-34s %s\e[0m\n" "Line" "Domain" "IPs"
                for domain in $domains;
                do
                        ip=$(host -t A $domain | grep -v "is an alias for" | cut -d " " -f 4) 
                        ips=$(echo "$ip" | tr '\n' '|' | sed 's/|$//' | sed "s/|/\x1b[33m|\x1b[36m/g")
                        printf "\e[37m%-5s \e[31m%-34s \e[36m%s\e[0m\n" "$i" "$domain" "$ips"
                        ((i++))
                done 
        } | grep -v "found:"
        printf "\n\e[35m==============================================================================================>"
        printf "\n\n"
        printf "\e[34m[+] Concluido: Analise em \e[31m$1 \e[34mcompleta\e[0m"
        printf "\n\n"
        printf "\e[35m==============================================================================================>\n"
fi
