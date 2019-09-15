# 網頁剪貼簿簡介
網頁剪貼簿 (WebScrapBook) 可以忠實地擷取網頁內容，並支援多種儲存格式與客製化設定。本擴充套件繼承自 Firefox 傳統附加元件 [ScrapBook X](https://github.com/danny0838/firefox-scrapbook)。

## 功能特色
1. **忠實擷取網頁**：可將瀏覽器顯示的網頁擷取儲存而不遺失微小細節。一些重要的元資料如來源網址及擷取時間亦皆如實記錄。
2. **客製化擷取**：網頁剪貼簿可擷取選取的網頁範圍、擷取網頁原貌（未經頁面腳本處理）、或把網頁擷取為書籤。亦可自訂如何處理網頁中的圖片、音訊、視訊、字體、框架頁、樣式表、腳本等資源。網頁可儲存為資料夾、ZIP 壓縮的封存檔案（HTZ 或 MAFF），或單一 HTML 檔案。
3. **管理擷取頁面**：可在瀏覽器側邊欄用一或多本剪貼簿以階層化樹狀結構組織擷取的網頁。每本剪貼簿尚可個別建立索引，以備未來用各種方式搜尋（可組合全文關鍵詞、標題、自訂評註、來源網址等元資訊搜尋）。(*)
4. **編輯網頁**：可在擷取前先編輯網頁，亦可編輯擷取後的網頁並儲存回系統。(*)
6. **隨處存取**：可架設後端伺服器託管擷取的網頁，以便從多部機器上存取你的剪貼簿。亦可為剪貼簿建立靜態索引，以便發佈到不支援動態網頁的伺服器。(*)
7. **匯入傳統 ScrapBook 的資料**：可匯入傳統火狐附加元件 ScrapBook 擷取的資料供後續使用。

* 打星號項目全部或部分功能需要搭配架設後端伺服器才能運作，可用[PyWebScrapBook](https://pypi.org/project/webscrapbook/)架設。
* HTZ 或 MAFF 封存檔案可用內建的封存網頁檢視器檢視，用 PyWebScrapBook 或其他輔助工具開啟，或解壓縮後開啟入口頁面檢視。

## 安裝
* 本套件支援 Chromium 系列瀏覽器（Google Chrome、Opera、Vivaldi、等），以及 Firefox 桌面版及 Android 版。
* 下載：[Google Chrome 版](https://chrome.google.com/webstore/detail/web-scrapbook/oegnpmiddfljlloiklpkeelagaeejfai)、[Firefox 版](https://addons.mozilla.org/firefox/addon/webscrapbook)
