Servidor já compilado, refeito a cada mudança na `main` que passa nos testes. Commit: @COMMIT@

| Sistema | Arquivo |
|---|---|
| Windows 10 ou 11, 64 bits | `kinetix-server-windows-x64.zip` |
| Linux 64 bits (Ubuntu 24.04, Debian 13 ou mais novos) | `kinetix-server-linux-x64.tar.gz` |

Extraia e siga o `LEIA-ME.txt`. Não é preciso instalar o Rust: o pacote traz o servidor e a pasta `data`, com o conteúdo do jogo. Você ainda precisa de:

- um MySQL 8;
- o [site](https://github.com/lucasgiovannibr/kinetix-aac), que cria as contas e faz o login;
- o [cliente](https://github.com/lucasgiovannibr/kinetix-otc) para jogar;
- dois arquivos do seu cliente 15.40;
- um mapa, como o [do Canary](https://github.com/opentibiabr/canary/releases/download/v3.6.1/otservbr.otbm), com cerca de 185 MB.

O `LEIA-ME.txt` diz onde colocar cada arquivo e qual chave RSA usar.

Ainda em desenvolvimento: serve para experimentar, não para abrir ao público.
