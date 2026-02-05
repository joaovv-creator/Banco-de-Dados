/* Aula inaugural - Banco de dados*/
create database aulainaugural;
use aulainaugural;

/* Tabela de uf*/
create table tabufcidade (
codufcidade int not null auto_increment,
nomeufcidade varchar(40),

constraint pkcodufcidade primary key (codufcidade) 
);

alter table tabufcidade drop nomeufcidade;
alter table tabufcidade add nomeufcidade char(2);

/*Inserção de Unidades da Federação*/
insert into tabufcidade (nomeufcidade) values ('MG');
insert into tabufcidade (nomeufcidade) values ('SP');
insert into tabufcidade (nomeufcidade) values ('MT');
insert into tabufcidade (nomeufcidade) values ('BA');
insert into tabufcidade (nomeufcidade) values ('SE');

/*Tabela de Cargo*/
create table tabcargo (
codcargo int not null auto_increment,
nomecargo varchar(40),

constraint pkcodcargo primary key(codcargo)
);

/*Inserção de Cargos*/
insert into tabcargo (nomecargo) values ('Analista de Sistemas');
insert into tabcargo (nomecargo) values ('Médico');
insert into tabcargo (nomecargo) values ('Técnico em Enfermagem');
insert into tabcargo (nomecargo) values ('Auxiliar de Serviços');
insert into tabcargo (nomecargo) values ('Auxiliar de Escritório');

select * from tabcargo;


/*Tabela de Cidade*/
create table tabcidade(
codcidade int not null auto_increment,
nomecidade varchar(40),

constraint pkcodcidade primary key (codcidade)
);

alter table tabcidade add constraint fkcodufcidade foreign key (codufcidade) references tabufcidade(codufcidade); 

select * from tabcidade;

/*Inserção de Cidades*/
insert into tabcidade (nomecidade, codufcidade) values ('Muriaé', 1);
insert into tabcidade (nomecidade, codufcidade) values ('Leopoldina', 1);
insert into tabcidade (nomecidade, codufcidade) values ('Ubatuba', 2);
insert into tabcidade (nomecidade, codufcidade) values ('Guarulhos', 2);
insert into tabcidade (nomecidade, codufcidade) values ('Xique-Xique', 3);
insert into tabcidade (nomecidade, codufcidade) values ('Salvador', 3);
insert into tabcidade (nomecidade, codufcidade) values ('Cuiabá', 4);
insert into tabcidade (nomecidade, codufcidade) values ('Sinape', 4);
insert into tabcidade (nomecidade, codufcidade) values ('Aracaju', 5);
insert into tabcidade (nomecidade, codufcidade) values ('Nossa Senhora do Socorro', 5);


/*Tabela de Cliente*/
create table tabcliente(
codcliente int not null auto_increment,
nomecliente varchar(40),
datanascliente date,
emailcliente varchar(40),

constraint pkcodcliente primary key (codcliente)
);
alter table tabcliente add codcidade int;
alter table tabcliente add constraint fkcocidade foreign key (codcidade) references tabcidade(codcidade);

/*Inserindo na Tabela cliente*/
INSERT INTO tabcliente 
(nomecliente, datanascliente, emailcliente, codcidade) 
VALUES
('Ana Souza', '1995-03-12', 'ana.souza@email.com', 8),
('Bruno Lima', '1990-07-22', 'bruno.lima@email.com', 9),
('Carla Mendes', '1988-11-05', 'carla.mendes@email.com', 10),
('Diego Rocha', '1997-01-18', 'diego.rocha@email.com', 11),
('Eduarda Pires', '2000-06-30', 'eduarda.pires@email.com', 12),
('Felipe Nunes', '1992-09-14', 'felipe.nunes@email.com', 13),
('Gabriela Alves', '1996-04-27', 'gabriela.alves@email.com', 14),
('Henrique Costa', '1985-12-09', 'henrique.costa@email.com', 15),
('Isabela Torres', '1999-08-21', 'isabela.torres@email.com', 16),
('João Batista', '1991-02-02', 'joao.batista@email.com', 17),

('Larissa Falcão', '1998-10-11', 'larissa.falcao@email.com', 8),
('Marcos Vinicius', '1987-05-19', 'marcos.vinicius@email.com', 9),
('Natalia Ribeiro', '1993-03-07', 'natalia.ribeiro@email.com', 10),
('Otavio Azevedo', '1996-07-25', 'otavio.azevedo@email.com', 11),
('Patricia Guimaraes', '1989-01-30', 'patricia.guimaraes@email.com', 12),
('Rafael Teixeira', '1994-06-16', 'rafael.teixeira@email.com', 13),
('Sabrina Lopes', '2001-09-03', 'sabrina.lopes@email.com', 14),
('Thiago Martins', '1990-12-20', 'thiago.martins@email.com', 15),
('Ursula Freitas', '1997-04-09', 'ursula.freitas@email.com', 16),
('Victor Moreira', '1986-08-28', 'victor.moreira@email.com', 17),

