# tv-aiwa

Otimização da TV Aiwa AWS-TV-50-BL-02-A (KTC `zhongshan`, Android TV 11) pela rede, por ADB, sem root.
Responder em português do Brasil.

## Regras do usuário

- Nada é aplicado na TV sem ele pedir. Analisar primeiro e mostrar o que vai mudar antes de aplicar.
- Apps: **só desativar** (`pm disable-user --user 0`), **nunca desinstalar**.
- Antes de mudar uma configuração, gravar o valor atual em `dados/`. Um item por vez, conferindo Home,
  TV ao vivo, HDMI e memória depois de cada um.
- Este projeto não usa as skills nem os hooks do `sgo-gen`.
- O repositório git é público: APKs da TV e o clone do CleanYourTV ficam fora dele (`.gitignore`).

## Leia primeiro

@knowledge/estado.md

A memória do projeto é o bundle `knowledge/` (OKF v0.2 + perfil em `.claude/memoria.yaml`), mantido
pelo plugin `lastro`. O mapa está em `knowledge/index.md`. Ao iniciar, o hook entrega o resumo:
atividades em andamento, ações não consolidadas, conceitos vencidos e as últimas entradas do log.

## Memória — o contrato

1. **Gravar pela skill `lastro:memoria`**, nunca de memória própria do formato.
2. **Ação que muda o ambiente é capturada pelo hook** e o turno não encerra sem consolidá-la:
   conceito afetado + `lastro log` + `lastro consolidar` (ou `--nada "<motivo>"`).
3. **`verified` é só do revisor humano.** Conceito sem `verified` serve para investigar, não para
   embasar mudança. `stale_after` vencido: reconferir contra o ambiente antes de agir.
4. **Atividade de escopo que exige autorização** (`mudanca`, ou o que o perfil listar em
   `atividade.exigem_autorizacao`) só sai de `backlog` com `mem_autorizacao` apontando para a `Decisao`.
5. **Dado bruto e credencial não entram.** Só conclusão, com `sources`.
6. **Nada se apaga à mão:** `lastro contrair` mede quem depende antes.
7. **Conceito ancorado no código** (`mem_codigo`): ao mudar o comportamento daquele código, atualize o
   conceito no mesmo turno. `lastro ancoras <arquivo>` diz o que a memória afirma sobre ele.
