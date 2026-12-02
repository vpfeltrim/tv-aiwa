---
type: Atividade
title: Trocar a tela inicial pelo launcher do CleanYourTV
description: Compilar o launcher do CleanYourTV, instalar, testar e só então desativar o tvlauncher, o maior consumidor de memória.
dono: process:memoria
tags: [launcher, cleanyourtv]
status: draft
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:45:00-03:00
mem_status: backlog
mem_escopo: mudanca
---

# Origem

O `com.google.android.tvlauncher` é o processo que mais usa memória: 317 MB de PSS logo depois de
reiniciar e 189 MB em 2026-12-02 19:34 (ver [Memória disponível](/baselines/memoria-disponivel.md)).

# O que já foi conferido

- `cleanyourtv/launcher` (clone local, fora do git) não pede permissão de INTERNET. Usa o Gradle 8.9
  oficial com sha256, AGP 8.5.2 e minSdk 26; a TV é API 30.
- Toolchain local: JDK 21, Android SDK em `~/Android/Sdk`.
- A primeira compilação foi interrompida e ainda **não há APK**.

# O que falta

1. Build: `cd cleanyourtv/launcher && echo "sdk.dir=$HOME/Android/Sdk" > local.properties && ./gradlew assembleRelease`.
2. O `build-and-install.sh` pede um venv Python. A alternativa é seguir a mesma ordem com `adb`:
   instalar, rodar `am start -W` com HOME e conferir "Status: ok", rodar `cmd package set-home-activity`,
   e só então desativar o `tvlauncher`. O `com.google.android.tungsten.setupwraith` fica por último,
   porque pode tomar a Home (perfil Síragon).
3. Conferir a Home, a TV ao vivo, o HDMI e a memória.

Para desfazer: `pm enable com.google.android.tvlauncher` e `set-home-activity` dele.
Espera a [reconfirmação](/decisoes/2026-12-02-quatro-ajustes-aprovados.md).
