# Celestial Bodies Database

Banco de dados relacional desenvolvido em **PostgreSQL** como projeto de certificação do currículo *Relational Databases* do freeCodeCamp. O banco armazena e relaciona dados astronômicos estruturados sobre galáxias, estrelas, planetas, luas e tipos de corpos celestes.

## Estrutura do Banco de Dados

O arquivo [`universe.sql`](./universe.sql) contém o dump completo com a definição do esquema (`DDL`) e os registros populados (`DML`) das seguintes tabelas:

* **`galaxy`**: Catálogo de galáxias, contendo tipo, idade aproximada e distância em relação à Terra.
* **`star`**: Estrelas vinculadas a uma galáxia (`galaxy_id`), com temperatura, massa e classificação estelar.
* **`planet`**: Planetas orbitando uma estrela (`star_id`), incluindo informações sobre presença de vida, água e composição.
* **`moon`**: Satélites naturais associados a um planeta (`planet_id`), com dados de raio, período orbital e características físicas.
* **`planet_types`** *(ou tabela auxiliar)*: Classificação adicional dos corpos celestes.

## Como Executar Localmente

Certifique-se de ter o **PostgreSQL** instalado e o serviço ativo em sua máquina.

1. **Clone o repositório:**
   ```bash
   git clone [https://github.com/Lucas-hub1/celestial-bodies-database.git](https://github.com/Lucas-hub1/celestial-bodies-database.git)
   cd celestial-bodies-database
