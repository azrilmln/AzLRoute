<p align="center"><img src="assets/azlroute.svg" width="78" alt=""></p>
<h1 align="center">AzLRoute Full</h1>
<p align="center">One gateway for your models, agents and fallback routes.</p>

<p align="center"><a href="https://azrilmln.github.io/AzLRoute/"><strong>Download AzLRoute</strong></a></p>

![AzLRoute Home with the four-step setup guide](assets/dashboard.png)

### Free models

Browse **Free-Tier Budget** to compare providers, models and quotas. The catalog shows estimates. Providers set the terms, limits and availability. Shared quotas count once.

![Example rows from the free model catalog](assets/free-models.png)

### How fallback works

Choose a primary model and one or more backups in **Combos**. Use the combo ID in your agent. When the primary hits a rate limit, AzLRoute can retry the request with the backup.

![A request routed to a backup after a 429 rate limit](assets/fallback.svg)

### Windows x64

Close AzLRoute, then paste this into **Command Prompt**.

~~~cmd
curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.3/install.cmd -o "%TEMP%\azl-full.cmd" && call "%TEMP%\azl-full.cmd" && "%LOCALAPPDATA%\AzLRoute\bin\azlway.exe"
~~~

Run `azlway` next time. Windows checks for signed app updates and stable engines at startup and every six hours. Restart to apply. Windows requires GitHub sign-in and an internet connection. The launcher verifies your plan online while running and stops if access expires. Run `azlway plan` to check your plan or `azlway trial` to request a seven-day trial. Free accounts have one device slot.

The access service records your GitHub ID, handle, account creation date, device key fingerprint, app version, platform and verification time. The owner can review activity, manage seats and suspend access. The access check sends no prompts or provider keys.

### Linux and macOS

Install [Node.js 24 LTS](https://nodejs.org/) and curl, then run in Terminal.

~~~sh
curl -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.3/install.sh -o azl-install.sh && sh azl-install.sh && "$HOME/.local/bin/azlway"
~~~

Start again with `~/.local/bin/azlway`. This edition uses local dashboard sign-in and checks the stable engine channel on launch. Launcher upgrades are manual.

### First request

1. Open [Workbench](http://127.0.0.1:20130/azlroute.html), set your password and follow [Home](http://127.0.0.1:20130/home).
2. Connect a provider, test a model in Playground and create an AzLRoute API key. Free quotas depend on the provider.
3. Use the model or combo ID shown in AzLRoute.

| Client | Setting |
| --- | --- |
| OpenAI-compatible | Base URL `http://127.0.0.1:20130/v1` |
| Claude Code | `ANTHROPIC_BASE_URL=http://127.0.0.1:20130` and your AzLRoute key in `ANTHROPIC_API_KEY` |
| Anthropic Messages | `POST /v1/messages` with `x-api-key` and `anthropic-version: 2023-06-01` |

### Automatic engine updates

Windows checks for stable engines at launch and every six hours. Reopen the app to use an update. Linux and macOS check the verified engine channel at startup. If you installed the 1.3.1 Unix launcher, run the new installer once.

[Engine checks](https://github.com/azrilmln/AzLRoute/actions/workflows/stable-channel.yml) run every six hours. A compatible engine gets its own release with the existing launcher after Windows, Linux and macOS checks pass.

### Android and iPhone

Use **Add to Home Screen** in Chrome or Safari on your private HTTPS Workbench URL. Enable dashboard login first. The gateway stays on your computer. Its default loopback address only works there.

[Releases and checksums](https://github.com/azrilmln/AzLRoute/releases/latest)
