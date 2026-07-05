# 📚 SCOOBY DADOOS... Quem mexeu nos registros da biblioteca?

## 🧩 SQL Mystery – O Caso do Manuscrito Perdido

Um valioso e raro manuscrito desapareceu da Biblioteca Central durante uma noite chuvosa. Sabe-se que apenas pessoas com acesso autorizado puderam entrar no acervo naquela noite.

A investigação depende da análise dos registros da biblioteca, como empréstimos, leitores, funcionários, autores e convidados do evento ocorrido na mesma data.

Seu objetivo é utilizar consultas SQL para reunir as pistas e descobrir quem pegou o manuscrito raro.

---

## 📖 Objetivo

Praticar os principais conceitos de SQL por meio de uma investigação fictícia, utilizando:

- Criação de tabelas (`CREATE TABLE`)
- Inserção de dados (`INSERT INTO`)
- Consultas (`SELECT`)
- Filtros (`WHERE`)
- Junções (`JOIN`)
- Agrupamentos (`GROUP BY`)
- Funções de agregação (`COUNT`)

---

## 🗂️ Estrutura do Banco

O banco de dados possui seis tabelas:

| Tabela | Descrição |
|---------|-----------|
| **autores** | Cadastro dos autores dos livros. |
| **livros** | Acervo da biblioteca, incluindo estoque e autor. |
| **leitores** | Pessoas cadastradas para realizar empréstimos. |
| **funcionarios** | Funcionários presentes na biblioteca. |
| **emprestimos** | Histórico de empréstimos realizados. |
| **convidados_evento** | Autores convidados para o evento ocorrido na data da investigação. |

---

## 🔍 Consultas realizadas

Durante a investigação foram executadas as seguintes consultas:

### 1. Quem está autorizado?

Lista apenas os leitores com autorização para realizar empréstimos.

---

### 2. Quais livros foram emprestados na data do desaparecimento?

Exibe todos os livros emprestados em **15/11/2023**.

---

### 3. Quem pegou qual livro?

Relaciona leitores aos livros emprestados na data da investigação.

---

### 4. Qual livro possui apenas um exemplar?

Identifica o manuscrito raro através da quantidade em estoque.

**Resultado:**

```
A Hora da Estrela
```

---

### 5. Quantos livros cada leitor emprestou?

Conta a quantidade de empréstimos realizados por cada leitor naquela data.

---

### 6. Quem pegou o livro raro?

Filtra o empréstimo do livro com apenas um exemplar.

**Resultado da investigação:**

```
Beatriz Silva
```

---

### 7. Quem estava autorizado e pegou o livro raro?

Confirma que o leitor responsável possuía autorização para acesso ao acervo.

---

## 🕵️ Resultado Final

Após analisar todos os registros da biblioteca, conclui-se que:

✅ O manuscrito raro era o livro **"A Hora da Estrela"**.

✅ O livro possuía apenas **1 exemplar**.

✅ O empréstimo ocorreu em **15/11/2023**.

✅ O responsável pelo empréstimo foi:

# 🎯 Beatriz Silva

---

## 🛠️ Tecnologias

- SQL
- SQLite (compatível)
- Git
- GitHub

---

## 👩‍💻 Autora

Ana Luisa Rodrigues

Desenvolvido para praticar modelagem de bancos de dados e consultas SQL utilizando uma abordagem gamificada baseada em um mistério investigativo.