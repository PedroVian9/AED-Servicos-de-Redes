# Divisão do trabalho

| Integrante | Frente | Entrega individual |
| --- | --- | --- |
| Pedro Macedo | DNS, Docker Compose e integração | Revisar o CoreDNS e o arquivo de zona, integrar os serviços na bridge, manter o teste automatizado e conduzir a demonstração por terminal. Arquivos principais: `docker-compose.yml`, `servicos/dns/` e `scripts/verificar.sh`. |
| Otavio | Topologia física e lógica | Revisar os diagramas, montar a topologia no Packet Tracer e demonstrar a configuração das portas de acesso, do enlace trunk e das subinterfaces. Arquivo principal: `docs/infraestrutura.md`. |
| Guilherme Facchini | Plano IP e serviço HTTP | Conferir redes, gateways e endereços fixos com Otavio, revisar o virtual host do Nginx e validar a publicação HTTP. Arquivos principais: `docs/enderecamento.md` e `servicos/web/default.conf`. |
| Maria Luisa Leite | Empresa, conteúdo da intranet e demonstração visual | Revisar o perfil da empresa, completar o conteúdo da página HTML com informações úteis para cada setor, conferir a navegação e registrar uma captura no navegador. Arquivos principais: `docs/empresa.md` e `servicos/web/html/index.html`. |

## Roteiro da apresentação

1. **Maria Luisa** apresenta a empresa, explica as necessidades dos setores e mostra a página no navegador. Pedro deixa a demonstração aberta para essa etapa. O HTML também pode ser editado e visualizado diretamente como arquivo local.
2. **Otavio** explica a disposição dos equipamentos e como as VLANs chegam até o roteador.
3. **Guilherme** apresenta a distribuição dos IPs e explica como o Nginx entrega a intranet por HTTP.
4. **Pedro** executa a consulta DNS e o acesso por nome, mostrando como os dois serviços se integram.

## Conferência antes da entrega

- [ ] Otavio salva a simulação e verifica a topologia, o trunk e o roteamento.
- [ ] Guilherme confere se a simulação usa os gateways e endereços documentados.
- [x] Pedro registra a execução do teste integrado de DNS e HTTP em [evidências](../evidencias/README.md).
- [ ] Maria Luisa finaliza o conteúdo da intranet e captura a página.
- [ ] O grupo ensaia a apresentação e confere o link público antes de informá-lo no AVA/Teams, se optar pela entrega por GitHub.
