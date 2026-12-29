---
name: nova-etapa
description: Executa a próxima etapa pendente de docs/TASKS.md. Use quando o usuário pedir para começar, continuar ou fazer a próxima etapa do projeto.
---

# Executar a próxima etapa

1. Leia `CLAUDE.md`, `docs/PLAN.md` e `docs/TASKS.md`.
2. Rode `git status`. Se houver mudanças sem commit, avise o usuário e espere.
3. Identifique a primeira etapa com tarefas não marcadas e diga qual é.
4. Implemente somente essa etapa.
5. Rode os testes com `ruby bin/rails test` e informe o resultado, inclusive as falhas.
6. Marque as tarefas concluídas em `docs/TASKS.md`.
7. Acrescente as mudanças em `CHANGELOG.md`.
8. Mostre um resumo do que mudou, sugira a mensagem de commit e pare. Não faça o commit.
