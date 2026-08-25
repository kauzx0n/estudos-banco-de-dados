-- Comando para criar um novo banco de dados
CREATE DATABASE escola;

-- Comandos serve para habilitar o banco
USE escola;

-- Criar a tabela aula
CREATE TABLE sala (
idsala INT,
nomesala VARCHAR (45),
capacidadesala INT,
PRIMARY KEY (idsala)
);


-- Criar a tabela turma
CREATE TABLE turma (
idturma INT,
nomeeturma VARCHAR (45),
periodo VARCHAR (45),
sala_idsala INT,
PRIMARY KEY (idturma)
);

-- Criar a tabela professor
CREATE TABLE professor (
idprofessor INT,
nomeprof VARCHAR (45),
formacaoprof VARCHAR (45),
turma_idturma INT,
PRIMARY KEY (idprofessor)
);

-- Criar a tabela aula
CREATE TABLE aula (
idaula INT,
nomeaulaf VARCHAR (45),
professor_idprofessor INT,
PRIMARY KEY (idaula)
);