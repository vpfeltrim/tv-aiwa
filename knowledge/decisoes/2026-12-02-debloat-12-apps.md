---
type: Decisao
title: Desativar 12 apps da TV (base Síragon), mantendo YouTube Music e Prime Video
description: Quais apps foram desativados com pm disable-user em 2026-12-02, quais ficaram a pedido do usuário e como desfazer.
dono: human:vitware
tags: [debloat, apps]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:45:00-03:00
sources:
  - id: lista
    resource: "debloat-aiwa-ktc.txt"
  - id: antes
    resource: "dados/antes-ativos.txt, dados/antes-desativados.txt"
---

# A decisão

Desativar (`pm disable-user --user 0`, **nunca desinstalar**) 12 apps, com a lista do perfil
`siragon-58da7000` do CleanYourTV adaptada:

- `tv.anoki.acr.controller` (rastreia o que passa na tela)
- `com.google.android.tvrecommendations`, `com.google.android.feedback`, `com.google.android.partnersetup`
- `android.autoinstalls.config.ktc.pai`
- `com.google.android.videos`, `com.google.android.play.games`
- `fusion.android.tv.demo`, `com.google.android.backdrop`, `com.google.android.syncadapters.calendar`
- `com.android.printspooler`, `com.android.wallpaperbackup`

`com.cltv.fast` e TalkBack já vinham desativados de fábrica (14 no total).

## Por quê

A TV tem 1,8 GB e estava lenta. Ganho medido em [Memória disponível](/baselines/memoria-disponivel.md).

## Escopo

**Mantidos a pedido do usuário:** YouTube Music e Prime Video. **Mantidos pelo perfil:** Assistente,
Chromecast, Netflix, Play Store, TV ao vivo, HDMI e os serviços de fábrica KTC.

## Quem decidiu

human:vitware, depois de ver a lista. Depois de reiniciar, os 14 seguiram desativados e ele confirmou
que tudo funciona.

## Como desfazer

`./restaurar.sh` religa só esses 12.
