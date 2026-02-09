    CREATE DATABASE aula0revisao
    GO
    USE aula0revisao
     
    CREATE TABLE alunos(
    ra INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL
    PRIMARY KEY (RA))
     
    CREATE TABLE disciplinas(
    codigo INT NOT NULL,
    nome VARCHAR(200) NOT NULL,
    carga_horaria INT NOT NULL
    PRIMARY KEY (codigo))
     
    CREATE TABLE professor(
    registro INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    titulacao VARCHAR(30) NOT NULL
    PRIMARY KEY (registro))
     
    CREATE TABLE curso(
    codigo INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    area VARCHAR(50) NOT NULL
    PRIMARY KEY (codigo))
     
    CREATE TABLE aluno_disciplina(
    codigo_disciplina INT NOT NULL,
    ra_aluno INT NOT NULL
    PRIMARY KEY (codigo_disciplina, ra_aluno)
    FOREIGN KEY (codigo_disciplina) REFERENCES disciplinas (codigo),
    FOREIGN KEY (ra_aluno) REFERENCES alunos (ra))
     
    CREATE TABLE disciplina_professor(
    codigo_disciplina INT NOT NULL,
    registro_professor INT NOT NULL
    PRIMARY KEY (codigo_disciplina, registro_professor)
    FOREIGN KEY (codigo_disciplina) REFERENCES disciplinas(codigo),
    FOREIGN KEY (registro_professor) REFERENCES professor(registro))
     
    CREATE TABLE disciplina_curso(
    codigo_disciplina INT NOT NULL,
    codigo_curso INT NOT NULL
    PRIMARY KEY (codigo_disciplina, codigo_curso)
    FOREIGN KEY (codigo_disciplina) REFERENCES disciplinas(codigo),
    FOREIGN KEY (codigo_curso) REFERENCES curso(codigo))
     
    -- Fazer as queries e criar views para todas:
    -- Como fazer as listas de chamadas, com RA e nome por disciplina ?		
    CREATE VIEW v_lista_chamada AS
    SELECT 
        d.nome AS disciplina,
        a.ra,
        a.nome AS aluno
    FROM aluno_disciplina ad
    INNER JOIN alunos a ON ad.ra_aluno = a.ra
    INNER JOIN disciplinas d ON ad.codigo_disciplina = d.codigo;

    SELECT * FROM v_lista_chamada ORDER BY disciplina, aluno;

    -- Fazer uma pesquisa que liste o nome das disciplinas e o nome dos professores que as ministram	
    CREATE VIEW v_disciplina_professor AS
    SELECT 
        d.nome AS disciplina,
        p.nome AS professor,
        p.titulacao
    FROM disciplina_professor dp
    INNER JOIN disciplinas d ON dp.codigo_disciplina = d.codigo
    INNER JOIN professor p ON dp.registro_professor = p.registro;

    SELECT disciplina, professor FROM v_disciplina_professor; 

    -- Fazer uma pesquisa que , dado o nome de uma disciplina, retorne o nome do curso
    
    -- Fazer uma pesquisa que , dado o nome de uma disciplina, retorne sua área				
    CREATE VIEW v_disciplina_curso_detalhe AS
    SELECT 
        d.nome AS disciplina,
        c.nome AS curso,
        c.area
    FROM disciplina_curso dc
    INNER JOIN disciplinas d ON dc.codigo_disciplina = d.codigo
    INNER JOIN curso c ON dc.codigo_curso = c.codigo;

    SELECT curso FROM v_disciplina_curso_detalhe WHERE disciplina = 'Banco de Dados I';
    SELECT area FROM v_disciplina_curso_detalhe WHERE disciplina = 'Banco de Dados I';

    -- Fazer uma pesquisa que , dado o nome de uma disciplina, retorne o t tulo do professor que a ministra	

    -- Fazer uma pesquisa que retorne o nome da disciplina e quantos alunos est o matriculados em cada uma delas

    -- Fazer uma pesquisa que, dado o nome de uma disciplina, retorne o nome do professor.  

    -- Só deve retornar de disciplinas que tenham, no mínimo, 5 alunos matriculados
    CREATE VIEW v_total_alunos_disciplina AS
    SELECT 
        d.nome AS disciplina,
        COUNT(ad.ra_aluno) AS total_alunos
    FROM disciplinas d
    LEFT JOIN aluno_disciplina ad ON d.codigo = ad.codigo_disciplina
    GROUP BY d.nome;

    SELECT * FROM v_total_alunos_disciplina 
    WHERE total_alunos >= 5;


