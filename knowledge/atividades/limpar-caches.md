---
type: Atividade
title: Limpar os caches dos apps (pm trim-caches)
description: Liberar cerca de 340 MB do /data, que está 93% cheio, com pm trim-caches.
dono: process:memoria
tags: [disco, cache]
status: draft
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:45:00-03:00
mem_status: backlog
mem_escopo: mudanca
---

# Origem

O `dumpsys diskstats` de 2026-12-02 19:34 mostrou `App Cache Size` de 357 MB, com 283 MB livres no `/data`.

# O que falta

Gravar o diskstats antes, rodar `pm trim-caches 4G` e medir de novo. O cache volta a crescer com o uso.
Espera a [reconfirmação](/decisoes/2026-12-02-quatro-ajustes-aprovados.md).
