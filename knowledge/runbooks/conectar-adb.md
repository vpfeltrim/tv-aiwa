---
type: Runbook
title: Conectar à TV por ADB
description: Como abrir a conexão ADB com a TV pela rede e o que fazer quando ela não responde.
dono: process:memoria
tags: [adb, rede]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:45:00-03:00
---

# Conectar à TV por ADB

**Pré-requisito:** a TV **ligada** (tela acesa). Em standby ela sai do Wi-Fi.

1. `adb connect 192.168.5.78:5555`
2. `adb devices -l` deve mostrar `device product:KTC_AIWA_4K_SA_21V2 ... device:zhongshan`.
3. Use sempre `adb -s 192.168.5.78:5555 ...`.

## Quando falha

- **`connect` não imprime nada ou fica `offline`:** `adb kill-server`, `adb start-server` e conectar de novo.
- **Porta `filtered`** (`nmap -Pn -p 5555 192.168.5.78`): a TV entrou em standby. Peça ao usuário para
  ligá-la. Em 2026-12-02 ela caiu sozinha poucos minutos depois de ligada, com a tela aparentemente parada.
- **`unauthorized`:** aceitar a chave deste PC no aviso que aparece na tela da TV.

## Como verificar

`adb -s 192.168.5.78:5555 shell uptime` responde.
