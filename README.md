<p align="center">
  <a href="https://lucasgiovannibr.github.io/kinetix-server/"><img src="docs/img/capa.png" alt="Kinetix Server: servidor de MMORPG de código aberto em Rust, para o protocolo 15.40" width="100%"></a>
</p>

<p align="center">
  <a href="https://github.com/lucasgiovannibr/kinetix-server/actions/workflows/ci.yml"><img src="https://github.com/lucasgiovannibr/kinetix-server/actions/workflows/ci.yml/badge.svg" alt="Situação dos testes automáticos"></a>
  <a href="https://discord.gg/guYz4wAeTp"><img src="https://img.shields.io/badge/Discord-entrar-5865F2?logo=discord&logoColor=white" alt="Entrar no Discord"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/licen%C3%A7a-GPL--2.0-blue" alt="Licença GPL-2.0"></a>
</p>

<p align="center">
  <a href="https://lucasgiovannibr.github.io/kinetix-server/"><b>Site</b></a> ·
  <a href="https://lucasgiovannibr.github.io/kinetix-server/funcionalidades.html">Funcionalidades</a> ·
  <a href="https://lucasgiovannibr.github.io/kinetix-server/regras.html">Regras do jogo</a> ·
  <a href="https://lucasgiovannibr.github.io/kinetix-server/changelog.html">Changelog</a> ·
  <a href="https://github.com/lucasgiovannibr/kinetix-server/releases/tag/dev">Baixar</a> ·
  <a href="https://discord.gg/guYz4wAeTp">Discord</a>
</p>

# Kinetix Server

Servidor de MMORPG de código aberto para o protocolo 15.40. O motor é feito em Rust, e o conteúdo do jogo fica em Lua, fácil de ler e de mudar.

> **Em desenvolvimento.** Já dá para instalar e jogar, mas o Kinetix ainda não está pronto para um servidor aberto ao público.

## Destaques

- **Leve.** Usa 328 MB de memória com o mapa completo e cerca de 83 mil monstros, e abre em até 2,5 segundos.
- **Cuida do que é do jogador.** Cada item tem um número único, e uma troca é salva para os dois lados ou para nenhum. O progresso é salvo a cada 5 minutos e ao sair.
- **Conteúdo incluído.** Cerca de 1.700 monstros e 1.000 NPCs, além de missões, chefes, magias e invasões.
- **Fácil de personalizar.** Monstros, NPCs e magias são tabelas curtas em Lua, com guias em português.
- **Pronto para administrar.** Página de saúde do servidor, métricas para o Prometheus e cópia de segurança automática. As três são opcionais.

## O que já funciona

| Parte | O que tem |
|---|---|
| Mundo e personagem | Mapa completo, itens, mochilas, roupas, títulos e rankings |
| Combate e caça | Armas, magias, runas, monstros, chefes, PvP, morte e analisadores de caçada |
| Evolução | Forja, Roda do Destino, proficiência de armas, prey, bestiário, tarefas e imbuements |
| Cidade e economia | NPCs, loja, recompensa diária, banco, depósito, correio, market, casas e troca segura |
| Grupos e conversa | Party, guildas, procurar grupo, canais e lista de amigos |

