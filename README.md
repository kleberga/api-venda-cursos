# API de venda de cursos

API REST para uma aplicação web de venda de cursos: cadastro e login de alunos, listagem de cursos, inscrição e cancelamento.

Projeto desenvolvido originalmente para a disciplina de back-end com SQL e revisado depois, com correções de segurança e estabilidade.

## Tecnologias

- Node.js e Express
- PostgreSQL (`pg`)
- Autenticação com JSON Web Token (`jsonwebtoken`)
- Senhas armazenadas como hash (`bcrypt`)

## Como executar

É preciso ter o Node.js e um banco PostgreSQL.

1. Instale as dependências: `npm install`
2. Crie as tabelas executando o arquivo `banco.sql` no seu banco
3. Copie `.env.example` para `.env` e preencha:
   - `SECRET`: texto longo e aleatório, usado para assinar os tokens
   - `DATABASE_URL`: `postgresql://usuario:senha@localhost:5432/cursos`
4. Inicie: `npm start`

A API responde em `http://localhost:4000`.

## Rotas

| Método | Rota | Descrição | Exige token |
|---|---|---|---|
| POST | `/usuarios` | cadastra um aluno (`nome`, `email`, `data_nasc`, `senha`) | não |
| POST | `/login` | faz o login (`email`, `senha`) e devolve o token | não |
| GET | `/cursos` | lista os cursos que ainda não começaram | não |
| POST | `/cursos/:idCurso` | inscreve o aluno no curso | sim |
| PUT | `/cursos/:idCurso` | cancela a inscrição | sim |
| GET | `/:idUsuario` | lista os cursos do aluno que fez o login | sim |
| POST | `/logout` | resposta de logout; o cliente deve descartar o token | não |

Nas rotas protegidas, envie o token no cabeçalho `authorization`. Ele vale por 5 minutos.

## Correções feitas na revisão

- **Token inválido derrubava o servidor:** a verificação seguia para a próxima função mesmo depois do erro. Agora a API responde 401 e continua no ar.
- **A API travava depois de 10 consultas:** as conexões com o banco não eram devolvidas ao pool.
- **Um aluno conseguia ver os cursos de outro:** a consulta usava o id da URL. Agora usa o id do token.
