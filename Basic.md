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
* Enter WebScrapBook options and set backend server address, user, and password. (Default to `http://localhost:8080/` and blank user and password.)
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
