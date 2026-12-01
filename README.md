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

O cliente consulta o CoreDNS e abre a intranet por nome. Abra [a intranet no navegador](http://localhost:8080) para conferir a apresentação da página no computador que hospeda o laboratório.

```console
docker compose down
```
