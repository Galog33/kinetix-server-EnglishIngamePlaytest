# Ferumbras' Ascension

`habitats.otbm`: as oito salas da passagem de Zamulosh, como são antes de alguém puxar uma alavanca. Quem as usa é `data/scripts/quests/ferumbras_ascension.lua`.

Cada alavanca dá à sala a aparência da sala do outro lado do corredor. O script põe um pedaço do mapa em outro lugar:

```lua
world.lay_map("world/quest/ferumbras_ascendant/habitats.otbm", {
	area = { 33634, 32658, 33648, 32673 }, -- que parte do arquivo: oeste, norte, leste, sul
	by = { -23, 0 }, -- quantos passos para leste e para o sul
})
```

Sem a segunda parte, `world.lay_map` põe o arquivo inteiro no lugar de origem.
