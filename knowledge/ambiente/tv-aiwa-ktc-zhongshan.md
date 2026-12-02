---
type: Componente
title: TV Aiwa AWS-TV-50-BL-02-A (KTC zhongshan, Android TV 11)
description: A TV do projeto — hardware real, sistema, endereço ADB, apps de sistema que importam e o perfil certo do CleanYourTV.
dono: human:vitware
tags: [tv, adb, ktc, android-tv]
status: stable
generated:
  by: claude-code/claude-opus-5-5
  at: 2026-12-02T19:55:00-03:00
sources:
  - id: getprop
    resource: "adb shell getprop (ro.product.*, ro.build.*) e /proc/meminfo, 2026-12-02"
  - id: df
    resource: "adb shell df -h /data e dumpsys diskstats, 2026-12-02 19:34"
  - id: historico
    resource: "HISTORICO.md, commit 5da41aa"
stale_after: 2027-03-02T00:00:00-03:00
---

# TV Aiwa — KTC zhongshan

| campo | valor |
|---|---|
| Endereço | **192.168.5.78** — ADB `5555`, Chromecast `8008/8009`, controle Google TV `6466/6467` |
| Fabricante real | **KTC** (marca Aiwa), placa MediaTek **MT7632**, device `zhongshan`, produto `KTC_AIWA_4K_SA_21V2` |
| Sistema | **Android TV 11** (API 30), build `RTMA.250416.197`, patch 2025-06-01, 32 bits (`armeabi-v7a`) |
| Memória | 1,8 GB (`MemTotal 1830712 kB`), swap zram 512 MB |
| `/data` | 4 GB, **93% cheio** (~283 MB livres) |
| Tela inicial | **`com.gathin.tvhome`** (launcher do CleanYourTV, desde 2026-12-02); o `tvlauncher` original está desativado |
| TV ao vivo | `com.mediatek.wwtv.tvcenter` (`.nav.TurnkeyUiMainActivity`) |
| Entradas | HDMI 1–3 = `com.mediatek.tvinput/.hdmi.HDMIInputService/HW4..HW6`, composto `HW1`, sintonizador `HW0`/`HW8` |
| Protetor de tela | `com.gathin.tvhome/.ClockDream` |
| Root | não; tudo por ADB com `pm disable-user` e `settings` |

## O que significa

- O perfil `examples/aiwa-ai-pont-sa` do CleanYourTV **não é desta TV** (aquela é Changhong, Google TV 14).
  O perfil certo é **`examples/siragon-58da7000`**: mesma placa KTC `zhongshan`, `*_4K_SA_21V2`, Android TV 11.
- Depuração USB está ligada nas Opções do desenvolvedor e o PC já está autorizado. Em standby a TV sai do
  Wi-Fi: as portas aparecem `filtered` (ver [Conectar à TV por ADB](/runbooks/conectar-adb.md)).
- **O load average em torno de 54 não é carga real**: a CPU fica ~90% ociosa. O número vem de ~53 threads
  do kernel paradas em estado `D` (comum na MediaTek). Não serve para medir lentidão.
- **A captura de tela sai vazia** na TV ao vivo e no HDMI (camada de vídeo protegida). Para conferir, use o
  `logcat` (`onTune`, `acquireHardware`).
- Apps desativados e o porquê: [Debloat de 12 apps](/decisoes/2026-12-02-debloat-12-apps.md).

## Como reconferir

```bash
adb -s 192.168.5.78:5555 shell getprop | grep -E "ro.product.(device|name)|ro.build.(id|version.release)"
adb -s 192.168.5.78:5555 shell df -h /data
adb -s 192.168.5.78:5555 shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME
```