('Amanda Peixoto', '1995-11-13', 'amanda.peixoto@email.com', 8),
('Bruna Carvalho', '1992-02-17', 'bruna.carvalho@email.com', 9),
('Caio Rangel', '1998-05-06', 'caio.rangel@email.com', 10),
('Daniela Prado', '1991-09-24', 'daniela.prado@email.com', 11),
('Elias Monteiro', '1984-07-15', 'elias.monteiro@email.com', 12),
('Fernanda Coelho', '1999-12-01', 'fernanda.coelho@email.com', 13),
('Gustavo Macedo', '1996-03-29', 'gustavo.macedo@email.com', 14),
('Helena Barros', '2000-06-08', 'helena.barros@email.com', 15),
('Igor Paiva', '1988-10-19', 'igor.paiva@email.com', 16),
('Juliana Reis', '1994-01-27', 'juliana.reis@email.com', 17),

('Lucas Fonseca', '1993-04-18', 'lucas.fonseca@email.com', 8),
('Mariana Duarte', '1997-07-09', 'mariana.duarte@email.com', 9),
('Nelson Farias', '1985-12-22', 'nelson.farias@email.com', 10),
('Olivia Pacheco', '2001-02-14', 'olivia.pacheco@email.com', 11),
('Paulo Henrique', '1990-08-31', 'paulo.henrique@email.com', 12),
('Quezia Moraes', '1996-11-05', 'quezia.moraes@email.com', 13),
('Renato Borges', '1989-06-23', 'renato.borges@email.com', 14),
('Simone Tavares', '1998-03-11', 'simone.tavares@email.com', 15),
('Talita Araujo', '2000-09-02', 'talita.araujo@email.com', 16),
('William Santos', '1991-01-16', 'william.santos@email.com', 17),

('Yasmin Queiroz', '1999-05-28', 'yasmin.queiroz@email.com', 8),
('Alexandre Cunha', '1987-10-07', 'alexandre.cunha@email.com', 9),
('Beatriz Rios', '1995-12-19', 'beatriz.rios@email.com', 10),
('Cesar Leme', '1992-03-04', 'cesar.leme@email.com', 11),
('Debora Silveira', '1998-07-21', 'debora.silveira@email.com', 12),
('Everton Gama', '1986-06-13', 'everton.gama@email.com', 13),
('Flavia Neves', '1994-11-29', 'flavia.neves@email.com', 14),
('Guilherme Antunes', '1990-02-08', 'guilherme.antunes@email.com', 15),
('Heloisa Braga', '2001-04-25', 'heloisa.braga@email.com', 16),
('Ivan Cardoso', '1989-09-17', 'ivan.cardoso@email.com', 17),

('Jeferson Maia', '1996-01-06', 'jeferson.maia@email.com', 8),
('Karen Dantas', '1993-05-14', 'karen.dantas@email.com', 9),
('Leonardo Pina', '1988-08-03', 'leonardo.pina@email.com', 10),
('Monica Rangel', '1997-12-26', 'monica.rangel@email.com', 11),
('Nicolas Ferraz', '2000-07-18', 'nicolas.ferraz@email.com', 12),
('Priscila Lobo', '1991-03-09', 'priscila.lobo@email.com', 13),
('Rodrigo Meireles', '1985-10-30', 'rodrigo.meireles@email.com', 14),
('Sheila Coutinho', '1999-06-02', 'sheila.coutinho@email.com', 15),
('Tiago Pimentel', '1994-09-11', 'tiago.pimentel@email.com', 16),
('Vanessa Moraes', '1998-02-20', 'vanessa.moraes@email.com', 17),

('Walter Pacheco', '1987-04-12', 'walter.pacheco@email.com', 8),
('Aline Moura', '1996-08-23', 'aline.moura@email.com', 9),
('Bernardo Silveira', '1991-11-06', 'bernardo.silveira@email.com', 10),
('Camila Furtado', '1999-02-15', 'camila.furtado@email.com', 11),
('Douglas Rezende', '1988-07-28', 'douglas.rezende@email.com', 12),
('Elaine Torres', '1994-10-19', 'elaine.torres@email.com', 13),
('Fabio Cunha', '1985-01-09', 'fabio.cunha@email.com', 14),
('Giovana Lins', '2000-05-21', 'giovana.lins@email.com', 15),
('Heitor Magalhães', '1993-09-14', 'heitor.magalhaes@email.com', 16),
('Irene Vasconcelos', '1989-12-03', 'irene.vasconcelos@email.com', 17),

