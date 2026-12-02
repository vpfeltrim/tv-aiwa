---
type: Atividade
title: Animações do sistema em 0.5
description: Passar window, transition e animator scale para 0.5, deixando a navegação mais rápida.
dono: process:memoria
tags: [animacao]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T20:00:00-03:00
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

# Em aberto

**`animator_duration_scale` volta a 0.6 a cada reboot**: depois do reboot das 19:51, as outras duas ficaram em
0.5. Não achei no `logcat` nem no `getprop` quem restaura o valor (deve ser o firmware KTC). Reapliquei às 19:54; o
efeito dele é pequeno, então não vale um serviço só para isso.
Autorizada: [reconfirmação](/decisoes/2026-12-02-quatro-ajustes-aprovados.md).
