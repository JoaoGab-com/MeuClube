
CREATE DATABASE IF NOT EXISTS meuclube
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE meuclube;

-- =====================================
-- 1. USUARIOS
-- =====================================

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    perfil ENUM('Admin','Instrutor','Aluno') NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================
-- 2. ALUNOS
-- =====================================

CREATE TABLE alunos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL UNIQUE,
    cpf CHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    data_nascimento DATE,
    endereco VARCHAR(200),

    FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
);

-- =====================================
-- 3. INSTRUTORES
-- =====================================

CREATE TABLE instrutores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL UNIQUE,
    cpf CHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    especialidade VARCHAR(100),

    FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
);

-- =====================================
-- 4. ESPORTES
-- =====================================

CREATE TABLE esportes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    descricao VARCHAR(255),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

-- =====================================
-- 5. PLANOS
-- =====================================

CREATE TABLE planos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    duracao_meses TINYINT UNSIGNED NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    descricao VARCHAR(255),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,

    CHECK (duracao_meses > 0),
    CHECK (preco >= 0)
);

-- =====================================
-- 6. TURMAS
-- =====================================

CREATE TABLE turmas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    esporte_id INT NOT NULL,
    instrutor_id INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    nivel VARCHAR(50),
    capacidade_maxima SMALLINT UNSIGNED NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,

    FOREIGN KEY (esporte_id)
    REFERENCES esportes(id),

    FOREIGN KEY (instrutor_id)
    REFERENCES instrutores(id),

    CHECK (capacidade_maxima > 0)
);

-- =====================================
-- 7. HORARIOS DAS TURMAS
-- =====================================

CREATE TABLE turma_horarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    turma_id INT NOT NULL,
    dia_semana ENUM(
        'Segunda',
        'Terca',
        'Quarta',
        'Quinta',
        'Sexta',
        'Sabado',
        'Domingo'
    ) NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fim TIME NOT NULL,

    FOREIGN KEY (turma_id)
    REFERENCES turmas(id),

    CHECK (hora_fim > hora_inicio),

    UNIQUE KEY uk_turma_dia_inicio
    (turma_id, dia_semana, hora_inicio)
);

-- =====================================
-- 8. MATRICULAS
-- =====================================

CREATE TABLE matriculas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id INT NOT NULL,
    turma_id INT NOT NULL,
    plano_id INT NOT NULL,
    data_matricula DATE NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE,

    status ENUM(
        'Ativa',
        'Pendente',
        'Encerrada',
        'Cancelada'
    ) NOT NULL DEFAULT 'Ativa',

    FOREIGN KEY (aluno_id)
    REFERENCES alunos(id),

    FOREIGN KEY (turma_id)
    REFERENCES turmas(id),

    FOREIGN KEY (plano_id)
    REFERENCES planos(id),

    INDEX idx_matriculas_aluno (aluno_id),
    INDEX idx_matriculas_turma (turma_id)
);

-- =====================================
-- 9. PAGAMENTOS
-- =====================================

CREATE TABLE pagamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    matricula_id INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento DATE,

    status ENUM(
        'Pendente',
        'Pago',
        'Atrasado',
        'Cancelado'
    ) NOT NULL DEFAULT 'Pendente',

    forma_pagamento ENUM(
        'Dinheiro',
        'Pix',
        'Cartao',
        'Transferencia',
        'Outro'
    ),

    observacoes VARCHAR(255),

    FOREIGN KEY (matricula_id)
    REFERENCES matriculas(id),

    CHECK (valor >= 0),

    INDEX idx_pagamentos_vencimento (data_vencimento),
    INDEX idx_pagamentos_status (status)
);

-- =====================================
-- 10. PEDIDOS
-- =====================================

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    instrutor_id INT NOT NULL,
    data_solicitacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    observacoes VARCHAR(500),

    status ENUM(
        'Pendente',
        'Em andamento',
        'Atendido',
        'Cancelado'
    ) NOT NULL DEFAULT 'Pendente',

    data_atualizacao DATETIME,

    FOREIGN KEY (instrutor_id)
    REFERENCES instrutores(id),

    INDEX idx_pedidos_status (status)
);

-- =====================================
-- 11. ITENS DOS PEDIDOS
-- =====================================

CREATE TABLE pedido_itens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    descricao_item VARCHAR(150) NOT NULL,
    quantidade INT UNSIGNED NOT NULL,
    observacoes VARCHAR(255),

    FOREIGN KEY (pedido_id)
    REFERENCES pedidos(id)
    ON DELETE CASCADE,

    CHECK (quantidade > 0)
);

