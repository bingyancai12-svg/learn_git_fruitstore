# 🍎 Git -> GitHub 水果店多人協作實戰營 (課程手冊與任務步驟)

歡迎來到 **「Git -> GitHub 水果店多人協作實戰營」**！
在這份手冊中，你將身兼「新鮮水果店 (Fruit Store)」的首席工程師兼店長，透過實作簡單的 Python 程式碼修改（新增水果、改價、進出貨），一步步練成 Git 與 GitHub 多人協作的核心心法！

---

## 📚 專案指南快速導覽
本專案內含三個核心學習檔案，請搭配使用：
1. **`README.md`** (本檔案)：課程手冊與每一關的詳細任務步驟。
2. **`CODE_EXAMPLES.md`**：各關卡對應的 `fruit_store.py` 程式碼範例，隨時打開複製貼上！
3. **`GIT_CHEAT_SHEET.md`**：極簡 Git 指令速查表，忘記指令時看這就對了！

---

## 🚀 闖關任務與步驟

### Level 1：本地版控啟航 (Local Git Basics)
在這個關卡，我們要在你的電腦裡為這間水果店建立第一本「數位帳本」（Git 儲存庫），並完成第一筆上架紀錄！

* **步驟 1.1：進入目錄、初始化專案與檢查設定**
  打開終端機 (Terminal / PowerShell)，確保進入我們的練習目錄 `D:\001重要設定\Desktop\antigravity\learn_git_fruitstore`，然後輸入：
  ```bash
  # 1. 進入目錄
  cd D:\001重要設定\Desktop\antigravity\learn_git_fruitstore

  # 2. 初始化 Git 儲存庫 (建立 .git 隱藏目錄)
  git init

  # 3. 檢查你的 Git 基本姓名與信箱設定 (若是空白請補上)
  git config user.name
  git config user.email
  ```
  *(補充：若沒設定過，請執行 `git config --global user.name "你的名字"` 與 `git config --global user.email "你的信箱"`)*

* **步驟 1.2：建立水果店程式並提交初次紀錄**
  1. 在這個資料夾內建立一個新檔案名為 `fruit_store.py`。
  2. 打開 `CODE_EXAMPLES.md`，複製 **[Level 1 - 初版程式碼範例]** 貼入 `fruit_store.py` 中並存檔。
  3. 執行 `python fruit_store.py` 測試一下，你會看到蘋果與香蕉的列表！
  4. 接著將檔案放到暫存區並存檔成第一個版本：
  ```bash
  git status
  git add .
  git commit -m "Init fruit store and bootcamp docs"
  ```

* **步驟 1.3：體驗修改與查看差異 (Diff)**
  1. 香蕉最近降價了！請打開 `fruit_store.py`，把香蕉的價格從 `20` 改為 `18` 並存檔。
  2. 在終端機查看 Git 幫你抓到了什麼差異：
  ```bash
  git diff
  ```
  3. 確認修改正確後，將這次改動也存檔提交：
  ```bash
  git add .
  git commit -m "Update banana price to 18"
  git log --oneline --graph
  ```

---

### Level 2：平行時空 — 分支開發與本地合併 (Branching & Merging)
店長打算試賣「熱帶水果系列」，但又不想影響目前主總店（`main` 分支）的運作。我們來開闢一個專屬的開發分支！

* **步驟 2.1：建立並切換到新功能分支**
  ```bash
  # 建立並切換至新分支 feature/add-tropical-fruits
  git switch -c feature/add-tropical-fruits
  # (如果你的 git 版本較舊，也可以用 git checkout -b feature/add-tropical-fruits)
  ```

* **步驟 2.2：在上架熱帶水果**
  1. 打開 `CODE_EXAMPLES.md`，複製 **[Level 2 - 新增熱帶水果]** 的程式碼，覆蓋貼入 `fruit_store.py` 並存檔。
  2. 執行 `python fruit_store.py`，確認芒果 (Mango) 與鳳梨 (Pineapple) 出現了！
  3. 提交這次的分支改動：
  ```bash
  git add .
  git commit -m "Add tropical fruits: Mango and Pineapple"
  ```

* **步驟 2.3：見證平行時空與分支合併**
  1. 切換回主分支：
  ```bash
  git switch main
  ```
  2. 執行 `python fruit_store.py` 或打開編輯器，你會神奇地發現——剛才加的熱帶水果消失了！（因為它們保存在另一個分支的時空裡）。
  3. 確認主總店準備好上架熱帶水果後，我們把分支合併進來：
  ```bash
  git merge feature/add-tropical-fruits
  ```
  再次執行 `python fruit_store.py`，熱帶水果順利回歸總店！

---

