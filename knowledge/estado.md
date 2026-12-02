---
type: Estado
title: Estado do projeto
description: Onde o projeto está agora — a frente corrente, o próximo passo, o que está bloqueado e o que espera decisão.
dono: process:memoria
---

# Estado — 2026-12-02

> Importado pelo `CLAUDE.md`: chega a toda sessão e subagente. Teto de linhas e bytes no perfil.
> Detalhe vai para o conceito; histórico, para o [log](/log.md).

## Frente corrente

Otimizar a [TV Aiwa](/ambiente/tv-aiwa-ktc-zhongshan.md) por ADB, sem root. O
[debloat de 12 apps](/atividades/debloat-12-apps.md) está feito e conferido (MemAvailable 713 → 940 MB,
ver [baseline](/baselines/memoria-disponivel.md)). O LED de standby foi [resolvido](/resolucoes/led-standby.md).

## Próximo passo

[Quatro ajustes](/decisoes/2026-12-02-quatro-ajustes-aprovados.md), um de cada vez, gravando os valores
atuais em `dados/` antes de cada um:
1. [protetor de tela](/atividades/protetor-de-tela.md) · 2. [limpar caches](/atividades/limpar-caches.md) ·
3. [animações em 0.5](/atividades/animacoes-0-5.md) · 4. [launcher do CleanYourTV](/atividades/launcher-cleanyourtv.md)
(ainda falta compilar o APK).

## Bloqueado

A TV precisa estar ligada para responder ao ADB ([conectar](/runbooks/conectar-adb.md)). Em 2026-12-02 19:35
ela saiu da rede (porta `filtered`).

## Espera decisão

O usuário precisa reconfirmar quais dos itens 1 a 4 seguem. Ele tinha aprovado todos, mas interrompeu no meio.
