# Tarefas

Marque com `[x]` o que estiver pronto. Cada etapa termina em um commit.

## Etapa 1: documentação
Commit: `docs: planejamento inicial`
- [x] Criar `CLAUDE.md`
- [x] Criar `docs/PLAN.md` e `docs/TASKS.md`
- [x] Criar `CHANGELOG.md`
- [x] Criar a skill `nova-etapa`
- [x] Iniciar o repositório com `git init`

## Etapa 2: projeto base
Commit: `chore: cria app rails com postgres e haml`
- [x] Instalar o Rails 8
- [x] Testar a conexão com o PostgreSQL
- [x] Instalar o pnpm
- [x] Rodar `rails new` com esbuild, preservando os arquivos `.md`
- [x] Instalar as dependências preferidas com pnpm
- [x] Instalar o Foreman e criar o `Procfile.dev` (compatível com Overmind)
- [x] Configurar `database.yml` com `PGPASSWORD`
- [x] Criar `.env`, `.env.test` e `.env.example` com `dotenv-rails`
- [x] Adicionar `haml-rails` e converter o layout para HAML
- [x] Configurar idioma `pt-BR`
- [x] Configurar o Lefthook (verificações no commit e no push)

## Etapa 3: login
Commit: `feat: autenticação com devise`
- [x] Instalar o Devise e criar o modelo `Usuario`
- [x] Configurar as inflexões e testá-las
- [x] Criar as rotas `/cadastro`, `/entrar` e `/sair`
- [x] Criar as telas em HAML, com mensagens em português

## Etapa 4: categorias
Commit: `feat: categorias`
- [x] Modelo `Categoria` com validações
- [x] Telas para listar, criar, editar e excluir
- [x] Permissões com Pundit
- [x] Testes

## Etapa 5: lançamentos
Commit: `feat: lançamentos`
- [x] Modelo `Lancamento` com validações
- [x] Telas para listar, criar, editar e excluir
- [x] Permitir somente categorias do próprio usuário
- [x] Bloquear exclusão e troca de tipo de categoria em uso
- [x] Testes

## Etapa 6: painel
Commit: `feat: painel mensal`
- [x] Total de entradas, saídas e saldo
- [x] Totais por categoria
- [x] Filtro por mês
- [x] Testes, incluindo `spec/queries` e `spec/reports`

## Etapa 7: filtros dos lançamentos
Commit: `feat: filtros de lançamentos`
- [x] Filtro opcional por mês
- [x] Filtro por período (data inicial e final)
- [x] Filtro por tipo (entrada ou saída)
- [x] Testes

## Etapa 8: gráficos
Commit: `feat: gráficos no painel`
- [x] Escolher a biblioteca de gráficos e registrar em `CLAUDE.md`
- [x] Gráfico de saídas por categoria no mês escolhido
- [x] Gráfico de entradas e saídas dos últimos 6 meses
- [x] Testes

## Etapa 9: acabamento
Commit: `chore: acabamento`
- [x] Estilo das telas
- [x] Dados de exemplo (`db/seeds.rb`)
- [x] `README.md` explicando como rodar
