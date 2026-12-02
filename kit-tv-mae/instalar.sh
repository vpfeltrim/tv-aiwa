#!/usr/bin/env bash
# Kit de otimização da TV Aiwa (KTC, Android TV 11) — feito a partir do que foi aplicado e conferido
# na TV de 50" em 2026-12-02 (ver knowledge/ no projeto tv-aiwa).
#
# Uso:   ./instalar.sh <IP da TV>            pergunta antes de cada mudança
#        ./instalar.sh <IP da TV> --so-ler   só lê e grava o estado; não muda nada
#
# Regras: só DESATIVA apps (pm disable-user), nunca desinstala. Grava os valores de antes em
# dados-<data>/ e escreve lá mesmo um desfazer.sh com os comandos para voltar tudo.

set -u
IP="${1:-}"; MODO="${2:-}"
[ -n "$IP" ] || { echo "uso: $0 <IP da TV> [--so-ler]"; exit 1; }
command -v adb >/dev/null || { echo "ERRO: adb não encontrado (instale o android-tools / platform-tools)."; exit 1; }

DIR="$(cd "$(dirname "$0")" && pwd)"
APK="$DIR/tvhome.apk"
LISTA="$DIR/debloat.txt"
OUT="$DIR/dados-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$OUT"
DESFAZER="$OUT/desfazer.sh"
printf '#!/bin/sh\n# Desfaz as mudanças feitas por instalar.sh em %s (rode na ordem inversa se quiser parcial)\nS="adb -s %s:5555"\n' "$(date -Iseconds)" "$IP" > "$DESFAZER"
chmod +x "$DESFAZER"

ALVO="$IP:5555"
S="adb -s $ALVO"
sh_() { $S shell "$@" </dev/null | tr -d '\r'; }
pergunta() { local r; read -r -p "$1 [s/N] " r; [[ "$r" =~ ^[sS] ]]; }
titulo() { printf '\n== %s\n' "$1"; }
desfazer() { printf '%s\n' "$1" >> "$DESFAZER"; }

# ---------------------------------------------------------------- conexão
titulo "Conectando em $ALVO"
for i in 1 2 3; do
  adb connect "$ALVO" >/dev/null 2>&1
  st=$(adb devices | awk -v a="$ALVO" '$1==a{print $2}')
  [ "$st" = device ] && break
  if [ "$st" = unauthorized ]; then echo "Aceite o aviso de depuração na tela da TV (marque 'sempre permitir')."; sleep 8; continue; fi
  adb kill-server >/dev/null 2>&1; adb start-server >/dev/null 2>&1; sleep 2
done
[ "$(adb devices | awk -v a="$ALVO" '$1==a{print $2}')" = device ] || {
  echo "ERRO: a TV não respondeu. Confira: TV ligada (em standby ela sai do Wi-Fi), mesmo Wi-Fi do notebook,"
  echo "Depuração USB ligada em Opções do desenvolvedor e o IP certo (Configurações > Rede)."; exit 1; }
echo "conectado."

# ---------------------------------------------------------------- leitura (não muda nada)
titulo "Lendo a TV (nada é alterado)"
grava_estado() {   # $1 = arquivo
  {
    echo "# $(date -Iseconds)"
    for p in ro.product.manufacturer ro.product.model ro.product.device ro.product.name ro.build.version.release ro.build.version.sdk ro.build.id ro.product.cpu.abi; do echo "$p=$(sh_ getprop $p)"; done
    echo "uptime: $(sh_ uptime)"
    for k in screensaver_enabled screensaver_components screensaver_default_component; do echo "secure $k=$(sh_ settings get secure $k)"; done
    for k in window_animation_scale transition_animation_scale animator_duration_scale; do echo "global $k=$(sh_ settings get global $k)"; done
    echo "home=$(sh_ cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -n 1)"
    echo "## memória"; sh_ "grep -E 'MemTotal|MemAvailable|SwapFree' /proc/meminfo"
    echo "## disco"; sh_ df -h /data | tail -n 1
    echo "## desativados"; sh_ pm list packages -d | sort
    echo "## top PSS"; sh_ dumpsys meminfo | sed -n '/Total PSS by process/,/Total PSS by OOM/p' | head -n 14
  } > "$1" 2>&1
}
grava_estado "$OUT/antes.txt"
sh_ pm list packages -f | sort > "$OUT/pacotes.txt"
DEVICE=$(sh_ getprop ro.product.device); PRODUTO=$(sh_ getprop ro.product.name)
REL=$(sh_ getprop ro.build.version.release); SDK=$(sh_ getprop ro.build.version.sdk)
HOME_ATUAL=$(sh_ cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -n 1)
MEM=$(sh_ "grep MemAvailable /proc/meminfo" | awk '{printf "%d MB", $2/1024}')
DISCO=$(sh_ df -h /data | tail -n 1 | awk '{print $4" livres ("$5" usado)"}')
echo "aparelho: $DEVICE / $PRODUTO — Android $REL (API $SDK)"
echo "tela inicial: $HOME_ATUAL"
echo "memória livre: $MEM · /data: $DISCO"
echo "estado gravado em $OUT/antes.txt"

