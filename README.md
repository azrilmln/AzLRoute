<picture>
  <source media="(prefers-color-scheme: dark) and (prefers-reduced-motion: reduce)" srcset="./assets/route-study.svg#dark-still">
  <source media="(prefers-reduced-motion: reduce)" srcset="./assets/route-study.svg#light-still">
  <source media="(prefers-color-scheme: dark)" srcset="./assets/route-study.svg#dark">
  <img src="./assets/route-study.svg#light" alt="AzLRoute connection atlas: client tool symbols route through an illustrated local gateway to ordered provider choices, with synchronized request, retry and response paths.">
</picture>

# AzLRoute Full 1.1.0 · Windows x64

Install the full model gateway with AzLRoute Workbench, the OmniRoute 3.8.54 dashboard and a bundled Node.js 24.22.1 runtime. Use your own provider account or local model. No models, provider accounts or credits are included.

## Install and start from CMD

Close any running AzLRoute window. Open Command Prompt as your normal Windows user, paste this line and press Enter.

```bat
curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.1.0/install.cmd -o "%TEMP%\azl-full.cmd" && call "%TEMP%\azl-full.cmd" && "%LOCALAPPDATA%\AzLRoute\bin\azlway.exe"
```

Allow at least 5 GB of free disk space. The [installer](https://github.com/azrilmln/AzLRoute/blob/main/scripts/cli/install.cmd) uses Windows curl and PowerShell, checks the launcher and engine SHA-256, and adds the bin directory to your user PATH. The download is about 810 MB. The installer downloads 24 parts, checks each part and assembles the engine automatically. Do not open the numbered ZIP parts individually. Extraction and first startup can take several minutes. The launcher is unsigned. See [release files and checksums](https://github.com/azrilmln/AzLRoute/releases/tag/v1.1.0).

## First run

1. Keep CMD open. When the database is ready, the browser opens [Workbench](http://127.0.0.1:20130/azlroute.html). Create a local dashboard password. Use **Dashboard lengkap** for the [full dashboard](http://127.0.0.1:20130/dashboard).
2. In **Provider & OAuth**, add a provider account or configure a local server. Select a model in **Model**, then send a test message in **Playground**. Remote providers receive prompts and may charge for usage.
3. Open **API key & Endpoint** and create a gateway key. Configure your client with `http://127.0.0.1:20130/v1`, the new key and a model ID or combo name from your dashboard.
4. Use **Combo** or **Auto Combo** for routing. Review token usage, cost estimates, analytics, request logs, quotas and health. MCP and A2A settings are available under Endpoint. Individual integrations may require extra credentials or tools.

Press Ctrl+C to stop. Start again with `azlway` in a new CMD. If the port is busy, use `azlway --port 20135` and update your client URL. Use `azlway --no-open` to skip browser launch.

![AzLRoute Workbench showing two local test requests](./assets/workbench.png)

_Workbench from a test installation with a simulated provider and a custom port. The default port is 20130._

## GitHub account

Run these commands in a separate CMD window.

| Command                                         | Purpose                                                            |
| ----------------------------------------------- | ------------------------------------------------------------------ |
| `azlway login`                                  | Complete GitHub authorization in the browser within three minutes. |
| `azlway status`                                 | Verify your AzLRoute session and tier online.                      |
| `azlway logout`                                 | Revoke the GitHub-linked AzLRoute session and clear it locally.    |
| `azlway license activate "C:\path\license.txt"` | Activate a license file if you have one.                           |

GitHub sign-in uses `auth.peruangan.dpdns.org` and a temporary loopback callback. It is separate from your local dashboard password and the OAuth credentials of individual providers. Treat license files and API keys as secrets.

## Upgrading from Local

Full installs in `%LOCALAPPDATA%\AzLRoute\bin`. It keeps the original Local 1.0.0-local.1 launcher as `azlway-local.exe` and leaves the Local profile untouched. Configure providers again and create new gateway keys. Full stores its own settings and database in `%LOCALAPPDATA%\AzLRoute\Full\data`. Do not share this directory. The GitHub session uses the Windows user vault. To uninstall, log out, stop AzLRoute, remove the application bin directory and its user PATH entry. Keep your data directory if you plan to reinstall.

## Bahasa Indonesia

Tutup AzLRoute lama, buka CMD, lalu jalankan perintah instalasi di atas. Setelah Workbench terbuka, buat kata sandi lokal dan klik **Dashboard lengkap**. Hubungkan provider, pilih model, buat API key, lalu uji melalui **Playground**. Jalankan `azlway login` dari CMD kedua untuk menghubungkan akun GitHub. Gunakan `azlway` untuk menjalankan ulang. Profil Local tetap tersimpan terpisah.

The bundled engine retains its MIT license and third-party notices under `full-1.1.0\node_modules\omniroute`. Runtime notices are included in `full-1.1.0`.

## Credits

Copyright © 2026 [azrilmln](https://github.com/azrilmln) for original AzLRoute work.
