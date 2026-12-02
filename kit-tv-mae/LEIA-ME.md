# Kit para a TV Aiwa de 32" (TV da mãe)

Este kit repete na TV de 32" o que foi aplicado e conferido na TV de 50" em 2026-12-02. O script
pergunta antes de cada mudança e grava os valores de antes, junto com um `desfazer.sh`.

| Arquivo | O que é |
|---|---|
| `instalar.sh` | o script; precisa de `bash` e `adb` |
| `tvhome.apk` | launcher do CleanYourTV, compilado no PC de casa (sha256 `c66b7d28…a253`); fica fora do git |
| `debloat.txt` | os 13 apps a desativar (a mesma lista da TV de 50") |
| `LICENSE-CleanYourTV.txt` | licença MIT do launcher |

## Antes de sair de casa

1. Copie a pasta `kit-tv-mae/` inteira para o notebook. O `tvhome.apk` não está no git; ele vem desta pasta.
2. No notebook, instale o `adb`. No Ubuntu/Debian é `sudo apt install adb`; no Windows, use o
   "SDK Platform-Tools" do Android e rode o script pelo Git Bash.
3. Teste: `adb version`.

## Na TV da mãe

1. **Ligar o modo desenvolvedor:** Configurações → Preferências do dispositivo → Sobre → clique 7 vezes
   em "Build".
2. **Ligar a depuração:** Configurações → Preferências do dispositivo → Opções do desenvolvedor →
   Depuração USB → ligado.
3. **Ver o IP da TV:** Configurações → Rede e Internet → (o Wi-Fi conectado) → endereço IP.
4. Ligue o notebook **no mesmo Wi-Fi** da TV.
5. **Primeiro, só ler** (não muda nada):

   ```bash
   ./instalar.sh 192.168.x.y --so-ler
   ```

   - Na primeira conexão, aparece um aviso na TV: marque **"Sempre permitir"** e confirme.
   - Se aparecer `OK: mesma plataforma`, siga para o passo 6.
   - Se aparecer `ATENÇÃO: plataforma DIFERENTE`, pare aqui e traga a pasta `dados-…` para analisarmos.

6. **Aplicar**, respondendo `s` ou `n` a cada pergunta:

   ```bash
   ./instalar.sh 192.168.x.y
   ```

   São 5 passos, nesta ordem: desativar apps, limpar caches, animações, tela inicial nova e protetor de tela.

7. **Conferir com o controle:** a Home nova abre, a TV ao vivo e os HDMI funcionam, a Netflix, o YouTube e o
   Prime Video abrem. Depois, desligue e ligue a TV e veja se a Home continua a nova.
8. **Antes de ir embora**, pode desligar a Depuração USB.
9. **Traga de volta** a pasta `dados-…` que o script criou: ela tem o antes e o depois, para registrar no projeto.

## Se algo der errado

- **A TV não conecta:** ela precisa estar ligada (em standby sai do Wi-Fi). Confira o IP e a Depuração USB.
- **Desfazer tudo:** `sh dados-…/desfazer.sh` (com a Depuração USB ligada).
- **Desfazer só a tela inicial, sem notebook:** não dá pelo controle. Com o notebook:
  `adb -s IP:5555 shell pm enable com.google.android.tvlauncher` e
  `adb -s IP:5555 shell cmd package set-home-activity --user 0 com.google.android.tvlauncher/.MainActivity`.

## O que o script não faz

- Não desinstala nada.
- Não mexe no YouTube Music, Prime Video, Netflix, YouTube, Play Store, Chromecast, Assistente, TV ao vivo
  nem HDMI.
- Não desativa o `setupwraith` (pode ser necessário para o Chromecast).
- Se a TV for de outra plataforma, não desativa apps. Os passos 2 a 5 só rodam se você confirmar.
