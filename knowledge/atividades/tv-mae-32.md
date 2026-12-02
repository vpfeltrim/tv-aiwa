---
type: Atividade
title: Repetir a otimização na TV Aiwa de 32" da mãe (outra casa)
description: Kit em kit-tv-mae/ (script, APK, lista e passo a passo) para aplicar na TV de 32" da mãe, que fica em outra casa, por um notebook com adb.
dono: process:memoria
tags: [tv-mae, kit, launcher]
status: draft
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T20:00:00-03:00
mem_status: backlog
mem_escopo: mudanca
---

# Origem

O usuário quer instalar o launcher do CleanYourTV na TV da mãe: mesmo modelo, 32", em outra casa, sem acesso
por esta rede.

# O que foi feito

Kit em `kit-tv-mae/` (o `LEIA-ME.md` tem o passo a passo):
- `instalar.sh <IP>`: conecta, lê e grava o estado em `dados-<data>/antes.txt` e confere se é a mesma plataforma
  (`ro.product.device=zhongshan`, Android 11). Se não for, **não desativa apps**. Depois, pergunta antes de cada
  passo: desativar os 13 apps, limpar caches, animações, launcher (instala, testa `Status: ok`, só então desativa o
  launcher de fábrica e volta atrás sozinho se a Home não mudar) e protetor de tela. Escreve um `desfazer.sh`.
- `--so-ler`: só a leitura.
- Testado na TV de 50" em 2026-12-02: `--so-ler` e o modo completo respondendo "não" a tudo, sem mudar nada.
  A mudança real ainda **não foi testada pelo script**, só os mesmos comandos aplicados à mão na TV de 50".
- `tvhome.apk` fica fora do git (`*.apk`). Está assinado com a chave de debug deste PC
  (`~/.android/debug.keystore`): uma atualização futura precisa ser compilada aqui.

# Em aberto

- A TV de 32" pode não ser 4K e ter outro `ro.product.name`. O script mostra; se o `device` for outro, analisar a
  pasta `dados-…` antes de desativar apps.
- Quando o usuário voltar com a pasta `dados-…`, registrar a TV da mãe como `Componente` próprio, com a sua
  baseline de memória.
