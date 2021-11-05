# 網頁剪貼簿簡介
網頁剪貼簿 (WebScrapBook) 可以忠實擷取網頁內容，支援多種儲存格式與客製化設定，還可以對擷取的資料做檢索、組織、加註、編輯。本擴充套件繼承自 Firefox 舊版附加元件 [ScrapBook X](https://github.com/danny0838/firefox-scrapbook)。

## 功能特色
1. **忠實擷取**：可將瀏覽器顯示的網頁擷取儲存而不遺失微小細節。一些重要的元資料如來源網址及擷取時間亦皆如實記錄。
2. **客製擷取**：網頁剪貼簿可擷取選取的網頁範圍、擷取網頁原貌（未經頁面腳本處理）、或把網頁擷取為書籤。亦可自訂如何處理網頁中的圖片、音訊、視訊、字體、框架頁、樣式表、腳本等資源。網頁可儲存為資料夾、ZIP 封存檔案（HTZ 或 MAFF），或單一 HTML 檔案。
3. **編輯網頁**：網頁可在擷取前或擷取後加以標示、加註、或編輯。
4. **管理資料**：可在瀏覽器側邊欄用一或多本剪貼簿以階層化樹狀結構組織擷取的網頁。也可以建立和管理 HTML 或 markdown 格式的筆記頁面。(*)
5. **全文搜尋**：每本剪貼簿可個別建立索引，用各種方式搜尋資料（如標題、全文、評註、來源網址、建立時間、修改時間等）。(*)
6. **遠端存取**：可架設後端伺服器託管擷取的資料，以便在其他機器閱讀或編輯。剪貼簿亦可建立靜態索引，發佈為靜態網站。(*)
7. **行動支援**：網頁剪貼簿支援行動瀏覽器，例如 Firefox for Android 和 Kiwi Browser，可在手機或平板電腦擷取及編輯網頁。
8. **舊版 ScrapBook 支援**：[舊版附加元件 ScrapBook 或 ScrapBook X](https://github.com/danny0838/firefox-scrapbook) 建立的剪貼簿可[轉換為網頁剪貼簿相容格式](./Diffs-(zh_TW)#%E7%9B%B8%E5%AE%B9%E6%80%A7)使用。(*)

* 打星號項目全部或部分功能需要搭配後端伺服器才能運作，後端伺服器可用 [PyWebScrapBook](https://pypi.org/project/webscrapbook/) 架設。
* HTZ 或 MAFF 封存檔案可用內建的封存網頁檢視器檢視，安裝 PyWebScrapBook 或其他輔助工具開啟，或解壓縮後開啟入口頁面檢視。

## 安裝
本套件支援 Chromium 系瀏覽器（[Google Chrome](https://chrome.google.com/webstore/detail/web-scrapbook/oegnpmiddfljlloiklpkeelagaeejfai)、[Edge](https://microsoftedge.microsoft.com/addons/detail/lodlipoddpmffbngkadebncbbidnambc)、Opera、Vivaldi、Brave 等），以及 Firefox 系瀏覽器（[Firefox 桌面版及 Android 版](https://addons.mozilla.org/firefox/addon/webscrapbook)、Tor 瀏覽器等）。至相應的瀏覽器商店下載安裝本套件即可使用。

手機上已知支援安裝本套件的瀏覽器：
* Android：Firefox for Android、Kiwi Browser
* iOS：無

> **Firefox for Android**: 79 以後的版本大幅更動了瀏覽器架構，需要[較複雜的方式](https://blog.mozilla.org/addons/2020/09/29/expanded-extension-support-in-firefox-for-android-nightly/)才能安裝本套件，且部分功能無法運作。目前可考慮下載舊版（如 68 版）使用。

### 從原始碼安裝
對於支援的瀏覽器，可以從原始碼安裝本套件。

#### 從原始碼產生安裝檔
1. 從本版本庫下載最新版本的原始碼打包，並解壓縮。
2. 進入解壓縮的主目錄，執行 `build/pack.cmd` (Windows) 或 `build/pack.sh` (POSIX/Linux)。
3. 執行後會產生安裝檔 `dist/WebScrapBook.zip`（用於 Chromium）和 `dist/WebScrapBook.xpi`（用於 Firefox），可用於安裝。

#### 在 Chromium 系瀏覽器安裝
1. 確認瀏覽器支援從安裝包安裝
   * 已知有支援：Chrome、Edge、Brave、Kiwi
2. 進入擴充功能管理頁面。
3. 勾選 `開發人員模式`。
4. 在擴充功能管理頁面載入前面章節產生的 `.zip` 安裝檔（用 `載入封裝檔` 之類的按鈕，或拖放安裝檔至管理頁面）。

#### 在 Firefox 系瀏覽器安裝
1. 確認瀏覽器支援安裝未簽署的附加元件。（詳參[此文件](https://wiki.mozilla.org/Add-ons/Extension_Signing)。）
   * 已知不支援的：Firefox Release、Firefox Beta
   * 已知支援的：Firefox ESR、Firefox Nightly、Firefox Developer Edition、Waterfox、Tor Browser
2. 將瀏覽器設定值 `xpinstall.signatures.required` 設為 `false`。（可在網址欄輸入 `about:config` 進入設定值管理頁面。）
3. 載入前面章節產生的 `.xpi` 安裝檔（用附加元件管理頁面的 `從檔案安裝附加元件` 指令，或從主選單的 `檔案 > 開啟檔案` 開啟安裝檔，或把檔案拖放到分頁列表）。
