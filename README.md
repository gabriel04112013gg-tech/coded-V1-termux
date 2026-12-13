# CODE (coded-V1) — Termux

Versão do **CODE** para **Termux/Android**: o MOD do [OpenCode](https://opencode.ai) com identidade própria, agentes, comandos, plugins, tema e preservação automática — **somente terminal**.

- **Desenvolvedor:** Gabriel
- **Template/base:** OpenCode
- **Versão:** ver `VERSION`

## O que muda em relação ao CODE desktop

| Presente | Ausente |
|---|---|
| `coded`, `coded-preserve`, `coded-update`, `coded-unlock` | pets e sprites |
| `coded-id`, `coded-data`, `coded-discreet` | voz (`code-voice`) e edge-tts |
| rebrand, agents, commands, plugins, skills, tema | GNOME Terminal, `gsettings`, X11/`xdotool` |
| trava de propriedade (`coded-guard`) | systemd, ícones, `.desktop` |
| PIX por Gmail | anti-hack/ClamAV e CODED Pay |

`coded-discreet` está incluído porque é terminal puro, mas depende de X11 — em Termux sem X11 ele apenas reporta indisponibilidade.

## Instalação no Termux

```bash
pkg update
curl -fsSL https://opencode.ai/v2/install | bash
git clone https://github.com/gabriel04112013gg-tech/coded-V1-termux.git
cd coded-V1-termux
chmod +x install-termux.sh bin/*
./install-termux.sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
```

O instalador faz backup em `~/.config/coded-v1-backups/<timestamp>/` e guarda uma cópia do pacote em `~/.local/share/coded/release/`.

## Atualização do OpenCode sem perder o CODE

Automática: ao rodar `coded`, o `coded-preserve` detecta mudança de versão ou rebrand ausente, faz backup do binário, reaplica o rebrand e restaura todos os arquivos do CODE a partir do pacote local.

```bash
curl -fsSL https://opencode.ai/v2/install | bash   # você atualiza o OpenCode
coded                                             # o CODE se reaplica sozinho

coded-preserve --check     # 0 = OK; 10 = atualização pendente; 11 = rebrand ausente
coded-preserve --force     # reaplicar manualmente
```

## Segurança

- `coded-guard` exige `coded-unlock <token>` para alterar arquivos do CODE fora do `/update`.
- Permissões padrão: `shell`/`edit` em `ask`.
- O token é gerado localmente (modo `600`) e **nunca** entra neste repositório.
- Sem CODED Pay, webhook, banco de dados ou licença paga.

## Apoio

Chave PIX (Gmail): **gabriel04112013gg@gmail.com**

Créditos: Gabriel (desenvolvedor) · OpenCode (template).
