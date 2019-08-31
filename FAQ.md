# FAQ for WebScrapBook


## Why does the capture dialog always show yellow error messages?

An yellow messages is a warning rather then error, and means that some information may be missing or incorrect. The capture is considered success even if there are warnings.

Warnings can be caused by contents not following the specification in the source web page, be written in by another extension, or a bad configuration of the capture options. You can simply ignore the warning if there's no real problem in the captured web page; or you can try disabling other extensions (a refresh of the source web page may be needed afterwards) or changing the capture options to fix it.


## Why an error always occur when capturing a page in Chrome Web Store or Firefox Add-ons?

The browser has a built-in blacklist to restrict extensions from accessing the extension store or related domains to avoid a security hazard by a malicious extension. For example, Firefox forbids accessing Firefox Add-ons and some Mozilla related sites, Google Chrome forbids Chrome Web Store, and Opera forbids Opera Addons.

Since WebScrapBook cannot access the built-in blacklist, it can only show a general error message when it fails to access the content, such as "the extensions gallery cannot be scripted", "missing host permission for the tab", or more generally, "network request failed".

Some browsers allows disabling the restriction, but it's not recommended to do so due to a security concern. You can simply use another browser if you really need to capture such pages.


## Why do images disappear when a web page captured by Google Chrome is opened with another browser?

This could be due to the fact that the web page uses images in WebP format, which is a new image format that improves the data compression ratio and tramission speed, but is only supported by Chromium-based browsers and Firefox ≥ 65. As a result, WebP images captured by Google Chrome are not vissible by other browsers.

Open the captured page with a browser that supports WebP format would solve the issue. To get saved images viewable by more browsers, capture the web page with a browser that DOESN'T support WebP format, as the source page is likely to send alternative formats, such as PNG or JPEG, for browsers not supporting WebP.


## I checked "scripts" in the capture options, but the saved scripts don't work?

The saved scripts (primarly JavaScripts) and plugins (such as JAVA applets or Flash) may not work normally as the captured page has left the original server environment and has had partial content rewritten. In certain rare cases there could even be a security hazard.

In some cases the captured scripts are impossible to work, for example, we cannot expected a captured Gmail page really do the email sending and receiving. In some cases the non-working is caused by the rewritten of the captured page, and changing the capture options may fix: it is generally recommended to set capture options to "save" and "canvas" option to "save initial status" to avoid a potential DOM error of the captured scripts. In some cases a slight modification can get the captured scripts work, but it tightly depends on how they have been written and there's no clear rule for it.


## How to capture a local web page (with file: protocol)?

For Chromium-based browsers, checking "Allow access to file URLs" option for WebScrapBook does the trick. On the other hand, Firefox does not allow extensions to access a file URL due to a security concern.


## How to open a HTZ or MAFF archive file?

