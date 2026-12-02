---
type: Atividade
title: Limpar os caches dos apps (pm trim-caches)
description: Liberar cerca de 340 MB do /data, que está 93% cheio, com pm trim-caches.
dono: process:memoria
tags: [disco, cache]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:55:00-03:00
mem_status: concluido
mem_autorizacao: /decisoes/2026-12-02-quatro-ajustes-aprovados.md
mem_escopo: mudanca
---

# Origem

O `dumpsys diskstats` de 2026-12-02 19:34 mostrou `App Cache Size` de 357 MB, com 283 MB livres no `/data`.

# O que foi feito (2026-12-02 19:45)

`pm trim-caches 999G` (pede mais espaço livre do que existe, então limpa tudo que é cache). O `/data` passou
de **284 MB livres (93%)** para **613 MB livres (85%)**: ~330 MB. O `App Cache Size` do `dumpsys diskstats` é um
valor guardado, que só atualiza depois. Antes e depois em `dados/2026-12-02-*-ajustes.txt`.

# Em aberto

O cache volta a crescer com o uso. Repetir quando o `/data` passar de 90%.
