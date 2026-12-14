# ==============================================================================
# 115-1 程式設計與統計軟體期末專題 - 第 1 組 (G01)
# 檔案名稱：02_poisson_model.R
# 功能說明：讀取 Python 前處理後之政大站資料，建立卜瓦松迴歸模型並匯出參數供網頁使用
# 輸入檔案：nccu_model_ready.csv
# 輸出檔案：model_params.json、model_summary.txt
# ==============================================================================

# 若尚未安裝 jsonlite 套件，請先執行：install.packages("jsonlite")
library(jsonlite)

# 1. 讀取 Python 產出之乾淨資料集並設定類別變數基準組 (週一=0, 凌晨0點=0)
df <- read.csv("nccu_model_ready.csv")
df$day_of_week <- factor(df$day_of_week, levels = 0:6)
df$hour <- factor(df$hour, levels = 0:23)

# 2. 建立卜瓦松迴歸模型 (Poisson GLM, Log-link)
fit_rent <- glm(
  available_rent_bikes ~ day_of_week + hour + air_temp_c + rel_humidity + precipitation_mm,
  data = df,
  family = poisson(link = "log")
)

fit_return <- glm(
  available_return_bikes ~ day_of_week + hour + air_temp_c + rel_humidity + precipitation_mm,
  data = df,
  family = poisson(link = "log")
)

# 3. 輸出模型摘要與係數顯著性檢定結果 (供書面報告引用與查核)
cat("=== 可借車輛數 (available_rent_bikes) 卜瓦松迴歸結果 ===\n")
print(summary(fit_rent))

cat("\n=== 可還空位數 (available_return_bikes) 卜瓦松迴歸結果 ===\n")
print(summary(fit_return))

sink("model_summary.txt")
cat("=== 可借車輛數 (available_rent_bikes) 卜瓦松迴歸摘要 ===\n")
print(summary(fit_rent))
cat("\n=== 可還空位數 (available_return_bikes) 卜瓦松迴歸摘要 ===\n")
print(summary(fit_return))
sink()

# 4. 整理並匯出模型係數為 JSON 檔，供網頁前端計算截斷卜瓦松機率分布 (0~62 柱)
extract_params <- function(model) {
  cf <- coef(model)
  
  weekday_coef <- setNames(as.list(rep(0, 7)), as.character(0:6))
  for (d in 1:6) {
    nm <- paste0("day_of_week", d)
    if (nm %in% names(cf)) weekday_coef[[as.character(d)]] <- unname(cf[nm])
  }
  
  hour_coef <- setNames(as.list(rep(0, 24)), as.character(0:23))
  for (h in 1:23) {
    nm <- paste0("hour", h)
    if (nm %in% names(cf)) hour_coef[[as.character(h)]] <- unname(cf[nm])
  }
  
  list(
    intercept = unname(cf["(Intercept)"]),
    weekday = weekday_coef,
    hour = hour_coef,
    air_temp_c = unname(cf["air_temp_c"]),
    rel_humidity = unname(cf["rel_humidity"]),
    precipitation_mm = unname(cf["precipitation_mm"])
  )
}

params_out <- list(
  rent = extract_params(fit_rent),
  return = extract_params(fit_return)
)

write_json(params_out, "model_params.json", auto_unbox = TRUE, pretty = TRUE)
cat("\nR 語言建模與參數匯出完成！已產生 model_params.json 與 model_summary.txt\n")
