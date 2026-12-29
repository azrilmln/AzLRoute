const find = selector => document.querySelector(selector);
const commands = {
  windows: "curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.1/install.cmd -o \"%TEMP%\\azl-full.cmd\" && call \"%TEMP%\\azl-full.cmd\" && \"%LOCALAPPDATA%\\AzLRoute\\bin\\azlway.exe\"",
  unix: "curl -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.1/install.sh -o azl-install.sh && sh azl-install.sh && \"$HOME/.local/bin/azlway\""
};
const buttons = document.querySelectorAll("[data-os]");
const statusLine = find("[role=status]");
const panel = find("#panel");
const command = find("#command");
const preview = find("#preview");
const dialog = find("dialog");
const copyLabel = find("#copy span");
let shell;
let revision = 0;

function showCommand(open) {
  panel.hidden = !open;
  preview.setAttribute("aria-expanded", String(open));
  preview.firstChild.textContent = open ? "Tutup perintah " : "Lihat perintah ";
}
function select(os) {
  revision++;
  const win = os === "Windows";
  shell = win ? "CMD" : "Terminal";
  buttons.forEach(btn => btn.setAttribute("aria-pressed", String(btn.dataset.os === os)));
  find("#download").href = "https://github.com/azrilmln/AzLRoute/releases/download/v1.3.1/install." + (win ? "cmd" : "sh");
  find("#download span").textContent = "Unduh untuk " + os;
  copyLabel.textContent = "Salin perintah " + shell;
  find("#requirements").textContent = win ? "Windows x64" : "Node.js 24 LTS + curl";
  command.textContent = win ? commands.windows : commands.unix;
  statusLine.textContent = "";
  find("#heading").textContent = "Mulai di " + os;
  find("#first").textContent = win
    ? "Tutup AzLRoute. Unduh dan jalankan install.cmd, atau salin perintah dan jalankan di Command Prompt."
    : "Siapkan Node.js 24 LTS dan curl. Salin perintah ke Terminal, atau unduh install.sh lalu jalankan sh install.sh dari folder unduhan.";
  find("#second").textContent = win
    ? "Perintah CMD langsung membuka AzLRoute. Jika menggunakan installer, buka CMD baru dan ketik azlway."
    : "Jika memasang dari berkas, jalankan ~/.local/bin/azlway untuk membuka AzLRoute.";
}
buttons.forEach(btn => btn.onclick = () => select(btn.dataset.os));
preview.onclick = () => showCommand(panel.hidden);
find("#guide").onclick = () => dialog.showModal();
find("#copy").onclick = async () => {
  const id = ++revision;
  try {
    await navigator.clipboard.writeText(command.textContent);
    if (id !== revision) return;
    copyLabel.textContent = "Tersalin";
    statusLine.textContent = "Tempel di " + shell + " lalu tekan Enter.";
    setTimeout(() => {
      if (id === revision) {
        copyLabel.textContent = "Salin perintah " + shell;
        statusLine.textContent = "";
      }
    }, 4500);
  } catch {
    if (id !== revision) return;
    showCommand(true);
    command.focus();
    const range = document.createRange();
    range.selectNodeContents(command);
    const selection = window.getSelection();
    selection.removeAllRanges();
    selection.addRange(range);
    statusLine.textContent = "Salin teks yang dipilih secara manual.";
  }
};
select(/Mac/.test(navigator.platform) && navigator.maxTouchPoints < 2 ? "macOS" :
  /Linux/.test(navigator.platform) && !/Android/.test(navigator.userAgent) ? "Linux" : "Windows");