### Level 3：飛向雲端 — 連線 GitHub (Remote GitHub Integration)
是時候把我們的本地水果店備份到雲端，為未來的多人共創做準備了！

* **步驟 3.1：在 GitHub 上建立空儲存庫**
  1. 登入你的 GitHub 網頁。
  2. 點擊右上角的 **+** -> **New repository**。
  3. 專案名稱填寫 `learn_git_fruitstore`。
  4. **注意**：不要勾選 "Add a README file" 或 `.gitignore`（因為我們本地已經有檔案了）。點擊 **Create repository**。

* **步驟 3.2：綁定並推送至 GitHub**
  在 GitHub 建立完成後，複製畫面上提示的指令，在你的終端機執行：
  ```bash
  # 將遠端儲存庫命名為 origin
  git remote add origin https://github.com/<你的帳號>/learn_git_fruitstore.git

  # 將目前的 main 分支重新命名確保符合 GitHub 標準
  git branch -M main

  # 第一次推送到 GitHub，並設定預設上游 (-u)
  git push -u origin main
  ```
  回到 GitHub 網頁重新整理，你就會看到這三個 `.md` 檔和 `fruit_store.py` 都安全抵達雲端囉！

---

### Level 4：神隊友登場 — Pull Request 審查與協作 (PR & Code Review)
在這個關卡，你的同事「小明」（由 AI 扮演）即將現身！他會模擬團隊中其他開發者，幫你開發「夏季促銷折扣與西瓜上架」功能，並在 GitHub 上發起 Pull Request (PR)。

* **步驟 4.1：小明發起 Pull Request (由 AI 操作)**
  當你完成 Level 3 後，告訴我（Antigravity），我就會在 GitHub 上幫你發起一段 PR！

* **步驟 4.2：在 GitHub 進行 Code Review 並 Merge**
  1. 打開你的 GitHub repository 網頁，點擊上方的 **Pull requests** 頁籤。
  2. 點開小明發起的 PR，點擊 **Files changed** 查看小明改了哪些程式碼。
  3. 確認沒問題後，點擊綠色按鈕 **Merge pull request** -> **Confirm merge**。

* **步驟 4.3：把最新進度拉取回本地**
  雲端總店已經有了小明的貢獻，但你的電腦裡還沒有！請在本地終端機輸入：
  ```bash
  git pull origin main
  ```
  打開 `fruit_store.py`，你會發現小明的西瓜和夏促價格秒速同步到了你的電腦！

---

### Level 5：終極考驗 — 合併衝突大作戰 (Merge Conflicts Resolution)
多人在同一時間修改同一個檔案的同幾行程式碼，是工程師日常最常見的狀況。現在我們來親手引爆一次「合併衝突 (Merge Conflict)」，並優雅地解除它！

* **步驟 5.1：你在本地修改蘋果價格**
  1. 打開 `fruit_store.py`，把 `Apple` 的價格從 `50` 修改為 `55` 並存檔。
  2. 提交到本地儲存庫：
  ```bash
  git add .
  git commit -m "Update apple price to 55"
  ```

* **步驟 5.2：小明在 GitHub 搶先修改同一行 (由 AI 操作)**
  同一時間，小明也覺得蘋果要改價，但他搶先一步把 GitHub 上的蘋果價格改成 `60` 並且成功推上了雲端！

* **步驟 5.3：Push 遭拒與拉取觸發衝突**
  1. 你想要把你的 `$55` 推送到 GitHub：
  ```bash
  git push origin main
  ```
  *系統會報錯 (Rejected)，提示你遠端有你本機沒有的新版本。*
  2. 你只好先把遠端的代碼拉下來試圖合併：
  ```bash
  git pull origin main
  ```
  *這時終端機出現警告：`CONFLICT (content): Merge conflict in fruit_store.py`！自動合併失敗，Git 需要你身為店長出面做最後決定。*

* **步驟 5.4：手動拆除衝突炸彈**
  1. 打開 `fruit_store.py`，你會看到 Git 留下的衝突標記：
  ```python
  <<<<<<< HEAD
      "Apple": {"price": 55, "stock": 100},
  =======
      "Apple": {"price": 60, "stock": 100},
  >>>>>>> 8a3b2c1...
  ```
  2. 你跟小明開會討論後，決定折衷定價為 `$58`！請**手動刪除** `<<<<<<<`, `=======`, `>>>>>>>` 等標記，將程式碼改為：
  ```python
      "Apple": {"price": 58, "stock": 100},
  ```
  3. 存檔後，通知 Git 你已經解決衝突，完成這場戰役：
  ```bash
  git add .
  git commit -m "Resolve merge conflict for Apple price (set to 58)"
  git push origin main
  ```
  🎉 恭喜你！你已經順利通關了 Git 與 GitHub 協作中最可怕的大魔王關卡！
