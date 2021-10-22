# Basic usage

## Three principal approaches
WebScrapBook provides various options and there are lots of ways using it. Below are three principal approaches to use it:

### 1. Independent files approach
This mimics the native browser saving functionality and saves each captured page as an independent file. You can then find and view them from the file manager. You can specify the save path for each captured page if the browser is configured to ask saving path for each downloaded file.

* Set `Save captured data to:` to `File`.
* Set `Save captured data as:` to the desired saving format. `Single HTML` is generally most convenient. [Additional configuration](./View#open-directly-with-the-browser) is required to open archive files directly from the file manager if set to `HTZ package` or `MAFF package`.
* Optionally set `Filename to save:` to a desired default filename for the captured page, such as `%title%`.

### 2. Directory approach
This approach is to store every web page under the specified directory. You can then find and view them from the file manager like the previous one. This approach supports saving captured page as a folder, and can be configured to generate sub directories.

* Set `Save captured data to:` to `Scrapbook folder`.
* Set `Save captured data as:` to the desired saving format. `Folder` supports the most features and `Single HTML` is more convenient. [Additional configuration](./View#open-directly-with-the-browser) is required to open archive files directly from the file manager if set to `HTZ package` or `MAFF package`.
* Optionally set `Scrapbook folder:` to put the captured pages under another directory under `<default download folder>`.
* Optionally set `Filename to save:` to a desired default filename for the captured page, such as `%title%`, or `%create-Y%/%create-m%/%title%` if organizing files by time is desired.

### 3. Browser sidebar approach
This approach requires setting up a backend server. Captured files will be directly saved to the backend server for a browser with WebScrapBook extension to access via the sidebar (`toolbar button > Open scrapbook`).

* Install [Python](https://www.python.org/) and [PyWebScrapBook package](https://pypi.org/project/webscrapbook/).
* Follow the [instruction](https://github.com/danny0838/PyWebScrapBook#host-a-scrapbook) to set up the backend server.
  > For example, to host `C:\Users\MyUserName\Downloads\WebScrapBook` as a scrapbook, change working directory to it in the command prompt and run `wsb config -ba` to generate config files. And `C:\Users\MyUserName\Downloads\WebScrapBook\.wsb\serve.py` can be run to start the server (do not close the prompted window unless you want to shutdown the server).
  > 
  > For more advanced configuration of the backend server, see [here](./Backend).
* Enter WebScrapBook options and set `Address`, `User`, and `Password` of the `Backend server`. (Defaults to `http://localhost:8080/` and blank user and password if the backend server is not otherwise configured.)
* Set `Save captured data to:` to `Backend server`.
* Set `Save captured data as:` to the desired saving format. `Folder` is generally most recommended, and `HTZ package` or `MAFF package` can be used to save space and reduce file number. This only affects newly captured web pages, exist files are not affected, and data with different saving format may coexist without problem.
  > Although `Single HTML` is supported, it takes more space, cannot preserve certain complicated information, and certain advanced features are not supported, and thus is generally not recommended.
  >
  > PyWebScrapBook provides a `wsb convert` utility that can convert the file format on demand.
* Optionally set `Filename to save:` to a desired value, though default `%ID%` is most recommended to prevent a potential compatibility issue.
* Start the backend server before usage, and then capture a web page or access captured data via the sidebar.
  > To start the backend server automatically when the devise is booted or when the user logs in, add the starting file `.wsb/serve.py` to system service or something like the startup folder on Windows.
  >
  > To hide the command prompt of the backend server on Windows, rename `.wsb/serve.py` to `.wsb/serve.pyw`. To shut down the backend server after such configuration, use the task manager.
* You can optionally generate site index on the backend server (`toolbar button > Options > Run indexer`) for clients without WebScrapBook to view.


## Capture web page(s)

* Open a web page, wait until it's completely loaded, and then it can be captured.
  > NOTE: Some web page loads resources dynamically using scripts. You may need to scroll down the screen or do some operation to ensure wanted images or other content are loaded.

* Click the `toolbar button` (also called `browser action button`), and select `capture tab` from the dropdown list. A capture dialog will prompt and the capture will start. Data will be saved after the capture succeeded using the previously configured way (see above section for details).

* If there's a selection in the web page, `capture tab` will capture only the content in the selected area. Some browsers (such as Firefox) supports selecting multiple ranges via pressing Ctrl, and WebScrapBook will capture all the selected ranges.

* `Capture tab` captures the currently shown content in the screen (and the tab cannot be closed before the capture completes). `Capture tab (source)` captures the original web page HTML content before processed by scripts. `Capture tab (bookmark)` captures the page as a bookmark file (or a bookmark item in the backend server), and you can then click the bookmark to visit the source web page. `Capture as...` allows custom configuration before the capture.

* Use `Edit tab` to start annotating or editing the web page. The edited web page can be captured afterwards.

* Various web page elements can be captured individually via the context menu. For example, right-click on a link to capture the linked web page, right-click on an image or media to capture it, or right-click on a frame to capture the frame page, etc.

* You can customize keyboard shortcuts for various WebScrapBook functions using the built-in browser options.

* You can capture a web page and put in under an item by dragging the `capture tab` (or so) button onto a sidebar item, if the backend server is configured.

## Batch capture

* Hold Ctrl or Shift to select multiple tabs and click `capture tab` to capture them one by one.

* Select links in a web page and capture the linked pages one by one via the `batch capture selected links` from the context menu.

### Capture linked files

To capture images, audio, or other resource files attached using links in a web page, go to `capture - capture links`, set `download linked files` to `match URL file extension` (or `match HTTP header and file extension`), and set allowed file extensions in the `included file extensions for downloading linked files`. WebScrapBook will save those linked files together when capturing the web page.

### Capture linked web pages (in-depth capture)

To captur web pages linked by a web page, go to `capture - capture links`, set `depth to capture linked pages` to a positive integer and configure the filter rules in the `included URLs for capturing linked pages`. WebScrapBook will save linked web pages that match the rules together when capturing the web page.

> For example, for a web page at `http://example.com/foo`, use the filter `http://example.com/bar` to additionally capture that page (if there's a hyperlink with an identical URL in the captured web page), or use the filter `/^http://example\.com//` to additionally capture linked web pages under that domain.

`Save captured data as` should be set to `folder` when performing an in-depth capture. Although `HTZ package` and `MAFF package` are also supported, the capture may fail due to insufficient memory if there are too many pages to be captured.

### Re-capture

If the backend server is configured, `capture again` can be invoked from the context menu on an item. This will capture the latest version of the source web page while preserving the original item title, created time, source, and comment, etc., and the annotations in the original captured web page will be added to the newly captured version (this may fail if there is a significant structural change of the source page, though). A bookmark can be re-captured as a web page in this way. The original captured web page will be moved to the backup directory (which is by default at `.wsb/backup/`) after the re-capture succeeded (this backup behavior can be disabled via the options).

A dialog will be prompted before the re-capture for customization. For example:
* Add `"mode": "tab",` to perform the re-capture by opening a new tab if the source web page is dynamic. 
* Open the source web page in a new tab and add its tab ID (using something like `"tabId": 123,`; get the tab ID from e.g. the configuration dialog of `capture as`) to capture the current shown content in the tab as the new version web page of the item.

### Merge capture

If the backend server is configured, this can be performed to merge another web page into a previously captured web page item. To do this, perform a re-capture and replace the `recaptureInfo` with `mergeCaptureInfo` in the configuration dialog.

Merge capture requires the original captured web page to include a resources map record (`index.json`), which is by default not saved unless `depth to capture linked pages` is set greater than or equal to 0. Additionally, merge capture only works when the captured data has been saved as folder for the original item.

NOTE: Merge capture determines whether a file is identical simply via the URL in the resource map record. A resource will not be downloaded again if it is determined identical, even if it has actually been changed on the server. It's not recommended to perform a merge capture too long after the original item has been captured, to prevent a potential inconsistency.

### Auto-capture

Check `enable auto-capture` in the options and set an adequate JSON config to get it work. Below are some usage examples:

#### Auto-capture any web page

```JSON
[{}]
```

#### Auto-capture any web page under `example.com`

```JSON
[{"pattern": "/^https?://example\\.com//"}]
```

#### Auto-capture any web page 10 seconds after loading complete

```JSON
[{"delay": 10000}]
```

#### Auto-capture a new version of the web page every 60 seconds

```JSON
[{"repeat": 60000}]
```

#### Auto-capture as a bookmark

```JSON
[{"taskInfo": {"mode": "bookmark"}}]
```

#### Put auto-captured web page under the `autocaptures` subdiredtory

* `save captured data to` set to `scrapbook folder`. `scrapbook folder` set to `WebScrapBook/data`.

```JSON
[{"taskInfo": {"options": {"capture.saveFolder": "WebScrapBook/data/autocaptures"}}}]
```

#### Put the auto-captured web page items under a specific item

* `save captured data to` set to `backend server`.

```JSON
[{"taskInfo": {"parentId": "20200101020304567"}}]
```

#### Add an `#autocapture` hashtag in the comment for the auto-captured web page items

* `save captured data to` set to `backend server`.

```JSON
[{"eachTaskInfo": {"comment": "#autocapture"}}]
```
