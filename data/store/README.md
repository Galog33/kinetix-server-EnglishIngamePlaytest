# Loja

Cada arquivo é uma página da loja, e `store.toml` diz a ordem delas. Mude o preço, salve e abra o servidor de novo. Um valor errado aparece no console com o arquivo e o produto.

Cobrar as moedas, entregar, guardar o histórico e mandar presentes é com o servidor, sempre numa operação só: ninguém paga sem receber.

## Um produto

```toml
[[product]]
name = "Minotaur Backpack"
description = "Your own words. It may be left out."
picture = "Minotaur_Backpack.png"
price = 200
item = 10327
```

Todo produto entrega uma destas coisas: `item`, `unique` (um por personagem), `charged` (com cargas), `kit` (objeto para a casa), `cask`, `outfit`, `addon`, `mount`, `blessing`, `premium` (dias), `hireling_job`, `hireling_dress`, `service`, `bundle` (vários produtos juntos) ou `script`.

| Campo | O que faz |
|---|---|
| `count` | Quantos vêm |
| `amounts` | Mais de uma quantidade, cada uma com `count` e `price` |
| `sale` | Promoção: `{ price = 150, until = "2026-12-31" }`, ou `monthly_until = 7` para os dias 1 a 7 de todo mês |
| `new` | Etiqueta de novidade: `true` ou o último dia, `"2026-12-31"` |
| `limited` | Etiqueta de tempo limitado |
| `featured` | Aparece na primeira página |
| `closed` | Mostra o produto sem vender, com o motivo escrito aqui |
| `group` | Junta produtos sob um nome |

Para tirar um produto, apague o bloco dele. Página nova: crie o arquivo e escreva o nome dele em `pages`, no `store.toml`.

## Um produto com regra sua

Escreva `script = "lucky-box"` no produto e, em `data/scripts/`:

```lua
on.purchase({
	name = "lucky-box",
	refuses = function(player)
		if player:level() < 50 then return "You need level 50." end
	end,
	run = function(player, count)
		player:give(3043, 10 * count)
	end,
})
```

`refuses` roda antes de cobrar. Se `run` devolver um texto ou der erro, as moedas voltam: confira tudo o que pode falhar antes de dar algo.
