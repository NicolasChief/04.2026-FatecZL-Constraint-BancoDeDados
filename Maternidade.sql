USE master

CREATE DATABASE maternidade
GO

USE maternidade

DROP TABLE IF EXISTS mae
DROP TABLE IF EXISTS bebe
DROP TABLE IF EXISTS medico
DROP TABLE IF EXISTS bebeMedico

CREATE TABLE mae (

id INT NOT NULL IDENTITY(1001, 1),
nome VARCHAR(50) NOT NULL,
logradouroEndereco VARCHAR(100) NOT NULL,
numeroEndereco INT NOT NULL CHECK(numeroEndereco > 0),
cepEndereco CHAR(8) NOT NULL,
CONSTRAINT chk_cep CHECK(LEN(cepEndereco) = 8),
complementoEndereco VARCHAR(200) NOT NULL,
telefone CHAR(10) NOT NULL,
CONSTRAINT chk_tel CHECK(LEN(telefone) = 10),
dataNasc DATE NOT NULL

PRIMARY KEY(id)

)
GO

CREATE TABLE bebe (

id INT NOT NULL IDENTITY(1, 1),
nome VARCHAR(60) NOT NULL,
dataNasc DATE NOT NULL DEFAULT(GETDATE()),
altura DECIMAL(7,2) NOT NULL CHECK(altura > 0),
peso DECIMAL(4,3) NOT NULL CHECK(peso > 0),
maeId INT NOT NULL

PRIMARY KEY(id)
FOREIGN KEY(maeId) REFERENCES mae(id)

)
GO

CREATE TABLE medico (

crmNum INT NOT NULL,
crmUf CHAR(2) NOT NULL,
nome VARCHAR(60) NOT NULL,
telefoneCelular CHAR(11) NOT NULL UNIQUE,
CONSTRAINT chk_telC CHECK(LEN(telefoneCelular) = 11),
especialidade VARCHAR(30) NOT NULL

PRIMARY KEY(crmNum, crmUf),

)
GO

CREATE TABLE bebeMedico (

bebeId INT NOT NULL,
medCrm INT NOT NULL,
medUf CHAR(2) NOT NULL

PRIMARY KEY(bebeId, medCrm, medUf)

FOREIGN KEY (bebeId) REFERENCES bebe(id),
FOREIGN KEY (medCrm, medUf) REFERENCES medico(crmNum, crmUf)

)
GO