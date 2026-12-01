# Plano de endereçamento IP

Máscara de cada VLAN `255.255.255.0` (`/24`). Os endereços das estações são definidos manualmente no projeto.

| VLAN | Setor | Rede | Gateway | Endereços das estações | Broadcast |
| --- | --- | --- | --- | --- | --- |
| 10 | Administrativo | 192.168.10.0/24 | 192.168.10.1 | 192.168.10.101 a 192.168.10.105 | 192.168.10.255 |
| 20 | Financeiro | 192.168.20.0/24 | 192.168.20.1 | 192.168.20.101 a 192.168.20.105 | 192.168.20.255 |
| 30 | TI | 192.168.30.0/24 | 192.168.30.1 | 192.168.30.101 a 192.168.30.110 | 192.168.30.255 |

| Recurso fixo | Endereço corporativo | VLAN |
| --- | --- | --- |
| Impressora | 192.168.10.10 | 10 |
| Servidor Linux (DNS e HTTP) | 192.168.30.10 | 30 |

Na LAN corporativa, as estações consultariam o resolvedor em `192.168.30.10`, que retornaria o endereço do servidor da intranet para o nome interno e encaminharia consultas externas ao resolvedor definido para a empresa.

## Endereços da demonstração

| Recurso | Endereço |
| --- | --- |
| Bridge Docker | `172.28.42.0/24` |
| CoreDNS | `172.28.42.53` |
| Nginx | `172.28.42.80` |
| Intranet no navegador do computador anfitrião | `http://localhost:8080` |

O registro A de `intranet.techsolutions.test` aponta para o Nginx dentro da bridge. Os endereços `192.168.*` pertencem ao projeto da LAN corporativa.
