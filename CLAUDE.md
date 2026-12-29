# Despesas pessoais

Aplicação web para cada pessoa registrar suas entradas e saídas de dinheiro, separadas por categoria.

## Onde está cada coisa
- `docs/PLAN.md`: o que vamos construir e por quê.
- `docs/TASKS.md`: o que já foi feito e o que falta.
- `CHANGELOG.md`: o que mudou em cada etapa.
- `.claude/skills/nova-etapa/SKILL.md`: como executar uma etapa.

## Tecnologias
- Ruby 4.0 e Rails 8, no padrão MVC
- Views em HAML
- PostgreSQL 19, local, no Windows
- Devise para autenticação (login)
- Pundit para autorização (quem pode ver ou alterar o quê)
- Minitest para testes
- pnpm para pacotes JavaScript (não usar npm, yarn nem importmap)
- `jsbundling-rails` com esbuild para empacotar JavaScript e CSS

## Front-end
Dar preferência a estas dependências antes de adicionar outra biblioteca:

```json
"dependencies": {
  "@fortawesome/fontawesome-free": "^7.3.1",
  "@hotwired/stimulus": "~3.2.2",
  "@hotwired/turbo-rails": "~8.0.23",
  "@rails/request.js": "~0.0.13",
  "@tabler/core": "~1.8.6",
  "alpine-turbo-drive-adapter": "~2.2.0",
  "alpinejs": "~3.17.6",
  "bootstrap": "^5.3.9",
  "imask": "~7.6.1",
  "tom-select": "~2.7.0"
}
```

- Interface: Tabler, que já inclui os estilos do Bootstrap. Não importar o CSS do Bootstrap separadamente.
- Ícones: Font Awesome.
- Interações simples na própria tela: Alpine. Comportamentos reutilizáveis ou com bibliotecas: Stimulus.
- Máscaras (valores e datas): IMask. Listas de seleção: Tom Select.

## Convenções de código
- Modelos, tabelas, colunas, variáveis, métodos e rotas em português do Brasil.
- Identificadores sem acentos e sem cedilha: `lancamento`, `descricao`, `saida`.
- Textos exibidos na tela em português correto, com acentos.
- Plurais definidos em `config/initializers/inflections.rb` e cobertos por testes.
- Continuam em inglês os nomes que o Rails, o Devise e o Pundit esperam: `index`, `show`, `create`, `update`, `destroy`, `show?`, `email`, `created_at`.
- Toda consulta de dados parte do usuário logado (`policy_scope` ou `current_usuario`).

## Segurança
- A senha do banco vem da variável de ambiente `PGPASSWORD`.
- Nunca escrever senhas em arquivos versionados.

## Comandos (disponíveis a partir da etapa 2)
No PowerShell, dentro da pasta do projeto:

- `foreman start -f Procfile.dev`: inicia o servidor Rails (http://localhost:3000) e o esbuild juntos
- `ruby bin/rails test`: roda os testes
- `ruby bin/rails db:migrate`: aplica as mudanças no banco

## Regra de trabalho
Uma etapa por vez. Ao terminar, parar e esperar. **Quem faz o commit é o dono do projeto**, nunca o Claude.
