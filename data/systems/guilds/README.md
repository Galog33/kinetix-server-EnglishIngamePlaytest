# Guildas

As regras para criar e cuidar de uma guilda dentro do jogo. Tudo fica em `guilds.toml`: mude, salve e abra o servidor de novo. Um valor errado aparece no console com o motivo, e o servidor não abre até ser corrigido.

A janela aparece no Kinetix OTC, no botão da guilda. Ela mostra ao jogador os valores daqui: se uma guilda custa ouro ou pede nível, isso já está escrito lá antes de ele tentar. Outros clientes não têm a janela, e o resto da guilda (emblema, canal, banco com o NPC, guerra) funciona neles.

## O que se costuma mudar

| Escreva | O que é |
|---|---|
| `enabled = true` | Se guildas são criadas e mudadas dentro do jogo |
| `applications = true` | Se jogadores podem se candidatar a uma guilda |
| `wars = true` | Se guildas podem declarar guerras novas |
| `minimum_level = 0` | O nível para criar uma guilda. 0 é qualquer um |
| `cost = 0` | Quanto custa criar, em ouro do banco do personagem |
| `premium = true` | Se líder e vice-líderes precisam de Premium |
| `one_office_per_account = true` | Se cada conta só pode ter um líder ou vice-líder |
| `vice_leaders = 4` | Quantos vice-líderes a guilda precisa. Com 0, ela já nasce ativa |
| `days_to_form = 3` | Quantos dias a guilda nova tem para juntar os vice-líderes |
| `days_to_recover = 14` | Quantos dias ela tem para repor quem faltar depois |
| `maximum_members = 0` | O máximo de membros. 0 é sem limite |
| `application_days = 30` | Por quantos dias a candidatura fica guardada, e quanto espera quem foi recusado |

## Guerra

Ficam embaixo de `[war]`.

| Escreva | O que é |
|---|---|
| `maximum = 5` | Quantas guerras e declarações uma guilda pode ter ao mesmo tempo |
| `minimum_days = 7` e `maximum_days = 180` | Quantos dias a guerra pode durar |
| `minimum_kills = 10` e `maximum_kills = 1000` | O limite de mortes que pode ser combinado |
| `maximum_fee = 2_000_000_000` | O máximo de ouro que cada lado pode apostar |
| `cost = 1_000` | Quanto custa a guerra, em ouro, além da aposta |
| `answer_days = 7` | Quantos dias a outra guilda tem para responder |
| `kills_of_same_victim = 5` | Quantas mortes da mesma pessoa contam em 24 horas |

Os números que vêm no arquivo são os do jogo oficial.

## Desligar

Escreva `enabled = false`, ou apague o arquivo. O botão some do cliente, e o servidor recusa qualquer pedido. Nada se perde: as guildas que existem continuam com emblema, canal, mensagem, banco e guildhall, e as guerras em andamento vão até o fim. Os prazos para juntar vice-líderes param, e começam de novo quando você ligar.

Com `wars = false`, só as guerras novas param. As declarações que ainda não começaram são canceladas sem custo.
