CREATE DATABASE Escola;

USE Escola;

CREATE TABLE Professores (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    especialidade VARCHAR(100)
);

CREATE TABLE Alunos (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE,
    email VARCHAR(100),
    telefone VARCHAR(20)
);

CREATE TABLE Disciplinas (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome_disciplina VARCHAR(100) NOT NULL,
    carga_horaria INT,
    id_professor INT,

    FOREIGN KEY (id_professor)
    REFERENCES Professores(id_professor)
);

SHOW TABLES;

-- Inserir mais 3 professores
INSERT INTO Professores (nome, email, telefone, especialidade)
VALUES 
('Fernanda Oliveira', 'fernanda@email.com', '16944444444', 'História'),
('Ricardo Mendes', 'ricardo@email.com', '16933333333', 'Física'),
('Juliana Costa', 'juliana@email.com', '16922222222', 'Português');

-- Inserir mais 3 alunos
INSERT INTO Alunos (nome, data_nascimento, email, telefone)
VALUES 
('João Pereira', '2004-03-10', 'joao@email.com', '16977777777'),
('Mariana Lima', '2006-11-22', 'mariana@email.com', '16966666666'),
('Pedro Santos', '2005-01-30', 'pedro@email.com', '16955555555');

-- Inserir mais 3 disciplinas
INSERT INTO Disciplinas (nome_disciplina, carga_horaria, id_professor)
VALUES 
('História', 60, 2),
('Física', 90, 3),
('Português', 70, 4);

-- Consulta e visualizar as tabelas
SELECT * FROM Professores;
SELECT * FROM Alunos;
SELECT * FROM Disciplinas;
