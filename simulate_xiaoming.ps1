# 小明的自動化操作腳本

Write-Host "👨‍💻 小明正在建立並切換到 feature/summer-discount 分支..." -ForegroundColor Cyan
git switch -c feature/summer-discount

Write-Host "👨‍💻 小明正在幫水果店引進西瓜並打 9 折..." -ForegroundColor Cyan
Copy-Item xiaoming_temp.py fruit_store.py -Force
Remove-Item xiaoming_temp.py

Write-Host "👨‍💻 小明正在 Commit 修改..." -ForegroundColor Cyan
git add fruit_store.py
git commit -m "🍉 Add Watermelon and apply Summer Discount"

Write-Host "👨‍💻 小明正在將他的分支推送到 GitHub..." -ForegroundColor Cyan
git push -u origin feature/summer-discount

Write-Host "👨‍💻 小明正在 GitHub 上為你建立 Pull Request..." -ForegroundColor Cyan
gh pr create --title "🍉 夏季大促銷與西瓜上架" --body "店長你好！我幫水果店新增了消暑的西瓜，順便把所有的水果都打了 9 折喔！請幫我 Code Review！"

Write-Host "👨‍💻 操作完畢！小明悄悄幫你切換回 main 主分支，不留痕跡！" -ForegroundColor Cyan
git switch main

Write-Host "🎉 PR 建立成功！請在終端機輸入 `gh pr view --web` 打開網頁審查！" -ForegroundColor Green
