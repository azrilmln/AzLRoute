<picture>
  <source media="(prefers-color-scheme: dark) and (prefers-reduced-motion: reduce)" srcset="./assets/route-study.svg#dark-still">
  <source media="(prefers-reduced-motion: reduce)" srcset="./assets/route-study.svg#light-still">
  <source media="(prefers-color-scheme: dark)" srcset="./assets/route-study.svg#dark">
  <img src="./assets/route-study.svg#light" alt="AzLRoute connection atlas: client tool symbols route through an illustrated local gateway to ordered provider choices, with synchronized request, retry and response paths.">
</picture>

# AzLRoute Local for Windows x64

Run an OpenAI-compatible chat gateway on your PC. Connect a provider you trust, then use one local address in your apps. This standalone edition includes a browser dashboard, chat completions, streaming and one optional fallback. It ships without models, accounts or API credits.

## Install and start from CMD

Open **Command Prompt** as your usual Windows user. Paste this line and press Enter.

```bat
curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.0.0-local.1/install.cmd?v=2 -o "%TEMP%\azl-install.cmd" && call "%TEMP%\azl-install.cmd" && "%LOCALAPPDATA%\AzLRoute\bin\azlway.exe"
```

The [installer](./scripts/cli/install.cmd) uses Windows PowerShell to download the [release](https://github.com/azrilmln/AzLRoute/releases/tag/v1.0.0-local.1), verify the ZIP SHA-256, extract into `%LOCALAPPDATA%\AzLRoute\bin` and add it to your user PATH. No administrator rights or Node.js needed. The executable is unsigned. For a portable install, extract the release ZIP yourself and run `azlway.exe`.

1. Open the **private dashboard link** printed in CMD. Keep the window open and the link private.
2. Enter a trusted provider's API base URL including its prefix, model ID and provider API key. For a running local Ollama server, try `http://127.0.0.1:11434/v1` and a model you already installed. Leave the key empty for unauthenticated local servers.
3. Click **Save routes**, then **Send test message**. Remote providers receive your prompts and may charge you. A configured fallback can receive the same prompt on connection errors, timeouts, HTTP 408, 429 or 5xx before streaming starts.
4. In your client select **Chat Completions**, use `http://127.0.0.1:20130/v1`, model `azl-auto` and **Copy gateway key** from the dashboard. Anyone with that key and local access can use your routes.

Press Ctrl+C to stop. Next time run `azlway` in a new CMD. If the port is busy, use `azlway --port 20132` and change your client URL accordingly. Settings are encrypted for your Windows account in `%LOCALAPPDATA%\AzLRoute\Local\profile.dat`. To uninstall, stop the app, remove the bin folder and its user PATH entry. Delete the profile only if you want to erase settings and keys.

This edition supports `GET /v1/models` and `POST /v1/chat/completions`. The full OmniRoute engine, OAuth and Responses API are outside this release.

## Bahasa Indonesia

Buka **CMD** dan jalankan perintah di atas. Buka tautan privat yang muncul, isi URL API, ID model dan kunci provider milikmu, lalu pilih **Save routes** dan **Send test message**. Gunakan **Copy gateway key** untuk aplikasi klien dengan model `azl-auto`. Untuk menjalankan kembali, ketik `azlway` di CMD baru. Hentikan dengan Ctrl+C.

## Credits

AzLRoute builds on [OmniRoute](https://github.com/cheaper-inference/OmniRoute), distributed under the MIT License. Upstream code and third-party components retain their respective licenses. Copyright © 2026 [azrilmln](https://github.com/azrilmln) for original AzLRoute work.
