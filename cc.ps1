# cc：接續當前目錄最近一次的 claude 對話（claude --continue），其餘參數原樣轉交
& claude --continue @args; exit $LASTEXITCODE
