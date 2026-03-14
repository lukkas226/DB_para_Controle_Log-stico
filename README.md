# DB_para_Controle_Logístico
Este trabalho tem como objetivo desenvolver um banco de dados relacional completo, passando pelas etapas de modelagem conceitual, lógica e física. O projeto simula o sistema logístico de uma empresa, permitindo o armazenamento e análise de informações relacionadas a clientes, pedidos, veículos, motoristas e transportadoras.

Lucas da Silva de Deus
Email: lukkas226@gmail.com
Linkedin: www.linkedin.com/in/lukkas-silva
Github: https://github.com/lukkas226


Banco de Dados para Controle Logístico

1. Introdução

No cenário industrial contemporâneo, a gestão eficiente da informação é um pilar estratégico para o crescimento e a sustentabilidade das organizações. Para empresas, que busca consolidar-se como referência no fornecimento de embalagens e insumos industriais, a organização de dados é fundamental para sustentar seus valores de inovação, rapidez e compromisso com o cliente.

Este trabalho tem como objetivo desenvolver um banco de dados relacional completo, abrangendo desde a concepção abstrata até a implementação técnica. A estrutura do projeto reflete a necessidade de um sistema robusto que suporte as operações logísticas e administrativas, garantindo a integridade e a escalabilidade das informações pertinentes ao negócio.

Para atingir esse objetivo, o desenvolvimento será realizado através das seguintes etapas fundamentais de modelagem:

	Modelo Conceitual: Onde serão identificadas as entidades e regras de negócio sob uma ótica abstrata.
	Modelo Lógico: Momento em que a estrutura é adaptada para o modelo relacional, definindo tabelas, chaves primárias e estrangeiras.
	Modelo Físico: A etapa final de implementação, onde o banco de dados é efetivamente criado e manipulado através da linguagem SQL.

Ao percorrer este ciclo completo, busca-se entregar uma solução tecnológica que espelhe a missão da empresa de oferecer inovação e preço justo, utilizando a tecnologia como ferramenta de otimização operacional.

2. Objetivo do Projeto

O propósito central deste projeto é estabelecer uma infraestrutura de dados sólida e escalável que reflita os processos logísticos, permitindo uma gestão integrada de suas operações de entrega e transporte.

    2.1 Objetivo Geral

    Desenvolver e implementar um banco de dados relacional completo, partindo do zero, focado no controle logístico da empresa. O sistema deve garantir a organização, a integridade e a rastreabilidade das informações relacionadas ao fluxo de transporte, desde a saída do pedido até o destino final.
    2.2 Objetivos Específicos

    Para alcançar o objetivo geral, o projeto se divide nas seguintes metas técnicas e operacionais:

    	Modelagem de Entidades Logísticas (Conceitual): Mapear e relacionar as entidades fundamentais do ecossistema de transporte: Clientes, Pedidos, Veículos, Motoristas e Transportadoras, garantindo que as regras de negócio logísticas sejam fielmente representadas.
    	Estruturação de Relacionamentos (Lógico): Definir as associações entre os elementos (como a vinculação de um Motorista a um Veículo e de um Pedido a uma Transportadora), aplicando regras de normalização para evitar redundâncias.
    	Implementação e Integridade (Físico): Traduzir o modelo logístico em tabelas reais via linguagem SQL, garantindo que as restrições (chaves primárias e estrangeiras) mantenham a consistência do fluxo de dados.
    	Rastreabilidade Operacional: Estruturar o banco de forma que permita identificar rapidamente qual transportadora ou motorista é responsável por cada pedido, otimizando o tempo de entrega e a eficiência da frota.
    	Manipulação de Dados Logísticos: Validar a funcionalidade do sistema através da simulação de inserção de fretes e consultas de status de entrega, preparando a base para futuras análises de performance logística.

3. Descrição do Cenário ou Contexto do Sistema

Definição de:
	como funciona a logística da empresa;
	quem participa do processo;
	quais informações precisam ser controladas;

4. Modelo Conceitual (MER)

