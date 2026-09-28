# 已知問題

## 所有瀏覽器
* 無法擷取擴充套件商店及部分瀏覽器供應商相關網站中的頁面，基於安全限制。（詳見[此問題](./FAQ-(zh_TW)#為什麼擷取-chrome-線上應用程式商店或-firefox-附加元件站的頁面總是發生錯誤)）
* 如果網頁含有無效的 HTML（通常是因腳本產生所致），擷取的頁面開啟後可能會發生變形。詳見[此問題](https://github.com/danny0838/webscrapbook/issues/285)。
* 如果文件 `<base>` 元素的 `href` 特性值在資源載入後更動，則無法擷取該資源的實際內容。
* 無法擷取以 `<object>` 或 `<embed>` 元素嵌入網頁的目前內容（會自動退行為擷取原貌）。
* 無法擷取 `data:` 協定的框架頁的目前內容（會自動退行為擷取原貌）。詳見 [Chromium](https://issues.chromium.org/issues/40443085) 及 [Firefox](https://bugzilla.mozilla.org/show_bug.cgi?id=1475831) 的相關問題回報。
* 無法擷取基於跨網站資料繪製的畫布（canvas）的影像內容，基於[安全限制](https://developer.mozilla.org/en-US/docs/Web/HTML/CORS_enabled_image)。
* 一些以較複雜技術繪製的畫布在緩衝區清除後無法完整擷取其影像內容。
* 無法擷取串流視訊的內容（通常是網址開頭為 `blob:` 的 `<video>` 元素）。
* 網頁以 CSS 變數間接引用字體或 CSS 動畫時，設定 `擷取現用` 可能無法擷取到某些被引用的字體或樣式圖片。詳見[此問題](https://github.com/danny0838/webscrapbook/issues/145)。
* 即使設定了儲存腳本，由於環境改變，擷取頁面中的腳本可能無法如原網站運作。（詳見[此問題](./FAQ-(zh_TW)#擷取選項勾選了腳本但儲存的腳本無法運作)）
* 無法擷取腳本動態載入後撤除的二進位物件（blob）內容。
* 無法擷取腳本動態載入的字體。
* 無法擷取由其他擴充套件掛載的內部樣式表，這可能導致如擋廣告套件隱藏的廣告在擷取後仍會顯示。
* 選取影子物件中的元素時，擷取選取範圍會擴大至最外層的影子宿主元素。
* 儲存擷取資料至剪貼簿資料夾時，只能指定瀏覽器預設下載資料夾以下的路徑。（詳見[此問題](./FAQ-(zh_TW)#如何設定把擷取資料儲存至預設下載資料夾以外的資料夾)）
* 無法擷取網頁編輯器擦除內容的相關資源。
* 網頁編輯器的還原及還原擦除功能無法在框架頁或其外層元素被移除後可靠地還原框架頁内容。
* 批註工具無法作用於影子物件（shadow DOM）內部。
* 封存頁面檢視器開啟的封存頁面無法執行任何腳本，基於安全限制。

## Google Chrome（或多數 Chromium 系瀏覽器）
* 儲存擷取資料為單一 HTML 時，前往資源檔案的超連結或重導向（可能因擷取檔案或擷取超連結設定產生）會被瀏覽器基於安全限制封鎖。（可用右鍵另開新分頁或複製連結於網址列貼上繞過）
* 儲存擷取資料至剪貼簿資料夾時，若瀏覽器設定勾選 `下載每個檔案前先詢問儲存位置` 時，每個待儲存的檔案都會跳出確認儲存路徑的視窗。[此問題](https://issues.chromium.org/issues/41133685)於 2014 年即有人提出，開發者認為這是合理行為而未打算修正。（不適用 Microsoft Edge）
* 儲存擷取資料至剪貼簿資料夾並擷取無痕視窗的頁面時，每個待儲存的檔案都會跳出確認儲存路徑的視窗，除非設定 [`PromptForDownloadLocation`](https://chromeenterprise.google/intl/en_us/policies/#PromptForDownloadLocation) 企業政策。詳見[此問題](https://issues.chromium.org/issues/40938281)。（對於 Google Chrome ≥ 118）
* 儲存擷取資料至剪貼簿資料夾時，瀏覽器可能把某些檔案（如 `*.js`、`*.exe`）視為不安全而攔截，必須個別確認允許才能下載。
* 儲存擷取資料至剪貼簿資料夾時，部分字元可能被瀏覽器強制替換（如 `%` 會被強制替換為 `_`）。
* 選取影子物件中的元素時，擷取選取範圍無法運作。
* 無法用鍵盤快速鍵開啟側欄。詳見[此問題回報](https://issues.chromium.org/issues/40929586)。

### Kiwi Browser（或 Android 上的 Chromium 系瀏覽器）
* 在 `儲存擷取資料至:` 設定為 `剪貼簿資料夾` 且 `儲存擷取資料為:` 設定為 `資料夾` 時會發生下載錯誤，因為瀏覽器不支援在預設下載目錄下建立子資料夾。

## Firefox（或多數 Firefox 系瀏覽器）
* 無法擷取沙盒化框架頁（`<iframe sandbox="...">`）的內容（會自動退行為擷取原貌）。詳見[此問題回報](https://bugzilla.mozilla.org/show_bug.cgi?id=1411641)。（對於 Firefox < 128）
* 無法擷取以 `file:` 協定開啟的網頁。詳見[此問題回報](https://bugzilla.mozilla.org/show_bug.cgi?id=1246236)。
* 封存頁面檢視器無法檢視以 `file:` 協定開啟的網頁封存檔。
* 搜尋頁面的剪貼簿切換欄位在 Windows 10 系統下可能發生顯示異常。詳見[此問題回報](https://bugzilla.mozilla.org/show_bug.cgi?id=1667929)。

### Firefox for Android
* 無法正常擷取隱私分頁，因為擴充套件無法建立隱私分頁。詳見[此問題回報](https://bugzilla.mozilla.org/show_bug.cgi?id=1372178)。
* 在 `儲存擷取資料至:` 設定為 `剪貼簿資料夾` 時無法完成下載，因為瀏覽器不支援 [`downloads`](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/API/downloads#browser_compatibility) API。（對於 Firefox for Android ≥ 79）
