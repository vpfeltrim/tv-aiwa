# TV Aiwa — histórico

Otimização da TV Aiwa AWS-TV-50-BL-02-A pela rede (ADB), sem root. Começou numa sessão do
Claude Code aberta por engano dentro do `sgo-gen` em 2026-12-02 e foi migrado para cá.

## A TV

| | |
|---|---|
| IP | **192.168.5.78** (ADB em `192.168.5.78:5555`, Chromecast em 8008/8009, controle Google TV em 6466/6467) |
| Fabricante real | **KTC** (marca Aiwa), placa MediaTek **MT7632**, device `zhongshan`, produto `KTC_AIWA_4K_SA_21V2` |
| Sistema | **Android TV 11** (API 30), build `RTMA.250416.197`, patch de segurança 2025-06-01, 32 bits (`armeabi-v7a`) |
| Memória | 1,8 GB (`MemTotal 1830712 kB`), swap zram de 512 MB |
| Armazenamento | `/data` de 4 GB, **93% cheio** (~285 MB livres) |
| Tela inicial | `com.google.android.tvlauncher` (Android TV clássico) |
| Live TV | `com.mediatek.wwtv.tvcenter` |

⚠️ O perfil `examples/aiwa-ai-pont-sa` do CleanYourTV **não é desta TV** (aquela é Changhong, Google TV 14).
O perfil certo é **`examples/siragon-58da7000`**: mesma placa KTC `zhongshan`, `*_4K_SA_21V2`, Android TV 11.

Depuração USB ligada nas Opções do desenvolvedor; este PC já está autorizado na TV. Em standby a TV sai do
Wi-Fi (portas aparecem `filtered`): ligar a TV antes de conectar.

```bash
adb connect 192.168.5.78:5555
```

## O que foi feito

### 2026-12-02 — 12 apps desativados (`pm disable-user --user 0`)

Lista em [`debloat-aiwa-ktc.txt`](debloat-aiwa-ktc.txt), base Síragon:

- `tv.anoki.acr.controller` (rastreador do que passa na tela)
- `com.google.android.tvrecommendations`, `com.google.android.feedback`, `com.google.android.partnersetup`
- `android.autoinstalls.config.ktc.pai`
- `com.google.android.videos`, `com.google.android.play.games`
- `fusion.android.tv.demo`, `com.google.android.backdrop`, `com.google.android.syncadapters.calendar`
- `com.android.printspooler`, `com.android.wallpaperbackup`

`com.cltv.fast` e TalkBack já vinham desativados de fábrica.

**Mantidos a pedido do usuário:** YouTube Music, **Prime Video**. Mantidos pelo perfil: Assistente, Chromecast,
Netflix, Play Store, TV ao vivo, HDMI, serviços de fábrica KTC.

Resultado medido: `MemAvailable` **713 MB → 940 MB**. Depois de reiniciar a TV, os 14 seguiram desativados e o
usuário confirmou que tudo funciona.

Desfazer: [`restaurar.sh`](restaurar.sh) (religa só esses 12).

### LED azul de standby

Não há controle por software: nada nas Configurações, nada no menu de fábrica KTC (strings dos APKs em
[`apks-da-tv/`](apks-da-tv/) — só "CEC Standby"), `/sys/class/leds` dá `Permission denied` sem root. O LED é do
microcontrolador de standby. **Resolvido fisicamente pelo usuário:** tirou a peça de plástico transparente que
levava a luz para a frente e tapou só o LED, sem atrapalhar o receptor do controle.

## Pendente — aprovado pelo usuário, ainda não aplicado

Medido depois do reinício: `tvlauncher` com **317 MB** de PSS (o maior consumidor), `MemAvailable` 662 MB,
caches somando **357 MB**.

1. **Protetor de tela:** `screensaver_components` ainda aponta para `com.google.android.backdrop/.Backdrop`, que
   foi desativado. Trocar para `com.android.dreams.basic/.Colors` (existe na TV) ou para o relógio do launcher
   novo. Guardar os valores atuais antes.
2. **Limpar caches:** `pm trim-caches` (~340 MB).
3. **Animações:** `window_animation_scale` e `transition_animation_scale` estão em 1.0, `animator_duration_scale`
   em 0.6 → passar todas para 0.5. Guardar os valores atuais antes (a primeira tentativa falhou com a TV
   offline, então não há cópia).
4. **Trocar a tela inicial** pelo launcher do CleanYourTV ([`cleanyourtv/launcher`](cleanyourtv/launcher)):
   - Conferido: sem permissão de INTERNET; Gradle 8.9 oficial com sha256; AGP 8.5.2; minSdk 26 (TV é 30).
   - Toolchain local: JDK 21, Android SDK em `~/Android/Sdk` (platforms até 37).
   - Build: `cd cleanyourtv/launcher && echo "sdk.dir=$HOME/Android/Sdk" > local.properties && ./gradlew assembleRelease`.
     A primeira tentativa foi interrompida pelo usuário no meio; nenhum processo do Gradle ficou rodando.
   - O `build-and-install.sh` pede um venv Python (`tools/requirements.txt`). Alternativa: seguir a mesma ordem
     com `adb` direto — instalar, `am start -W` com HOME, conferir "Status: ok", `cmd package set-home-activity`,
     só então desativar `com.google.android.tvlauncher`; `setupwraith` por último (perfil Síragon).
   - Desfazer: `pm enable com.google.android.tvlauncher` + `set-home-activity` dele.

Outras opções levantadas e não escolhidas: desinstalar apps não usados (Crunchyroll, Steam Link, VLC, Max,
Disney+, gerenciador de arquivos — 85 a 280 MB cada) e bloqueio de anúncio por DNS privado.

## Arquivos

| Caminho | O que é |
|---|---|
| `debloat-aiwa-ktc.txt` | a lista aplicada |
| `restaurar.sh` | religa os 12 |
| `dados/antes-*.txt` | pacotes ativos/desativados e memória **antes** das mudanças |
| `dados/pkgs_*.txt`, `dados/diskstats.txt` | inventário e uso de disco lidos da TV |
| `apks-da-tv/` | APKs copiados da TV para procurar a opção do LED |
| `cleanyourtv/` | clone de https://github.com/Gathin23/cleanyourtv (perfil `examples/siragon-58da7000`) |

## Preferências do usuário

- Nada é aplicado na TV sem ele pedir; analisar primeiro.
- Mostrar a lista antes de desativar; só desativar, nunca desinstalar.
- Este projeto não usa as skills nem os hooks do `sgo-gen`.