MESMA=0
if [ "$DEVICE" = zhongshan ] && [ "$REL" = 11 ]; then
  MESMA=1; echo "OK: mesma plataforma da TV de 50\" (KTC zhongshan, Android TV 11)."
else
  echo "ATENÇÃO: plataforma DIFERENTE da TV de 50\" (zhongshan / Android 11)."
  echo "A lista de apps NÃO será aplicada. Traga a pasta $OUT para analisar antes."
fi
TEM_TVCENTER=$(grep -c 'com.mediatek.wwtv.tvcenter$' "$OUT/pacotes.txt")
[ "$TEM_TVCENTER" -ge 1 ] || echo "ATENÇÃO: o app de TV ao vivo com.mediatek.wwtv.tvcenter não existe nesta TV."

if [ "$MODO" = --so-ler ]; then echo; echo "Modo --so-ler: nada foi alterado. Dados em $OUT"; exit 0; fi

# ---------------------------------------------------------------- 1. desativar apps
titulo "1/5 Desativar apps desnecessários (só desativa, não desinstala)"
if [ "$MESMA" = 1 ]; then
  ALVOS=()
  while read -r p; do
    [ -n "$p" ] || continue
    grep -q "=$p\$" "$OUT/pacotes.txt" || continue                       # não instalado
    sh_ pm list packages -d | grep -qx "package:$p" && continue          # já desativado
    ALVOS+=("$p")
  done < <(grep -vE '^\s*(#|$)' "$LISTA")
  if [ "${#ALVOS[@]}" -eq 0 ]; then echo "nada a desativar (todos já desativados ou ausentes)."
  else
    printf '  %s\n' "${ALVOS[@]}"
    echo "(YouTube Music, Prime Video, Netflix, YouTube, Play Store, Chromecast, Assistente, TV ao vivo e HDMI ficam.)"
    if pergunta "Desativar estes ${#ALVOS[@]} apps?"; then
      for p in "${ALVOS[@]}"; do echo "$p: $(sh_ pm disable-user --user 0 "$p")"; desfazer "\$S shell pm enable $p"; done
    else echo "pulado."; fi
  fi
else echo "pulado (plataforma diferente)."; fi

# ---------------------------------------------------------------- 2. cache
titulo "2/5 Limpar caches dos apps (libera espaço no /data)"
echo "agora: $DISCO"
if pergunta "Limpar caches?"; then
  sh_ pm trim-caches 999G >/dev/null
  echo "depois: $(sh_ df -h /data | tail -n 1 | awk '{print $4" livres ("$5" usado)"}')"
else echo "pulado."; fi

# ---------------------------------------------------------------- 3. animações
titulo "3/5 Animações em 0.5 (menus mais rápidos)"
W=$(sh_ settings get global window_animation_scale); T=$(sh_ settings get global transition_animation_scale); A=$(sh_ settings get global animator_duration_scale)
echo "agora: janela=$W transição=$T animador=$A"
if pergunta "Passar as três para 0.5?"; then
  for k in window_animation_scale transition_animation_scale animator_duration_scale; do sh_ settings put global $k 0.5; done
  desfazer "\$S shell settings put global window_animation_scale $W; \$S shell settings put global transition_animation_scale $T; \$S shell settings put global animator_duration_scale $A"
  echo "feito. (Na TV de 50\", o 'animador' volta a 0.6 depois de religar; os outros dois ficam.)"
else echo "pulado."; fi

