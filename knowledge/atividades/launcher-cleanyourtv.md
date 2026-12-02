---
type: Atividade
title: Trocar a tela inicial pelo launcher do CleanYourTV
description: Compilar o launcher do CleanYourTV, instalar, testar e só então desativar o tvlauncher, o maior consumidor de memória.
dono: process:memoria
tags: [launcher, cleanyourtv]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T20:00:00-03:00
mem_status: concluido
mem_autorizacao: /decisoes/2026-12-02-quatro-ajustes-aprovados.md
mem_escopo: mudanca
---

# Origem

O `com.google.android.tvlauncher` é o processo que mais usa memória: 317 MB de PSS logo depois de
reiniciar e 189 MB em 2026-12-02 19:34 (ver [Memória disponível](/baselines/memoria-disponivel.md)).

# O que foi feito (2026-12-02 19:45–19:48)

1. Build local: `./gradlew assembleRelease` em `cleanyourtv/launcher` (commit `b3ba652` do CleanYourTV),
   `app-release.apk` de 589 KB, sha256 `c66b7d28…a253`. Usa a chave de debug, como no projeto original.
   Pede `ACCESS_NETWORK_STATE`/`ACCESS_WIFI_STATE`/`ACCESS_FINE_LOCATION` (nome do Wi-Fi), mas não INTERNET.
2. Mesma ordem do `build-and-install.sh`, só com `adb`: `adb install -r`; `am start -W` com HOME →
   `Status: ok`; `pm grant … ACCESS_FINE_LOCATION`; `cmd package compile -m speed -f`;
   `pm disable-user --user 0 com.google.android.tvlauncher`; `cmd package set-home-activity --user 0
   com.gathin.tvhome/.MainActivity` → `Success`; `pm revoke … WRITE_SECURE_SETTINGS`.
3. Home resolve para `com.gathin.tvhome/.MainActivity`, e o botão Home do controle abre ele (print conferido:
   relógio, Entradas, Wi-Fi, Configurações, Netflix/Prime Video/YouTube/Crunchyroll).
4. Conferido: TV ao vivo (`tvcenter` sintonizou o canal 1297) e HDMI 1 (sessão `HDMIInputService/HW4`
   pegou o hardware 4). Voltei a TV ao vivo para o canal 1297.

**`setupwraith` não foi desativado**, ao contrário do plano. Ele não aparece entre os candidatos a Home
desta TV e, pelo perfil Síragon, pode ser necessário para o Chromecast, que o usuário quis manter.

Ganho: o launcher caiu de **303 MB** para **44 MB** de PSS (ver [Memória disponível](/baselines/memoria-disponivel.md)).

# Em aberto

- **Reboot conferido** (2026-12-02 19:51, com o OK do usuário): a Home continuou `com.gathin.tvhome`, os 15
  apps seguiram desativados, o protetor continuou no relógio e o Wi-Fi voltou sozinho. O `setupwraith` não tomou a Home.
- Para levar à TV de 32" da mãe: [kit da TV da mãe](/atividades/tv-mae-32.md).
- Para desfazer: `pm enable com.google.android.tvlauncher` e `cmd package set-home-activity --user 0
  com.google.android.tvlauncher/.MainActivity`. O launcher novo pode continuar instalado.
