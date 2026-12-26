# NPCs

Cada arquivo `.lua` desta pasta é um NPC. Onde ele fica no mundo está no arquivo `-npc.xml` do mapa. Mudanças valem ao reiniciar o servidor.

Saudação, despedida, compra e venda já vêm prontas. O arquivo só diz como o NPC é, o que vende e o que responde:

```lua
local npcType = Game.createNpcType("Maria")
local npcConfig = {
	name = "Maria",
	description = "Maria",
	health = 100,
	maxHealth = 100,
	walkInterval = 2000,
	walkRadius = 2,
	outfit = { lookType = 136, lookHead = 78, lookBody = 63, lookLegs = 58, lookFeet = 115 },
	flags = { floorchange = false },
	shop = {
		{ itemName = "rope", clientId = 3003, buy = 50, sell = 8 },
	},
}

local npcHandler, keywordHandler = npcType:converse()

npcHandler:setMessage(MESSAGE_GREET, "Olá, |PLAYERNAME|! Posso falar do meu {trabalho}.")
keywordHandler:addKeyword({ "trabalho" }, StdModule.say, { npcHandler = npcHandler, text = "Vendo cordas." })

npcType:register(npcConfig)
```

`npcType:converse()` faz o NPC conversar. Aceita duas opções:

| Opção | Efeito |
|---|---|
| `{ trades = false }` | Não responde a "trade" nem a "offers" |
| `{ greets = false }` | Não responde a "hi", "bye" nem "trade"; o arquivo cria as próprias saudações |

As palavras do arquivo valem antes das comuns.

Só escreva estas funções se o NPC fizer algo diferente do normal:

| Função | Quando roda |
|---|---|
| `npcType.onBuyItem` | O jogador compra algo |
| `npcType.onSellItem` | O jogador vendeu algo |
| `npcType.onSay` | O jogador fala com ele |
| `npcType.onCloseChannel` | O jogador fecha a conversa |
| `npcType.onThink` | A cada segundo, com jogador por perto. Evite: custa tempo do servidor |

Arquivos de NPC do Canary, com as funções repetidas, também funcionam.
