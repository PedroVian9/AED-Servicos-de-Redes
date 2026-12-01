#!/bin/sh
set -eu

nome=intranet.techsolutions.test
servidor_dns=172.28.42.53
ip_web=172.28.42.80

printf 'Consulta DNS de %s em %s\n' "$nome" "$servidor_dns"
resposta=$(nslookup -type=A "$nome" "$servidor_dns")
printf '%s\n' "$resposta"

if ! printf '%s\n' "$resposta" | awk -v ip="$ip_web" '$1 == "Address:" && $2 == ip { encontrado = 1 } END { exit !encontrado }'; then
    printf 'A resposta DNS não contém o endereço esperado: %s\n' "$ip_web" >&2
    exit 1
fi

printf '\nTeste HTTP http://%s/\n' "$nome"
pagina=$(wget -T 5 -qO- "http://$nome/")
if ! printf '%s\n' "$pagina" | grep -Fq 'Intranet da TechSolutions'; then
    printf 'O servidor retornou uma página diferente da intranet.\n' >&2
    exit 1
fi

printf 'OK: DNS retornou %s e a intranet foi acessada pelo nome.\n' "$ip_web"
