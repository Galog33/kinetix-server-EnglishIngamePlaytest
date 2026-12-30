# Prêmio diário

Um prêmio por dia para cada personagem. Os sete dias se repetem, e pegar todos os dias faz uma sequência. Tudo fica em `daily-reward.toml`: mude, salve e abra o servidor de novo. Um valor errado aparece no console com o motivo, e o servidor não abre até ser corrigido.

O dia muda no server save. Contar a sequência e dar cada prêmio uma vez só é com o servidor. Se ele ficar fechado por vários dias, conta um: ninguém perde a sequência por isso.

## O que se costuma mudar

- **Os prêmios:** cada `[[day]]` dá uma coisa. São sempre dois números: conta grátis e conta premium.

| Escreva | Dá |
|---|---|
| `cosmetic_tokens = [2, 4]` | Fichas de aparência |
| `prey_wildcards = [1, 2]` | Cartas de prey |
| `item = 25718` e `amount = [1, 1]` | Um item, na caixa da loja. Sem espaço ou capacidade, o prêmio espera |
| `experience = [10, 25]` e `minutes = 30` | Mais experiência, em porcentagem, por alguns minutos de caça |

- **Curingas (`most_jokers`):** cada um paga por um dia perdido e só é gasto ao pegar o prêmio seguinte. Vem um por mês.
- **Santuário:** perto dele o prêmio é grátis. Longe, custa uma ficha de coleta.
- **Descanso (`[resting]`):** quanto stamina e soul voltam nas áreas de descanso para contas premium.
- **Desligar:** apague todos os `[[day]]`.

O cliente mostra sete dias, nem mais nem menos.

## Nos seus scripts

```lua
-- depois que alguém pega o prêmio; day vai de 1 a 7
on.daily_reward(function(player, day, streak)
	if streak == 30 then
		player:give(3043, 1)
	end
end)

player:open("daily reward", at) -- abre a janela; at é onde está o santuário
```
