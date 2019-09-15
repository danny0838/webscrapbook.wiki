# 側欄與後台伺服器

由於瀏覽器的安全限制，「開啟剪貼簿」的一些進階功能需要搭配後台伺服器才能運作。以下為簡易操作方法：

1. 安裝 [Python >= 3.5](https://www.python.org/) 及 [PyWebScrapBook 套件](https://pypi.org/project/webscrapbook/)。

2. 按[指示](https://pypi.org/project/webscrapbook/)架設後端伺服器，例如要為 `C:\Users\MyUserName\Downloads\WebScrapBook` 資料夾架設伺服器，則在命令列進入該目錄下後執行 `wsb config -ba`，之後再執行 `C:\Users\MyUserName\Downloads\WebScrapBook\.wsb\serve.py` 檔案即可啟動伺服器（請勿關閉彈出的視窗，除非你打算關閉伺服器）。

3. 進入 WebScrapBook 選項，將後端伺服器的網址設為 `http://localhost:8080/`。

4. 到工具列按鈕的下拉選單點擊 [開啟剪貼簿]，即可在側欄開啟及載入剪貼簿資料。

5. 可到工具列按鈕的下拉選單 > [建立站台索引] > [索引伺服器資料]，以便為之前擷取的頁面建立索引，之後在側欄左上方的剪貼簿列表選擇 [<重新整理>]，即可看到這些頁面。
