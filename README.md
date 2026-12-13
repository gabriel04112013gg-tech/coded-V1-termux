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

## Modos e arquitetura

Veja [MODOS.md](MODOS.md) — o que é nativo do OpenCode, o que adicionamos, a lista de agents/commands desta edição e como funciona o `coded-unlock`.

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
