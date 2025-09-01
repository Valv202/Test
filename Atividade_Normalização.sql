CREATE DATABASE Atividade_Normalizacao;
USE Atividade_Normalizacao;

CREATE TABLE Cidade (
  id_cidade INT AUTO_INCREMENT PRIMARY KEY,
  Nome_cidade VARCHAR(100)
);

CREATE TABLE Fornecedor (
  id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
  Nome_fornecedor VARCHAR(120),
  id_cidade INT,
  FOREIGN KEY (id_cidade) REFERENCES Cidade(id_cidade)
);

CREATE TABLE Produto (
  id_produto INT AUTO_INCREMENT PRIMARY KEY,
  Produto VARCHAR(120)
);

CREATE TABLE Encomenda (
  id_encomenda INT AUTO_INCREMENT PRIMARY KEY,
  Data DATE,
  id_fornecedor INT,
  FOREIGN KEY (id_fornecedor) REFERENCES Fornecedor(id_fornecedor)
);

CREATE TABLE Filtro (
  id_encomenda INT,
  id_produto INT,
  quantidade INT,
  PRIMARY KEY (id_encomenda, id_produto),
  FOREIGN KEY (id_encomenda) REFERENCES Encomenda(id_encomenda),
  FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
);

INSERT INTO Cidade (Nome_cidade) VALUES
('São Paulo'),('Rio de Janeiro'),('Belo Horizonte'),('Curitiba'),('Porto Alegre'),
('Salvador'),('Fortaleza'),('Recife'),('Manaus'),('Belém'),
('Goiânia'),('Florianópolis'),('Natal'),('Campinas'),('Uberlândia');

INSERT INTO Fornecedor (Nome_fornecedor, id_cidade) VALUES
('Alpha Comércio',1),('Beta Distrib.',2),('Gamma Suprimentos',3),('Delta Atacado',4),('Epsilon Ltda',5),
('Zeta Fornecimentos',6),('Eta Importadora',7),('Theta Produtos',8),('Iota Log',9),('Kappa Ind.',10),
('Lambda Mercado',11),('Mu Materiais',12),('Nu Represent.',13),('Xi Comércio',14),('Omicron Distrib.',15);

INSERT INTO Produto (Produto) VALUES
('Leite em Pó'),('Açúcar'),('Farinha'),('Chocolate em Pó'),('Granola'),
('Aveia'),('Leite Condensado'),('Creme de Leite'),('Xarope'),('Copo 300ml'),
('Tampa 300ml'),('Pote 500ml'),('Canudo'),('Cobertura Morango'),('Cobertura Chocolate');

INSERT INTO Encomenda (Data, id_fornecedor) VALUES
('2025-05-01',1),('2025-05-02',2),('2025-05-03',3),('2025-05-04',4),('2025-05-05',5),
('2025-05-06',6),('2025-05-07',7),('2025-05-08',8),('2025-05-09',9),('2025-05-10',10),
('2025-05-11',11),('2025-05-12',12),('2025-05-13',13),('2025-05-14',14),('2025-05-15',15);

INSERT INTO Filtro (id_encomenda, id_produto, quantidade) VALUES
(1,1,10),
(2,2,20),
(3,3,15),
(4,4,12),
(5,5,30),
(6,6,25),
(7,7,18),
(8,8,22),
(9,9,40),
(10,10,50),
(11,11,60),
(12,12,10),
(13,13,14),
(14,14,16),
(15,15,8);

-- SELECT COUNT(*) FROM Cidade;
-- SELECT COUNT(*) FROM Fornecedor;
-- SELECT COUNT(*) FROM Produto;
-- SELECT COUNT(*) FROM Encomenda;
-- SELECT COUNT(*) FROM Filtro;
