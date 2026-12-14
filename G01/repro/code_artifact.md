# 第 1 組（G01）可重現分析說明書（Reproducibility Guide）

本資料夾包含「政大 YouBike 智慧借還車機率預測系統」之觀測資料集、資料前處理程式與統計建模腳本，供同儕與教師重現本專題之分析結果。

## 1. 檔案清單與架構

* `youbike_nccu_realtime_cleaned.csv`：本組於 2026/12/04～2026/12/11 期間，整合臺北市交通局 YouBike 2.0 與中央氣象署觀測 API 所得之「國立政治大學」站點資料（共 4,928 筆，總車柱數 62 柱）。
* `01_preprocess.py`：Python 資料前處理腳本，負責時間特徵轉換（星期與小時）與氣象缺漏值插補。
* `02_poisson_model.R`：R 語言統計建模腳本，負責建立卜瓦松迴歸模型（Poisson GLM）、輸出顯著性檢定摘要並匯出參數檔。
* `nccu_model_ready.csv`：（執行 Python 腳本後自動生成）供 R 語言建模使用之無缺漏分析資料表。
* `model_params.json`：（執行 R 腳本後自動生成）匯出給前端網頁 `index.htm` 計算截斷卜瓦松機率分布之迴歸係數檔。

## 2. 執行環境需求

* **Python 環境：** Python 3.9 或以上版本，需安裝 `pandas` 套件（執行 `pip install pandas`）。
* **R 環境：** R 4.2 或以上版本，需安裝 `jsonlite` 套件（在 R 中執行 `install.packages("jsonlite")`）。

## 3. 重跑執行步驟

請開啟終端機（Terminal / CMD / RStudio Console），將工作目錄切換至本 `repro/` 資料夾後，依序執行以下兩支程式：

### 步驟一：執行 Python 資料前處理與插補

    python 01_preprocess.py

* **預期輸出：** 終端機顯示 `Python 前處理完成！已輸出 nccu_model_ready.csv（共 4928 筆，無缺漏值）。`，並於同層資料夾產生 `nccu_model_ready.csv`。

### 步驟二：執行 R 語言卜瓦松迴歸建模

    Rscript 02_poisson_model.R

* **預期輸出：** 終端機印出「可借車輛數」與「可還空位數」兩個卜瓦松迴歸模型之係數估計值、標準誤與 p-value 檢定結果，並於同層資料夾產生 `model_params.json` 與 `model_summary.txt`。

## 4. 雙語言銜接與方法摘要

1. **Python 端（資料工程）：** 針對原始觀測中約 370 筆因氣象站短暫連線中斷產生之氣溫與相對濕度缺漏，採用時間序列線性插值法（Linear Interpolation）補齊；針對 27 筆降雨量單點缺漏，採用前向填補法（Forward Fill）延用前一刻觀測狀態。
2. **R 語言端（統計推論）：** 讀取補值後資料，以星期幾與小時作為虛擬變數（Dummy Variables），結合氣溫、相對濕度與時降雨量建立對數連結函數之卜瓦松迴歸（`glm(..., family = poisson(link = "log"))`），估計條件期望車輛數 $\lambda$ 並輸出 JSON 係數供網頁前端展開 $0 \sim 62$ 格之截斷卜瓦松機率分布。