# Infraestrutura da rede

## Esquema físico

O roteador liga o escritório à internet. Um switch gerenciável interliga os postos, o servidor Linux e a impressora por cabos Ethernet Cat6.

```mermaid
flowchart TD
    Internet --> R["Roteador R1"]
    R -->|"Ethernet · porta 24 do switch"| S["Switch SW1 · 24 portas"]
    S -->|"Portas 1–5"| A["5 PCs · Administrativo"]
    S -->|"Portas 6–10"| F["5 PCs · Financeiro"]
    S -->|"Portas 11–20"| T["10 PCs · TI"]
    S -->|"Porta 21"| H["Servidor Linux"]
    S -->|"Porta 22"| P["Impressora de rede"]
```

| Equipamento | Quantidade | Papel |
| --- | ---: | --- |
| Roteador com suporte a 802.1Q | 1 | Internet, roteamento entre VLANs e regras de acesso |
| Switch gerenciável de 24 portas | 1 | Portas de acesso e enlace trunk |
| Servidor Linux | 1 | Hospedagem dos serviços |
| Estações de trabalho | 20 | Uso dos três departamentos |
| Impressora Ethernet | 1 | Impressão em rede |
| Cabos Ethernet | 24 | 23 ligações ao switch e uma ligação WAN ao equipamento da operadora |

A porta 23 do switch fica disponível para expansão.

## Esquema lógico

```mermaid
flowchart TB
    WAN["Internet"] --- R["R1 · Roteamento e ACLs"]
    R ---|"Trunk 802.1Q · VLANs 10, 20 e 30"| SW["SW1"]
    SW --- A["VLAN 10 · Administrativo<br/>192.168.10.0/24 · gateway .1"]
    SW --- F["VLAN 20 · Financeiro<br/>192.168.20.0/24 · gateway .1"]
    SW --- T["VLAN 30 · TI<br/>192.168.30.0/24 · gateway .1"]
    A --- P["Impressora · 192.168.10.10"]
    T --- H["Servidor DNS e HTTP · 192.168.30.10"]
```

As portas 1 a 5 e 22 são de acesso na VLAN 10, as portas 6 a 10 ficam na VLAN 20 e as portas 11 a 21 ficam na VLAN 30. A porta 24 transporta as três VLANs até o roteador. O R1 tem uma subinterface por VLAN e usa o primeiro endereço de cada rede como gateway.

No plano da LAN, todas as VLANs podem consultar o servidor DNS em UDP/TCP 53 e acessar a intranet em TCP 80. O Financeiro recebe regras de acesso para impedir conexões iniciadas por estações dos demais setores. O Docker Compose demonstra os serviços em uma rede bridge própria. A validação das VLANs, dos trunks e das regras do roteador fica no roteiro de simulação do Packet Tracer.

## Roteiro de simulação

1. Monte o esquema físico usando a tabela de portas. Use os IPs do [plano de endereçamento](enderecamento.md) e comece com pelo menos uma estação por setor.
2. Confira as portas de acesso com `show vlan brief` e o enlace trunk com `show interfaces trunk` no switch.
3. Execute `show ip interface brief` no roteador e confirme as três subinterfaces. Teste o ping de cada estação para o próprio gateway.
4. Antes de aplicar as regras de acesso, confirme o roteamento entre VLANs com ping entre estações de setores diferentes. Depois, verifique a política do Financeiro na direção prevista.
5. Salve o arquivo `.pkt` em `docs/` e registre a captura da topologia em [evidencias/](../evidencias/README.md).
