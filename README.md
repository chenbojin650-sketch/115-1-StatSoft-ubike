# 115-1 程式設計與統計軟體期末專題 — 第 1 組 (G01)
## 政大生活圈 YouBike 2.0 智慧借還車機率預測系統

[![GitHub Pages](https://img.shields.io/badge/Demo-GitHub%20Pages-brightgreen)](https://chenbojin650-sketch.github.io/115-1-StatSoft-ubike/)

---

## 1. 專題問題、功能範圍、成員與授權

* **專題問題**：國立政治大學校門口站點尖峰時段常出現「無車可借」或「無位可還」之供需失衡現象。本專題整合臺北市 YouBike 2.0 即時車位與中央氣象署文山測站觀測資料（共 4,928 筆連續觀測，總車柱數固定為 62 柱），建立條件卜瓦松迴歸模型（Poisson GLM），量化不同星期、時段、氣溫、相對濕度與降雨量下之可借車輛數與可還空位數機率分布。
* **功能範圍**：
  1. **Python 資料前處理 (`01_preprocess.py`)**：時間特徵萃取（星期幾 `0~6`、小時 `0~23`）與氣象缺漏值插補（氣溫/濕度採時間序列線性插值，降雨量採前向填補）。
  2. **R 語言統計建模 (`02_poisson_model.R`)**：建立對數連結函數之卜瓦松迴歸模型，輸出顯著性檢定摘要（`model_summary.txt`）與模型係數（`model_params.json`）。
  3. **互動式網頁應用 (`index.html` / `G01/index.html`)**：支援查詢特定條件下之截斷卜瓦松機率分布（/bin/zsh \sim 62$ 柱）、有車可借機率 (X \ge 1)$ 與有位可還機率 (Y \ge 1)$，並串接即時車況顯示。
* **團隊分工與責任（G01）**：
  * 資料蒐集、即時與歷史資料整理、系統整合與 GitHub 版本管理：陳柏縉（學號：114304051）
  * Python 前處理管線、R 語言卜瓦松迴歸建模與前端互動式網頁設計：第 1 組（G01）全體成員共同協作
* **示範入口**：
  * 線上互動網頁（GitHub Pages）：`https://chenbojin650-sketch.github.io/115-1-StatSoft-ubike/`（或 `/G01/`）
  * 本地端直接開啟：雙擊根目錄 `index.html` 或 `G01/index.html` 即可於瀏覽器執行。
* **資料來源與授權聲明**：
  * **資料來源**：臺北市政府資料大平台（YouBike 2.0 臺北市公共自行車即時資訊）與交通部中央氣象署開放資料平臺（文山自動氣象站觀測資料），採政府資料開放授權條款第 1 版（OGDL-Taiwan-1.0）取得。
  * **程式碼授權**：本專題程式碼採用 MIT License 授權，僅供學術研究與課程展示使用；引用或重製請標註來源。

---

## 2. 作業系統、環境建立與執行順序

### 軟硬體與版本環境
* **測試作業系統**：macOS (Apple Silicon) / Windows 10/11 皆可執行
* **Python 版本**：Python 3.9 以上（鎖定套件見 `requirements.txt`）
* **R 版本**：R 4.2 以上（完整版本與套件明細見 `G01/repro/sessionInfo.txt`）

### 環境建立方式（請勿上傳 `.venv` 至 GitHub）
```bash
# 1. 建立並啟動 Python 虛擬環境
python3 -m venv .venv
source .venv/bin/activate        # Windows 請改用：.venv\Scripts\activate

# 2. 安裝版本鎖定之 Python 套件
pip install -r requirements.txt

# 3. 安裝 R 語言必要套件（若尚未安裝 jsonlite；若有使用 renv 可執行 renv::restore()）
Rscript -e 'if (!require("jsonlite")) install.packages("jsonlite", repos="https://cloud.r-project.org")'
```

### 專案目錄與執行順序
```text
115-1-StatSoft-ubike/
├── index.html                        # 網頁主入口（GitHub Pages 根目錄）
├── README.md                         # 本專題可重現分析說明文件
├── requirements.txt                  # Python 套件版本鎖定檔
├── .gitignore                        # 排除 .venv、.env 與暫存檔
├── 01_preprocess.py                  # Python 前處理腳本（根目錄副本）
├── youbike_nccu_realtime_cleaned.csv # 清理後觀測資料集（根目錄副本）
└── G01/
    ├── index.html                    # 第 1 組互動式網頁主檔
    └── repro/                        # 【可重現分析核心工作區】
        ├── 01_preprocess.py          # 步驟 1：Python 特徵工程與缺漏值插補
        ├── 02_poisson_model.R        # 步驟 2：R 語言卜瓦松迴歸建模與係數匯出
        ├── youbike_nccu_realtime_cleaned.csv # 原始整合資料快照（4,928 筆）
        ├── nccu_model_ready.csv      # 產出 1：無缺漏建模資料表
        ├── model_params.json         # 產出 2：匯出給網頁之 GLM 迴歸係數
        ├── model_summary.txt         # 產出 3：R 模型係數與 p-value 檢定摘要
        ├── sessionInfo.txt           # R 語言執行環境與套件版本快照
        └── code_artifact.md          # G01 可重現分析技術筆記
```

---

## 3. 最小示例、預期輸出與數值容差

切換至可重現工作區 `G01/repro/` 依序執行以下兩道指令（全流程總執行時間約 **1.5 秒**）：

```bash
cd G01/repro
python 01_preprocess.py
Rscript 02_poisson_model.R
```

* **輸入資料快照**：`youbike_nccu_realtime_cleaned.csv`（共 4,928 筆觀測，收集期間：2026/12/04～2026/12/11，檔案 SHA-256 雜湊值：`fc15aca1053dbd658a759c510ba042f55402218ceb67b2c7b4809200b19d06fa`）。
* **預期終端機與檔案輸出**：
  1. `01_preprocess.py` 輸出 `nccu_model_ready.csv`（4,928 列 × 8 欄，`isnull().sum().sum() == 0`）。
  2. `02_poisson_model.R` 輸出 `model_summary.txt` 與 `model_params.json`（截距項 `rent.intercept` 約為 `2.75` 左右，係數數值容差範圍 $< 10^{-6}$）。
* **路徑與亂數說明**：所有腳本皆採用專案相對路徑讀寫，無硬編碼本機絕對路徑；本模型採用確定性最大概似估計（IWLS 演算法），無隨機抽樣誤差，跨平台重跑結果完全一致。

---

## 4. 完整重跑方式與離線備援機制

* **確定性離線重跑**：`01_preprocess.py` 與 `02_poisson_model.R` 皆直接讀取隨附於倉庫內之 `youbike_nccu_realtime_cleaned.csv`（4,928 筆完整觀測快照），**執行統計建模時無需連網或申請 API 金鑰**，無呼叫次數與成本限制。
* **網頁端即時 API 離線備援**：網頁 `index.html` 內建之預測計算器已將 R 匯出之 `model_params.json` 係數內嵌於前端 JavaScript 運算引擎中；即使在無網路或臺北市政府即時 API 維護期間，情境機率預測功能仍可 100% 離線正常運作。

---

## 5. 已知問題、測試方法與公開前檢查

* **已知問題與限制**：觀測期間（12 月初）強降雨樣本較少，極端暴雨情境下之邊際效應係數推估外推誤差較大；此外，全站 62 柱上限採用截斷卜瓦松分布（Truncated Poisson）處理右尾邊界機率。
* **公開前安全與版本檢查**：
  * 已設定 `.gitignore` 排除 `.venv/`、`.env` 與系統暫存檔，並檢查 Git 歷史確認未包含任何 API 金鑰或個人隱私資料。
* **獨立重跑驗收紀錄**：
  * 測試日期：2026-12-15
  * 測試環境：macOS (Apple Silicon) / Python 3.x / R 4.x
  * 驗收結果：由 `G01/repro` 目錄依序執行 `python 01_preprocess.py` 與 `Rscript 02_poisson_model.R`，成功重現 `nccu_model_ready.csv`、`model_params.json` 與 `model_summary.txt`，數值與摘要完全一致。
