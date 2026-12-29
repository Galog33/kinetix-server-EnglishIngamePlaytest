# Guildas

As regras para criar e cuidar de uma guilda dentro do jogo. Tudo fica em `guilds.toml`: mude, salve e abra o servidor de novo. Um valor errado aparece no console com o motivo, e o servidor não abre até ser corrigido.

A janela aparece no Kinetix OTC, no botão da guilda. Ela mostra ao jogador os valores daqui: se uma guilda custa ouro ou pede nível, isso já está escrito lá antes de ele tentar. Outros clientes não têm a janela, e o resto da guilda (emblema, canal, banco com o NPC, guerra) funciona neles.

## O que se costuma mudar

| Escreva | O que é |
|---|---|
| `enabled = true` | Se guildas são criadas e mudadas dentro do jogo |
| `applications = true` | Se jogadores podem se candidatar a uma guilda |
| `wars = true` | Se guildas podem declarar guerras novas |
| `automatic_promotion = true` | Se o líder pode definir metas para os membros subirem de cargo sozinhos |
| `events = true` | Se a guilda pode anunciar eventos |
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

## Promoção automática

O líder diz, em cada cargo de membro, o que é preciso para chegar nele: dias na guilda, nível ou pontos de conquista. Uma vez por dia, no server save, quem cumpre a meta de um cargo e as de todos abaixo dele sobe sozinho. Ninguém é rebaixado assim, e os cargos de líder e vice-líder nunca são dados desse jeito.

Quem o líder rebaixar à mão volta a subir no dia seguinte, se ainda cumprir a meta. Para impedir, mude a meta do cargo.

## Eventos

O líder e os vice-líderes anunciam eventos com dia, hora e descrição, só para os membros ou para todos. Os números ficam embaixo de `[event]`.

| Escreva | O que é |
|---|---|
| `maximum = 20` | Quantos eventos uma guilda pode ter anunciados ao mesmo tempo |
| `days_ahead = 180` | Com quantos dias de antecedência, no máximo |

O jogo oficial não diz esses dois números: eles são nossos.

## Desligar

Escreva `enabled = false`, ou apague o arquivo. O botão some do cliente, e o servidor recusa qualquer pedido. Nada se perde: as guildas que existem continuam com emblema, canal, mensagem, banco e guildhall, e as guerras em andamento vão até o fim. Os prazos para juntar vice-líderes param, e começam de novo quando você ligar.

Com `wars = false`, só as guerras novas param. As declarações que ainda não começaram são canceladas sem custo.

Com `automatic_promotion = false`, ninguém mais sobe sozinho, e com `events = false` os eventos deixam de aparecer no jogo. As metas e os eventos guardados continuam lá para quando você ligar de novo.