Nesta etapa, consolidamos a estrutura lógica do sistema logístico garantindo que o banco de dados seja flexível o suficiente para lidar com a rotatividade de frotas e motoristas.

    4.1 Entidades e Atributos Principais

    	Cliente: ID_Cliente, Nome/Razão Social, CNPJ/CPF, Telefone, Endereço.
    	Pedido: ID_Pedido, Data_Emissão, Valor_Total, Status_Entrega.
    	Transportadora: ID_Transportadora, Nome_Fantasia, CNPJ, Cidade_Sede.
    	Motorista: ID_Motorista, Nome, CPF, CNH, Celular.
    	Veículo: ID_Veículo, Placa, Modelo, Capacidade_KG.
    	Motorista_Veículo (Entidade Associativa): Esta entidade registra o vínculo entre um condutor e um caminhão, contendo atributos como Data_Início, Data_Fim e Turno.

    4.2 Relacionamentos Corrigidos

    Detalhamos as cardinalidades que regem o sistema:

    	Cliente — Pedido (1:N): Um Cliente pode realizar vários pedidos, mas cada Pedido é associado a um único cliente.
    	Transportadora — Pedido (1:N): Uma Transportadora pode gerenciar diversos pedidos, mas cada Pedido é despachado por uma única transportadora.
    	Transportadora — Motorista (1:N): Uma Transportadora possui vários motoristas em seu quadro, mas cada Motorista responde a apenas uma transportadora.
    	Motorista — Motorista_Veículo (1:N): Um Motorista pode ter vários registros de condução ao longo do tempo nesta tabela associativa.
    	Veículo — Motorista_Veículo (1:N): Um Veículo pode ser associado a vários registros de motoristas diferentes (turnos/dias).
    	Pedido — Veículo (N:N): Vários Pedidos podem ser agrupados e transportados em um único Veículo para otimização de carga.

    4.3 Diferencial do Modelo

    A introdução da entidade associativa Motorista_Veículo transforma o relacionamento anterior (N:N) em dois relacionamentos (1:N). Isso permite que saiba exatamente quem dirigiu qual veículo e em qual período, eliminando qualquer ambiguidade no controle logístico e garantindo a rastreabilidade exigida pelos seus valores de lealdade e responsabilidade.

    Resultado esperado do diagrama

        Cliente
        └── Pedido ─── Veiculo
                            └── Transportadora
                                                └── Motorista

<img src="./MER%20conceitual%20DB%20logística.png" alt="Modelo Conceitual" width="100%">

5. Modelo Lógico (Diagrama Relacional)

Nesta fase, a entidade associativa que criamos no modelo conceitual se torna uma tabela física de ligação, permitindo o relacionamento entre motoristas e veículos.

    5.1 Estrutura das Tabelas

<img src="./MER%20logico%20DB%20logística.png" alt="Modelo Lógico" width="100%">

    5.2 Regras de Integridade (Relacionamentos)

    PK (Primary Key): Identificador único de cada registro. Não pode haver dois clientes com o mesmo ID_Cliente.
    FK (Foreign Key): Cria o vínculo entre as tabelas.
    O ID_Cliente na tabela Pedido garante que saibamos exatamente quem comprou.
    O ID_Transportadora e ID_Veiculo no Pedido indicam quem está realizando a entrega.
    A tabela Motorista_Veículo utiliza duas FKs (ID_Motorista e ID_Veiculo) para registrar o histórico de quem dirigiu o quê.

    5.3 Lógica de Conexão

    Neste modelo, note que a tabela Pedido centraliza a operação. Ela "chama" o Cliente, a Transportadora e o Veículo. Para saber qual motorista estava naquele veículo no dia do pedido, o sistema consulta a tabela associativa Motorista_Veículo. Isso garante que tenha total rastreabilidade sobre sua operação logística.

6. Modelo Físico (Script SQL)

[Acessar Script SQL de Criação](./script_DB.sql)

O Modelo Físico é a materialização do projeto. Ele consiste no script escrito em linguagem SQL que define não apenas a estrutura, mas as regras de comportamento e integridade de cada dado armazenado no sistema da Aplastik.

    6.1 Definições Técnicas do Script

    Para garantir que o banco de dados seja robusto e livre de erros humanos, utilizamos as seguintes diretrizes técnicas:

    Tipagem de Dados Específica: Cada coluna recebe um tipo de dado otimizado. Usamos INT para identificadores, VARCHAR com limites de caracteres para textos (evitando desperdício de memória), DECIMAL para valores financeiros e DATE para registros temporais.

    Integridade com NOT NULL: Aplicamos esta restrição em campos fundamentais, como o nome do cliente ou a placa do veículo, garantindo que o sistema nunca aceite registros incompletos.

    Garantia de Unicidade (UNIQUE): Campos como CPF, CNPJ e Placa são configurados como únicos. Isso impede, por exemplo, que o sistema cadastre duas transportadoras com o mesmo documento.

    Automação com AUTO_INCREMENT: Configuramos as Chaves Primárias para que o próprio banco de dados gere a numeração sequencial dos registros, facilitando a inclusão de novos dados sem conflitos.

    Vínculos de Chaves Estrangeiras (FK): O script estabelece os caminhos de comunicação entre as tabelas, garantindo que um pedido só possa ser vinculado a um cliente que realmente exista no cadastro.

    6.2 Estrutura de Criação (CREATE TABLE)

    O script segue uma ordem lógica de criação: primeiro as tabelas independentes (como Cliente e Transportadora) e, por último, as tabelas que dependem de outras para existir (como Pedido e a associativa Motorista_Veiculo).

    Nota de Implementação: Esta etapa final assegura que a visão da Aplastik — de rapidez e inovação — seja suportada por uma base tecnológica sólida, onde cada bit de informação logística está exatamente onde deveria estar.