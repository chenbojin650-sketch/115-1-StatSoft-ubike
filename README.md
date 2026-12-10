# 115-1-StatSoft-ubike

這是三人小組的 YouBike 統計軟體專案。這份說明假設大家已經註冊 GitHub 帳號，但還沒有使用 Git 或 GitHub 的經驗；照著步驟操作即可，不需要先學指令。

## 專案目前狀態

目前 repo 只有這份 README，還沒有程式碼、資料或執行方式。等小組決定使用的程式語言、資料來源和分析方法後，再補上安裝套件、執行程式和資料說明。

## 第一步：邀請另外兩位組員

由目前 repo 的擁有者操作：

1. 在 GitHub 網站登入，打開這個 repo。
2. 點 repo 上方的 **Settings**。
3. 在左側找 **Collaborators**（有些畫面會放在 **Access** 底下）。
4. 點 **Add people**，輸入組員的 GitHub 使用者名稱或註冊帳號的電子郵件，送出邀請。
5. 請兩位組員登入 GitHub，接受邀請通知或電子郵件中的邀請。

接受邀請後，組員才可以把自己的修改送進這個 repo。請不要把自己的 GitHub 密碼分享給組員。

## 第二步：安裝並取得專案

建議初學者使用 **GitHub Desktop**，不用輸入終端機指令：

1. 到 [desktop.github.com](https://desktop.github.com/) 下載並安裝 GitHub Desktop。
2. 開啟 GitHub Desktop，選 **Sign in to GitHub.com**，登入自己的 GitHub 帳號。
3. 確認已接受 repo 邀請。若列表沒有 repo，可在 GitHub 網站確認邀請已接受，再回到 GitHub Desktop。
4. 在 GitHub Desktop 選 **File > Clone Repository...**。
5. 在 **GitHub.com** 分頁找到 `115-1-StatSoft-ubike`，按 **Clone**，選一個自己找得到的資料夾存放。
6. 按 **Open in Visual Studio Code** 開啟專案。若沒有這個按鈕，也可以先安裝 [Visual Studio Code](https://code.visualstudio.com/)，再從 VS Code 開啟剛才選的專案資料夾。

每位組員都要各自 Clone 一份到自己的電腦。不要共用同一份電腦資料夾；GitHub 會負責交換大家的修改。

## 每次工作的建議流程

小組約定：不要直接在 `main` 分支工作，也不要把未檢查的修改直接合併進 `main`。每一項工作各自開一個分支，完成後透過 Pull Request（PR）請另一位組員看過。

1. **先同步最新內容**：在 GitHub Desktop 切到 `main`，按 **Fetch origin**；若出現 **Pull origin**，再按它。這會把已合併的組員修改下載到自己的電腦。
2. **建立工作分支**：點 **Current Branch > New Branch**，取一個看得懂的名稱，例如 `feature/data-cleaning`、`docs/project-plan` 或 `fix/chart-label`。每個分支用來完成一個小任務。
3. **修改與檢查**：在 VS Code 修改檔案，存檔後回到 GitHub Desktop。左側會列出修改內容；點檔案可以檢查差異，確認沒有意外改到其他內容。
4. **提交修改（Commit）**：在左下方的 **Summary** 寫簡短說明，例如 `新增資料清理流程`，再按 **Commit to ...**。Commit 是把這一批修改記錄在自己的分支上；它還沒有送到 GitHub。
5. **上傳分支**：按 **Publish branch**（之後可能顯示 **Push origin**），把分支上傳到 GitHub。
6. **建立 PR**：按 **Create Pull Request**，確認要合併的目標是 `main`，寫清楚做了什麼、如何檢查，然後送出 PR。PR 是請組員檢查並同意合併的修改提案。
7. **請組員檢查並合併**：把 PR 連結貼到小組群組，請另一位組員檢查。確認沒問題後，由 repo 擁有者或有權限的組員按 **Merge pull request**。三個人輪流互相檢查即可，不必每次都由同一人審查。
8. **開始下一項工作前**：PR 合併後，切回 `main`，按 **Fetch origin**，再按 **Pull origin**，然後從最新的 `main` 建立新的工作分支。

### GitHub 常見名詞

- **Repository / repo**：專案在 GitHub 上的共同資料夾與歷史記錄。
- **Clone**：把 GitHub 上的 repo 複製一份到自己的電腦。
- **Branch（分支）**：從 `main` 分出來的獨立工作區，避免未完成的修改影響大家。
- **Commit（提交）**：替一批修改留下一筆有說明的記錄。
- **Push（推送）**：把自己電腦上的分支和提交上傳到 GitHub。
- **Pull（拉取）**：把 GitHub 上的新修改下載到自己的電腦。
- **Pull Request / PR**：提出把自己的分支合併回 `main` 的請求，讓組員先檢查。
- **Merge（合併）**：把 PR 中通過檢查的修改加入 `main`。

## 三人分工建議

先一起討論研究問題、資料來源和預計交付內容，再把工作拆成小任務。每個任務指定一位負責人，並請另一位組員協助檢查；分工可依實際進度調整。

| 組員 | 可認領的工作（範例） |
| --- | --- |
| 組員 1 | 整理研究問題、分析方向與專案文件 |
| 組員 2 | 整理資料來源、資料清理與欄位說明 |
| 組員 3 | 統計分析、圖表與結果檢查 |

在 repo 的 **Issues** 建立任務時，標題寫清楚要完成什麼，內文列出完成條件，並指派一位負責人。開始前確認沒有人正在做同一件事；完成後在 PR 連結該 Issue。

## 協作時請留意

- 一個分支盡量只做一件事；不要把不同任務的修改混在同一個 PR。
- Push 前確認自己在正確的分支，並檢查 GitHub Desktop 列出的檔案。
- 修改同一個檔案的同一段內容時，可能出現 **conflict（衝突）**。先不要亂按接受或刪除，請保留雙方修改並找組員一起確認後再提交。
- 不要上傳密碼、API 金鑰、個人資料或未確認可公開分享的原始資料。大型資料檔也先和組員討論存放方式。
- 不確定操作時，先停止，不要刪除分支或使用 **Force Push**；把 GitHub Desktop 畫面或錯誤訊息貼到小組群組一起確認。

## 遇到問題時

- **看不到 repo 或不能 Push**：確認已接受邀請、GitHub Desktop 登入的是正確帳號，並請 repo 擁有者確認你的 Collaborator 權限。
- **找不到最新修改**：切到 `main`，按 **Fetch origin**，若有 **Pull origin** 再按一次。
- **不知道目前在哪個分支**：看 GitHub Desktop 上方的 **Current Branch**；開始修改前確認它不是 `main`。
- **出現衝突或不確定按鈕用途**：先不要繼續操作，記下畫面訊息並請組員協助。

## 專案執行方式

目前尚未加入程式碼或資料，因此還沒有安裝與執行步驟。專案開始實作後，請在這裡補上所需軟體版本、套件安裝方式、執行指令、資料取得方式，以及預期輸出。

