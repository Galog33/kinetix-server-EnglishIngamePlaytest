# Mapa da Cyclopedia

As áreas que cada personagem descobre, os pontos de interesse e as doações. Mude, salve e abra o servidor de novo. Um valor errado aparece no console com o nome do arquivo e o motivo, e o servidor não abre até ser corrigido.

| Arquivo | O que tem |
|---|---|
| `map.toml` | As regras: pontos por área, velocidade de quem explorou, doações, avisos de invasão |
| `areas.toml` | As áreas, as partes de cada uma e a conquista de quem descobre tudo |
| `points.toml` | Onde os pontos de interesse podem aparecer |
| `passages.toml` | Entradas que o mapa mostra depois que a área está quase toda descoberta |
| `ground.txt` | A qual parte pertence cada pedaço do mapa. Não é para editar à mão |

Guardar o progresso, cobrar as doações e acelerar os monstros é com o servidor.

## O que se costuma mudar

- **Mais fácil ou mais difícil:** `points_to_find` e `find_range`.
- **Bônus de velocidade:** `[speed]`.
- **Preço para os monstros voltarem mais rápido:** `price` em `[respawn]`. É de todo o servidor junto: baixe em um servidor pequeno.
- **Um ponto em lugar ruim:** apague a posição dele em `points.toml`.
- **Área sem Echo Raids:** `echoes = false` na parte, em `areas.toml`.

## Se você usa outro mapa

O desenho das áreas e os números delas são do cliente e não mudam. Áreas onde o seu mapa é diferente podem ficar sem pontos: apague a linha da parte em `points.toml`, e ela deixa de contar.

## Nos seus scripts

```lua
player:areas_discovered() -- quantas descobriu, e quantas há
world.map_part(position) -- nome e número da parte onde fica um lugar
world.show_raid("Minha invasão", { at = position, running = true }) -- no mapa
world.show_raid("Minha invasão") -- tira
```
