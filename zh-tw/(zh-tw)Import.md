# 匯入 ScrapBook X 資料

網頁剪貼簿內建的站台索引器支援讀取 ScrapBook X 資料夾的後設資料。因此只須進入站台索引器，選擇 ScrapBook X 資料夾，即可為其建立索引，之後用生成的 `tree/map.html` 或 `tree/frame.html` 頁面就能看到原來的 ScrapBook X 資料樹。

完成索引後，建議刪除原 ScrapBook X 產生的設定資料，即 `data`、`tree`，尤其是主資料夾下的 `scrapbook.rdf`，以免日後建立索引時因讀到舊設定值造成混亂。

參考操作流程如下：
1. 備份整個 ScrapBook X 資料夾。
1. 進入 ScrapBook X 資料夾，刪除 `data/`、`icon/`、`index.rdf`、`sitemap.xsl` 以外的所有檔案。
1. 進入站台索引器（工具列按鈕 > [建立站台索引]）。
1. 把 ScrapBook X 資料夾拖放入站台索引器的分頁，等待索引完成。
1. 把產生的 ZIP 檔中的檔案解壓放回 ScrapBook X 資料夾。
