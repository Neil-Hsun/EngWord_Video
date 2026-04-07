# EngWord Voice - 英文單字語音播放器

純靜態網頁的英文單字語音播放器，使用瀏覽器內建 Web Speech API 將單字唸出來，適合通勤或零碎時間學習英文。

## 功能特色

- **語音播放** — 英文 (`en-US`) 與中文 (`zh-TW`) 發音，播放流程：英文 → 停頓 → 中文
- **播放模式** — 英文 + 中文 / 只唸英文 / 只唸中文
- **重複次數** — 每個單字可重複唸 1 / 2 / 3 / 5 次
- **單字間隔** — 自動播放時可調整單字間停頓秒數（0.5 ~ 5 秒）
- **語速調整** — 0.5x ~ 1.5x
- **自動播放** — 開啟後自動依序播放所有單字
- **上一個 / 下一個** — 手動切換單字
- **深色主題** — 護眼設計，適合長時間使用
- **RWD** — 支援手機瀏覽器

## 檔案結構

```
EngWord_Voice/
├── index.html    # 主程式（HTML + CSS + JS 單一檔案）
├── words.xlsx    # 單字來源（Excel）
├── words.json    # 給網頁讀取的 JSON（由 xlsx 轉換產生）
├── convert.py    # xlsx → json 轉換腳本
├── Makefile      # 專案指令
└── README.md
```

## 快速開始

### 前置需求

- Python 3
- [openpyxl](https://pypi.org/project/openpyxl/)（`pip3 install openpyxl`）

### 使用方式

```bash
# 查看所有可用指令
make help

# 將 words.xlsx 轉換為 words.json
make convert

# 啟動本機預覽伺服器（預設 port 8080）
make serve

# 指定 port
make serve PORT=9000

# 直接用瀏覽器開啟
make open

# 刪除產生的 words.json
make clean
```

啟動伺服器後，瀏覽器開啟 `http://localhost:8080` 即可使用。

## 新增單字

編輯 `words.xlsx`，格式如下：

| en | zh |
|---|---|
| abandon | 放棄 |
| ability | 能力 |

- 第一列為標題（`en`、`zh`）
- 編輯完成後執行 `make convert` 產生新的 `words.json`

## 部署

GitHub Pages — 將 `index.html` 和 `words.json` 放在 repo 根目錄，啟用 GitHub Pages 即可運作。