Use the **built-in archive page viewer**, install **PyWebScrapBook or other assistant tools**, or **open after unzipping**. The least dependent way is using a Chromium-based browser with "Allow access to file URLs" option checked; while the best supported way is using PyWebScrapBook. See the [View Archive Files](https://github.com/danny0838/webscrapbook/wiki/View) page for more details.

Note that every way has a limitation respectively, for example, for the built-in archive page viewer:
* A very large zip archive file (around 2 GiB) cannot be read by the browser.
* A large file in the zip archive (around 400~500 MiB) may exhaust the memory and crash the extension.
* Scripts cannot run in the archive page viewer due to a security concern.
* An archive page in a frame cannot be viewed via the archive page viewer directly due to an [unfixed bug](https://bugs.chromium.org/p/chromium/issues/detail?id=761341).


## How to choose the save format for the captured web page?

It depends, as every save format has advantages and weak points, and that's why they all exist. You can see tooltips for related capture options for the characteristics of every save format, and here's a quick summary about them:

| Feature | Folder | HTZ | MAFF | Single HTML | Scripted single HTML |
| --- | --- | --- | --- | --- | --- |
| feasibility for capturing<sup>[1]</sup> | **high** | moderate | moderate | low | low |
| performance and convenience for capturing<sup>[2]</sup> | low | **highest** | high | moderate | moderate |
| size<sup>[3]</sup> | moderate | **smallest** | small | largest | large |
| loading speed | **quick** | moderate | moderate | slowest | slow |
| convenience for viewing<sup>[4]</sup> | moderate | low | lowest | **highest** | high |
| cross-platform compatibility | **highest** | high | high | moderate | low |
| convenience for editing | **high** | moderate | moderate | low | lowest |
| convenience for format conversion | **high** | moderate | moderate | low | lowest |
| dispatchability as a static site<sup>[5]</sup> | **yes** | no | no | **yes** | **yes** |
| compatibility with VCS | **high** | low | low | moderate | moderate |

[1]\: Folder mimics the original web site structure and is most reliable; while other formats are single-file, and won't work if total size is too large; and due to the data URI technique used, (scripted) single HTML has a stricter size limitation for every embeded file (and even stricter to be loadable by older browsers). Additionally, the data URI technique for single HTML cannot express certain complicated circular-refrecening structure, and scripted single HTML doesn't work for frameset and certain meta refresh cases, and may have a conflict if scripts are saved.

[2]\: "Folder" format is slow for capture due to large file amount. When saving captured data to scrapbook folder in a Chromium-based browser, checking "Ask where to save each file before downloading" causes massive prompts when saving each file; and several file formats (such as .js or .exe) are blocked by the browser, and the user has to select "Keep" for each of them to download them.

[3]\: File size is reduced in HTZ and MAFF as they both use compression. Size of every embedded file is increased to a 4/3 fold due to date URI technique used by (scripted) single HTML. Size of a single HTML file can bloat if the source page refers to the same large resource repeatedly, as no deduplication technique is used.

[4]\: Single HTML file can be easily viewed with a supported browser; scripted single HTML file additionally requires JavaScript be enabled by the browser, and is thus suboptimial. Folder requires the user to seek for the index page in the folder in prior and is less convenient. HTZ and MAFF requires an assistant tool, which is not available for all platforms, and is thus worse; MAFF is even worse as its schema is more complicated than HTZ and an assistant tool to support it is harder to write.

[5]\: For HTZ or MAFF, a server must run PyWebScrapBook or another specially designed program, or the user has to install WebScrapBook in the browser to view the captured page directly.


## Why the web page captured by WebScrapBook is larger in size than those captured by other tools?

WebScrapBook by default does its best to preserve complete information of the source page, and thus takes more space. If size is a concern, however, several options can be tweaked to eliminate minor information, for example, setting style images and fonts to "save used" or "link", and/or setting images, audios, and videos to "save current". Be sure to read the tooltips of related options before making such decision, as they may cause unexpected issues.


## How to get "Open ScrapBook" work?

The backend server must be run and related options must be correctly configured to get it work. Here's a quick guide:

1. Install [Python >= 3.5](https://www.python.org/) and [PyWebScrapBook package](https://pypi.org/project/webscrapbook/).

2. Follow the [instruction](https://github.com/danny0838/PyWebScrapBook#host-a-scrapbook) to run the backend server. For example, to host a server for `C:\Users\MyUserName\Downloads\WebScrapBook`, enter the directory in the command prompt, run `wsb config -ba`, and execute `C:\Users\MyUserName\Downloads\WebScrapBook\.wsb\serve.py` file to start the server (do not close the prompted window unless you want to shutdown the server).

3. Enter WebScrapBook options and set backend server address to `http://localhost:8080/`.

4. Click Open ScrapBook in the dropdown list of the toolbar button to open the scrapbook in the sidebar.

5. Go to dropdown list of the toolbar button > Generate site index > Index for server to build index for previously captured pages, and then refresh the sidebar via <Refresh> from the left-top scrapbook list to see the pages.
