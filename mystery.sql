-- Tabelas
CREATE TABLE autores (
    id_autor INT PRIMARY KEY,
    nome_autor VARCHAR(100)
);

CREATE TABLE livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(100),
    genero VARCHAR(50),
    quantidade_estoque INT,
    id_autor INT,
    FOREIGN KEY (id_autor) REFERENCES autores(id_autor)
);

CREATE TABLE funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(100),
    presente_na_noite BOOLEAN
);

CREATE TABLE leitores (
    id_leitor INT PRIMARY KEY,
    nome VARCHAR(100),
    autorizado BOOLEAN
);

CREATE TABLE emprestimos (
    id_emprestimo INT PRIMARY KEY,
    id_leitor INT,
    id_livro INT,
    data_emprestimo DATE,
    FOREIGN KEY (id_leitor) REFERENCES leitores(id_leitor),
    FOREIGN KEY (id_livro) REFERENCES livros(id_livro)
);

CREATE TABLE convidados_evento (
    id_autor INT,
    data_evento DATE,
    FOREIGN KEY (id_autor) REFERENCES autores(id_autor)
);


-- Autores
INSERT INTO autores VALUES
(1, 'Machado de Assis'),
(2, 'Clarice Lispector'),
(3, 'George Orwell'),
(4, 'J. K. Rowling');

-- Livros
INSERT INTO livros VALUES
(1, 'Dom Casmurro', 'Clássico', 4, 1),
(2, '1984', 'Distopia', 3, 3),
(3, 'A Hora da Estrela', 'Romance', 1, 2), -- Manuscrito raro
(4, 'Harry Potter', 'Fantasia', 2, 4);

-- Funcionários
INSERT INTO funcionarios VALUES
(1, 'João Oliveira', 1),
(2, 'Maria Souza', 1),
(3, 'Luana Martins', 0);

-- Leitores
INSERT INTO leitores VALUES
(1, 'Beatriz Silva', 1),
(2, 'Carlos Henrique', 0),
(3, 'Fernanda Lima', 1),
(4, 'Lucas Pereira', 1);

-- Empréstimos
INSERT INTO emprestimos VALUES
(1, 1, 2, '2023-11-15'),
(2, 3, 1, '2023-11-15'),
(3, 4, 4, '2023-11-15'),
(4, 1, 3, '2023-11-15');

-- Convidados
INSERT INTO convidados_evento VALUES
(2, '2023-11-15'),
(4, '2023-11-15');

-- PERGUNTAS
-- Quem está autorizado?
SELECT le.nome 
FROM leitores le
WHERE autorizado = 1;

-- Emprestimos no dia do desaparecimento
SELECT e.id_livro, li.titulo
FROM emprestimos e
LEFT JOIN livros li
 ON e.id_livro = li.id_livro
WHERE e.data_emprestimo = '2023-11-15';

-- Quem pegou qual livro no dia
SELECT le.nome, li.titulo, e.data_emprestimo
FROM emprestimos e
JOIN leitores le
    ON e.id_leitor = le.id_leitor
JOIN livros li
    ON e.id_livro = li.id_livro
WHERE e.data_emprestimo = '2023-11-15';

-- Descubra qual livro tem apenas 1 exemplar (raro) R: Hora da Estrela
SELECT li.titulo, li.id_livro, li.quantidade_estoque
FROM livros li
WHERE li.quantidade_estoque = 1;

-- Quantos livros cada pessoa pegou naquela noite?
SELECT le.nome, COUNT(e.id_emprestimo) AS livrosEmprestados
FROM emprestimos e
JOIN leitores le
    ON e.id_leitor = le.id_leitor
WHERE e.data_emprestimo = '2023-11-15'
GROUP BY le.id_leitor, le.nome;

-- Quem pegou esse livro raro na data? R: Beatriz Silva
SELECT le.nome
FROM emprestimos e
LEFT JOIN leitores le
ON e.id_leitor = le.id_leitor
WHERE e.id_livro = 3 AND e.data_emprestimo = '2023-11-15';

-- Filtrar apenas leitores autorizados que pegaram o livro raro
SELECT le.nome
FROM leitores le
LEFT JOIN emprestimos e
	ON e.id_leitor = le.id_leitor
WHERE le.autorizado = 1 AND e.data_emprestimo='2023-11-15' AND e.id_livro=3;
