# Despesas pessoais

Aplicação web para registrar entradas e saídas de dinheiro, organizadas por categoria. Cada pessoa vê somente os próprios dados.

## O que dá para fazer

- Criar conta, entrar e sair.
- Cadastrar categorias de entrada e de saída.
- Registrar lançamentos e filtrá-los por mês, período e tipo.
- Acompanhar no painel o total de entradas, saídas e saldo do mês, os totais por categoria e os gráficos.

## Requisitos

- Ruby 4.0
- Node 22 e pnpm
- PostgreSQL
- Foreman no Windows (`gem install foreman`) ou Overmind no Linux
- Google Chrome, para os testes de tela

## Primeira instalação

1. Instale as dependências:

   ```
   bundle install
   pnpm install
   bundle exec lefthook install
   ```

2. Copie `.env.example` para `.env` e para `.env.test` e preencha `PGPASSWORD` nos dois. Esses arquivos não vão para o git.

3. Crie os bancos e as tabelas:

   ```
   ruby bin/rails db:create
   ruby bin/rails db:migrate
   ```

## Como rodar

```
foreman start      # Windows
overmind start     # Linux
```

Abra http://localhost:3000.

## Dados de exemplo

```
ruby bin/rails db:seed
```

Cria a conta `demo@exemplo.com` com categorias e seis meses de lançamentos. A senha é sorteada e aparece no terminal. Para escolher uma, defina `SENHA_DEMO` no `.env` antes de rodar. O comando não faz nada em produção.

## Testes e verificações

```
bundle exec rspec    # todos os testes
ruby bin/rubocop     # estilo do código
ruby bin/ci          # estilo, segurança, testes e dados de exemplo
```

No commit, o RuboCop confere os arquivos alterados. No push, rodam os testes, o Brakeman e as auditorias de gems e de pacotes.

## Como o código está organizado

- `app/models`, `app/controllers`, `app/views`: padrão MVC, com views em HAML.
- `app/policies`: quem pode ver ou alterar o quê (Pundit).
- `app/queries`: consultas com lógica própria.
- `app/reports`: os números do painel.
- `app/javascript/controllers`: máscaras, listas de seleção e gráficos (Stimulus).
- `spec`: testes, organizados por tipo.

Mais detalhes em `docs/PLAN.md` (o que e por quê), `docs/TASKS.md` (etapas) e `CHANGELOG.md`.

## Antes de publicar

O projeto foi feito para uso local. Antes de colocar na internet, falta:

- configurar o envio de e-mail e a recuperação de senha;
- limitar tentativas de login e aumentar o tamanho mínimo da senha;
- ativar a política de segurança de conteúdo (CSP).