-- =====================================
-- DADOS FICTICIOS PARA TESTES
-- =====================================

-- USUARIOS

INSERT INTO usuarios
(id, nome, email, senha_hash, perfil)
VALUES
(1, 'Carlos Silva', 'admin@meuclube.com', '$2a$12$3Om8Or.RPNJgaQKsti4gVudd21gxLYOe7UOHgmbg/SVjIH4OabnFe', 'Admin');
-- (2, 'Ana Souza', 'ana@meuclube.com', 'HASH_BCRYPT_ANA', 'Instrutor'),
-- (3, 'Pedro Lima', 'pedro@meuclube.com', 'HASH_BCRYPT_PEDRO', 'Instrutor'),
-- (4, 'Beatriz Costa', 'beatriz@meuclube.com', 'HASH_BCRYPT_BEATRIZ', 'Instrutor'),
-- (5, 'Lucas Santos', 'lucas@meuclube.com', 'HASH_BCRYPT_LUCAS', 'Instrutor'),
-- (6, 'Mariana Oliveira', 'mariana@meuclube.com', 'HASH_BCRYPT_MARIANA', 'Instrutor'),
-- (7, 'Joao Almeida', 'joao@meuclube.com', 'HASH_BCRYPT_JOAO', 'Aluno'),
-- (8, 'Sofia Martins', 'sofia@meuclube.com', 'HASH_BCRYPT_SOFIA', 'Aluno'),
-- (9, 'Rafael Gomes', 'rafael@meuclube.com', 'HASH_BCRYPT_RAFAEL', 'Aluno'),
-- (10, 'Julia Ferreira', 'julia@meuclube.com', 'HASH_BCRYPT_JULIA', 'Aluno'),
-- (11, 'Mateus Rocha', 'mateus@meuclube.com', 'HASH_BCRYPT_MATEUS', 'Aluno');

-- ALUNOS

INSERT INTO alunos
(id, usuario_id, cpf, telefone, data_nascimento, endereco)
VALUES
(1, 7, '11122233301', '79988112201', '2008-04-12', 'Aracaju - SE'),
(2, 8, '11122233302', '79988112202', '2007-09-23', 'Aracaju - SE'),
(3, 9, '11122233303', '79988112203', '2009-01-15', 'Nossa Senhora do Socorro - SE'),
(4, 10, '11122233304', '79988112204', '2008-07-08', 'Aracaju - SE'),
(5, 11, '11122233305', '79988112205', '2007-12-30', 'Sao Cristovao - SE');

-- INSTRUTORES

INSERT INTO instrutores
(id, usuario_id, cpf, telefone, especialidade)
VALUES
(1, 2, '22233344401', '79977113301', 'Volei'),
(2, 3, '22233344402', '79977113302', 'Futebol'),
(3, 4, '22233344403', '79977113303', 'Natacao'),
(4, 5, '22233344404', '79977113304', 'Basquete'),
(5, 6, '22233344405', '79977113305', 'Treinamento funcional');

-- ESPORTES

INSERT INTO esportes (id, nome, descricao)
VALUES
(1, 'Volei', 'Aulas de voleibol para diferentes niveis.'),
(2, 'Futebol', 'Treinamento de futebol.'),
(3, 'Natacao', 'Aulas de natacao.'),
(4, 'Basquete', 'Treinamento de basquete.'),
(5, 'Funcional', 'Treinamento funcional.');

-- PLANOS

INSERT INTO planos
(id, nome, duracao_meses, preco, descricao)
VALUES
(1, 'Mensal', 1, 99.90, 'Validade de um mes.'),
(2, 'Trimestral', 3, 269.90, 'Validade de tres meses.'),
(3, 'Anual', 12, 899.90, 'Validade de doze meses.'),
(4, 'Semestral', 6, 499.90, 'Validade de seis meses.'),
(5, 'Experimental', 1, 49.90, 'Plano experimental.');

-- TURMAS

INSERT INTO turmas
(id, esporte_id, instrutor_id, nome, nivel, capacidade_maxima)
VALUES
(1, 1, 1, 'Volei Iniciante', 'Iniciante', 20),
(2, 2, 2, 'Futebol Juvenil', 'Intermediario', 18),
(3, 3, 3, 'Natacao Adulto', 'Adulto', 15),
(4, 4, 4, 'Basquete Turma A', 'Iniciante', 20),
(5, 5, 5, 'Funcional Manha', 'Todos os niveis', 15);

-- HORARIOS

