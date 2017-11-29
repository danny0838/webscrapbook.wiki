# 匯入 ScrapBook X 資料

Web ScrapBook 內建的[站台索引器]((zh-tw)Indexer)支援讀取 ScrapBook X 資料夾的後設資料，因此只須進入站台索引器，選擇 ScrapBook X 資料夾，即可為其建立索引，之後到生成的 `tree/map.html` 或 `tree/frame.html` 頁面即可檢視原來的 ScrapBook X 資料樹。

完成索引後，建議刪除 ScrapBook X 產生的設定資料，尤其是主資料夾下的 `scrapbook.rdf`，以免日後再次建立索引時因讀到舊設定值造成混亂。

## 參考操作流程
1. 將 ScrapBook X 資料夾複製到想要的新位置。（Web ScrapBook 不須依賴原路徑；同時也是做備份以防萬一）
1. 進入複製的 ScrapBook X 資料夾，刪除 `data/`、`icon/`、`scrapbook.rdf`（、及其他自建檔案） 以外的所有檔案和資料夾。`backup/`、`sitemap.xsl`、`note_template.html`、`notex_template.html`、`multibook.txt`、`folders.txt` 對 Web ScrapBook 沒有作用，可以刪除，也可以保留供日後參考。
1. 進入站台索引器（工具列按鈕 > [建立站台索引]）。
1. 把複製的  ScrapBook X 資料夾拖放入站台索引器的分頁，等待索引完成。
1. 把產生的 ZIP 檔中的檔案解壓縮放回複製的 ScrapBook X 資料夾。
1. 進入複製的 ScrapBook X 資料夾，開啟 `tree/map.html` 或 `tree/frame.html` 檢查能否看到原來的 ScrapBook X 資料樹。如果可以即大工告成。
1. 可刪除 `scrapbook.rdf`，也可以把 `map.html` 或 `frame.html` 加到瀏覽器書籤以便日後使用。
