# Baús das quests

O que há nos baús, ossadas e estantes das quests, uma vez para cada personagem. Em `chests.toml`, cada linha é um baú:

```toml
{ at = [32171, 32197, 7], name = "shortswordbook", gives = [[2821, 1]], written = "traitors" },
```

| Campo | O que faz |
|---|---|
| `at` | Onde ele fica no mapa: x, y e andar |
| `name` | O nome guardado no personagem. Cada baú tem o seu, e ele nunca muda: quem já abriu depende dele |
| `quest` | No lugar de `name`, a missão do diário. Abre para quem está em `from` (0 se não disser) e leva a `to` (1 se não disser). De vários com a mesma missão, só um dá o prêmio |
| `begun` | Só para quem já começou a missão |
| `gives` | O que ele dá: tipo e quantidade de cada coisa. Ou vem tudo, ou nada |
| `one_of` | No lugar de `gives`, sorteia uma destas |
| `inside` | O tipo da sacola em que tudo vem |
| `filled` | O líquido dos frascos e jarros, pelo número. 0 é vazio |
| `key` | O número da porta que a chave abre |
| `takes` | Um item que ele pede em troca |
| `written` | O texto do livro ou bilhete, que fica no fim do arquivo |
| `hours` | Depois de quantas horas há algo de novo |
| `fades` | O que ele dá começa a se desfazer na hora |
| `says`, `effect`, `achievement`, `also` | O que o jogador diz, o efeito, a conquista e outra missão que muda junto |

## Baús feitos no editor de mapa

Quem prefere montar o baú no editor não precisa desta lista: ponha os prêmios dentro dele, a marca de ação (action id) 2000 e um número único (unique id) que nenhum outro use. Cada personagem recebe uma cópia do que está dentro, e o baú continua cheio.

Baú que pede mais do que isso tem o próprio script, em `data/scripts/quests`.
