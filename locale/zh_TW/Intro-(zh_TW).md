# 網頁剪貼簿簡介
網頁剪貼簿 (WebScrapBook) 可以忠實擷取網頁內容，支援多種儲存格式與客製化設定，還可以對擷取的資料做檢索、組織、加註、編輯。本擴充套件繼承自 Firefox 傳統附加元件 [ScrapBook X](https://github.com/danny0838/firefox-scrapbook)。

## 功能特色
1. **忠實擷取**：可將瀏覽器顯示的網頁擷取儲存而不遺失微小細節。一些重要的元資料如來源網址及擷取時間亦皆如實記錄。
2. **客製擷取**：網頁剪貼簿可擷取選取的網頁範圍、擷取網頁原貌（未經頁面腳本處理）、或把網頁擷取為書籤。亦可自訂如何處理網頁中的圖片、音訊、視訊、字體、框架頁、樣式表、腳本等資源。網頁可儲存為資料夾、ZIP 封存檔案（HTZ 或 MAFF），或單一 HTML 檔案。
3. **管理資料**：可在瀏覽器側邊欄用一或多本剪貼簿以階層化樹狀結構組織擷取的網頁。每本剪貼簿尚可個別建立索引，以備未來用各種方式搜尋（可組合全文關鍵詞、標題、自訂評註、來源網址等元資訊搜尋）。(*)
4. **編輯網頁**：網頁可在擷取前或擷取後加以標示、加註、或編輯。也可以建立和管理 HTML 或 markdown 格式的筆記頁面。(*)
5. **遠端存取**：可架設後端伺服器託管擷取的資料，以便從其他機器閱讀或編輯。亦可為剪貼簿建立靜態索引，以便發佈到不支援動態網頁的伺服器。(*)
6. **行動支援**：網頁剪貼簿支援行動瀏覽器，例如 Firefox for Android 和 Kiwi Browser，可在手機或平板電腦擷取及編輯網頁。
7. **傳統 ScrapBook 支援**：[傳統 ScrapBook 或 ScrapBook X](https://github.com/danny0838/firefox-scrapbook) 建立的剪貼簿可[轉換為網頁剪貼簿相容格式](./FAQ-(zh_TW)#%E6%88%91%E8%83%BD%E5%9C%A8%E7%B6%B2%E9%A0%81%E5%89%AA%E8%B2%BC%E7%B0%BF%E4%BD%BF%E7%94%A8%E5%82%B3%E7%B5%B1-scrapbook-x-%E5%BB%BA%E7%AB%8B%E7%9A%84%E5%89%AA%E8%B2%BC%E7%B0%BF%E5%97%8E)使用。(*)

* 打星號項目全部或部分功能需要搭配後端伺服器才能運作，後端伺服器可用 [PyWebScrapBook](https://pypi.org/project/webscrapbook/) 架設。
* HTZ 或 MAFF 封存檔案可用內建的封存網頁檢視器檢視，用 PyWebScrapBook 或其他輔助工具開啟，或解壓縮後開啟入口頁面檢視。

## 安裝
* 本套件支援 Chromium 系列瀏覽器（[Google Chrome](https://chrome.google.com/webstore/detail/web-scrapbook/oegnpmiddfljlloiklpkeelagaeejfai)、[Edge](https://microsoftedge.microsoft.com/addons/detail/lodlipoddpmffbngkadebncbbidnambc)、Opera、Vivaldi 等），以及 [Firefox 桌面版及 Android 版](https://addons.mozilla.org/firefox/addon/webscrapbook)。至相應瀏覽器商店下載安裝本套件即可使用。
