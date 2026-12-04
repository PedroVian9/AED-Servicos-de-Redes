# AED de Serviços de Redes

Projeto de infraestrutura LAN para a **TechSolutions Informática**, empresa fictícia de tecnologia e suporte. Atividade da disciplina Redes de Computadores II.

**Grupo:** Pedro Macedo, Otavio, Guilherme Facchini e Maria Luisa Leite.

## Projeto

1. [Caracterização da empresa](docs/empresa.md)
2. [Infraestrutura física e lógica](docs/infraestrutura.md)
3. [Plano de endereçamento IP](docs/enderecamento.md)
4. [Configuração e demonstração dos serviços](docs/demonstracao.md)
5. [Evidências](evidencias/README.md)
6. [Divisão do trabalho e roteiro da apresentação](docs/equipe.md)

## Iniciar o laboratório

Com o Docker em execução, abra um terminal na raiz do repositório.

```console
docker compose up -d
docker compose run --rm cliente
```

O cliente consulta o CoreDNS e abre a intranet por nome na rede do Docker. No Windows, abra [a intranet no navegador](http://localhost:8080) pela porta publicada pelo Nginx.

Para usar `intranet.techsolutions.test` também no navegador do Windows, abra `C:\Windows\System32\drivers\etc\hosts` em um editor executado como administrador e adicione esta linha:

```text
127.0.0.1 intranet.techsolutions.test
```

Depois de salvar, acesse [http://intranet.techsolutions.test:8080/](http://intranet.techsolutions.test:8080/). O arquivo `hosts` resolve o nome para o endereço local do Windows. O comando `docker compose run --rm cliente` continua sendo a validação do CoreDNS.

Para encerrar o laboratório:

```console
docker compose down
```
