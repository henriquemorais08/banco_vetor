CREATE DATABASE Banco_vetor;

use Banco_vetor;

CREATE TABLE Agencias (
    id_agencia int primary key identity(1,1),
    nome_agencia VARCHAR(80) NOT NULL,
    codigo_agencia VARCHAR(10) UNIQUE,
    endereco VARCHAR(150),
    telefone VARCHAR(20) UNIQUE
);

CREATE TABLE Clientes (
    id_cliente int primary key identity (1,1),
    nome_cliente VARCHAR(80),
    cpf CHAR(14) UNIQUE,
    email VARCHAR(70) UNIQUE,
    telefone CHAR(20),
    id_agencia INT,

    FOREIGN KEY (id_agencia) REFERENCES Agencias(id_agencia)
);

CREATE TABLE Funcionarios (
    id_funcionario int primary key identity (1,1),
    nome VARCHAR(90),
    cpf CHAR(14) UNIQUE,
    email VARCHAR(50) UNIQUE,
    cargo VARCHAR(50),
    id_agencia INT,

    FOREIGN KEY (id_agencia) REFERENCES Agencias(id_agencia)
);

CREATE TABLE Contas (
    id_conta int primary key identity(1,1),
    numero_conta CHAR(20) UNIQUE,
    tipo_conta VARCHAR(10),
    saldo DECIMAL(10,2),
    id_cliente INT,
    id_agencia INT,

    CHECK (tipo_conta IN ('CORRENTE','POUPANCA')),CHECK (saldo >= 0),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),  
    FOREIGN KEY (id_agencia) REFERENCES Agencias(id_agencia)
);


INSERT INTO Agencias VALUES
('Agência Centro','AG001','Rua das Flores, 100 - Centro','(68)3223-1000'),
('Agência Bosque','AG002','Av. Ceará, 850 - Bosque','(68)3223-2000'),
('Agência Sul','AG003','Rua Rio Branco, 320 - Sul','(68)3223-3000');

INSERT INTO Clientes VALUES
('João Pereira','111.222.333-44','joao.pereira@email.com','(68)99911-1111',1),
('Maria Fernandes','222.333.444-55','maria.fernandes@email.com','(68)99922-2222',1),
('Pedro Almeida','333.444.555-66','pedro.almeida@email.com','(68)99933-3333',2),
('Ana Costa','444.555.666-77','ana.costa@email.com','(68)99944-4444',2),
('Lucas Martins','555.666.777-88','lucas.martins@email.com','(68)99955-5555',3),
('Beatriz Rocha','666.777.888-99','beatriz.rocha@email.com','(68)99966-6666',3);

INSERT INTO Funcionarios VALUES
('Carlos Nogueira','777.888.999-00','carlos.nogueira@bancovetor.com','Gerente',1),
('Fernanda Lima','888.999.000-11','fernanda.lima@bancovetor.com','Caixa',1),
('Rafael Souza','999.000.111-22','rafael.souza@bancovetor.com','Caixa',2),
('Juliana Alves','000.111.222-33','juliana.alves@bancovetor.com','Gerente',3);

INSERT INTO Contas VALUES
('10001-1','CORRENTE',2500.00,1,1),
('10002-2','POUPANCA',5400.00,1,1),
('10003-3','CORRENTE',1200.50,2,1),
('10004-4','CORRENTE',890.00,3,2),
('10005-5','POUPANCA',3200.00,4,2),
('10006-6','CORRENTE',150.75,5,3),
('10007-7','POUPANCA',7600.00,5,3),
('10008-8','CORRENTE',4300.20,6,3);

INSERT INTO Transacoes VALUES
(1,2,'DEPOSITO',500.00,'2026-06-01'),
(1,2,'SAQUE',200.00,'2026-06-02'),
(2,1,'DEPOSITO',1000.00,'2026-06-02'),
(3,2,'SAQUE',150.00,'2026-06-03'),
(4,3,'DEPOSITO',300.00,'2026-06-03'),
(5,3,'TRANSFERENCIA',400.00,'2026-06-04'),
(6,4,'DEPOSITO',150.75,'2026-06-04'),
(7,4,'SAQUE',600.00,'2026-06-05'),
(8,4,'DEPOSITO',900.20,'2026-06-05'),
(2,1,'SAQUE',250.00,'2026-06-06'),
(3,2,'DEPOSITO',700.00,'2026-06-06'),
(5,3,'SAQUE',180.00,'2026-06-07');

INSERT INTO Emprestimos VALUES
(2,15000.00,'2026-05-10','APROVADO'),
(4,8000.00,'2026-05-15','PENDENTE'),
(6,25000.00,'2026-05-20','NEGADO');

INSERT INTO ParcelasEmprestimo VALUES
(1,1,1350.00,'2026-06-10','PAGO'),
(1,2,1350.00,'2026-07-10','PENDENTE'),
(2,1,720.00,'2026-06-15','PENDENTE'),
(2,2,720.00,'2026-07-15','PENDENTE'),
(1,3,1350.00,'2026-08-10','PENDENTE'),
(2,3,720.00,'2026-08-15','PENDENTE');


SELECT * FROM Agencias;

SELECT * FROM Clientes;

SELECT * FROM Funcionarios;

SELECT * FROM Contas;

SELECT * FROM Transacoes;

SELECT * FROM Emprestimos;

SELECT * FROM ParcelasEmprestimo;