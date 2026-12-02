# Log do projeto

## 2026-12-02
* **Criação**: kit para a TV de 32 polegadas da mãe (script, APK, passo a passo) em kit-tv-mae/ — ver [TV da mãe](/atividades/tv-mae-32.md)
* **Mudança no ambiente**: TV reiniciada: Home nova mantida, 825 MB livres com 1 min; animator_duration_scale volta a 0.6 no boot e foi reaplicado — ver [Animações](/atividades/animacoes-0-5.md)
* **Descoberta**: MemAvailable 647 → 897 MB e launcher 303 → 44 MB de PSS; load 54 é kernel em estado D, não carga — ver [Memória disponível](/baselines/memoria-disponivel.md)
* **Mudança no ambiente**: tela inicial trocada para com.gathin.tvhome, tvlauncher desativado; Home, TV ao vivo e HDMI conferidos — ver [Launcher](/atividades/launcher-cleanyourtv.md)
* **Mudança no ambiente**: protetor de tela → relógio do launcher, caches limpos (+330 MB no /data), animações em 0.5 — ver [Estado](/estado.md)
* **Decisão**: usuário reconfirmou os itens 1 a 4 (protetor, cache, animações, launcher) — ver [Quatro ajustes](/decisoes/2026-12-02-quatro-ajustes-aprovados.md)
* **Decisão**: memória lastro e git público em vpfeltrim/tv-aiwa, com captura dos comandos adb — ver [Adoção do lastro](/decisoes/2026-12-02-adocao-lastro.md)
* **Criação**: projeto migrado do sgo-gen para o lastro: TV, debloat, baseline, LED e os quatro ajustes pendentes — ver [Estado](/estado.md)
* **Criação**: memória do projeto montada no padrão lastro (OKF v0.2) — perfil em `.claude/memoria.yaml`.
