# Quests

O que o servidor guarda e mostra de cada quest. Mude, salve e abra o servidor de novo. Erros aparecem no console, com o arquivo e o motivo.

| Arquivo | O que tem |
|---|---|
| `numbers.toml` | O número em que fica o progresso de cada parte da quest. Scripts, NPCs, portas e o diário usam só o nome |
| `log/` | O diário de quests, um arquivo por quest. O número no começo do nome dá a ordem |

**Não troque um número que os jogadores já têm:** eles perderiam o que fizeram.

## Uma quest nova

1. Em `numbers.toml`, dê os números, de 61000 a 65000:

   ```toml
   [quests.Minhas.AnelPerdido]
   Passo = 61000
   Ratos = 61001
   ```

2. Crie `log/054-anel-perdido.toml`:

   ```toml
   name = "O Anel Perdido"
   starts = { quest = "Minhas.AnelPerdido.Passo", at = 1 }

   [[missions]]
   number = 20001
   name = "O esgoto"
   follows = "Minhas.AnelPerdido.Passo"
   from = 1
   to = 2
   [missions.texts]
   1 = "Mate 10 ratos. Você já matou {Minhas.AnelPerdido.Ratos}."
   2 = "Você achou o anel."
   ```

3. Num script, `player:set_quest("Minhas.AnelPerdido.Passo", 1)` começa a quest e `player:quest("Minhas.AnelPerdido.Passo")` diz onde ela está.

- **`from` e `to`:** a missão aparece a partir de `from` e termina em `to`.
- **`text`** serve para todos os valores. Com **`texts`**, cada texto vale até o próximo número.
- **`{nome}`** mostra o número daquela parte; **`{setting.nome}`**, uma opção de `data/settings.toml`.
- **`number`** é o número da missão no cliente e não se repete.
- Novos arquivos vão no fim da lista, para não mudar a ordem dos outros.
