PORT ?= 8080

.PHONY: convert serve open clean help

help: ## 顯示所有可用指令
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  make %-10s %s\n", $$1, $$2}'

convert: ## 將 words.xlsx 轉換為 words.json
	python3 convert.py

serve: ## 啟動本機預覽伺服器 (預設 port 8080，可用 make serve PORT=9000 指定)
	python3 -m http.server $(PORT)

open: ## 用瀏覽器開啟 index.html
	open index.html

clean: ## 刪除產生的 words.json
	rm -f words.json
