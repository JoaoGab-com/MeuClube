🏅 MeuClube — Sistema de Gerenciamento de Clubes Esportivos

O MeuClube é uma aplicação web desenvolvida como Projeto Final do curso Técnico em Desenvolvimento de Sistemas do SENAI.

O sistema tem como objetivo facilitar a administração de clubes esportivos, centralizando informações de alunos, instrutores, modalidades esportivas, planos, turmas, horários, matrículas, pagamentos e solicitações de materiais.

A proposta é tornar a gestão mais organizada, prática e eficiente, reunindo diferentes atividades em uma única plataforma.

---

📌 Problema identificado

Muitos clubes esportivos enfrentam dificuldades para organizar suas atividades administrativas, como o cadastro de alunos e instrutores, o gerenciamento de modalidades esportivas, a distribuição de turmas e horários e o acompanhamento de pagamentos.

A falta de centralização dessas informações pode causar desorganização, conflitos de horários, dificuldades no controle financeiro e falhas na comunicação.

💡 Solução proposta

O MeuClube foi desenvolvido para solucionar essas dificuldades por meio de uma plataforma web que centraliza as principais atividades administrativas e operacionais de um clube esportivo.

Com ele, cada usuário possui acesso às funcionalidades correspondentes ao seu perfil.

---

⚙️ Funcionalidades

O sistema possui as seguintes funcionalidades:

| Funcionalidade | Descrição |
|---|---|
| Gerenciamento de esportes | Cadastro, consulta, edição e exclusão de modalidades esportivas. |
| Gerenciamento de alunos | Cadastro e atualização das informações dos alunos. |
| Gerenciamento de instrutores | Cadastro e gerenciamento dos instrutores do clube. |
| Gerenciamento de planos | Cadastro e organização dos planos oferecidos. |
| Gerenciamento de turmas | Organização das turmas e seus respectivos esportes e instrutores. |
| Gerenciamento de horários | Cadastro e consulta dos horários das turmas. |
| Gerenciamento de matrículas | Controle das matrículas dos alunos nas turmas e planos. |
| Controle de pagamentos | Registro e acompanhamento dos pagamentos dos alunos. |
| Gerenciamento de pedidos | Solicitações de materiais e equipamentos realizadas pelos instrutores. |
| Painéis individuais | Áreas específicas para administradores, instrutores e alunos. |

---

👥 Perfis de acesso

O MeuClube possui três perfis principais:

Administrador
- Gerenciar alunos e instrutores.
- Cadastrar e gerenciar esportes e planos.
- Organizar turmas e horários.
- Gerenciar matrículas.
- Acompanhar pagamentos.
- Visualizar e administrar pedidos dos instrutores.
- Acessar o painel administrativo.

Instrutor
- Consultar suas informações.
- Visualizar suas turmas.
- Consultar seus horários.
- Realizar solicitações de materiais e equipamentos.
- Acompanhar seus pedidos.

Aluno
- Consultar seus dados pessoais.
- Visualizar suas matrículas.
- Consultar seus pagamentos.
- Visualizar seus horários.

---

💻 Tecnologias utilizadas

O projeto foi desenvolvido utilizando as seguintes tecnologias:

Front-end
- HTML5
- CSS3
- JavaScript
  
Back-end
- C#
- ASP.NET Core Web API
- .NET 7

Banco de dados
- MySQL

Autenticação e segurança
- JWT (JSON Web Token)
- BCrypt para hash de senhas.

---

🏗️ Arquitetura do sistema

O sistema é dividido em três partes principais:

Front-end: responsável pela interface visual, formulários, tabelas e interação com os usuários.

Back-end: desenvolvido com ASP.NET Core Web API e C#, responsável pelo processamento das requisições, regras de negócio e autenticação.

Banco de dados: MySQL, responsável pelo armazenamento das informações do sistema.

A comunicação entre o front-end e o back-end é realizada por meio de requisições HTTP utilizando JavaScript (`fetch`).

---

🔐 Segurança

O sistema utiliza autenticação baseada em JWT para controlar o acesso dos usuários.

Após o login, o sistema armazena o token de autenticação durante a sessão e utiliza esse token nas requisições protegidas à API.

Também são utilizadas permissões por perfil, garantindo que cada usuário tenha acesso somente às funcionalidades correspondentes à sua categoria.

As senhas são protegidas utilizando BCrypt.

---

🚀 Como executar o projeto localmente

1. Pré-requisitos

Antes de executar o sistema, é necessário possuir:

- Visual Studio 2022 ou ambiente compatível com .NET 7.
- .NET SDK 7.
- MySQL Server.
- MySQL Workbench (opcional, para administrar o banco de dados).
- Navegador web.

### 2. Clonar o repositório

Abra o terminal e execute:

```bash
git clone URL_DO_REPOSITORIO
```

Entre na pasta do projeto:

```bash
cd NOME_DO_REPOSITORIO
```

### 3. Configurar o banco de dados

- Inicie o MySQL Server.
- Crie o banco de dados utilizado pelo projeto.
- Configure a conexão com o banco de dados no arquivo `appsettings.json`.
- Execute as migrações do Entity Framework Core, caso sejam utilizadas no projeto.

4. Executar o back-end

Abra a solução no Visual Studio 2022 e execute o projeto ASP.NET Core Web API.

A API será iniciada e poderá ser acessada pelo endereço local configurado no projeto.

A documentação dos endpoints pode ser consultada pelo Swagger, quando habilitado no ambiente de execução.

### 5. Acessar o sistema

Com a aplicação em execução, abra o navegador e acesse o endereço local disponibilizado pelo servidor.

---

🧪 Testes

O projeto possui cenários de teste de aceitação organizados no padrão:

- Dado: contexto inicial da situação.
- Quando: ação realizada pelo usuário.
- Então: resultado esperado pelo sistema.

Os testes contemplam operações de cadastro, consulta, edição, permissões de acesso e validações de dados, conforme os requisitos funcionais definidos para o projeto.

---

📁 Organização do projeto

A estrutura geral do projeto segue a organização abaixo:


MeuClube/
│
├── Controllers/
├── Models/
├── Data/
├── DTOs/
│
├── CSS/
│   └── style.css
│
├── JS/
│   ├── script.js
│   ├── painel-admin.js
│   ├── painel-aluno.js
│   └── painel-instrutor.js
│
├── prints/
│
├── wwwroot/
│
├── index.html
├── painel-admin.html
├── painel-aluno.html
├── painel-instrutor.html

│
├── appsettings.json
├── Program.cs
└── README.md
