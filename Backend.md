# Sidebar and Backend Server

Due to the security restriction of the browser, several advanced features of WebScrapBook requires a running collaborating backend server set up to work. Here's a quick guide:

1. Install [Python >= 3.5](https://www.python.org/) and [PyWebScrapBook package](https://pypi.org/project/webscrapbook/).

2. Follow the [instruction](https://github.com/danny0838/PyWebScrapBook#host-a-scrapbook) to run the backend server. For example, to host a server for `C:\Users\MyUserName\Downloads\WebScrapBook`, enter the directory in the command prompt, run `wsb config -ba`, and execute `C:\Users\MyUserName\Downloads\WebScrapBook\.wsb\serve.py` file to start the server (do not close the prompted window unless you want to shutdown the server).

3. Enter WebScrapBook options and set backend server address to `http://localhost:8080/`.

4. Click Open ScrapBook in the dropdown list of the toolbar button to open the scrapbook in the sidebar.

5. Go to dropdown list of the toolbar button > Generate site index > Index for server to build index for previously captured pages, and then refresh the sidebar via <Refresh> from the left-top scrapbook list to see the pages.
