USE master
GO

CREATE DATABASE reparos
GO

USE reparos
GO

DROP TABLE IF EXISTS cliente
DROP TABLE IF EXISTS veiculo
DROP TABLE IF EXISTS categoria
DROP TABLE IF EXISTS funcionario
DROP TABLE IF EXISTS peca
DROP TABLE IF EXISTS telefoneCliente
DROP TABLE IF EXISTS reparo

CREATE TABLE cliente (

id INT NOT NULL IDENTITY(3401, 15),
nome VARCHAR(100) NOT NULL,
logradouro VARCHAR(100) NOT NULL,
numero VARCHAR(100) NOT NULL CHECK(numero > 0),
cep CHAR(8) NOT NULL,
CONSTRAINT chk_cep CHECK(LEN(cep) = 8),
complemento VARCHAR(255) NOT NULL,

PRIMARY KEY (id)

)
GO

CREATE TABLE veiculo (

placa char(7) NOT NULL,
CONSTRAINT chk_placa CHECK(LEN(placa) = 7),
marca VARCHAR(30) NOT NULL,
modelo VARCHAR(15) NOT NULL,
cor VARCHAR(15) NOT NULL,
anoFabric INT NOT NULL CHECK(anoFabric > 1997),
anoModelo INT NOT NULL CHECK(anoModelo > 1997),
CONSTRAINT chk_modelos CHECK(anoModelo = anoFabric OR anoFabric = anoModelo + 1),
dataAquisicao DATE NOT NULL,
clienteId INT NOT NULL

PRIMARY KEY (placa)
FOREIGN KEY (clienteId) REFERENCES cliente(id)

)
GO

CREATE TABLE categoria (

id INT NOT NULL IDENTITY(1, 1),
categoria VARCHAR(10) NOT NULL,
valorHora DECIMAL(4,2) NOT NULL CHECK(valorHora > 0)

PRIMARY KEY (id),

CONSTRAINT chk_valorHora_categoria CHECK (

	(categoria = 'Estagiario' AND valorHora > 15) OR
	(categoria = 'Nivel 1' AND valorHora > 25) OR
	(categoria = 'Nível 2' AND valorHora > 35) OR
	(categoria = 'Nível 3' AND valorHora > 50)

)

)
GO

CREATE TABLE funcionario (

id INT NOT NULL IDENTITY(101, 1),
nome VARCHAR(100) NOT NULL,
logradouro VARCHAR(200) NOT NULL,
numero INT NOT NULL,
telefone CHAR(11) NOT NULL,
categoriaHabilitacao VARCHAR(2) NOT NULL CHECK(UPPER(categoriaHabilitacao) = 'A' OR UPPER(categoriaHabilitacao) = 'B' OR UPPER(categoriaHabilitacao) = 'C' OR UPPER(categoriaHabilitacao) = 'D' OR UPPER(categoriaHabilitacao) = 'E'),
categoriaId INT NOT NULL

PRIMARY KEY (id)
FOREIGN KEY (categoriaId) REFERENCES categoria(id)

)
GO

CREATE TABLE peca (

id INT NOT NULL IDENTITY(3411, 7),
nome VARCHAR(30) NOT NULL UNIQUE,
preco DECIMAL(4,2) NOT NULL CHECK(preco > 0),
estoque INT NOT NULL CHECK(estoque > 10)

PRIMARY KEY(id)

)
GO

CREATE TABLE telefoneCliente (

clienteId INT NOT NULL,
telefone VARCHAR(11) NOT NULL,
CONSTRAINT chk_tel CHECK(LEN(telefone) = 10 OR LEN(telefone) = 11),

PRIMARY KEY (telefone),
FOREIGN KEY (clienteId) REFERENCES cliente(id)

)
GO

CREATE TABLE reparo (

veiculoPlaca CHAR(7) NOT NULL,
funcionarioId INT NOT NULL,
pecaId INT NOT NULL,
dataR DATE NOT NULL DEFAULT(GETDATE()),
custoTotal DECIMAL(4,2) NOT NULL CHECK(custoTotal > 0),
tempo INT NOT NULL CHECK(tempo > 0)

PRIMARY KEY (dataR)
FOREIGN KEY (veiculoPlaca) REFERENCES veiculo(placa),
FOREIGN KEY (funcionarioId) REFERENCES funcionario(id),
FOREIGN KEY (pecaId) REFERENCES peca(id)

)
GO