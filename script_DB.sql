-- Criação do banco de dados

CREATE DATABASE logistica_transportes;

-- Criação das tabelas do banco de dados

USE logistica_transportes;

CREATE TABLE tbl_Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome_razao_social VARCHAR(150) NOT NULL,
    cnpj_cpf VARCHAR(20) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    endereco VARCHAR(200)
);

CREATE TABLE tbl_Transportadora (
    id_transportadora INT AUTO_INCREMENT PRIMARY KEY,
    nome_fantasia VARCHAR(150) NOT NULL,
    cnpj VARCHAR(20) NOT NULL UNIQUE,
    cidade_sede VARCHAR(100)
);

CREATE TABLE tbl_Veiculo (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    modelo VARCHAR(100),
    capacidade_kg INT
);

CREATE TABLE tbl_Motorista (
    id_motorista INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(20) NOT NULL UNIQUE,
    cnh VARCHAR(20) NOT NULL UNIQUE,
    celular VARCHAR(20),
    transportadora_id_transportadora INT NOT NULL,
    FOREIGN KEY (transportadora_id_transportadora)
        REFERENCES Transportadora(id_transportadora)
);

CREATE TABLE tbl_Pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_emissao DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status_entrega VARCHAR(50),
    cliente_id_cliente INT NOT NULL,
    transportadora_id_transportadora INT NOT NULL,
    veiculo_id_veiculo INT,
    FOREIGN KEY (cliente_id_cliente)
        REFERENCES Cliente(id_cliente),
    FOREIGN KEY (transportadora_id_transportadora)
        REFERENCES Transportadora(id_transportadora),
    FOREIGN KEY (veiculo_id_veiculo)
        REFERENCES Veiculo(id_veiculo)
);

CREATE TABLE tbl_Motorista_Veiculo (
    id_motorista_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    turno VARCHAR(20),
    motorista_id_motorista INT NOT NULL,
    veiculo_id_veiculo INT NOT NULL,
    FOREIGN KEY (motorista_id_motorista)
        REFERENCES Motorista(id_motorista),
    FOREIGN KEY (veiculo_id_veiculo)
        REFERENCES Veiculo(id_veiculo)
);

-- Inserção dos dados nas tabelas do banco de dados

USE logistica_transportes;

INSERT INTO Cliente (nome_razao_social, cnpj_cpf, telefone, endereco)
    VALUES
        ('Empresa Alfa LTDA', '12345678000101', '62999990001', 'Rua A, Goiânia'),
        ('Empresa Beta SA', '12345678000102', '62999990002', 'Rua B, Goiânia'),
        ('Empresa Gama ME', '12345678000103', '62999990003', 'Rua C, Goiânia'),
        ('Empresa Delta LTDA', '12345678000104', '62999990004', 'Rua D, Goiânia'),
        ('Empresa Épsilon SA', '12345678000105', '62999990005', 'Rua E, Goiânia'),
        ('Empresa Zeta ME', '12345678000106', '62999990006', 'Rua F, Goiânia');

INSERT INTO Transportadora (nome_fantasia, cnpj, cidade_sede)
    VALUES
        ('TransGo', '22345678000101', 'Goiânia'),
        ('LogiBrasil', '22345678000102', 'Anápolis'),
        ('CargaRápida', '22345678000103', 'Brasília'),
        ('Rodomax', '22345678000104', 'Uberlândia'),
        ('ExpressoSul', '22345678000105', 'São Paulo'),
        ('NordesteCargo', '22345678000106', 'Salvador');

INSERT INTO Veiculo (placa, modelo, capacidade_kg)
    VALUES
        ('ABC1D23', 'Mercedes Atego', 8000),
        ('XYZ9K88', 'Volvo FH', 20000),
        ('BRA2E45', 'Scania R450', 18000),
        ('QWE7T89', 'Iveco Tector', 9000),
        ('JKL4M12', 'Ford Cargo', 12000),
        ('MNO5P34', 'Volkswagen Constellation', 15000);

INSERT INTO Motorista (nome, cpf, cnh, celular, transportadora_id_transportadora)
    VALUES
        ('Carlos Silva', '11122233344', 'CNH12345', '62988880001', 1),
        ('João Souza', '55566677788', 'CNH67890', '62988880002', 2),
        ('Pedro Santos', '22233344455', 'CNH54321', '62988880003', 3),
        ('Lucas Oliveira', '33344455566', 'CNH98765', '62988880004', 4),
        ('Marcos Pereira', '44455566677', 'CNH45678', '62988880005', 5),
        ('Rafael Costa', '66677788899', 'CNH65432', '62988880006', 6);

