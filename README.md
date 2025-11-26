# Aplicação Multimídia de Cadastro e Distribuição de Cestas Básicas

Esta é uma aplicação desenvolvida em **Processing (Java)** para auxiliar no cadastro de moradores de comunidades carentes e no registro da distribuição de cestas básicas.

## Funcionalidades

1.  **Cadastro de Moradores**: Permite registrar o nome, endereço e cidade do morador.
2.  **Listagem de Moradores**: Exibe a lista de todos os moradores cadastrados com seus IDs.
3.  **Cadastro de Cestas Básicas**: Permite registrar a aquisição de uma cesta básica, associando-a ao ID de um morador e registrando a data de retirada.
4.  **Listagem de Cestas Básicas**: Exibe o histórico de distribuição de cestas básicas.
5.  **Persistência de Dados**: Utiliza **SQLite** para armazenar os dados localmente.

## Estrutura do Projeto

O projeto é composto pelos seguintes arquivos principais:

*   `processing_app.pde`: O arquivo principal da aplicação Processing, contendo a lógica da interface gráfica e o controle de estado.
*   `DBManager.java`: Classe responsável por gerenciar a conexão com o banco de dados SQLite e as operações de CRUD (Create, Read, Update, Delete) para `Morador` e `CestaBasica`.
*   `Morador.java`: Classe modelo para representar um morador.
*   `CestaBasica.java`: Classe modelo para representar uma cesta básica.
*   `UIElement.java`, `Button.java`, `TextField.java`: Classes auxiliares para a construção da interface de usuário.

## Como Executar

A aplicação foi desenvolvida no ambiente Processing, mas pode ser executada como uma aplicação Java autônoma.

### Pré-requisitos

*   Java Development Kit (JDK) 17 ou superior.
*   Bibliotecas: `core.jar` do Processing e `sqlite-jdbc.jar`.

### Execução

Para executar o JAR, utilize o seguinte comando, substituindo os caminhos para os JARs conforme necessário:

```bash
java -cp /home/ubuntu/processing_app/lib/sqlite-jdbc-3.44.1.0.jar:/home/ubuntu/processing_app/lib/core-3.3.7.jar:/home/ubuntu/processing_app/processing_app.jar processing_app
```

**Observação**: O banco de dados (`database.db`) será criado automaticamente no diretório `/home/ubuntu/processing_app/data/` na primeira execução.

## Testes Realizados

1.  **Inicialização do Banco de Dados**: Verificado que o arquivo `database.db` é criado e as tabelas `moradores` e `cestas` são inicializadas corretamente.
2.  **Cadastro de Morador**: Testado o preenchimento dos campos e o salvamento, com a exibição da mensagem de sucesso.
3.  **Listagem de Moradores**: Verificado que os moradores cadastrados são exibidos corretamente na tela de listagem.
4.  **Cadastro de Cesta Básica**:
    *   Testado o cadastro com ID de morador existente e data válida (`YYYY-MM-DD`).
    *   Testado o erro de ID de morador inválido (não numérico).
    *   Testado o erro de morador não encontrado.
    *   Testado o erro de formato de data inválido.
5.  **Listagem de Cestas Básicas**: Verificado que as cestas cadastradas são exibidas corretamente.

A aplicação está funcional para as operações básicas de cadastro e listagem.

