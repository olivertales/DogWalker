SET NAMES utf8mb4;

DROP DATABASE IF EXISTS dogwalker;
CREATE DATABASE dogwalker CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE dogwalker;

CREATE TABLE cliente (
  id_cliente INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  cpf VARCHAR(15) NOT NULL,
  telefone VARCHAR(15) NOT NULL,
  email VARCHAR(50) NULL UNIQUE,
  endereco VARCHAR(50) NOT NULL,
  cidade VARCHAR(20) NOT NULL,
  bairro VARCHAR(20) NOT NULL,
  cep VARCHAR(10) NOT NULL,
  data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_alteracao TIMESTAMP 
);

CREATE TABLE cao (
  id_cao INT AUTO_INCREMENT PRIMARY KEY,
  id_cliente INT NOT NULL,
  nome VARCHAR(50) NOT NULL,
  idade INT,
  porte CHAR(1),
  peso INT,
  data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_alteracao TIMESTAMP,
  FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente) ON DELETE CASCADE
);

CREATE TABLE passeio (
  id_cao INT NOT NULL,
  distancia_m INT,
  duracao TIMESTAMP NOT NULL,
  preco DECIMAL(10,2) NOT NULL CHECK (preco > 0),
  data_partida TIMESTAMP NOT NULL,
  endereco_encontro VARCHAR(30), -- assumimos que se não houver será no endereço do cliente
  data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_alteracao TIMESTAMP,
  FOREIGN KEY (id_cao) REFERENCES cao (id_cao)
  FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente) ON DELETE CASCADE
);