A página de [funcionalidades](https://lucasgiovannibr.github.io/kinetix-server/funcionalidades.html) mostra, item por item, o que foi provado em jogo, o que só passou por teste automático e o que falta.

## Desempenho

| Jogadores | Memória |
|---|---|
| Nenhum, com o mundo carregado | 328 MB |
| 1.000 simulados | 511 MB |
| 2.000 simulados | 685 MB |

Medido em 24 e 25 de dezembro de 2026, no mesmo computador. Os valores com jogadores são os picos do teste. Ainda falta testar por horas seguidas e com jogadores de verdade.

## Como começar

### O que você precisa

| Item | Para quê |
|---|---|
| MySQL 8 | Guardar o jogo e as contas. O servidor cria as próprias tabelas em bancos vazios |
| [Kinetix AAC](https://github.com/lucasgiovannibr/kinetix-aac) | O site, que cria as contas e faz o login |
| [Kinetix OTC](https://github.com/lucasgiovannibr/kinetix-otc) | O cliente do jogo |
| Dois arquivos do cliente 15.40 e um mapa | Não vêm no projeto. O [guia da pasta `data`](data/README.md#arquivos-que-você-traz) diz de onde vêm e onde colocar |
| Uma chave RSA | Precisa combinar com a do cliente. O `LEIA-ME.txt` explica |

### Baixar pronto

1. Baixe o pacote para Windows ou Linux na [página de downloads](https://github.com/lucasgiovannibr/kinetix-server/releases/tag/dev). Ele é refeito a cada mudança que passa nos testes.
2. Extraia e siga o [`LEIA-ME.txt`](packaging/LEIA-ME.txt), que vai da criação dos bancos até entrar no jogo.

### Compilar

Além da lista acima, você precisa do [Rust](https://rustup.rs) e de um compilador C.

```sh
git clone https://github.com/lucasgiovannibr/kinetix-server.git
cd kinetix-server
cp config.example.toml config.toml
```

Preencha no `config.toml` a chave RSA, o mundo, os bancos e o nome do mapa. Cada opção tem uma explicação em inglês ao lado. Depois:

```sh
cargo run --release
```

O servidor está pronto quando aparecer `listening on`.

## Criar conteúdo

Um comando novo é um arquivo `.lua` em `data/scripts`:

```lua
on.say({
	words = "!cheer",
	about = "Lights fireworks on a player.",
	takes = { { "player", "player" } },
	run = function(player, given)
		world.effect(given.player:position(), "holy")
		player:message("You cheered for " .. given.player:name() .. ".")
	end,
})
```

O servidor lê o arquivo ao abrir, confere o que o jogador digitou e explica o que estiver errado.

Guias: [scripts](data/scripts/README.md) · [magias](data/scripts/spells/README.md) · [itens e objetos](data/scripts/items/README.md) · [missões](data/scripts/quests/README.md) · [chefes](data/scripts/fights/README.md) · [monstros](data/monsters/README.md) · [NPCs](data/npcs/README.md) · [invasões](data/raids/README.md) · [loja e outros sistemas](data/systems/README.md)

## Como é por dentro

```mermaid
flowchart LR
    C[Clientes] <--> N[Rede]
    N <--> G[Jogo<br>mundo e regras]
    G <--> L[Scripts Lua]
    G <--> B[Banco]
    B <--> M[(MySQL)]
```

Uma única thread cuida do mundo. Rede e banco trabalham à parte e conversam com ela por mensagens.

| Pasta | O que faz |
|---|---|
| [`kinetix-server`](crates/kinetix-server) | Executável: configuração e ligação entre as partes |
| [`kinetix-game`](crates/kinetix-game) | Mundo e regras do jogo |
| [`kinetix-lua`](crates/kinetix-lua) | Scripts em Lua |
| [`kinetix-net`](crates/kinetix-net) | Conexões e entrada dos clientes |
| [`kinetix-protocol`](crates/kinetix-protocol) | Formato das mensagens do protocolo 15.40 |
| [`kinetix-db`](crates/kinetix-db) | Leitura e gravação no banco |
| [`kinetix-data`](crates/kinetix-data) | Leitura do mapa, dos itens e de outros arquivos |
| [`kinetix-core`](crates/kinetix-core) | Tipos básicos usados por todas |

## Comunidade

O [Discord](https://discord.gg/guYz4wAeTp) é o ponto de encontro do projeto: servidor, cliente, site e ideias para os próximos sistemas.

Achou um erro ou uma regra diferente do jogo oficial? [Abra uma issue](https://github.com/lucasgiovannibr/kinetix-server/issues/new/choose) e escolha o formulário. Nas regras, um vídeo ou uma página oficial ajuda muito, porque várias ainda estão marcadas como “a conferir”.

Vai mexer no código? Estas são as verificações que rodam a cada mudança:

```sh
cargo fmt --all --check
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo test --workspace --locked
```

## Autoria e licença

Criado e mantido por **Lucas Giovanni** ([@lucasgiovannibr](https://github.com/lucasgiovannibr)). Copyright (C) 2026 Lucas Giovanni.

Distribuído sob a [GPL-2.0](LICENSE). Você pode usar, alterar e redistribuir; ao redistribuir, mantenha os avisos de autoria e publique o código sob a mesma licença. A origem do conteúdo de terceiros está em [AUTHORS](AUTHORS) e nos [créditos de `data`](data/README.md#créditos).

Projeto independente, sem vínculo com a CipSoft. Tibia é marca registrada da CipSoft GmbH.
