---
type: Atividade
title: Trocar o protetor de tela (aponta para o Backdrop desativado)
description: screensaver_components ainda aponta para com.google.android.backdrop, desativado; trocar por um protetor que existe.
dono: process:memoria
tags: [screensaver]
status: draft
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:45:00-03:00
mem_status: backlog
mem_escopo: mudanca
---

# Origem

O Backdrop foi desativado no [debloat](/decisoes/2026-12-02-debloat-12-apps.md), mas o sistema continua
apontando para ele.

Valores lidos em 2026-12-02 19:34 (`settings get secure`): `screensaver_enabled=1`,
`screensaver_components` e `screensaver_default_component` = `com.google.android.backdrop/.Backdrop`,
`screensaver_activate_on_sleep=1`; `screen_off_timeout=300000`.

# O que falta

Gravar os valores em `dados/` e trocar para `com.android.dreams.basic/.Colors`, ou para o relógio do
launcher novo se a [troca de launcher](/atividades/launcher-cleanyourtv.md) for feita. Antes, confirmar
que o componente existe na TV. Espera a [reconfirmação](/decisoes/2026-12-02-quatro-ajustes-aprovados.md).
