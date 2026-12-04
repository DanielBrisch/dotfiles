# dotfiles

Ambiente gráfico: i3 + i3blocks + rofi + picom + kitty.

## Instalação

```sh
git clone <url> ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` cria symlinks em `~/.config` e move para `.bak-<timestamp>`
qualquer config que já exista.

## Configuração local

Nada específico de máquina fica versionado. Dois arquivos, ambos gerados a
partir dos `.example` pelo `install.sh`:

| arquivo | usado por | serve para |
| --- | --- | --- |
| `config/i3/local.conf` | `include` no fim do `config` do i3 | redshift, `workspace ... output`, binds da máquina |
| `config/i3/local.env` | `lock.sh`, `wallpaper-daemon.sh` | nome na tela de lock, wallpaper, arte do lock |

## i3grid

Os scripts de layout são um binário Go em `cmd/i3grid`, compilado pelo
`install.sh` para `~/.local/bin/i3grid`.

| comando | onde é usado |
| --- | --- |
| `i3grid daemon` | `exec_always` do i3; mantém a grade a cada janela aberta, fechada ou movida |
| `i3grid move <dir>` | `$mod+Shift+<direção>`; troca a janela focada com a vizinha real daquele lado |
| `i3grid flip` | `$mod+g`; inverte de que lado fica a coluna empilhada |
| `i3grid once [-workspace <nome>]` | reorganiza uma vez, sem daemon |
| `i3grid rescue` | traz de volta janelas presas no workspace temporário |

```sh
go test ./...
```

## Dependências

`i3`, `i3blocks`, `rofi`, `picom`, `kitty`, `feh`, `xss-lock`, `i3lock`,
`imagemagick`, `flameshot`, `copyq`, `brightnessctl`, `redshift`, `dex`,
`stalonetray`, `jq` (usado pelo `swap.sh`) e a toolchain do `go` para compilar
o `i3grid`.

Opcional: `i3lock-color` em `~/.local/bin/i3lock-color` — sem ele o `lock.sh`
cai no `i3lock` normal.

## Claude Code

`claude/` guarda a configuração do Claude Code, sem credencial nenhuma. Não é
ligado pelo `install.sh`; copie o que precisar para `~/.claude`:

```sh
mkdir -p ~/.claude
cp -R claude/CLAUDE.md claude/RTK.md claude/PR.md claude/settings.json claude/agents claude/hooks ~/.claude/
```

| arquivo | serve para |
| --- | --- |
| `CLAUDE.md`, `RTK.md`, `PR.md` | regras globais |
| `settings.json` | permissões, hooks, env, modelo, plugins e marketplaces |
| `agents/` | subagentes |
| `hooks/kitty-title.sh` | título da aba do kitty com estado e tokens |
| `mcp.json` | servidores MCP com `${VARIAVEL}` no lugar dos valores |

Os plugins são instalados pelo próprio Claude a partir de `enabledPlugins`.

MCPs, com as variáveis exportadas no shell:

```sh
export ATLASSIAN_SITE_NAME=... ATLASSIAN_USER_EMAIL=... ATLASSIAN_API_TOKEN=... GRAFANA_URL=...
for nome in jira confluence bitbucket datadog grafana; do
  claude mcp add-json --scope user "$nome" "$(jq -c ".mcpServers.$nome" claude/mcp.json | envsubst)"
done
```

`datadog` e `grafana` autenticam por OAuth em `/mcp`.

Fora do repo: skills (`design-taste-frontend`, `find-skills`, `graphify`,
`grilling`, `handoff`, `improve-codebase-architecture`, `oceanz-pet`, `tdd`,
`teach`, `vercel-react-best-practices`), memórias e `settings.local.json`.

Dependências dos hooks: `rtk`, `jq`, `python3`, `npx`, `notify-send`, `kitty`
e `claude-statusbar` em `~/.local/bin`.
