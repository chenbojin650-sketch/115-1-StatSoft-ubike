# -*- coding: utf-8 -*-
"""
115-1 程式設計與統計軟體期末專題 - 第 1 組 (G01)
檔案名稱：01_preprocess.py
功能說明：讀取國立政治大學 YouBike 與文山氣象觀測資料，進行時間特徵轉換與氣象缺漏值插補。
輸入檔案：youbike_nccu_realtime_cleaned.csv (4,928 筆)
輸出檔案：nccu_model_ready.csv (供 02_poisson_model.R 建模使用)
"""

import pandas as pd


def main():
    # 1. 讀取本組蒐集整合之政大站觀測資料（共 4,928 筆，總車柱固定為 62 柱）
    input_file = "youbike_nccu_realtime_cleaned.csv"
    df = pd.read_csv(input_file)
    print(f"成功讀取 {input_file}，原始資料筆數：{len(df)} 筆")

    # 2. 依日期 (12/4 ~ 12/11) 與觀測時間轉換星期幾 (0=週一 ~ 6=週日) 與小時 (0~23)
    dt = pd.to_datetime("2026/" + df["weekday"].astype(str) + " " + df["record_time"].astype(str))
    df["day_of_week"] = dt.dt.dayofweek
    df["hour"] = dt.dt.hour

    # 3. 依時間排序並處理氣象缺漏值 (NaN)：
    #    - 氣溫與相對濕度具連續變化特性，採時間序列線性插值 (Linear Interpolation)
    #    - 降雨量具離散事件特性，採前向填補 (Forward Fill)
    df = df.sort_values(["weekday", "record_time"]).reset_index(drop=True)
    df["air_temp_c"] = df["air_temp_c"].interpolate(method="linear").bfill()
    df["rel_humidity"] = df["rel_humidity"].interpolate(method="linear").bfill()
    df["precipitation_mm"] = df["precipitation_mm"].ffill().fillna(0.0)

    # 4. 確認無任何剩餘缺漏值並輸出清理完成之分析資料表
    cols = [
        "day_of_week",
        "hour",
        "total_slots",
        "available_rent_bikes",
        "available_return_bikes",
        "air_temp_c",
        "rel_humidity",
        "precipitation_mm",
    ]
    out_df = df[cols]
    assert out_df.isnull().sum().sum() == 0, "錯誤：輸出資料仍包含缺漏值！"

    output_file = "nccu_model_ready.csv"
    out_df.to_csv(output_file, index=False, encoding="utf-8-sig")
    print(f"Python 前處理完成！已輸出 {output_file}（共 {len(out_df)} 筆，無缺漏值）。")


if __name__ == "__main__":
    main()
