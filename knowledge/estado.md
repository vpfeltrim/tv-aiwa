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

Otimizar a [TV Aiwa](/ambiente/tv-aiwa-ktc-zhongshan.md) por ADB, sem root. Feito e conferido:
- [debloat de 12 apps](/atividades/debloat-12-apps.md);
- os [quatro ajustes](/decisoes/2026-12-02-quatro-ajustes-aprovados.md):
  [protetor de tela](/atividades/protetor-de-tela.md), [caches](/atividades/limpar-caches.md) (+330 MB no `/data`),
  [animações em 0.5](/atividades/animacoes-0-5.md) e o [launcher do CleanYourTV](/atividades/launcher-cleanyourtv.md)
  como tela inicial.

MemAvailable passou de 713 MB, no início, para **897 MB** ([baseline](/baselines/memoria-disponivel.md)). O LED
de standby foi [resolvido](/resolucoes/led-standby.md).

## Próximo passo

Reiniciar a TV e conferir que a Home continua no `com.gathin.tvhome` (o `setupwraith` pode tomá-la), que a
TV ao vivo e o HDMI funcionam e o quanto de memória fica livre. Depois, usar a TV no dia a dia e ver se ficou rápida.

## Bloqueado

Nada. A TV só responde ao ADB ligada ([conectar](/runbooks/conectar-adb.md)).

## Espera decisão

Reiniciar agora ou depois. Ficou de fora do escopo: desinstalar apps pouco usados e bloquear anúncios por DNS.
