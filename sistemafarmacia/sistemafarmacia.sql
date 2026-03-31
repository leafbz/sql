-- Criar database
create database sistemafarmacia;
-- Deletar database
drop database sistemafarmacia;
-- Criar tabela
create table farmacia(cnpj char(14) primary key, nome varchar(255) not null, telefone int, rua varchar(255) not null, numero varchar(20) not null, complemento varchar(100), bairro varchar(100) not null, cidade varchar(100) not null, estado CHAR(2) not null, cep bigint not null);

CREATE TABLE farmaceutico (rg INT PRIMARY KEY, nome VARCHAR(255) NOT NULL, cnpj CHAR(14), FOREIGN KEY(cnpj) REFERENCES farmacia(cnpj));

CREATE TABLE produto(codproduto INT PRIMARY KEY, qtdproduto INT NOT NULL, valorproduto DECIMAL(10,2) NOT NULL, cnpj CHAR(14), FOREIGN KEY(cnpj) REFERENCES farmacia(cnpj));
-- Alterar coluna 
ALTER TABLE farmacia 
MODIFY cep CHAR(8) NOT NULL;

ALTER TABLE farmacia
MODIFY telefone BIGINT NOT NULL;

ALTER TABLE produto 
MODIFY codproduto INT AUTO_INCREMENT;
-- Deletar tabela
drop table farmacia;
-- Inserir dados
insert into farmacia(cnpj, nome, telefone, rua, numero, complemento, bairro, cidade, estado, cep)
values("00000000000000", "Farmácia xdd", 1133224455, "Rua das Flores", "123", "Próximo ao mercado", "Centro", "São Paulo", "SP", "01001000");

insert into farmacia(cnpj, nome, telefone, rua, numero, complemento, bairro, cidade, estado, cep)
values("11111111111111", "Farmácia kekw", 11999990001, "Av. Brasil", "1000", NULL, "Jardins", "São Paulo", "SP", "04152000");

insert into farmacia(cnpj, nome, telefone, rua, numero, complemento, bairro, cidade, estado, cep)
values("22222222222222", "Drogaria poggers", 11988887777, "Rua Central", "45", "Sala 2", "Centro", "Campinas", "SP", "13010000");

insert into farmacia(cnpj, nome, telefone, rua, numero, complemento, bairro, cidade, estado, cep)
values("33333333333333", "Farmácia lul", 11977777666, "Rua Saúde", "789", NULL, "Vila Nova", "Santos", "SP", "11015000");

INSERT INTO farmaceutico(rg, nome, cnpj)
VALUES(00000000, "Gabriel Henud", '11111111111111');

INSERT INTO produto( qtdproduto, valorproduto, cnpj)
VALUES(50, 19.90, "11111111111111")
-- Alterar dados
UPDATE farmacia SET telefone = 11987654321
WHERE cnpj = "00000000000000";
-- Deletar dados
DELETE FROM farmacia
WHERE cnpj = "00000000000000";

