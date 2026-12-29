# Marcas do mapa

O que o servidor põe no mapa ao abrir, sem precisar do editor. Mude, salve e abra o servidor de novo. O lugar é `[leste, sul, andar]`, como no editor de mapa.

| Arquivo | O que tem |
|---|---|
| `doors.toml` | Portas de nível, de chave e de quest |
| `marks.toml` | Os números pelos quais os scripts reconhecem alavancas, objetos e pisos |
| `texts.toml` | Placas e livros |
| `items.toml` | Itens deixados no chão |

- **Porta de nível:** em `[levels]`, o nível e os lugares: `50 = [[32100, 32200, 7]]`.
- **Porta de quest:** em `[quests]`, o nome que está em `../quests/numbers.toml`: `"Minhas.AnelPerdido.Passo" = [[32100, 32200, 7]]`. Abre para quem já começou aquela parte.
- **Lugar fora do mapa** é ignorado. Num lugar que existe, mas sem a porta ou o item, o console avisa.
- Quem prefere o editor de mapa pode pôr os mesmos números direto nele: funciona igual.
- Quem usa outro mapa pode esvaziar os quatro arquivos.
