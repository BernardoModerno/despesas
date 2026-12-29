# Plano do projeto

## Objetivo
Controlar despesas pessoais: registrar entradas e saídas, organizar por categoria e acompanhar o saldo do mês. Cada usuário vê somente os próprios dados.

## Modelo de dados

### Usuario (criado pelo Devise)
- `email` e senha
- tem muitas categorias e muitos lançamentos

### Categoria
- `nome`: por exemplo, Salário, Mercado, Transporte
- `tipo`: `entrada` ou `saida`
- `usuario_id`: dono da categoria

### Lancamento
- `descricao`
- `valor`: `decimal(12,2)`, sempre maior que zero
- `data`
- `categoria_id`
- `usuario_id`: dono do lançamento

O lançamento não tem campo de tipo: ele é entrada ou saída conforme a categoria. Por isso uma categoria com lançamentos não pode ser excluída nem mudar de tipo.

## Rotas previstas
- `/cadastro`, `/entrar`, `/sair`
- `/categorias`, `/categorias/nova`, `/categorias/1/editar`
- `/lancamentos`, `/lancamentos/novo`, `/lancamentos/1/editar`
- `/` (painel do mês)

## Filtros
- O painel mostra um mês por vez.
- A lista de lançamentos pode ser filtrada por mês, período e tipo. Todos são opcionais e se somam.
- Com algum filtro, a lista mostra o saldo do resultado, em azul (verde e vermelho são das entradas e saídas).

## Gráficos
No painel: saídas por categoria no mês escolhido e a comparação entre entradas e saídas de 6 meses, terminando no mês escolhido. Cada gráfico usa somente os dados do usuário logado.

## Decisões e motivos
- **Pundit além do Devise:** o Devise só confirma quem é a pessoa. O Pundit define o que ela pode acessar.
- **Sem recuperação de senha por enquanto:** exige envio de e-mail; o módulo `:recoverable` entra quando houver.
- **`decimal` para dinheiro:** números de ponto flutuante geram erros de arredondamento.
- **Inflexões em português:** o Rails calcula plurais pelas regras do inglês. Ele entende, por exemplo, que `categoria` já é plural. Por isso os plurais serão declarados à mão.
- **Senha fora do código:** `config/database.yml` lê `PGPASSWORD` do ambiente, carregado de `.env` e `.env.test`; `.env.example` é o modelo versionado.
- **Sem `bootsnap`:** falha em caminhos com acento no Windows.

## Front-end
Pacotes JavaScript gerenciados com pnpm e empacotados com esbuild. A lista de dependências preferidas e o papel de cada uma estão em `CLAUDE.md`.

## Processos em desenvolvimento
`Procfile.dev` define o servidor Rails e o esbuild. No Windows usamos o Foreman. O objetivo é usar o Overmind quando o desenvolvimento passar para Linux ou WSL2, porque ele depende do `tmux` e não roda direto no Windows. O mesmo `Procfile.dev` serve para os dois.

## Riscos
- Ruby 4.0 no Windows: alguma gem pode falhar na instalação. Alternativas: Ruby 3.4 ou WSL.
- PostgreSQL 19 é recente: pode ser preciso ajustar a versão da gem `pg`.
