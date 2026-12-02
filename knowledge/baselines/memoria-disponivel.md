---
type: Baseline
title: Memória disponível da TV (MemAvailable)
description: MemAvailable antes e depois do debloat e depois de reiniciar; referência para medir os próximos ajustes.
dono: process:memoria
tags: [memoria, desempenho]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T20:00:00-03:00
sources:
  - id: antes
    resource: "dados/antes-mem.txt (grep MemAvailable /proc/meminfo, 2026-12-02 19:08)"
  - id: depois
    resource: "adb shell grep MemAvailable /proc/meminfo e dumpsys meminfo, 2026-12-02"
  - id: ajustes
    resource: "dados/2026-12-02-antes-ajustes.txt e dados/2026-12-02-depois-ajustes.txt"
stale_after: 2027-01-02T00:00:00-03:00
mem_janela:
  de: 2026-12-02T19:04:00-03:00
  ate: 2026-12-02T19:53:00-03:00
---

# Métrica

`MemAvailable` de `/proc/meminfo` (MemTotal 1830712 kB).

| momento | MemAvailable | observação |
|---|---|---|
| antes do debloat | **713 MB** | |
| logo depois do debloat | **940 MB** | ganho de ~226 MB |
| depois de reiniciar | 662 MB | `tvlauncher` com 317 MB de PSS, caches com 357 MB |
| 2026-12-02 19:34, 13 min ligada | 749 MB | `tvlauncher` 189 MB, gms 90 MB, Crunchyroll 88 MB, YouTube 72 MB |
| 19:45, antes dos 4 ajustes (24 min) | **647 MB** | `tvlauncher` **303 MB** |
| 19:48, depois dos 4 ajustes (27 min) | **897 MB** | `com.gathin.tvhome` **44 MB**; maiores: system 106 MB, gms 103 MB |
| 19:53, 1 min depois de reiniciar | **825 MB** | no reboot anterior, com o `tvlauncher`, eram 662 MB |

# Como remedir

```bash
adb -s 192.168.5.78:5555 shell "uptime; grep -E 'MemAvailable|SwapFree' /proc/meminfo"
adb -s 192.168.5.78:5555 shell dumpsys meminfo | sed -n '/Total PSS by process/,/Total PSS by OOM/p' | head -12
```

Para comparar, meça com a TV ligada há 10 a 15 minutos e os mesmos apps abertos: o valor varia muito
com o que está em memória.

A comparação de 19:45 com 19:48 não é perfeita: entre as duas, o Android tirou da memória o Crunchyroll,
o VLC e o gerenciador de arquivos e abriu a Play Store. O ganho que vem só do launcher é de ~260 MB de PSS.

# O que seria desvio

MemAvailable abaixo de ~600 MB com só a Home aberta, ou um app desativado voltando a aparecer na lista.
