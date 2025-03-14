# Privacy Policy

WebScrapBook does not collect your personal information. However, the web page you specified to capture may contain your personal information and be saved as-is, and you are responsible to make sure it's what you want.

WebScrapBook does not send a web request actively except for accessing the web resources specified to capture by the user and for communicating with the backend server configured by the user. A web request for accessing a web resource simulates the behavior of the corresponding normal browsing and no additional information is transferred.

The backend server can be any application that implements a conforming API, which can usually be set up using [PyWebScrapBook](https://pypi.org/project/webscrapbook/), the sister application of WebScrapBook which is fully open source and never collects personal data or sends a web request.

## Usage of the requested permissions

* **Access any web page** (`http://*`, `https://*`, `file:///*`): To capture the web resources and to communicate with the backend server.
* **tabs**: To load content of the user-specified tab(s) for a capture.
* **webNavigation**: To access frames in a web page for a faithful capture.
* **storage**: To store customization configs or to cache intermediate data of a capturing web page or a viewing archive file.
* **unlimitedStorage**: Allow unlimited storage to store a cache that is large in size.
* **downloads**: To save a captured web page to the local device.
* **webRequest**, **webRequestBlocking**: To rewrite the referrer of fetching requests to simulate a normal browsing behavior, and to redirect a request to an archive file to the viewer.
* **contextMenus**: To show a context menu for certain shortcut features.
* **system.display**: To retrieve screen axes to appropriately position the sidebar window.

## Caveats

* When WebScrapBook is installed, some resources can be fetched by websites (see `web_accessible_resources` in `manifest.json` for details), and a website may be able to detect whether the user has installed WebScrapBook because of this, especially for Chromium-based browsers.
