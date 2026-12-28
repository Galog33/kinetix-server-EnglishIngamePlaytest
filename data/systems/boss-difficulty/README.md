# Dificuldade dos chefes

A janela que abre quando o líder puxa a alavanca de um chefe. Em `boss-difficulty.toml` ficam os números e os textos de cada nível.

| Campo | O que faz |
|---|---|
| `opens_ahead` | Vencer um nível libera até quantos acima dele |
| `damage_per_level`, `health_per_level`, `loot_per_level` | Quanto cada nível acima do 1 aumenta, em % |
| `learning_damage` | Dano recebido no nível 0, em % do normal |
| `bad_luck_per_victory` | Quanto sobe a chance das melhores peças a cada vitória sem elas, em % |

Cada `[[boss]]` tem o nome do monstro e, se quiser:

| Campo | O que faz |
|---|---|
| `changes` | Frases que a janela mostra a partir do nível. O que elas descrevem está no script da luta |
| `items` | Itens que só caem a partir do nível. Com `chance` e `more`, a chance cresce a cada nível |
| `titles` | Títulos ganhos ao vencer no nível |
| `best_pieces` | Itens que contam para o azar acumulado; com `luck_ends`, só até o primeiro |

Para usar a janela em outro chefe, ponha `difficulty = true` na alavanca dele e acrescente um `[[boss]]` aqui.
