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

- Reboot conferido: a Home nova se mantém e a memória livre ficou em 825 MB com 1 min ligada. Usar no dia a dia
  e ver se ficou rápida. O `animator_duration_scale` volta a 0.6 a cada reboot ([animações](/atividades/animacoes-0-5.md)).
- [TV de 32" da mãe](/atividades/tv-mae-32.md), em outra casa: o kit em `kit-tv-mae/` está pronto. Quando o
  usuário voltar com a pasta `dados-…`, registrar a TV dela.

## Bloqueado

Nada. A TV só responde ao ADB ligada ([conectar](/runbooks/conectar-adb.md)).

## Espera decisão

Nada. Ficou de fora do escopo: desinstalar apps pouco usados e bloquear anúncios por DNS.
