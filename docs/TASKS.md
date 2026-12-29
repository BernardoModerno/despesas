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
- [ ] Instalar o Rails 8
- [ ] Testar a conexão com o PostgreSQL
- [ ] Instalar o pnpm
- [ ] Rodar `rails new` com esbuild, preservando os arquivos `.md`
- [ ] Instalar as dependências preferidas com pnpm
- [ ] Instalar o Foreman e criar o `Procfile.dev` (compatível com Overmind)
- [ ] Configurar `database.yml` com `PGPASSWORD`
- [ ] Adicionar `haml-rails` e converter o layout para HAML
- [ ] Configurar idioma `pt-BR`

## Etapa 3: login
Commit: `feat: autenticação com devise`
- [ ] Instalar o Devise e criar o modelo `Usuario`
- [ ] Configurar as inflexões e testá-las
- [ ] Criar as rotas `/cadastro`, `/entrar` e `/sair`
- [ ] Criar as telas em HAML, com mensagens em português

## Etapa 4: categorias
Commit: `feat: categorias`
- [ ] Modelo `Categoria` com validações
- [ ] Telas para listar, criar, editar e excluir
- [ ] Permissões com Pundit
- [ ] Testes

## Etapa 5: lançamentos
Commit: `feat: lançamentos`
- [ ] Modelo `Lancamento` com validações
- [ ] Telas para listar, criar, editar e excluir
- [ ] Permitir somente categorias do próprio usuário
- [ ] Testes

## Etapa 6: painel
Commit: `feat: painel mensal`
- [ ] Total de entradas, saídas e saldo
- [ ] Totais por categoria
- [ ] Filtro por mês
- [ ] Testes

## Etapa 7: acabamento
Commit: `chore: acabamento`
- [ ] Estilo das telas
- [ ] Dados de exemplo (`db/seeds.rb`)
- [ ] `README.md` explicando como rodar