INSERT INTO Pedido (data_emissao, valor_total, status_entrega, cliente_id_cliente, transportadora_id_transportadora, veiculo_id_veiculo)
    VALUES
        ('2026-03-01', 1500.50, 'Em transporte', 1, 1, 1),
        ('2026-03-02', 2300.00, 'Aguardando coleta', 2, 2, 2),
        ('2026-03-03', 1800.75, 'Entregue', 3, 3, 3),
        ('2026-03-04', 3200.00, 'Em transporte', 4, 4, 4),
        ('2026-03-05', 2750.20, 'Aguardando coleta', 5, 5, 5),
        ('2026-03-06', 4100.90, 'Entregue', 6, 6, 6);
        ('2026-03-07', 1200.00, 'Em transporte', 1, 2, 3),
        ('2026-03-08', 980.50, 'Aguardando coleta', 2, 3, 4),
        ('2026-03-09', 2450.00, 'Entregue', 3, 4, 5),
        ('2026-03-10', 3100.75, 'Em transporte', 4, 5, 6),
        ('2026-03-11', 1670.40, 'Aguardando coleta', 5, 6, 1),
        ('2026-03-12', 2890.00, 'Entregue', 6, 1, 2),
        ('2026-03-13', 1999.99, 'Em transporte', 1, 3, 5),
        ('2026-03-14', 1450.00, 'Aguardando coleta', 2, 4, 6),
        ('2026-03-15', 3750.80, 'Entregue', 3, 5, 1),
        ('2026-03-16', 2150.60, 'Em transporte', 4, 6, 2),
        ('2026-03-17', 990.00, 'Aguardando coleta', 5, 1, 3),
        ('2026-03-18', 4020.35, 'Entregue', 6, 2, 4),
        ('2026-03-19', 2780.90, 'Em transporte', 1, 4, 6),
        ('2026-03-20', 1880.25, 'Aguardando coleta', 2, 5, 1),
        ('2026-03-21', 3225.10, 'Entregue', 3, 6, 2),
        ('2026-03-22', 2560.70, 'Em transporte', 4, 1, 3),
        ('2026-03-23', 3105.55, 'Aguardando coleta', 5, 2, 4),
        ('2026-03-24', 1740.80, 'Entregue', 6, 3, 5),
        ('2026-03-25', 2210.30, 'Em transporte', 1, 5, 2),
        ('2026-03-26', 2985.00, 'Aguardando coleta', 2, 6, 3);

INSERT INTO Motorista_Veiculo (data_inicio, data_fim, turno, motorista_id_motorista, veiculo_id_veiculo)
    VALUES
        ('2026-03-01', NULL, 'Diurno', 1, 1),
        ('2026-03-02', NULL, 'Noturno', 2, 2),
        ('2026-03-03', NULL, 'Diurno', 3, 3),
        ('2026-03-04', NULL, 'Noturno', 4, 4),
        ('2026-03-05', NULL, 'Diurno', 5, 5),
        ('2026-03-06', NULL, 'Noturno', 6, 6);

-- INSERT QUE FALHA
INSERT INTO Cliente (nome_razao_social, cnpj_cpf, telefone, endereco)
    VALUES
        ('Empresa Duplicada', '12345678000101', '62999999999', 'Rua X, Goiânia');

-- Consulta de dados nas tabelas do banco de dados

SELECT *
FROM Cliente;

SELECT *
FROM Motorista
WHERE nome LIKE 'C%'
AND transportadora_id_transportadora >= 1;

SELECT *
FROM Pedido
ORDER BY valor_total DESC;

SELECT SUM(valor_total) AS total_fretes
FROM Pedido;

-- Atualização de dados nas tabelas do banco de dados

UPDATE Transportadora
SET cidade_sede = 'Campinas'
WHERE id_transportadora = 1;

UPDATE Pedido
SET valor_total = valor_total * 1.10
WHERE status_entrega = 'Em transporte';

-- Exclusão de dados nas tabelas do banco de dados

DELETE FROM Motorista_Veiculo
WHERE id_motorista_veiculo = 6;

DELETE FROM Cliente
WHERE id_cliente = 1;