# cc-win

`cc` for Windows PowerShell：接續當前目錄最近一次的 claude 對話。

對應 macOS 上的 `cc` 別名（`claude --continue`）；這裡做成獨立腳本，不寫進 PowerShell 設定檔。

## 需求

- Windows 10 x64 以上，Windows PowerShell 5.1 或 PowerShell 7
- [Claude Code](https://docs.claude.com/en/docs/claude-code)

## 安裝

一鍵安裝：

```powershell
irm https://raw.githubusercontent.com/ayii0111/cc-win/main/install.ps1 | iex
```

或先下載、檢視內容後再執行：

```powershell
irm https://raw.githubusercontent.com/ayii0111/cc-win/main/install.ps1 -OutFile install.ps1
# 使用者自行檢視內容
.\install.ps1
```

> 若 `.\install.ps1` 出現「已停用指令碼執行」，改用 `powershell -ExecutionPolicy Bypass -File .\install.ps1`。

安裝完成後，目前視窗可以直接使用 `cc`；其他已開啟的視窗要重開才會生效。重新執行安裝指令即可更新到最新版。

## 使用

```powershell
cc                 # 等同 claude --continue
cc --model opus    # 其餘參數原樣轉交給 claude
```

## 移除

```powershell
irm https://raw.githubusercontent.com/ayii0111/cc-win/main/uninstall.ps1 | iex
```

## 安裝了什麼

- 檔案放在 `%LOCALAPPDATA%\cc-win-tools\`，指令在共用的 `bin\` 資料夾（cl / cc / cr / cw / cs 共用）
- 把 `bin\` 加進使用者 PATH，**不會**修改 PowerShell 設定檔（`$PROFILE`）
- 若執行原則（execution policy）不允許執行本機 `.ps1`，會把 CurrentUser 範圍設為 `RemoteSigned`
- 移除時只刪除本工具的檔案；`bin\` 清空後才會從 PATH 移除。執行原則不會改回

## 指令名稱衝突

Windows 的 PATH 一律是「系統 PATH 在前、使用者 PATH 在後」。若系統 PATH 中已有同名程式（例如 MinGW 的 `cc.exe`），會優先執行那個程式，安裝時會顯示警告。遇到這種情況，可用完整路徑執行 `& "$env:LOCALAPPDATA\cc-win-tools\bin\cc.ps1"`，或把衝突程式所在的資料夾從系統 PATH 移除。
