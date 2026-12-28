<p align="center"><img src="assets/azlroute.svg" width="78" alt=""></p>
<h1 align="center">AzLRoute Full</h1>
<p align="center">One local endpoint for your AI models. Connect providers, route requests and track usage.</p>

### Install on Windows x64

Close AzLRoute, then paste this into **Command Prompt**.

~~~cmd
curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.0/install.cmd -o "%TEMP%\azl-full.cmd" && call "%TEMP%\azl-full.cmd" && "%LOCALAPPDATA%\AzLRoute\bin\azlway.exe"
~~~

Open [Workbench](http://127.0.0.1:20130/azlroute.html), set a local password, and connect a provider. Create an API key and point your client to `http://127.0.0.1:20130/v1`.

Run `azlway` to start again or `azlway login` to connect GitHub. AzLRoute checks for signed app updates and stable engine releases on startup and every six hours. Updates take effect on the next launch. If an engine fails its startup check, the current version stays selected.

[Latest release](https://github.com/azrilmln/AzLRoute/releases/latest) · [Installer](scripts/cli/install.cmd)