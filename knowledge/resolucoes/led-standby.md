---
type: Resolucao
title: LED azul de standby aceso
description: O LED de standby da TV não tem controle por software; foi resolvido tapando o LED.
dono: process:memoria
tags: [led, hardware]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:45:00-03:00
sources:
  - id: apks
    resource: "strings dos APKs de fábrica KTC copiados para apks-da-tv/ (fora do git)"
---

# Sintoma

O LED azul fica aceso com a TV em standby e incomoda.

# Causa

O LED é controlado pelo microcontrolador de standby. Não há opção nas Configurações nem no menu de
fábrica KTC: as strings dos APKs só têm "CEC Standby". `/sys/class/leds` dá `Permission denied` sem root.

# Solução

Física, feita pelo usuário: tirou a peça de plástico transparente que leva a luz para a frente e tapou
só o LED, sem cobrir o receptor do controle remoto.

# Como não cair de novo

Não procurar de novo por software nesta TV sem root.
