# Sons das cidades

O som de fundo que o jogador ouve em cada cidade, um de dia e outro de noite. Fora delas, silêncio. Tudo fica em `ambience.toml`: mude, salve e abra o servidor de novo.

- **`parts`:** os nomes das partes do mapa, como estão em [`cyclopedia-map/areas.toml`](../cyclopedia-map/areas.toml).
- **`day` e `night`:** o número do som no cliente. `0` é silêncio.

Para dar som a outro lugar, copie um bloco `[[places]]` e troque os nomes e números. Para desligar, apague todos.
