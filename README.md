<p align="center"><img src="assets/azlroute.svg" width="78" alt=""></p>
<h1 align="center">AzLRoute Full</h1>
<p align="center">One local endpoint for your AI models. Connect providers, route requests and track usage.</p>

### Install on Windows x64

Close AzLRoute, then paste this into **Command Prompt**.

~~~cmd
curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.2.0/install.cmd -o "%TEMP%\azl-full.cmd" && call "%TEMP%\azl-full.cmd" && "%LOCALAPPDATA%\AzLRoute\bin\azlway.exe"
~~~

Open [Workbench](http://127.0.0.1:20130/azlroute.html), set a local password, and connect a provider. Create an API key and point your client to `http://127.0.0.1:20130/v1`.

Run `azlway` to start again or `azlway login` to connect GitHub. Signed updates download automatically while the app is running and take effect on the next launch.

[Latest release](https://github.com/azrilmln/AzLRoute/releases/latest) · [Installer](scripts/cli/install.cmd)