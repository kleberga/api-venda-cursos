-- Tabelas usadas pela API.
CREATE TABLE aluno (
    id         SERIAL PRIMARY KEY,
    nome       VARCHAR(150) NOT NULL,
    email      VARCHAR(255) NOT NULL UNIQUE,
    data_nasc  DATE NOT NULL,
    senha      VARCHAR(100) NOT NULL
);

CREATE TABLE curso (
    id                   SERIAL PRIMARY KEY,
    nome                 VARCHAR(150) NOT NULL,
    descricao            TEXT,
    capa                 VARCHAR(255),
    inscricoes           INTEGER NOT NULL DEFAULT 0,
    inicio               TIMESTAMP NOT NULL,
    inscricao_cancelada  BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE aluno_curso (
    id_aluno     INTEGER NOT NULL REFERENCES aluno (id),
    id_curso     INTEGER NOT NULL REFERENCES curso (id),
    inscrito     BOOLEAN NOT NULL DEFAULT TRUE,
    data_cancel  TIMESTAMP,
    PRIMARY KEY (id_aluno, id_curso)
);

-- Cursos de exemplo
INSERT INTO curso (nome, descricao, inicio) VALUES
    ('Introdução ao SQL', 'Consultas, filtros e junções', NOW() + INTERVAL '30 days'),
    ('Node.js com Express', 'Criação de APIs REST', NOW() + INTERVAL '60 days');
