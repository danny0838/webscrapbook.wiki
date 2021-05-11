# Introduction to WebScrapBook
*WebScrapBook* is a browser extension that captures the web page faithfully with various archive formats and customizable configurations, for future retrieval, organization, annotation, and editing. This project inherits from legacy Firefox add-on [ScrapBook X](https://github.com/danny0838/firefox-scrapbook).

## Features
1. **Capture faithfully**: A web page shown in the browser can be captured without losing any subtle detail. Metadata such as source URL and timestamp are also recorded.
2. **Customizable capture**: WebScrapBook can save selected area in a page, save source page (before processed by scripts), or save page as a bookmark. How to capture images, audio, video, fonts, frames, styles, scripts, etc. are also customizable. A web page can be saved as a folder, a ZIP-based archive file (HTZ or MAFF), or a single HTML file.
3. **Page editing**: A web page can be highlighted, annotated, or edited before or after a capture.
4. **Organizable collections**: Captured pages can be organized in the browser sidebar using one or more scrapbooks, and each scrapbooks holds a hierarchical tree structure to organize data items. Notes using HTML or markdown format can also be created and managed. (*)
5. **Fulltext searching**: Each scrapbook can be further indexed for a rich-feature search (using title, fulltext, comment, source URL, create time, modify time, etc.). (*)
6. **Remote access**: Captured data can be hosted with a central backend server and be read or edited from other devices. Alternatively, a scrapbook can generate a static site index and be distributed as a static web site. (*)
7. **Mobile support**: WebScrapBook supports mobile browsers such as Firefox for Android and Kiwi browser. You can capture and edit the web page from a mobile phone or tablet.
8. **Legacy ScrapBook support**: Scrapbooks created from [legacy ScrapBook or ScrapBook X](https://github.com/danny0838/firefox-scrapbook) can be [converted into WebScrapBook-compliant format](./Diffs#compatibility) for usage. (*)

* All or partial functionality of a starred feature above requires a running collaborating backend server, which can be easily set up using [PyWebScrapBook](https://pypi.org/project/webscrapbook/).
* An HTZ or MAFF archive file can be viewed using the built-in archive page viewer, using PyWebScrapBook or other assistant tools, or by opening the index page after unzipping.

## Installation
* This extension is available for Chromium-based browsers ([Google Chrome](https://chrome.google.com/webstore/detail/web-scrapbook/oegnpmiddfljlloiklpkeelagaeejfai), [Edge](https://microsoftedge.microsoft.com/addons/detail/lodlipoddpmffbngkadebncbbidnambc), Opera, Vivaldi, etc.), and [Firefox for Desktop or Android](https://addons.mozilla.org/firefox/addon/webscrapbook). Just go to the app store of the corresponding browser and install this extension.
