# 衝突模擬腳本：小明搶先 Push

Write-Host "👨‍💻 小明正在另一台電腦下載雲端專案..." -ForegroundColor Cyan
git clone https://github.com/bingyancai12-svg/learn_git_fruitstore temp_xiaoming -q
Set-Location temp_xiaoming

Write-Host "👨‍💻 小明悄悄地把雲端的蘋果價格改成了 60..." -ForegroundColor Cyan
(Get-Content fruit_store.py) -replace '"Apple": \{"price": 45, "stock": 100\},', '"Apple": {"price": 60, "stock": 100},' | Set-Content fruit_store.py

git add fruit_store.py
git commit -m "Xiaoming updates Apple price to 60" -q

Write-Host "👨‍💻 小明手速極快，搶先一步將修改 Push 到了 GitHub 主線！" -ForegroundColor Cyan
git push origin main -q

Set-Location ..
Remove-Item -Recurse -Force temp_xiaoming

Write-Host "💥 小明已經在雲端佈下衝突炸彈！現在換你試著執行 git push 看看會發生什麼事！" -ForegroundColor Red
