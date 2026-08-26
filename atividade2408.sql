CREATE DATABASE projeto_xpto;

USE projeto_xpto;

CREATE TABLE empresa(
id_empresa INT NOT NULL PRIMARY KEY,
codigoempresa INT,
nomeempresa VARCHAR(45),
rua VARCHAR(45),
numero INT,
bairo VARCHAR(45),
cidade VARCHAR(45),
estado VARCHAR(45),
cep INT
);

CREATE TABLE consultor(
id_consultor INT NOT NULL PRIMARY KEY,
nomeconsultor VARCHAR(100),
cpf BIGINT(11),
especializacao VARCHAR(45),
funcaoexercida VARCHAR(45)
);

CREATE TABLE unidade(
id_unidade INT NOT NULL PRIMARY KEY,
nomegerente VARCHAR(45),
nomesupervisor VARCHAR(45)
);


CREATE TABLE departamento(
id_departamento INT NOT NULL PRIMARY KEY,
nomedepartamento VARCHAR(45),
sigla VARCHAR(10),
centrocusto INT,
unidade_id INT,
FOREIGN KEY (unidade_id) REFERENCES unidade(id_unidade)
);

CREATE TABLE projeto(
id_projeto INT NOT NULL PRIMARY KEY,
numeroprojeto INT,
datainicio DATE,
datafim DATE,
valorprojeto DECIMAL(8,2),
departamento_id INT,
empresa_id INT,
consultor_id INT,
FOREIGN KEY (empresa_id) REFERENCES empresa(id_empresa),
FOREIGN KEY (departamento_id) REFERENCES departamento(id_departamento),
FOREIGN KEY (consultor_id) REFERENCES consultor(id_consultor)
);