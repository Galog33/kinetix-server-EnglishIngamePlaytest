# Task Board

Tudo o que o Task Board pede, dá e cobra. Mude o número, salve e abra o servidor de novo. Um valor errado aparece no console com o nome do arquivo e o que está errado, e o servidor não abre até ser corrigido.

| Arquivo | O que tem |
|---|---|
| `task-board.toml` | As regras: chances, preços, talismã, tarefas da semana e as quatro dificuldades |
| `deliveries.toml` | O que as entregas da semana podem pedir |
| `shop.toml` | O que os pontos de tarefa compram |

Contar os monstros, guardar o progresso e dar os prêmios é com o servidor, para nada ser dado duas vezes.

## O que se costuma mudar

- **Desligar tudo:** `enabled = false` em `task-board.toml`.
- **Mais ou menos monstros:** `kills` (caçadas) e `weekly_kills` (semana) em cada `[[difficulty]]`, sempre `[mínimo, máximo]`.
- **Vender algo novo:** copie um `[[offer]]` em `shop.toml`. Serve item, objeto para a casa, montaria, roupa ou addon.
- **Pedir outro item, ou outra quantidade:** em `deliveries.toml`, ponha o número dele no grupo da quantidade certa. Os itens caros ficam nos grupos de poucas unidades.

O cliente tem quatro dificuldades, nem mais nem menos. Os pontos de promoção da roda e as três ofertas de elite estão sempre na loja.

## Nos seus scripts

```lua
player:points("task") -- ou "bounty", "elite", "soulseals"
player:give_points("bounty", 10)
if player:take_points("soulseals", 5) then ... end -- tira tudo ou nada
player:expand_tasks() -- mais tarefas por semana
```
