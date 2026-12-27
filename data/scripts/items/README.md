# Itens de uso e objetos do mapa

Cada arquivo cuida de um assunto, e quase todos são listas: para mudar um número ou acrescentar um item, basta mexer na linha dele.

| O que você quer mudar | Arquivo |
|---|---|
| O que sai de sacolas, caixas e embrulhos | `surprises.lua` |
| Prêmios das sacolas dos grandes chefes | `../../lib/reward_bags.lua` |
| Pratos especiais e cupcakes | `gourmet.lua` |
| Preparados do Tibiadrome | `concoctions.lua` |
| Itens que dão montaria, roupa ou familiar | `mounts.lua`, `outfits.lua`, `familiars.lua` |
| Fantasias e brinquedos | `costumes.lua`, `toys.lua` |
| Limpar ferrugem e lodo, bilhete, cofrinho e argila | `cleaning.lua`, `luck.lua` |
| Moedas e conversores | `coins.lua` |
| Lâmpadas, mesas e enfeites que mudam ao usar | `../objects/switching.lua` |
| Tapetes, balões, janelas e camas de casa | `../objects/furnishing.lua`, `windows.lua`, `beds.lua` |
| Barris de poção e armas de treino | `../objects/casks.lua`, `training.lua` |
| Objetos que abrem uma janela do jogo | `../objects/services.lua` |

## Acrescentar uma sacola

Em `surprises.lua`, uma linha por sacola:

```lua
[8853] = { effect = "gift", draws = {
	{ chance = 249 },              -- nada
	{ 651, chance = 136 },         -- um item
	{ 6569, { 1, 10 }, chance = 5 } -- de 1 a 10 deste
} },
```

- `draws` sorteia uma linha, `gives` dá todas e `picks` dá algumas diferentes, tantas quantas `count` disser.
- `chance` é o peso da linha perto das outras: 10 sai o dobro de 5. Sem `chance`, vale 1.

## Cobrar e entregar

Um item que vira outro, ou que é pago com outro, usa uma só função. Ou tudo acontece, ou nada acontece: ninguém perde o que pagou nem recebe duas vezes.

```lua
local items = include("items")

on.use({
	type = 1234,
	run = function(use)
		if items.trade(use.player, { item = use.item, gives = { { 3043, 1 } } }) then
			use.player:message("Pronto!")
		end
	end,
})
```

| Opção | O que é |
|---|---|
| `item`, `count` | O item usado e quantas unidades dele |
| `items` | Vários itens, uma unidade de cada |
| `carried` | Tipos e quantidades que o jogador tem com ele, como `{ { 285, 10 } }` |
| `gives` | O que ele recebe, na mesma forma |
| `overflow` | Para onde vai o que não couber: `"feet"` (o chão, o normal) ou `"store inbox"` |

`items.trade` já avisa o jogador quando não dá. Para dar outro aviso, use `player:exchange`, que recebe as mesmas opções e devolve o motivo.

## Outras funções úteis

| Função | O que faz |
|---|---|
| `player:start_wait("nome", segundos)`, `player:wait_left("nome")` | Espera guardada no personagem |
| `item:wear_out(n)` | Gasta cargas e devolve quantas restam; na última, o item some |
| `player:give_mount("nome")`, `player:give_outfit("nome", 1)` | Pelo nome que está em `data/items` |
| `player:strengthen({ slot = 5, lasts = 3600, plus = { melee = 10 } })` | Bônus por um tempo; dois da mesma casa (`slot`) não somam |
| `player:concoct({ item = 36723, lasts = 3600, plus = { melee = 10 } })` | O mesmo, mas aparece na Cyclopedia como preparado e só corre com o jogador no jogo |
| `player:achieve("nome")`, `player:count_toward("nome", 100)` | Conquista na hora, ou uma vez a mais das que ela pede |

Um item que volta sozinho ao estado de antes, como um boneco que se mexe, tem o tempo em `data/items/items.xml`: `duration` e `decayto`.
