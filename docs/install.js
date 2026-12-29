const find = selector => document.querySelector(selector);
const commands = {
  windows: "curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.4/install.cmd -o \"%TEMP%\\azl-full.cmd\" && call \"%TEMP%\\azl-full.cmd\" && \"%LOCALAPPDATA%\\AzLRoute\\bin\\azlway.exe\"",
  unix: "curl -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.4/install.sh -o azl-install.sh && sh azl-install.sh && \"$HOME/.local/bin/azlway\""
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
  const ios = os === "iPhone";
  const mobile = ios || os === "Android";
  showCommand(false);
  statusLine.textContent = "";
  find("#phone").hidden = !mobile;
  document.querySelectorAll(".actions,.meta,.desktop").forEach(el => el.hidden = mobile);
  find("#third").hidden = !mobile;
  find("#heading").textContent = "Mulai di " + os;
  if (mobile) {
    const browser = ios ? "Safari" : "Chrome";
    find("#mobileTitle").textContent = "Dashboard " + os + " lewat " + browser;
    find("#how").textContent = ios ? "Cara menambahkan ke Layar Utama" : "Cara menambahkan ke layar utama";
    find("#first").textContent = "Pastikan AzLRoute tetap berjalan di komputer dengan login dashboard aktif. Siapkan akses HTTPS privat ke Workbench melalui jaringan pribadi Anda.";
    find("#second").textContent = "Buka alamat Workbench tersebut di " + browser + " dan masuk. Alamat 127.0.0.1 hanya berfungsi di komputer host.";
    find("#third").textContent = ios
      ? "Ketuk Bagikan → Tambah ke Layar Utama → Tambah."
      : "Ketuk ⋮ → Tambahkan ke layar utama → Buat pintasan → Tambahkan.";
    find("#more").href = ios ? "https://support.apple.com/guide/iphone/iphea86e5236/ios" : "https://support.google.com/chrome/answer/15085120?hl=id&co=GENIE.Platform%3DAndroid";
    find("#more").textContent = "Panduan " + browser + " ↗";
    return;
  }
  find("#more").href = "https://github.com/azrilmln/AzLRoute#first-request";
  find("#more").textContent = "Konfigurasi agen di GitHub ↗";
  find("#download").href = "https://github.com/azrilmln/AzLRoute/releases/download/v1.3.4/install." + (win ? "cmd" : "sh");
  find("#download span").textContent = "Unduh untuk " + os;
  copyLabel.textContent = "Salin perintah " + shell;
  find("#requirements").textContent = win ? "Windows x64 · GitHub + internet" : "Node.js 24 LTS + curl · GitHub";
  command.textContent = win ? commands.windows : commands.unix;
  statusLine.textContent = "";
  find("#heading").textContent = "Mulai di " + os;
  find("#first").textContent = win
    ? "Tutup AzLRoute. Unduh dan jalankan install.cmd, atau salin perintah dan jalankan di Command Prompt."
    : "Siapkan Node.js 24 LTS dan curl. Salin perintah ke Terminal, atau unduh install.sh lalu jalankan sh install.sh dari folder unduhan.";
  find("#second").textContent = win
    ? "Buka azlway dan masuk dengan GitHub. Akses diperiksa berkala. Koneksi internet diperlukan."
    : "Jalankan ~/.local/bin/azlway. Buat frasa sandi lokal minimal 10 karakter, lalu masuk dengan GitHub. Internet diperlukan selama pemakaian.";
}
buttons.forEach(btn => btn.onclick = () => select(btn.dataset.os));
preview.onclick = () => showCommand(panel.hidden);
find("#how").onclick = find("#guide").onclick = () => dialog.showModal();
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
const platforms = { "#android": "Android", "#iphone": "iPhone" };
function detect() {
  if (platforms[location.hash]) return platforms[location.hash];
  if (/Android/i.test(navigator.userAgent)) return "Android";
  if (/iPhone|iPad|iPod/.test(navigator.userAgent) || (/Mac/.test(navigator.platform) && navigator.maxTouchPoints > 1)) return "iPhone";
  return /Mac/.test(navigator.platform) ? "macOS" :
  /Linux/.test(navigator.platform) ? "Linux" : "Windows";
}
window.addEventListener("hashchange", () => select(detect()));
select(detect());
