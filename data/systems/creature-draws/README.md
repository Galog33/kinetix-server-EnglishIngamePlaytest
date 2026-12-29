# Sorteio de criaturas

Quais criaturas podem ser sorteadas nas tarefas de caça e da semana, na prey e como criatura do dia. Mude `creature-draws.toml`, salve e abra o servidor de novo.

O servidor já deixa de fora toda criatura do bestiário que não nasce no mapa: ninguém recebe uma tarefa impossível. Se você puser a criatura no mapa, ela passa a ser sorteada sozinha.

## O que se costuma mudar

| Escreva | O que faz |
|---|---|
| `never = ["Rat"]` | Nunca é sorteada, mesmo estando no mapa. Serve para lugares de onde o jogador sai e não volta |
| `always = ["Yeti"]` | Entra no sorteio mesmo sem nascer no mapa. Serve para as que só aparecem por script, invasão ou evento |
| `only_born_on_the_map = false` | Desliga a conferência do mapa: todas entram |

Em `[everywhere]`, vale para todos os sorteios. Em `[tasks]`, `[prey]` ou `[creature_of_the_day]`, só para aquele.

## Bom saber

- Um nome que não existe no bestiário aparece como aviso no console.
- A mesma criatura em `never` e em `always` é erro, e o servidor não abre até ser corrigido.
- Sair do sorteio não tira a criatura do bestiário: matar continua contando.
- Nas tarefas, a criatura ainda precisa ter as estrelas que a dificuldade pede, em `task-board/task-board.toml`.
- Quem tem uma tarefa de uma criatura que saiu do sorteio recebe outra ao entrar. Tarefa já cumprida fica, e a prey ativa vale até o fim.
