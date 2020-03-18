# Introduction to WebScrapBook
*WebScrapBook* is a browser extension that captures the web page faithfully with various archive formats and customizable configurations, for future retrieval, organization, annotation, and editing. This project inherits from legacy Firefox add-on [ScrapBook X](https://github.com/danny0838/firefox-scrapbook).

## Features
1. **Capture faithfully**: A web page shown in the browser can be captured without losing any subtle detail. Metadata such as source URL and timestamp are also recorded.
2. **Customizable capture**: WebScrapBook can save selected area in a page, save source page (before processed by scripts), or save page as a bookmark. How to capture images, audio, video, fonts, frames, styles, scripts, etc. are also customizable. A web page can be saved as a folder, a ZIP-based archive file (HTZ or MAFF), or a single HTML file.
3. **Organizable collections**: Captured pages can be organized in the browser sidebar using one or more "scrapbooks". A scrapbook holds a hierarchical tree structure to organize data items, and can be further indexed for a rich-feature search (using a combination of title, fulltext keywords, custom comment, source URL, or other metadata). (*)
4. **Page editing**: A web page can be highlighted, annotated, or edited before or after a capture. You can additionally create and manage notes using HTML or markdown format. (*)
5. **Remote access**: Captured data can be hosted with a central backend server and be read or edited from other devices. Alternatively, a static site index can be generated for a scrapbook, which can therefore be hosted on a shared web server that doesn't support dynamic web hosting. (*)
6. **Mobile support**: WebScrapBook supports Firefox for Android. You can capture and edit the web page from a mobile phone or tablet. (*)
7. **Legacy ScrapBook support**: Data collected via [legacy ScrapBook or ScrapBook X](https://github.com/danny0838/firefox-scrapbook) can be imported into WebScrapBook.

* All or partial functionality of a starred feature above requires a running collaborating backend server, which can be easily set up using [PyWebScrapBook](https://pypi.org/project/webscrapbook/).
* An HTZ or MAFF archive file can be viewed using the built-in archive page viewer, with PyWebScrapBook or other assistant tools, or by opening the index page after unzipping.

## Installation
* This extension is available for Chromium-based browsers (Google Chrome, Opera, Vivaldi, etc.), and Firefox for Desktop and Android.
* Download: [for Google Chrome](https://chrome.google.com/webstore/detail/web-scrapbook/oegnpmiddfljlloiklpkeelagaeejfai), [for Firefox](https://addons.mozilla.org/firefox/addon/webscrapbook)

## Four principal approaches
WebScrapBook provides various options and there are lots of ways using it. Below are four principal approaches to use it:

### 1. Independent files approach
This approach is to capture each web page as an independent file, and find and view them from the file manager.

* Set `Save captured data to:` to `File`.
* Set `Save captured data as:` to the desired saving format. `Single HTML` is generally most convenient. [Additional configuration](./View#open-directly-with-the-browser) is required to open archive files directly from the file manager if set to `HTZ package` or `MAFF package`.
* Optionally set `Filename to save:` to a desired default filename for the captured page, such as `%TITLE%`.

### 2. Directory approach
This approach is to store every web page under a specific directory, and find and view them from the file manager as the above one.

* Set `Save captured data to:` to `Scrapbook folder`.
* Set `Save captured data as:` to the desired saving format. `Single HTML` is generally most convenient, and `Folder` is also OK. [Additional configuration](./View#open-directly-with-the-browser) is required to open archive files directly from the file manager if set to `HTZ package` or `MAFF package`.
* Optionally set `Scrapbook folder:` to `WebScrapBook` (or other desired name), so that captured pages are put under `<default download folder>/WebScrapBook/` instead of default `<default download folder>/WebScrapBook/data/`.
  > Due to the security restriction of the browser, scrapbook can only be set to a subfolder of `<default download folder>`. You can create a symbolic link (or junction link in Windows) to specify a folder beyond it.
  >
  > For example, to save to `D:\ScrapBooks` when `<default download folder>` is `C:\User\Test\Downloads` in Windows, set `Scrapbook folder:` to `WebScrapBook` and create a junction link using below command in CMD:
  >
  > ```
  > MKLINK /J "C:\User\Test\Downloads\WebScrapBook" "D:\ScrapBooks"
  > ```
* Optionally set `Filename to save:` to a desired default filename for the captured page, such as `%TITLE%`, or `%YEAR%/%MONTH%/%TITLE%` if sorting files with time is desired.

### 3. Static site approach
This approach is to store every web page under a specific directory, generates a site index, and find and view them from the index page. In this way the scrapbook folder is a static site and can be accessed from local device or be synced to and hosted by a remote server for sharing.

* Set `Save captured data to:` to `Scrapbook folder`.
* Set `Save captured data as:` to `Folder`. (Others are not recommended.)
* Optionally set `Scrapbook folder:` to a desired path, but be sure to end with `/data` for the site indexer to work.
* Optionally set `Filename to save:` to a desired value, though default `%ID%` is most recommended.
* [Update the site index](./Indexer) after new pages are captured or metadata files are manually modified.

### 4. Browser sidebar approach
This approach requires setting up a backend server. Captured files will be directly saved to the backend server for a browser with WebScrapBook extension to access via the sidebar (`toolbar button > Open scrapbook`).

* Install [Python >= 3.5](https://www.python.org/) and [PyWebScrapBook package](https://pypi.org/project/webscrapbook/).
* Follow the [instruction](https://github.com/danny0838/PyWebScrapBook#host-a-scrapbook) to set up the backend server.
  > For example, to host `C:\Users\MyUserName\Downloads\WebScrapBook` as a scrapbook, change working directory to it in the command prompt and run `wsb config -ba` to generate config files. And `C:\Users\MyUserName\Downloads\WebScrapBook\.wsb\serve.py` can be run to start the server (do not close the prompted window unless you want to shutdown the server).
  > 
  > For more advanced configuration of the backend server, see [here](./Backend).
* Enter WebScrapBook options and set backend server address, user, and password. (Default to `http://localhost:8080/` and blank user and password.)
* Set `Save captured data to:` to `Backend server`.
* Set `Save captured data as:` to the desired saving format. `Folder` is generally most recommended, `HTZ package` or `MAFF package` can be used to save space and reduce file number, and `Single HTML` is not recommended. This only affects newly captured web pages, exist files are not affected, and data with different saving format may coexist without problem.
* Optionally set `Filename to save:` to a desired value, though default `%ID%` is most recommended.
* Start the backend server before usage, and then capture a web page or access captured data via the sidebar.
* You can optionally generate site index on the backend server (`toolbar button > Generate site index > Index for server`) for clients without WebScrapBook to view.
