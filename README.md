# AzLRoute

<picture>
  <source media="(prefers-color-scheme: dark) and (prefers-reduced-motion: reduce)" srcset="./assets/route-study.svg#dark-still">
  <source media="(prefers-reduced-motion: reduce)" srcset="./assets/route-study.svg#light-still">
  <source media="(prefers-color-scheme: dark)" srcset="./assets/route-study.svg#dark">
  <img src="./assets/route-study.svg#light" alt="Symmetric vertical AzLRoute routing illustration: simple client glyphs connect through mirrored curves that smoothly flex around one local gateway, then fan out to ordered provider routes. Request, retry and response paths stay connected.">
</picture>

AzLRoute is a Windows gateway for apps that speak the OpenAI API. The idea is simple: point your client at one local address, then change models or providers in the browser dashboard instead of reconfiguring every app.

**Windows release status: development preview.** There is no public installer or verified one-line CMD install command yet. When the first installer is ready, its exact command and version will appear in [Releases](https://github.com/azrilmln/AzLRoute/releases). To get notified on GitHub, choose **Watch → Custom → Releases**.

## How a request is meant to travel

1. **Start locally.** After installation, `azlway` is the planned CMD command for starting the gateway. It is a launcher, not an install command.
2. **Set the route.** In the local dashboard, connect your own providers and put them in your preferred order. A fallback gives a request another route when the first provider is unavailable.
3. **Connect your client.** Give your compatible CLI, editor, or app the gateway’s local base URL and a gateway API key. That key is separate from both your dashboard sign-in and the credentials for each provider.

“Local” describes the gateway, not necessarily the model. Choosing a remote provider means requests routed to it leave your computer.

## What belongs here

This is the public release page, not a source checkout. You will not need to clone the engine to use the planned Windows installer. A fresh installation is designed to start with your own settings, not a bundled account, provider key, or sample database.

<details>
<summary><strong>Bahasa Indonesia · Apa sudah bisa dipasang?</strong></summary>

Belum. Perintah instalasi untuk CMD akan dicantumkan di [Releases](https://github.com/azrilmln/AzLRoute/releases) ketika installer Windows pertama siap. Sesudah terpasang, `azlway` akan menjalankan gateway lokal. Kamu menghubungkan provider milikmu sendiri lewat dasbor di browser.

</details>

## Credits

AzLRoute builds on [OmniRoute](https://github.com/cheaper-inference/OmniRoute), distributed under the MIT License. Upstream code and third-party components retain their respective licenses. Copyright © 2026 [azrilmln](https://github.com/azrilmln) for original AzLRoute work.