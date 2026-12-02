#!/bin/sh
# Religa os 12 desativados em 2026-12-02 (com.cltv.fast já veio desativado de fábrica e fica)
for p in tv.anoki.acr.controller com.google.android.tvrecommendations com.google.android.feedback com.google.android.partnersetup android.autoinstalls.config.ktc.pai com.google.android.videos com.google.android.play.games fusion.android.tv.demo com.google.android.backdrop com.google.android.syncadapters.calendar com.android.printspooler com.android.wallpaperbackup; do
  adb -s 192.168.5.78:5555 shell pm enable "$p" </dev/null
done
