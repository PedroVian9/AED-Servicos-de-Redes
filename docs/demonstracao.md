# Configuração e demonstração

## Componentes

| Serviço | Configuração | Função |
| --- | --- | --- |
| CoreDNS | [Corefile](../servicos/dns/Corefile) e [arquivo de zona](../servicos/dns/db.techsolutions.test) | Responde consultas da zona `techsolutions.test` pela porta 53, em UDP e TCP |
| Nginx | [Virtual host](../servicos/web/default.conf) e [página](../servicos/web/html/index.html) | Entrega a intranet estática pela porta 80 |
| Cliente de teste | [Script de demonstração](../scripts/verificar.sh) | Consulta o registro A, verifica o endereço retornado e abre a página pelo nome |

Foi adotado o sufixo `.test` para a demonstração. O DNS do laboratório responde pela zona interna e as estações do cenário corporativo teriam também resolução externa.

## Sequência para apresentar

1. Na raiz do projeto, execute `docker compose config --quiet` para validar a configuração.
2. Execute `docker compose up -d` e mostre os dois serviços em execução com `docker compose ps`.
3. Execute `docker compose run --rm cliente`. A consulta deve retornar `172.28.42.80` e a requisição HTTP deve carregar a intranet usando `intranet.techsolutions.test`.
4. No navegador, abra `http://localhost:8080`. Essa porta publicada permite mostrar o mesmo site no próprio computador.
5. Salve as capturas em [evidencias/](../evidencias/README.md).
6. Encerre a demonstração com `docker compose down`.

A consulta DNS do teste vai diretamente ao CoreDNS. A requisição web usa o nome retornado na etapa anterior por meio do resolvedor configurado no container cliente.
