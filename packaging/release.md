Precompiled server package, rebuilt for every change on `main` that passes the tests. Commit: @COMMIT@

| System | File |
|---|---|
| Windows 10 or 11, 64-bit | `kinetix-server-windows-x64.zip` |
| 64-bit Linux (Ubuntu 24.04, Debian 13 or later) | `kinetix-server-linux-x64.tar.gz` |

Extract the package and follow `LEIA-ME.txt`. Rust is not required: the package includes the server and the `data` directory containing game content. You still need:

- MySQL 8;
- the [website](https://github.com/lucasgiovannibr/kinetix-aac), which creates accounts and handles login;
- the [client](https://github.com/lucasgiovannibr/kinetix-otc) to play;
- two files from your 15.40 client;
- a map, such as the [Canary map](https://github.com/opentibiabr/canary/releases/download/v3.6.1/otservbr.otbm), approximately 185 MB.

`LEIA-ME.txt` explains where to place each file and which RSA key to use.

Still in development: intended for experimentation, not public deployment.
