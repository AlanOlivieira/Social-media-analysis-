# Análise de Rede Social com Neo4j

Projeto desenvolvido com **Neo4j Aura** para modelar e analisar uma rede social inspirada em plataformas como o Facebook, explorando conexões entre usuários, posts, grupos, tópicos e interações sociais.

![Modelo](docs/images/visualisation.png)

A proposta utiliza **banco de dados em grafos** para representar amizades, publicações, reações, compartilhamentos, comentários, participação em grupos e interesses em comum. Com isso, foi possível responder perguntas de negócio relevantes sobre **engajamento, influência, atividade em grupos e popularidade de temas**.

---

## Objetivo do Projeto

Construir um modelo de rede social em grafo capaz de representar relações entre pessoas e conteúdos, permitindo análises como:

- usuários mais conectados
- posts com maior engajamento
- grupos mais ativos
- tópicos mais populares
- interesses em comum entre usuários
- relação entre comunidades e conteúdos publicados

---

## Por que usar Neo4j e Grafos?

Redes sociais são, por natureza, formadas por **conexões**.

Em vez de enxergar os dados de forma isolada, o modelo em grafos permite representar de maneira muito mais natural perguntas como:

- quem está conectado com quem?
- quem interage mais com determinados conteúdos?
- quais usuários compartilham interesses parecidos?
- quais grupos concentram maior atividade?
- quais tópicos circulam mais entre os usuários?

Esse tipo de cenário é ideal para bancos de dados em grafo, porque o foco principal está justamente nos **relacionamentos**.

---

## Contexto do Problema

Neste projeto, foi simulada uma rede social fictícia com usuários do dia a dia, grupos e comunidades ligados a temas como:

- UFC e vida acadêmica
- cursos e tecnologia
- música pop
- BBB
- banco de dados e grafos
- carreira em TI

A ideia foi modelar um ambiente social realista, próximo de uma rede como o Facebook, em que usuários publicam conteúdos, entram em grupos, seguem interesses, reagem a posts e interagem entre si.

---

## Tecnologias Utilizadas

- **Neo4j Aura**
- **Cypher**
- **GitHub**
- **CSV** para carga de dados

---

## Modelo do Grafo

### Nós
- `User`
- `Post`
- `Group`
- `Topic`
- `Comment`

### Relacionamentos
- `(User)-[:FRIEND_OF]->(User)`
- `(User)-[:POSTED]->(Post)`
- `(User)-[:MEMBER_OF]->(Group)`
- `(User)-[:INTERESTED_IN]->(Topic)`
- `(User)-[:REACTED_TO]->(Post)`
- `(User)-[:SHARED]->(Post)`
- `(User)-[:COMMENTED]->(Comment)`
- `(Comment)-[:ON_POST]->(Post)`
- `(Post)-[:IN_GROUP]->(Group)`
- `(Post)-[:TAGGED_WITH]->(Topic)`

---

## Estrutura do Projeto

```bash
Social-media-analysis-/
├── README.md
├── docs/
│   └── images/
├── social_network_analysis_dataset/
│   ├── dataset/
│   │   ├── users.csv
│   │   ├── groups.csv
│   │   ├── topics.csv
│   │   ├── posts.csv
│   │   ├── memberships.csv
│   │   ├── friendships.csv
│   │   ├── interests.csv
│   │   ├── post_topics.csv
│   │   ├── reactions.csv
│   │   ├── shares.csv
│   │   └── comments.csv
│   ├── cypher/
│   │   ├── 01_constraints.cypher
│   │   ├── 02_load_nodes.cypher
│   │   ├── 03_load_relationships.cypher
│   │   └── 04_business_queries.cypher
│   