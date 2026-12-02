---
type: Atividade
title: Trocar o protetor de tela (aponta para o Backdrop desativado)
description: screensaver_components ainda aponta para com.google.android.backdrop, desativado; trocar por um protetor que existe.
dono: process:memoria
tags: [screensaver]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:55:00-03:00
mem_status: concluido
mem_autorizacao: /decisoes/2026-12-02-quatro-ajustes-aprovados.md
mem_escopo: mudanca
---

# Origem

O Backdrop foi desativado no [debloat](/decisoes/2026-12-02-debloat-12-apps.md), mas o sistema continua
apontando para ele.

Valores lidos em 2026-12-02 19:34 (`settings get secure`): `screensaver_enabled=1`,
`screensaver_components` e `screensaver_default_component` = `com.google.android.backdrop/.Backdrop`,
`screensaver_activate_on_sleep=1`; `screen_off_timeout=300000`.

# O que foi feito (2026-12-02 19:45–19:47)

Valores antigos gravados em `dados/2026-12-02-antes-ajustes.txt`. Primeiro apontei o protetor para
`com.android.dreams.basic/.Colors` e, depois da [troca de launcher](/atividades/launcher-cleanyourtv.md),
para o relógio dele: `screensaver_components` e `screensaver_default_component` =
`com.gathin.tvhome/.ClockDream`. Autorizada: [reconfirmação](/decisoes/2026-12-02-quatro-ajustes-aprovados.md).

# Em aberto

Não foi visto rodando: o protetor entra depois de 5 min sem uso. Para desfazer, `settings put secure`
nos dois campos com `com.android.dreams.basic/.Colors`.
