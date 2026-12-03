# Evidências da demonstração

Registrem as capturas durante a execução da atividade e incluam uma breve legenda com a data, o comando ou endereço usado e o resultado observado.

A [saída da validação inicial](validacao-inicial.txt) registra a consulta DNS, o acesso à intranet pelo nome e a resposta HTTP do computador anfitrião.

As duas primeiras imagens são prints do console do PowerShell com os comandos executados.

| Arquivo | Conteúdo | Responsável |
| --- | --- | --- |
| [01-servicos.png](01-servicos.png) | CoreDNS e Nginx ativos no `docker compose ps` em 01/12/2026 | Pedro |
| [02-dns-e-http.png](02-dns-e-http.png) | Teste de 01/12/2026 com DNS retornando `172.28.42.80` e acesso HTTP à intranet pelo nome | Pedro |
| [Prints do site](site/) | 14 capturas da intranet em 03/12/2026, percorrendo todas as abas e seções do portal | Maria Luisa |
| `04-topologia.png` | Simulação com equipamentos, VLANs e enlaces identificados | Otavio |

## Prints do site

Capturas da intranet corporativa feitas em 03/12/2026 durante a navegação pelas abas do portal.

| Arquivo | Conteúdo |
| --- | --- |
| [01-visao-geral.png](site/01-visao-geral.png) | Visão Geral: perfil institucional, indicadores e início da estrutura organizacional |
| [02-visao-geral-estrutura-e-mural.png](site/02-visao-geral-estrutura-e-mural.png) | Visão Geral: estrutura por setor e mural de avisos internos |
| [03-visao-geral-recursos-compartilhados.png](site/03-visao-geral-recursos-compartilhados.png) | Visão Geral: recursos compartilhados e acessos rápidos |
| [04-administrativo-pops.png](site/04-administrativo-pops.png) | Administrativo: apresentação do setor e procedimentos operacionais padrão |
| [05-administrativo-modelos-e-documentos.png](site/05-administrativo-modelos-e-documentos.png) | Administrativo: modelos e documentos padronizados |
| [06-administrativo-impressora.png](site/06-administrativo-impressora.png) | Administrativo: impressora departamental compartilhada |
| [07-financeiro-calendario.png](site/07-financeiro-calendario.png) | Financeiro: apresentação do setor e calendário de fechamento |
| [08-financeiro-alcadas-e-isolamento.png](site/08-financeiro-alcadas-e-isolamento.png) | Financeiro: alçadas de aprovação e isolamento da VLAN 20 |
| [09-ti-sla-e-chamados.png](site/09-ti-sla-e-chamados.png) | TI e Suporte: apresentação do setor, SLA e abertura de chamados |
| [10-ti-registrar-chamado.png](site/10-ti-registrar-chamado.png) | TI e Suporte: formulário de chamado interno e fila de atendimentos |
| [11-ti-procedimentos-e-docker.png](site/11-ti-procedimentos-e-docker.png) | TI e Suporte: procedimentos técnicos e ambiente Docker |
| [12-plano-de-rede-subredes.png](site/12-plano-de-rede-subredes.png) | Plano de Rede: endereçamento IP e sub-redes por setor |
| [13-plano-de-rede-dns.png](site/13-plano-de-rede-dns.png) | Plano de Rede: recursos fixos e resolução DNS na LAN e no Docker |
| [14-diretorio.png](site/14-diretorio.png) | Diretório corporativo com colaboradores, estações, VLANs e ramais |
