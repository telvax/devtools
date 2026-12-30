# telvax/devtools

`tvdev` — ferramentas locais para quem contribui com a Telvax (RFC 0037).

Um único script POSIX sh, sem bootstrap em Rust, para funcionar também em MSYS2/UCRT64.

## Instalação

```sh
git clone https://github.com/telvax/devtools.git
cd devtools
sh install.sh   # instala tvdev em ~/.local/bin
```

## Comandos

| Comando | Função |
|---|---|
| `tvdev doctor` | Detecta plataforma (inclui MINGW64/MSYS/Cygwin), checa rustup, `dlltool`, `cmake`, `clang`, disco e cache, e imprime o comando exato de correção. |
| `tvdev check` | Roda o gate de `develop` declarado em `.tvdev.toml` (`cargo fmt --all --check`, `cargo check --workspace`). |
| `tvdev build --branch <nome> [--prefix <dir>]` | Constrói `telvax` e `tvpm` a partir de `origin/<nome>` em worktree isolado e grava `telvax-<branch>` / `tvpm-<branch>`. |
| `tvdev use dev\|rc\|stable` | Troca os shims ativos em `~/.telvax/devtools/shims`. |
| `tvdev why` | Mostra branch atual, canais instalados, versões e últimos status de CI. |

`TVDEV_ROOT` e `TVDEV_SHIMS` permitem sobrepor os diretórios padrão.
