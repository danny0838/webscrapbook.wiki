# WebScrapBook 與 ScrapBook X 的差異

以下簡介 WebScrapBook (0.70.0) 及前作 [ScrapBook X](https://github.com/danny0838/firefox-scrapbook) (1.14.7) 的主要功能差異。

## 改良
* **跨平台支援**：除 Firefox 桌面版以外，亦支援 Chromium 系瀏覽器及行動瀏覽器（Firefox for Android、Kiwi browser、Yandex browser 等）。加入的註記在多數瀏覽器，包括行動瀏覽器及未安裝網頁剪貼簿的瀏覽器，皆可正常瀏覽。瀏覽器不須特殊設定即可在本機使用靜態網頁的全文檢索功能。

* **遠端存取**：後端伺服器經適當設定後，可從多部機器遠端存取剪貼簿。

* **多分頁擷取**：可選取多個分頁一次擷取。

* **更多客製化擷取功能**：圖片、多媒體、樣式表等元素支援連結、移除、儲存使用、儲存現用等更多種擷取方式。支援對樣式圖片、最愛圖示、畫布、EMBED、OBJECT 元素、影子物件等的擷取設定。支援用擷取助手預先處理擷取頁面。

* **更靈活的儲存格式及架構**：擷取網頁的 ID 改為基於 UTC 時間，不同時區的擷取資料可彼此合併而不致衝突。擷取的網頁可儲存為不同形式的檔名，例如日期時間、網頁標題、來源網域、UUID，也能儲存到子資料夾。網頁可儲存為 ZIP 壓縮格式（HTZ、MAFF）或單一 HTML 格式。

* **更靈活的剪貼簿**：剪貼簿目錄樹中的項目可歸至多個項目之下。剪貼簿刪除的項目會放到回收筒，保障資料安全。支援跨剪貼簿的項目定位及全文搜尋。

## 限制
* 相較於 ScrapBook X 使用的 XUL/XPCOM 框架，WebScrapBook 使用的 WebExtension 瀏覽器擴充框架限制較多，有些功能瀏覽器不支援，必須依賴 PyWebScrapBook 架設後端伺服器，因而效能較差，例如組織及管理剪貼簿。

* 技術上可實做，但目前尚未完成的功能：
  * 深層擷取
  * 重新擷取
  * 項目匯出匯入
  * 項目排序
  * 複製項目資料（CopyPageInfo 附加元件）
  * 自動擷取（AutoSave 附加元件）
  * 轉檔（File Converter 附加元件）

## 相容性
ScrapBook X 擷取的資料可[匯入](./FAQ-(zh_TW)#%E6%88%91%E8%83%BD%E5%9C%A8%E7%B6%B2%E9%A0%81%E5%89%AA%E8%B2%BC%E7%B0%BF%E4%BD%BF%E7%94%A8%E5%82%B3%E7%B5%B1-scrapbook-x-%E5%BB%BA%E7%AB%8B%E7%9A%84%E5%89%AA%E8%B2%BC%E7%B0%BF%E5%97%8E) WebScrapBook 使用。WebScrapBook 擷取的資料無法直接用於 ScrapBook X，需要一些格式轉換。目前只能手工轉換，未來可能會實做自動化轉檔程式或相容舊版 ScrapBook X 模式。
