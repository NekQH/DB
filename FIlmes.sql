CREATE DATABASE cinema;
USE cinema;

CREATE TABLE Diretor (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100),
    Data_Nascimento DATE,
    Nacionalidade VARCHAR(50)
);

Create table comentario (
	ID int primary key auto_increment,
    ID_Filme int,
    ID_Usuario int,
    Comentario VARCHAR(300),
    Data_Comentario DATE
);

alter table "comentario" (
    ID_Filme int,
);

insert into comentario (ID_Filme, ID_Usuario, Comentario, Data_Comentario)
values
('1', 'Achei muito interessante este filme', '04/12/2025'),
('2', 'Achei muito ruim este filme', '12/12/2025'),
('3', 'Achei muito bonito este filme', '24/12/2025'),
('4', 'Achei muito forçado este filme', '30/12/2025'),
('5', 'Achei muito doido este filme', '04/01/2026'),
('6', 'Achei muito bosta este filme', '12/01/2026'),
('7', 'Achei uma obra de arte este filme', '13/01/2026'),
('8', 'Um sucesso no coração este filme', '13/01/2026'),
('9', 'Achei muito doideira e não entendi nada deste filme', '17/01/2026'),
('10', 'Achei muito legal este filme', '27/02/2026');

select * from usuario;

INSERT INTO Diretor (Nome, Data_Nascimento, Nacionalidade)
VALUES
('Lana Wachowski', '1965-06-21', 'Estados Unidos'),
('Christopher Nolan', '1970-07-30', 'Reino Unido'),
('Francis Ford Coppola', '1939-04-07', 'Estados Unidos'),
('Martin Scorsese', '1942-11-17', 'Estados Unidos'),
('Christopher Nolan', '1970-07-30', 'Reino Unido'),
('David Fincher', '1962-08-28', 'Estados Unidos'),
('Quentin Tarantino', '1963-03-27', 'Estados Unidos'),
('Peter Jackson', '1961-10-31', 'Nova Zelandia'),
('Fernando Meirelles', '1955-11-09', 'Brasil'),
('Vince Gilligan', '1967-02-10', 'Estados Unidos');

CREATE TABLE Filme (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Titulo VARCHAR(100),
    Sinopse TEXT,
    Ano_Lancamento INT,
    Genero VARCHAR(50),
    Classificacao VARCHAR(10),
    Diretor_ID INT,
    FOREIGN KEY (Diretor_ID) REFERENCES Diretor(ID)
);

INSERT INTO Filme (Titulo, Sinopse, Ano_Lancamento, Genero, Classificacao, Diretor_ID)
VALUES
('Matrix', 'Um programador descobre a verdade sobre a realidade em que vive.', 1999, 'Acao', 'PG-13', 1),
('Interestelar', 'Uma equipe de exploradores viaja através de um buraco de minhoca no espaço.', 2014, 'Ficção Científica', 'PG-13', 2),
('O Poderoso Chefão', 'A saga de uma família de mafiosos.', 1972, 'Drama', 'R', 3),
('Os Infiltrados', 'Um policial disfarçado se infiltra na máfia irlandesa em Boston.', 2006, 'Suspense', 'R', 4),
('A Origem', 'Um ladrão de sonhos é contratado para plantar uma ideia na mente de uma pessoa.', 2010, 'Ficção Científica', 'PG-13', 5),
('Clube da Luta', 'Um homem entediado e insone forma um clube de luta clandestino.', 1999, 'Drama', 'R', 6),
('Pulp Fiction', 'Histórias interligadas de criminosos de Los Angeles.', 1994, 'Crime', 'R', 7),
('O Senhor dos Anéis: A Sociedade do Anel', 'Um hobbit é incumbido de destruir um anel que pode dominar o mundo.', 2001, 'Fantasia', 'PG-13', 8),
('Cidade de Deus', 'A ascensão do crime organizado em uma favela do Rio de Janeiro.', 2002, 'Crime', 'R', 9),
('Vingadores: Ultimato', 'Os Vingadores se reúnem para derrotar Thanos e salvar o universo.', 2019, 'Ação', 'PG-13', 10);

CREATE TABLE Ator_Atriz (
    ID INT PRIMARY KEY,
    Nome VARCHAR(100),
    Data_Nascimento DATE,
    Nacionalidade VARCHAR(50)
);

INSERT INTO Ator_Atriz (ID, Nome, Data_Nascimento, Nacionalidade)
VALUES
(1, 'Leonardo DiCaprio', '1974-11-11', 'Estados Unidos'),
(2, 'Scarlett Johansson', '1984-11-22', 'Estados Unidos'),
(3, 'Tom Hanks', '1956-07-09', 'Estados Unidos'),
(4, 'Natalie Portman', '1981-06-09', 'Israel'),
(5, 'Brad Pitt', '1963-12-18', 'Estados Unidos'),
(6, 'Jennifer Lawrence', '1990-08-15', 'Estados Unidos'),
(7, 'Johnny Depp', '1963-06-09', 'Estados Unidos'),
(8, 'Meryl Streep', '1949-06-22', 'Estados Unidos'),
(9, 'Robert Downey Jr.', '1965-04-04', 'Estados Unidos'),
(10, 'Angelina Jolie', '1975-06-04', 'Estados Unidos');

CREATE TABLE Usuario (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome_Usuario VARCHAR(50),
    Email VARCHAR(100),
    Senha VARCHAR(50),
    Data_Nascimento DATE
);

INSERT INTO Usuario (Nome_Usuario, Email, Senha, Data_Nascimento)
VALUES
('joao_silva', 'joao.silva@gmail.com', 'senha123', '1987-08-15'),
('maria_santos', 'maria.santos@hotmail.com', 'senha456', '1992-03-25'),
('carlos_nascimento', 'carlos.nascimento@yahoo.com', 'senha789', '1979-11-10'),
('ana_pereira', 'ana.pereira@outlook.com', 'senhaabc', '1985-06-02'),
('rodrigo_oliveira', 'rodrigo.oliveira@example.com', 'senhaxyz', '1990-12-18'),
('camila_costa', 'camila.costa@example.com', 'senha123', '1983-09-21'),
('andre_almeida', 'andre.almeida@example.com', 'senha456', '1974-04-30'),
('patricia_rocha', 'patricia.rocha@example.com', 'senha789', '1997-02-07'),
('fernando_souza', 'fernando.souza@example.com', 'senhaabc', '1978-10-14'),
('vanessa_silveira', 'vanessa.silveira@example.com', 'senhaxyz', '1989-07-09');


CREATE TABLE Visualizacao (
    ID INT PRIMARY KEY,
    Usuario_ID INT,
    Filme_Serie_ID INT,
    Data_Hora_Visualizacao DATETIME,
    FOREIGN KEY (Usuario_ID) REFERENCES Usuario(ID),
    FOREIGN KEY (Filme_Serie_ID) REFERENCES Filme(ID) ON DELETE CASCADE
);


INSERT INTO Visualizacao (ID, Usuario_ID, Filme_Serie_ID, Data_Hora_Visualizacao)
VALUES
(1, 1, 1, '2024-05-01 20:30:00'),
(2, 2, 5, '2024-05-02 18:45:00'),
(3, 3, 7, '2024-05-03 21:15:00'),
(4, 4, 3, '2024-05-04 19:00:00'),
(5, 5, 9, '2024-05-05 22:00:00'),
(6, 6, 2, '2024-05-06 20:30:00'),
(7, 7, 10, '2024-05-07 19:45:00'),
(8, 9, 3, '2024-05-04 21:30:00'),
(9, 10, 6, '2024-05-02 21:30:00');

Select * From filme
