# Despesas pessoais

Controle de entradas e saídas, em Ruby on Rails.

## Como rodar

Requisitos: Ruby 4.0, Node 22, pnpm, PostgreSQL e Foreman (`gem install foreman`).

1. `bundle install`, `pnpm install` e `bundle exec lefthook install`
2. Copie `.env.example` para `.env` e `.env.test` e preencha `PGPASSWORD`
3. `ruby bin/rails db:create`
4. `foreman start` (Windows) ou `overmind start` (Linux) e abra http://localhost:3000

Testes: `bundle exec rspec` (os testes de tela precisam do Google Chrome)
