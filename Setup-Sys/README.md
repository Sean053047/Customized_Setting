# Setup-Sys

舊系統 (Ubuntu / GNOME) 的設定，用來在 Kubuntu 上重建環境。

```bash
./setup.sh          # 全部執行（用一般使用者，不要加 sudo）
./setup.sh 02 03    # 只執行指定步驟
```

| Script | 內容 |
| --- | --- |
| `01_base.sh` | CLI 工具、git + credential manager、tmux、fzf、uv |
| `02_zsh.sh` | zsh、Oh My Zsh、Powerlevel10k、plugins、nvm + node |
| `03_nvim.sh` | Neovim v0.11.6、LazyVim 設定與 plugins |
| `04_fonts.sh` | MesloLGS NF、Meslo Nerd Font、JetBrains Mono、Noto CJK |
| `05_terminal.sh` | WezTerm、Konsole profile（由 GNOME Terminal 轉換） |
| `06_apps.sh` | Chrome、VS Code（設定、快捷鍵、extensions） |
| `07_input_method.sh` | fcitx5：新酷音 + Mozc，`Super+Space` 切換 |
| `08_vpn.sh` | openfortivpn、`nycu-vpn` 指令 |

nvim 客製化設定備份在 `config/nvim/`。

## 換系統前（在舊系統上）

```bash
./backup_userdata.sh   # 新酷音詞庫、Mozc 字典 → userdata/ime.tar.gz
```

`userdata/` 是個人打字資料，不會進 git；重灌前要自己複製到隨身碟或雲端。

設定檔都在 `config/`。覆蓋現有檔案前會先備份成 `*.bak.<時間>`。

## 安裝後手動步驟

- 登出再登入（login shell、字型）
- nvim 裡執行 `:Copilot auth`
- VS Code 登入帳號
- `sudoedit /etc/openfortivpn/nycu` 填入 VPN 帳號密碼
- 若中日文沒有出現：系統設定 → 鍵盤 → Virtual Keyboard 選 Fcitx 5（Wayland）

## 沒有搬過來

HydraPaper、micromamba / conda / pyenv（改用 uv）、venv 相關、GNOME 主題 /
extensions / touchegg。
