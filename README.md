# DBT Query | Analytics Engineering

Projeto de Analytics Engineering utilizando dbt Core e
Google BigQuery, desenvolvido para explorar transformação,
modelagem, qualidade e governança de dados em um ambiente
analítico na nuvem.

## Objetivos

- Desenvolver pipelines de transformação de dados com dbt.
- Aplicar conceitos avançados de SQL.
- Implementar uma arquitetura de dados em camadas.
- Desenvolver modelos analíticos reutilizáveis.
- Implementar testes automatizados de qualidade de dados.
- Aplicar boas práticas de segurança e versionamento.
- Explorar estratégias de otimização no BigQuery.

## Tecnologias utilizadas

| Tecnologia | Finalidade |
|---|---|
| Python | Ambiente de desenvolvimento |
| dbt Core | Transformação e modelagem de dados |
| Google BigQuery | Data Warehouse |
| SQL | Consultas e transformação de dados |
| Jinja | Templates e macros reutilizáveis |
| YAML | Configuração, documentação e testes |
| Poetry | Gerenciamento de dependências |
| SQLFluff | Padronização e qualidade do SQL |
| Pre-commit | Validação antes dos commits |
| Git e GitHub | Controle de versão |

## Arquitetura de dados

O projeto adota uma arquitetura em camadas, separando
os dados brutos, as transformações iniciais, as regras
de negócio e os modelos destinados ao consumo analítico.

    RAW / SEEDS
         |
         v
      STAGING
         |
         v
    INTERMEDIATE
         |
         v
       MARTS
         |
         v
    ANALYTICS

### Raw / Seeds

Camada responsável pelos dados de origem, incluindo:

- Clientes
- Pedidos de 2023
- Pedidos de 2024
- Produtos
- Lojas
- Suprimentos

### Staging

Responsável pela limpeza, padronização, conversão
de tipos e organização dos dados de origem.

Modelos desenvolvidos:

- stg_customers
- stg_orders
- stg_locations
- stg_products
- stg_supplies

### Intermediate

Camada destinada ao relacionamento entre modelos,
enriquecimento de informações e aplicação de regras
de negócio.

Modelos em desenvolvimento:

- int_orders_enriched
- int_customer_order_summary

### Marts

Camada planejada para disponibilização de tabelas
analíticas, dimensões, fatos e indicadores de negócio.

## Estrutura do projeto

    dbt-query/
    |-- .env.example
    |-- .gitignore
    |-- .pre-commit-config.yaml
    |-- .sqlfluff
    |-- profiles.yml
    |-- pyproject.toml
    |-- poetry.lock
    |-- README.md
    |
    |-- jaffle_shop/
        |-- analyses/
        |-- macros/
        |-- models/
        |   |-- example/
        |   |-- staging/
        |   |-- intermediate/
        |-- seeds/
        |-- snapshots/
        |-- tests/
        |-- packages.yml
        |-- package-lock.yml
        |-- dbt_project.yml

## Qualidade de dados

O projeto utiliza testes genéricos e personalizados
para validar a integridade das informações.

As verificações incluem:

- Identificadores únicos.
- Ausência de valores nulos.
- Integridade entre entidades.
- Consistência dos valores dos pedidos.
- Validação das taxas de impostos.
- Identificação de custos negativos.

A execução dos testes faz parte do processo de
validação dos modelos analíticos.

## Segurança e governança

O projeto incorpora práticas de segurança, incluindo:

- Utilização de variáveis de ambiente.
- Exclusão de credenciais do controle de versão.
- Proteção de arquivos locais e temporários.
- Validação de arquivos antes dos commits.
- Verificação de chaves privadas.
- Versionamento das dependências.
- Separação dos dados em camadas.

## Workflow de desenvolvimento

1. Desenvolvimento dos modelos SQL.
2. Documentação dos modelos em YAML.
3. Execução dos testes de qualidade.
4. Verificação de padronização com SQLFluff.
5. Validação com pre-commit.
6. Versionamento com Git.
7. Publicação no GitHub.

## Comandos úteis

Validar a conexão com o BigQuery:

    dbt debug --project-dir jaffle_shop --profiles-dir .

Carregar os dados de origem:

    dbt seed --project-dir jaffle_shop --profiles-dir .

Executar os modelos e testes:

    dbt build --project-dir jaffle_shop --profiles-dir .

Executar os testes de qualidade:

    dbt test --project-dir jaffle_shop --profiles-dir .

Verificar a qualidade do SQL:

    pre-commit run sqlfluff-lint --hook-stage manual --all-files

## Roadmap

- [x] Configuração do ambiente Python
- [x] Integração com Google BigQuery
- [x] Configuração do dbt Core
- [x] Importação dos dados com seeds
- [x] Configuração de segurança e versionamento
- [x] Desenvolvimento inicial da camada Staging
- [x] Desenvolvimento inicial da camada Intermediate
- [x] Criação de macros reutilizáveis
- [x] Implementação inicial de testes personalizados
- [ ] Validação integral dos modelos e testes
- [ ] Desenvolvimento da camada Marts
- [ ] Modelagem dimensional
- [ ] Modelos incrementais
- [ ] Snapshots
- [ ] Otimização de consultas e custos
- [ ] Automação com GitHub Actions
- [ ] Documentação e linhagem de dados

## Referências

Projeto desenvolvido para fins de estudo e
aprimoramento profissional, utilizando como uma
das referências educacionais o repositório:

https://github.com/lvgalvao/dbtcore-bigquery

## Status

Em desenvolvimento contínuo, com foco em Analytics
Engineering, Engenharia de Dados, qualidade,
segurança e boas práticas de desenvolvimento.
