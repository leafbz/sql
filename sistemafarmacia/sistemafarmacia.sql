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

-- Alterar dados
UPDATE farmacia SET telefone = 11987654321
WHERE cnpj = "00000000000000";

-- Listar todos os dados
SELECT * FROM farmacia;

-- Listar dados de colunas
SELECT nome, cidade FROM farmacia;

-- Listar com filtro
SELECT * FROM farmacia 
WHERE cidade = 'São Paulo' AND bairro = 'Jardins'
OR cidade = 'Campinas';

SELECT * FROM produto 
WHERE valorproduto BETWEEN 10 AND 50; 

-- Busca por texto
SELECT * FROM farmacia WHERE nome LIKE 'Farmácia%';

-- Busca por palavra-chave
SELECT * FROM farmacia WHERE nome LIKE '%poggers%';

-- Ordem asc.
SELECT * FROM farmacia ORDER BY nome ASC;

-- Ordem desc.
SELECT * FROM farmacia ORDER BY cidade DESC;

-- Limite de registros
SELECT * FROM farmacia LIMIT 2;

-- Mostrar o produto mais barato
SELECT * FROM produto ORDER BY valorproduto ASC LIMIT 1;

--  Where, Order By, Limit combinados
SELECT * FROM farmacia WHERE cidade = 'São Paulo' 
ORDER BY nome LIMIT 2;

-- Join relacionando tabelas
SELECT p.codproduto, p.valorproduto, fa.nome 
FROM produto p JOIN farmacia fa ON p.cnpj = fa.cnpj;

-- Inner Join - Farmaceutico e Farmácia
SELECT fa.nome f.nome f.cidade FROM farmaceutico fa INNER JOIN farmacia f ON farmaceutico.cnpj = farmacia.cnpj;

-- Inner Join + Where 
SELECT p.codproduto, p.valorproduto FROM produto p INNER JOIN farmacia f ON p.cnpj = f.cnpj WHERE f.nome = 'Farmácia kekw';

-- Inner Join + Order By
SELECT p.codproduto, p.valorproduto, f.nome FROM produto p INNER JOIN farmacia f ON p.cnpj = f.cnpj ORDER BY p.valorproduto ASC;

-- Deletar dados
DELETE FROM farmacia
WHERE cnpj = "00000000000000";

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

-- criar usuário
CREATE USER 'usuario_farmacia'@'localhost' IDENTIFIED BY 'senha123';

-- permissões gerais
GRANT ALL PRIVILEGES ON sistemafarmacia.* 
TO 'usuario_farmacia'@'localhost';

-- permissão apenas leitura
GRANT SELECT ON sistemafarmacia.* TO 'usuario_farmacia'@'localhost';

-- permissão específica
GRANT SELECT, INSERT ON sistemafarmacia.* TO 'usuario_farmacia'@'localhost';

-- remover permissão de insert
REVOKE INSERT ON sistemafarmacia.* FROM 'usuario_farmacia'@'localhost';

-- remover permissões 
REVOKE ALL PRIVILEGES ON sistemafarmacia.* FROM 'usuario_farmacia'@'localhost';

-- excluir usuário
DROP USER 'usuario_farmacia'@'localhost';