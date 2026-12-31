# Instâncias

Cópias de uma hunt ou de uma sala de boss, só para um jogador ou para o seu grupo. Mude `instances.toml`, salve e abra o servidor de novo. Um valor errado aparece no console com o motivo, e o servidor não abre até ser corrigido.

## Criar uma área

1. No editor de mapa do Kinetix, paleta de zonas, crie uma zona do tipo **Hunt instance** ou **Boss instance**. O nome dela é o que o jogador lê.
2. Pinte todos os andares da hunt, inclusive as escadas. Na sala de boss, pinte só a sala: a alavanca fica fora, e o lugar onde se chega e o portal de saída ficam dentro.
3. Salve. O editor grava o arquivo `-zones.xml` ao lado do mapa (`otservbr-zones.xml`); os dois precisam ir para `data/world`.
4. Abra o servidor. Uma área que não pode ser usada aparece no console com o motivo.

Duas zonas de instância não podem ocupar o mesmo lugar.

## Como o jogador usa

**Hunt.** Não há portal. Perto da borda, do lado de dentro, uma barra embaixo da tela do jogo mostra a hunt, o tempo e o botão de entrar. Ele continua no mesmo lugar, agora na cópia. Sair pelo botão ou passar da linha tracejada o devolve à hunt de todos, também no mesmo lugar. Quem está em grupo entra na cópia do grupo.

**Boss.** O líder puxa a alavanca e escolhe a sala comum ou a instância. Vai quem está nos lugares, e a espera pelo chefe é a mesma nas duas. Num chefe com dificuldade, a escolha é uma marca na janela da dificuldade.

A barra existe no cliente Kinetix. Nos outros, `!instance` entra e sai, e `!instance room` escolhe a sala comum do boss.

Morrer é como em qualquer lugar. Itens e magias que teleportam o jogador não funcionam lá dentro. Quem sai do jogo tem o lugar guardado por um tempo; depois disso, volta na hunt comum.

## O que se pode mudar

| Escreva | O que é |
|---|---|
| `maximum` | Quantas cópias da mesma área podem ficar abertas ao mesmo tempo. Com 5, cabem 5 de uma hunt e mais 5 de outra. Com 0, só o espaço limita |
| `quests` | `true` ou `false`: se as quests funcionam lá dentro |
| `blessings` | Quantas bênçãos é preciso ter para entrar |
| `loot_loss` | Quantos por cento cai a chance de cada item |

Eles ficam embaixo de `[hunt]` e de `[boss]`. O resto só vale para hunts:

| Escreva | O que é |
|---|---|
| `[time]` `free_minutes`, `premium_minutes` | Tempo por dia de cada personagem. Volta no server save |
| `[time]` `experience_loss` | Quantos por cento os monstros dão a menos na segunda metade do tempo |
| `[prices]` `hours` | Preço, por nível, de ter o tempo todo de volta: o primeiro do dia, o segundo... `[]` não vende |
| `[prices]` `experience` | O mesmo para ter de volta a experiência inteira |
| `[waits]` `again_seconds` | Espera para entrar de novo |
| `[waits]` `other_copy_seconds` | Espera para entrar em outra cópia da mesma hunt |
| `[waits]` `kept_minutes` | Quanto a cópia vazia fica aberta, com o lugar de quem saiu do jogo |
| `[waits]` `stranger_seconds` | Quanto quem deixou o grupo ainda pode ficar |
| `[waits]` `steps_from_edge` | A quantos passos da borda se pode entrar |

## Quests

Com `quests = false`, nada de quest funciona lá dentro: baús, alavancas, objetos e pisos com action id ou unique id. O jogador é avisado e faz a missão na hunt comum. Portas (também as de nível e de quest), escadas e buracos funcionam sempre.

Com `quests = true` eles funcionam. Um script que leva para um lugar fixo do mapa leva para fora da instância: a quest feita para rodar lá dentro precisa ser escrita pensando nisso.

Os itens que o mapa tem no chão aparecem, mas não podem ser pegos, com ou sem quests: cada cópia nova traria outros iguais.

## Uma área diferente das outras

Uma área pode ter os seus próprios valores, pelo nome da zona. O que não for escrito segue o do tipo dela:

```toml
[[area]]
name = "Cyclops Thais"
maximum = 10
quests = true
```

## Salas de boss com funções próprias

A sala só com alavanca, chefe e monstros ganha a instância assim que a zona é pintada. A que tem funções próprias (`began`, `fell`, `ended` e outras) precisa dizer que elas funcionam numa cópia: veja `copies` em `data/scripts/fights/README.md`. Até lá, o console avisa ao abrir e ela continua só com a sala comum.