('Jonas Albuquerque', '1997-06-18', 'jonas.albuquerque@email.com', 8),
('Kelly Fontes', '1995-03-27', 'kelly.fontes@email.com', 9),
('Leandro Paes', '1990-08-11', 'leandro.paes@email.com', 10),
('Milena Guedes', '2001-01-30', 'milena.guedes@email.com', 11),
('Norberto Salgado', '1986-05-09', 'norberto.salgado@email.com', 12),
('Patricia Lacerda', '1992-11-24', 'patricia.lacerda@email.com', 13),
('Renan Couto', '1998-04-07', 'renan.couto@email.com', 14),
('Silvia Brandão', '1994-09-29', 'silvia.brandao@email.com', 15),
('Tales Moretti', '1987-02-16', 'tales.moretti@email.com', 16),
('Viviane Prado', '1999-07-05', 'viviane.prado@email.com', 17),

('William Rocha', '1991-10-13', 'william.rocha@email.com', 8),
('Xavier Pontes', '1985-06-22', 'xavier.pontes@email.com', 9),
('Yuri Fagundes', '1996-12-08', 'yuri.fagundes@email.com', 10),
('Zuleica Pinho', '1993-03-17', 'zuleica.pinho@email.com', 11),
('Anderson Brito', '1989-08-26', 'anderson.brito@email.com', 12),
('Bianca Teles', '2000-11-04', 'bianca.teles@email.com', 13),
('Cristiano Araujo', '1994-01-19', 'cristiano.araujo@email.com', 14),
('Denise Holanda', '1997-05-28', 'denise.holanda@email.com', 15),
('Eduardo Peçanha', '1986-09-15', 'eduardo.pecanha@email.com', 16),
('Flavia Guedes', '1998-02-01', 'flavia.guedes@email.com', 17),

('Arthur Farias', '1992-04-10', 'arthur.farias@email.com', 8),
('Brenda Monteiro', '1998-07-22', 'brenda.monteiro@email.com', 9),
('Carlos Eduardo', '1987-11-03', 'carlos.eduardo@email.com', 10),
('Daniela Pacheco', '1995-01-18', 'daniela.pacheco@email.com', 11),
('Everton Nogueira', '1990-06-29', 'everton.nogueira@email.com', 12),
('Fernanda Leal', '1999-09-14', 'fernanda.leal@email.com', 13),
('Gustavo Rangel', '1986-02-25', 'gustavo.rangel@email.com', 14),
('Helena Monte', '2001-12-07', 'helena.monte@email.com', 15),
('Igor Siqueira', '1993-08-19', 'igor.siqueira@email.com', 16),
('Juliana Furtado', '1997-05-31', 'juliana.furtado@email.com', 17);

select * from tabcliente;

/*Tabela de Funcionários*/
create table tabfuncionario(
codfuncionario int not null auto_increment,
nomefuncionario varchar(40),
salariofuncionario decimal(10,2),
codcidade int,

constraint pkcodfuncionario primary key (codfuncionario),
constraint fkcodcidade foreign key (codcidade) references tabcidade (codcidade)
);


/*Inserindo funcionários*/
INSERT INTO tabfuncionario 
(nomefuncionario, salariofuncionario, codcidade, codcargo) 
VALUES
('Arthur Almeida', 2200.00, 8, 2),
('Bruno Santos', 1800.00, 9, 1),
('Carla Menezes', 2200.00, 10, 2),
('Diego Ferreira', 2000.00, 11, 3),
('Eduarda Lima', 2500.00, 12, 4),
('Felipe Rocha', 1800.00, 13, 1),
('Gabriela Pires', 2200.00, 14, 2),
('Henrique Costa', 2800.00, 15, 5),
('Isabela Nogueira', 2000.00, 16, 3),
('João Batista', 1800.00, 17, 1),
('Larissa Falcão', 2500.00, 8, 4),
('Marcos Vinícius', 2800.00, 9, 5),
('Natalia Ribeiro', 2200.00, 10, 2),
('Otávio Azevedo', 2000.00, 11, 3),
('Patricia Guimarães', 2800.00, 12, 5);

select nomefuncionario as 'Nome Funcionário',nomecidade as 'Nome Cidade', nomecargo as 'Nome Cargo' from tabfuncionario 
inner join tabcidade on tabfuncionario.codcidade = tabcidade.codcidade
inner join tabcargo on tabfuncionario.codcargo = tabcargo.codcargo
where nomecargo = 'Médico' and nomecidade = 'Cuiabá'; 

select * from tabcidade;

show tables;
