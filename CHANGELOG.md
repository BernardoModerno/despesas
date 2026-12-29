# Changelog

Registro das mudanças do projeto, no formato [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/).

## [Não lançado]

### Adicionado
- Documentação inicial: `CLAUDE.md`, plano, lista de tarefas e skill `nova-etapa` (etapa 1).
- Definição do front-end: pnpm, esbuild e lista de dependências preferidas.
- Definição dos processos de desenvolvimento: Foreman no Windows, com `Procfile.dev` compatível com Overmind.
- Aplicação Rails 8.1 com PostgreSQL e views em HAML (etapa 2).
- JavaScript com pnpm e esbuild; Tabler, Font Awesome, Turbo, Stimulus e Alpine.
- Variáveis de ambiente em `.env`, `.env.test` e `.env.example`.
- Idioma `pt-BR`, fuso de Brasília e página inicial provisória com teste.
- Lefthook: estilo no commit; testes e segurança no push.
- `foreman start` e `overmind start` funcionam sem argumentos.
- Login com Devise: cadastro, entrada, saída e edição da conta, com rotas e telas em português (etapa 3).
- Categorias de entrada e saída: listar, criar, editar e excluir, cada usuário vendo somente as suas (etapa 4).
- Permissões com Pundit.
- Lançamentos: listar, criar, editar e excluir, com máscara de valor e data e busca na lista de categorias (etapa 5).
- Categoria com lançamentos não pode ser excluída nem mudar de tipo.
- Painel do mês na página inicial: entradas, saídas, saldo, totais por categoria e filtro por mês (etapa 6).
- Filtros opcionais na lista de lançamentos: por mês, por período e por tipo (etapa 7).
- Gráficos no painel com Chart.js: saídas por categoria e entradas e saídas em 6 meses (etapa 8).
- Saldo do resultado na lista de lançamentos, quando há filtro.
- Menu com destaque da tela atual, recolhido no celular; título em cada aba e novo ícone (etapa 9).
- Dados de exemplo em `db/seeds.rb` e `README.md` completo.
- Páginas de erro em português.
- Testes migrados do Minitest para o RSpec, com factories do FactoryBot.
- Testes de tela no Chrome com Capybara e Cuprite, em `spec/features`.

### Alterado
- Revisão de boas práticas: conferência do Pundit em todos os controllers, nomes dos tipos no arquivo de idioma, mensagens de erro em um só lugar e testes em ordem aleatória.
- Removidos o que não era usado: `jbuilder`, Active Storage e os arquivos de PWA.

### Corrigido
- No celular, o botão "Sair" e os valores dos lançamentos não saem mais da tela.
- As listas de seleção não crescem mais ao receber o foco, o que fazia o clique no botão se perder.
- O campo de nome da categoria não ultrapassa mais o cartão.
- `bin/setup` e `bin/ci` funcionam no Windows.
- O banco de testes é atualizado sozinho após uma migração também no Windows.

### Segurança
- Removida a gem `image_processing`, que tinha vulnerabilidades críticas e não era usada.
