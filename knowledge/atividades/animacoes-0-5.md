---
type: Atividade
title: Animações do sistema em 0.5
description: Passar window, transition e animator scale para 0.5, deixando a navegação mais rápida.
dono: process:memoria
tags: [animacao]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:55:00-03:00
mem_status: concluido
mem_autorizacao: /decisoes/2026-12-02-quatro-ajustes-aprovados.md
mem_escopo: mudanca
---

# Origem

Valores lidos em 2026-12-02 19:34 (`settings get global`), que são a cópia de segurança que faltava:
`window_animation_scale=1.0`, `transition_animation_scale=1.0`, `animator_duration_scale=0.6`.

# O que foi feito (2026-12-02 19:45)

As três estão em `0.5` (`settings put global`), conferidas com `settings get`. Os valores antigos também
estão em `dados/2026-12-02-antes-ajustes.txt`. Para desfazer, voltar a `1.0 / 1.0 / 0.6`.
Autorizada: [reconfirmação](/decisoes/2026-12-02-quatro-ajustes-aprovados.md).
