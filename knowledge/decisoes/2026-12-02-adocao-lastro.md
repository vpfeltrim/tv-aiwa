---
type: Decisao
title: Memória lastro e git público em vpfeltrim/tv-aiwa
description: O projeto passa a usar o lastro (OKF v0.2) versionado em git@github.com:vpfeltrim/tv-aiwa.git, com captura dos comandos adb que mudam a TV.
dono: human:vitware
tags: [lastro, git]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:45:00-03:00
---

# A decisão

Pedido do usuário em 2026-12-02: instalar o lastro e usar o repositório `git@github.com:vpfeltrim/tv-aiwa.git`.

- Plugin `lastro@lastro` com escopo de projeto (marketplace local `~/lastro`, versão 0.4.0).
- O `HISTORICO.md` foi migrado para este bundle; o texto original fica no commit `5da41aa`.
- **Captura** (`.claude/memoria.yaml`): os comandos `adb` que mudam a TV: `pm`
  disable/enable/install/trim-caches, `cmd package set-home-activity`, `settings put/delete`,
  `setprop`/`reboot`, `adb install/uninstall/push`, `restaurar.sh` e `git push`. Leituras (`get`, `list`,
  `dumpsys`) não entram.
  Comandos do próprio `lastro` são ignorados (o motivo do `consolidar` citava `git push` e virava falso positivo).
- **Git:** commit e push automáticos no fim do turno, com `dados/`, `debloat-aiwa-ktc.txt` e `restaurar.sh`
  incluídos.

## Por quê

O repositório é **público**: os APKs copiados da TV (software de terceiros, 36 MB) e o clone do
CleanYourTV (que tem o próprio git, 131 MB) ficam no `.gitignore`.

## Como desfazer

`claude plugin uninstall lastro@lastro --scope project`; o bundle continua legível como Markdown.
