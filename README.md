<p align="center">
  <img src="docs/code-banner.png" alt="CODE v0.1.2" width="900">
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="License"></a>
  <img src="https://img.shields.io/badge/branch-main-blue.svg" alt="branch">
  <img src="https://img.shields.io/github/commit-activity/t/gabriel04112013gg-tech/coded-V1-termux?color=00e5ff" alt="commits">
  <img src="https://img.shields.io/github/stars/gabriel04112013gg-tech/coded-V1-termux?style=social" alt="stars">
  <img src="https://img.shields.io/badge/platform-Termux-green" alt="Termux">
  <img src="https://img.shields.io/badge/version-0.1.2-00e5ff" alt="version">
</p>

# CODE (coded-V1) — Termux

Versão **somente terminal** do CODE para **Termux/Android**: MOD do [OpenCode](https://opencode.ai) com rebrand, agentes, comandos, plugins, tema, trava de propriedade e preservação automática.

| | |
|---|---|
| **Desenvolvedor** | Gabriel |
| **Template/base** | OpenCode |
| **Versão** | `0.1.2` |
| **Plataforma** | Termux / Android |

![Repositório no GitHub](docs/github-home.png)

## Interface do CODE

Captura real do TUI executando `~/.local/bin/coded` — logo rebrandado, sessão ativa, prompt e agente padrão:

![Interface do CODE](docs/coded-interface-tui.png)

## Modos e arquitetura

O **OpenCode** é o motor; o **CODE** é a camada de identidade, modos, trava e preservação adicionada sobre ele. Detalhes em [MODOS.md](MODOS.md).

### O que vem no OpenCode (nativo)

| Recurso | Função |
|---|---|
| **build** | Agente padrão, acesso total para desenvolver |
| **plan** | Somente leitura — analisa sem editar |
| **general** | Subagente para buscas e tarefas múltiplas |
| **CLI/TUI/Desktop/Web** | Interfaces; `Tab` troca de agente |
| **Providers / MCP / skills / themes** | Modelos, ferramentas e personalização |
| **Permissões e sessões** | `ask`/`allow`, worktrees, Code Mode, subagents |

### O que adicionamos no CODE

| Camada | O que é |
|---|---|
| **Rebrand** | `OpenCode → Coded-V1` no bytecode e logo base64 |
| **Wrapper `coded`** | Saudação, preservação e execução do binário |
| **`coded-preserve`** | Reaplica o CODE após cada atualização do OpenCode |
| **`coded-update`** | Rebrand/versão com backup e verificação |
| **`coded-unlock`** | Trava de propriedade com token local |
| **`coded-id` / `coded-data`** | Sala multiplayer e export/import com filtro anti-segredos |
| **`coded-guard`** | Protege arquivos do CODE; `/update` é isento |
| **Agents, commands, plugins, tema e pets** | Camada de modos e identidade do CODE |
| **Removido** | CODED Pay, webhook, banco, licença paga e checkout |

### Modos nesta edição

- **Agents (25):** `automacao`, `autopilot`, `code`, `code-auditor`, `conselho`, `conselho-beam`, `conselho-big-pickle`, `conselho-deepseek`, `conselho-flint`, `conselho-hy4`, `conselho-iceman`, `conselho-mimo`, `conselho-nemotron-lightning`, `conselho-nemotron-vl`, `conselho-seaglass`, `conselho-tidepool`, `infra-pentester`, `llm-redteam`, `pensativo`, `pentester`, `recon`, `report-writer`, `update`, `voz`, `web-hunter`
- **Commands (13):** `/audit`, `/automacao`, `/code`, `/conselho`, `/hunt`, `/pensativo`, `/recon`, `/report`, `/room`, `/scope`, `/update`, `/validate`, `/voz`
- **Plugins:** `coded-guard`, `settings-hub`, `shared-memory`, `title-brand`
- **Padrão:** `pentester`

### `coded-unlock` — trava de autoria

- O `install.sh` gera o token (modo `600`) e o guarda **só na máquina** — nunca entra no repositório.
- `coded-unlock <token>` libera alterações; `coded-unlock lock` revoga.
- `/update` é **isento**; o agente `update` ativo exige token.
- É trava de **dono/desenvolvedor local**, não verificação online: quem tem o token local desbloqueia.
- Apoio é apenas por PIX (Gmail).


## Presente × ausente

| Presente | Ausente |
|---|---|
| `coded`, `coded-preserve`, `coded-update`, `coded-unlock` | pets e sprites |
| `coded-id`, `coded-data`, `coded-discreet` | voz (`code-voice`) e edge-tts |
| rebrand, agents, commands, plugins, skills, tema | GNOME, `gsettings`, X11/`xdotool` |
| trava de propriedade (`coded-guard`) | systemd, ícones, `.desktop` |
| PIX por Gmail | anti-hack/ClamAV e CODED Pay |

`coded-discreet` está incluído, mas depende de X11 — sem X11 ele apenas reporta indisponibilidade.

## Instalação

```bash
pkg update
curl -fsSL https://opencode.ai/v2/install | bash
git clone https://github.com/gabriel04112013gg-tech/coded-V1-termux.git
cd coded-V1-termux
chmod +x install-termux.sh bin/*
./install-termux.sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
```

## Atualização sem perder o CODE

```bash
curl -fsSL https://opencode.ai/v2/install | bash   # você atualiza o OpenCode
coded                                             # o CODE se reaplica sozinho

coded-preserve --check     # 0 = OK · 10 = pendente · 11 = rebrand ausente
coded-preserve --force     # reaplicar manualmente
```

## Segurança

- `coded-guard` exige `coded-unlock <token>` fora do `/update`.
- Token gerado localmente (modo `600`), nunca versionado.
- Sem CODED Pay, webhook, banco de dados ou licença paga.

## Apoio

Chave PIX (Gmail): **gabriel04112013gg@gmail.com**

Créditos: Gabriel (desenvolvedor) · OpenCode (template).