INSERT INTO turma_horarios
(id, turma_id, dia_semana, hora_inicio, hora_fim)
VALUES
(1, 1, 'Segunda', '17:00', '18:00'),
(2, 1, 'Quarta', '17:00', '18:00'),
(3, 2, 'Terca', '16:00', '17:30'),
(4, 3, 'Quinta', '19:00', '20:00'),
(5, 4, 'Sexta', '07:00', '08:00'),
(6, 5, 'Sabado', '09:00', '10:00');

-- MATRICULAS

INSERT INTO matriculas
(id, aluno_id, turma_id, plano_id, data_matricula, data_inicio, status)
VALUES
(1, 1, 1, 1, '2026-11-01', '2026-11-01', 'Ativa'),
(2, 2, 2, 2, '2026-10-15', '2026-10-15', 'Ativa'),
(3, 3, 3, 1, '2026-11-10', '2026-11-10', 'Ativa'),
(4, 4, 4, 3, '2026-01-05', '2026-01-05', 'Ativa'),
(5, 5, 5, 4, '2026-09-01', '2026-09-01', 'Ativa');

-- PAGAMENTOS

INSERT INTO pagamentos
(id, matricula_id, valor, data_vencimento, data_pagamento, status, forma_pagamento)
VALUES
(1, 1, 99.90, '2026-12-10', '2026-12-02', 'Pago', 'Pix'),
(2, 2, 269.90, '2026-12-10', NULL, 'Pendente', NULL),
(3, 3, 99.90, '2026-11-10', NULL, 'Atrasado', NULL),
(4, 4, 899.90, '2026-12-05', '2026-12-01', 'Pago', 'Cartao'),
(5, 5, 499.90, '2026-12-15', NULL, 'Pendente', NULL);

-- PEDIDOS

INSERT INTO pedidos
(id, instrutor_id, data_solicitacao, observacoes, status)
VALUES
(1, 2, '2026-11-18 09:30:00', 'Materiais para as aulas da proxima semana.', 'Pendente'),
(2, 1, '2026-11-19 10:15:00', 'Reposicao de materiais.', 'Em andamento'),
(3, 3, '2026-11-20 08:00:00', 'Itens para as aulas de natacao.', 'Atendido'),
(4, 4, '2026-11-21 11:45:00', 'Equipamentos para turma iniciante.', 'Cancelado'),
(5, 5, '2026-11-22 07:20:00', 'Materiais para circuito funcional.', 'Pendente');

-- ITENS DOS PEDIDOS

INSERT INTO pedido_itens
(id, pedido_id, descricao_item, quantidade, observacoes)
VALUES
(1, 1, 'Bolas de futebol', 5, 'Para os treinos juvenis.'),
(2, 1, 'Cones', 10, 'Para demarcacao da quadra.'),
(3, 2, 'Bolas de volei', 4, 'Reposicao.'),
(4, 3, 'Pranchas de natacao', 8, 'Aulas de iniciacao.'),
(5, 4, 'Bolas de basquete', 3, 'Pedido cancelado.'),
(6, 5, 'Colchonetes', 10, 'Circuito funcional.');

-- =====================================
-- CONSULTAS PARA TESTAR
-- =====================================

-- ALUNOS, TURMAS, ESPORTES E PLANOS

SELECT
    u.nome AS aluno,
    e.nome AS esporte,
    t.nome AS turma,
    p.nome AS plano
FROM matriculas m
JOIN alunos a ON a.id = m.aluno_id
JOIN usuarios u ON u.id = a.usuario_id
JOIN turmas t ON t.id = m.turma_id
JOIN esportes e ON e.id = t.esporte_id
JOIN planos p ON p.id = m.plano_id;

-- PAGAMENTOS

SELECT
    u.nome AS aluno,
    pg.valor,
    pg.data_vencimento,
    pg.data_pagamento,
    pg.status
FROM pagamentos pg
JOIN matriculas m ON m.id = pg.matricula_id
JOIN alunos a ON a.id = m.aluno_id
JOIN usuarios u ON u.id = a.usuario_id;

-- PEDIDOS E ITENS

SELECT
    pe.id,
    u.nome AS instrutor,
    pe.status,
    pi.descricao_item,
    pi.quantidade
FROM pedidos pe
JOIN instrutores i ON i.id = pe.instrutor_id
JOIN usuarios u ON u.id = i.usuario_id
JOIN pedido_itens pi ON pi.pedido_id = pe.id;


select * from instrutores;
SELECT id, nome, email, senha_hash, perfil
FROM usuarios;
DESCRIBE pedidos;
SELECT
    m.id,
    m.aluno_id,
    m.turma_id,
    m.status,
    a.usuario_id
FROM matriculas m
INNER JOIN alunos a ON a.id = m.aluno_id;

SELECT * FROM planos;