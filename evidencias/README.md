# Evidências da demonstração

Registrem as capturas durante a execução da atividade e incluam uma breve legenda com a data, o comando ou endereço usado e o resultado observado.

A [saída da validação inicial](validacao-inicial.txt) registra a consulta DNS, o acesso à intranet pelo nome e a resposta HTTP do computador anfitrião.

As duas primeiras imagens são prints do console do PowerShell com os comandos executados.

| Arquivo | Conteúdo | Responsável |
| --- | --- | --- |
| [01-servicos.png](01-servicos.png) | CoreDNS e Nginx ativos no `docker compose ps` em 01/12/2026 | Pedro |
| [02-dns-e-http.png](02-dns-e-http.png) | Teste de 01/12/2026 com DNS retornando `172.28.42.80` e acesso HTTP à intranet pelo nome | Pedro |
| `03-intranet.png` | Intranet aberta no navegador em `http://localhost:8080` | Maria Luisa |
| `04-topologia.png` | Simulação com equipamentos, VLANs e enlaces identificados | Otavio |