# ---------------------------------------------------------------- 4. launcher
titulo "4/5 Trocar a tela inicial pelo launcher do CleanYourTV"
P=com.gathin.tvhome
LAUNCHER_OK=0
CONHECIDOS="com.google.android.tvlauncher com.google.android.apps.tv.launcherx com.google.android.leanbacklauncher"
ESTOQUE=""; for k in $CONHECIDOS; do case "$HOME_ATUAL" in "$k"/*) ESTOQUE=$k;; esac; done
case "$HOME_ATUAL" in "$P"/*) echo "o launcher novo já é a tela inicial."; LAUNCHER_OK=1;; esac
if [ "$LAUNCHER_OK" = 0 ]; then
  if [ ! -f "$APK" ]; then echo "ERRO: $APK não encontrado; pulado."
  elif [ "$SDK" -lt 26 ]; then echo "Android antigo demais (API $SDK < 26); pulado."
  elif [ -z "$ESTOQUE" ]; then echo "tela inicial atual '$HOME_ATUAL' não é um launcher conhecido; pulado (traga os dados para analisar)."
  else
    echo "vai: instalar o launcher, abrir para testar e, só se abrir, desativar $ESTOQUE e defini-lo como Home."
    if pergunta "Trocar a tela inicial?"; then
      echo "instalando: $($S install -r "$APK" 2>&1 | tail -n 1)"
      sh_ am force-stop $P >/dev/null
      R=$(sh_ am start -W -a android.intent.action.MAIN -c android.intent.category.HOME -n $P/.MainActivity)
      if ! printf '%s' "$R" | grep -q 'Status: ok'; then
        echo "$R"; echo "ERRO: o launcher novo não abriu; $ESTOQUE continua ativo. Nada mais foi mudado."
      else
        sh_ pm grant $P android.permission.ACCESS_FINE_LOCATION >/dev/null 2>&1
        sh_ cmd package compile -m speed -f $P >/dev/null
        sh_ pm disable-user --user 0 $ESTOQUE
        desfazer "\$S shell pm enable $ESTOQUE; \$S shell cmd package set-home-activity --user 0 $HOME_ATUAL"
        sh_ cmd package set-home-activity --user 0 $P/.MainActivity
        sh_ pm revoke $P android.permission.WRITE_SECURE_SETTINGS >/dev/null 2>&1
        AGORA=$(sh_ cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -n 1)
        case "$AGORA" in
          "$P"/*) echo "Home agora: $AGORA"; LAUNCHER_OK=1; sh_ input keyevent KEYCODE_HOME;;
          *) echo "ERRO: Home resolve para '$AGORA'. Voltando o launcher original..."
             sh_ pm enable $ESTOQUE; sh_ cmd package set-home-activity --user 0 "$HOME_ATUAL"
             echo "Home: $(sh_ cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -n 1)";;
        esac
      fi
    else echo "pulado."; fi
  fi
fi

# ---------------------------------------------------------------- 5. protetor de tela
titulo "5/5 Protetor de tela"
SS=$(sh_ settings get secure screensaver_components)
if [ "$LAUNCHER_OK" = 1 ]; then NOVO=$P/.ClockDream
elif grep -q '=com.android.dreams.basic$' "$OUT/pacotes.txt"; then NOVO=com.android.dreams.basic/.Colors
else NOVO=""; fi
echo "agora: $SS"
if [ -n "$NOVO" ] && [ "$SS" != "$NOVO" ] && pergunta "Trocar para $NOVO?"; then
  sh_ settings put secure screensaver_components $NOVO; sh_ settings put secure screensaver_default_component $NOVO
  desfazer "\$S shell settings put secure screensaver_components $SS; \$S shell settings put secure screensaver_default_component $(grep '^secure screensaver_default_component=' "$OUT/antes.txt" | cut -d= -f2-)"
  echo "feito."
else echo "sem mudança."; fi

# ---------------------------------------------------------------- conferência
titulo "Conferência"
sleep 5
grava_estado "$OUT/depois.txt"
echo "tela inicial: $(grep '^home=' "$OUT/depois.txt" | cut -d= -f2-)"
echo "memória livre: antes $MEM → agora $(sh_ "grep MemAvailable /proc/meminfo" | awk '{printf "%d MB", $2/1024}')"
echo "/data: $(sh_ df -h /data | tail -n 1 | awk '{print $4" livres ("$5" usado)"}')"
cat <<EOF

Confira NA TV, com o controle:
  1. botão Home abre a tela nova (relógio, Entradas, apps);
  2. TV ao vivo e cada HDMI (pelo botão Entradas da tela nova ou pelo botão Input do controle);
  3. Netflix / YouTube / Prime Video abrem;
  4. desligue e ligue a TV e veja se a Home continua a nova.

Tudo foi gravado em: $OUT
Para desfazer:       $DESFAZER
EOF
