# Nexus Client Mods (Smali)

Menu nativo em Smali para o Nexus Client (Minecraft PE 0.14.3 / 1.6), sem WebView e sem alterar arquivos `.so`.

## Recursos
- Botão NEXUS, com painel de abas roláveis e temas de cor (aba Person).
- Mira: vários estilos e modo RGB, com escolha salva.
- Música: importar e tocar em loop, e música de fundo que toca com o jogo aberto.
- HUD: CPS arrastável.
- Studio: gravação de tela em `.mp4`, com microfone e confirmação pra encerrar.
- Atualização: verificador de versão com janela nativa (Baixar / Fechar).
- Créditos: aba com a licença da música de fundo.

## Créditos
- Código: Gemini e Claude, editado por miguelrs2025__
- Nexus Client Mods By Miguelrs2025__
- Música de fundo: "Ambient wave" por Erokia (Freesound), licença: *You are free to share (to copy, distribute and transmit) and to remix (to adapt and modify) as long as you credit the author of the sound and do not use the sound for commercial purposes*. Página do autor: https://freesound.org/people/Erokia/

## O que este repositório contém
Só os arquivos novos ou alterados do mod:
- `smali/com/mojang/minecraftpe/NexusOverlay.smali`
- `smali/com/mojang/minecraftpe/NexusStudio.smali`
- `smali/com/mojang/minecraftpe/NexusStudio$Cb.smali`
- `smali/com/mojang/minecraftpe/NexusDownload.smali`
- `smali/com/mojang/minecraftpe/NexusUpdate.smali`
- `smali/com/mojang/minecraftpe/NexusUpdate$Btn.smali`

**Não contém** o APK do jogo, os `assets/` nem o `MainActivity.smali` original, porque são da Mojang. Você precisa do seu próprio APK, obtido legalmente.

## Como instalar (resumo)
1. Copie os arquivos `.smali` para `com/mojang/minecraftpe/` dentro do `classes.dex` do APK, usando um editor de dex (como o do MT Manager).
2. No `MainActivity.smali` do seu APK, adicione as chamadas que ligam o mod:
   - No `onCreate`, depois de `super.onCreate(...)`:
     `invoke-static {p0}, Lcom/mojang/minecraftpe/NexusOverlay;->showNexus(Landroid/app/Activity;)V`
   - No `onActivityResult`, antes do `return-void`:
     `invoke-static/range {p0 .. p3}, Lcom/mojang/minecraftpe/NexusOverlay;->onResult(Landroid/app/Activity;IILandroid/content/Intent;)V`
   - Pra verificar atualização, no `onCreate`:
     `invoke-static {p0}, Lcom/mojang/minecraftpe/NexusUpdate;->check(Landroid/app/Activity;)V`
3. No `AndroidManifest.xml`, dentro de `<manifest>`, adicione:
   `<uses-permission android:name="android.permission.RECORD_AUDIO" />`
   e mantenha `INTERNET` (já existe no APK original).
4. Assine o APK e instale.

## Observações
- O verificador de versão lê `versao.txt` de https://raw.githubusercontent.com/miguelrs2025/Nexus-api/refs/heads/main/versao.txt.
- A música de fundo é baixada do link definido em `NexusDownload.smali` na primeira vez.
- Mods que alteram o jogo podem ser proibidos em alguns servidores. Use por sua conta e respeite as regras de cada servidor.

## Licença
MIT (veja `LICENSE`).
