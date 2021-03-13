# FAQ for WebScrapBook


## Is there a way to prevent a dialog prompted for each file to save when capturing a page?

This is [an old bug of Chromium](https://bugs.chromium.org/p/chromium/issues/detail?id=417112), and is also inherited by many Chromium-based browsers.

Before it's officially fixed, you can either uncheck “Ask where to save each file before downloading” in the browser options (Advanced > Downloads), set “Save captured data as” to a non-“Folder” value, set “Save captured data to” to “Backend server” (and install and configure the backend server), or switch to another browser, such as Edge or Firefox.


## Why does the capture dialog always show yellow error messages?

A yellow messages is a **warning** rather then an error, and means that some information in the web page cannot be correctly handled. The capture is grossly considered success even if there is a warning.

The cause of warning can be determined by its source URL and error message. Common causes are:
* **Contents not following the specification in the source page**: such bad content may be written by the source page or by another extension.
* **Streamed video**: presents as a `<video>` element with a URL starting with `blob:`. WebScrapBook cannot capture such content.
* **Revoked dynamic object**: mostly because the source page revoked a dynamic object URL after creation. Such URL usually starts with `blob:`. WebScrapBook cannot capture such content.
* **Extension specific content**: such URL usually starts with `chrome-extension:` or `moz-extension:`. WebScrapBook cannot capture content from another browser extension.
* **Capture options related**: which can be either abnormal or normal (such as resource size limit).

When a warning is shown, check whether the captured web page is correct first and simply ignore it if no real problem is seen. If there is really something wrong, try disabling other extensions (a refresh of the source web page may be required afterwards) or changing the capture options to fix it. If the problem still persists, raise an issue with complete log for investigation.


## Why an error always occur when capturing a page in Chrome Web Store or Firefox Add-ons?

The browser has a built-in blacklist to restrict extensions from accessing the extension store or related domains to avoid a security hazard by a malicious extension. For example, Firefox forbids accessing Firefox Add-ons and some Mozilla related sites, Google Chrome forbids Chrome Web Store, and Opera forbids Opera Addons.

Since WebScrapBook cannot access the built-in blacklist, it can only show a general error message when it fails to access the content, such as "the extensions gallery cannot be scripted", "missing host permission for the tab", or more generally, "network request failed".

Some browsers allow disabling the restriction, but it's not recommended to do so due to a security concern. You can simply use another browser if you really need to capture such pages.


## Why do images disappear when a web page captured by Google Chrome is opened with another browser?

This could be due to the fact that the web page uses images in WebP format, which is a new image format that improves the data compression ratio and tramission speed, but is only supported by Chromium-based browsers and Firefox ≥ 65. As a result, WebP images captured by Google Chrome are not vissible by other browsers.

Open the captured page with a browser that supports WebP format would solve the issue. To get saved images viewable by more browsers, capture the web page with **a browser that DOESN'T support WebP format**, as the source page is likely to provide alternative formats, such as PNG or JPEG, for browsers not supporting WebP.


## I checked "images" in the capture options, why the image is a large blank after captured?

Some web page draws image using canvas, and some canvas clears related information after the image is drawn, causing the browser unable to get it, and the saved image will be all blank. It's required to rewrite the original drawing code to capture such canvas, and as the code differs in every site, writing a customized tool is the only way to go. Another simpler workaround is using a screenshot instead.


## I checked "scripts" in the capture options, but the saved scripts don't work?

The saved scripts (primarly JavaScripts) and plugins (such as JAVA applets or Flash) may not work normally as the captured page has left the original server environment and has had partial content rewritten. In certain rare cases there could even be a security hazard.

In some cases the captured scripts are impossible to work, for example, we cannot expected a captured Gmail page really do the email sending and receiving. In some cases the non-working is caused by the rewritten of the captured page, and changing the capture options may fix: it is generally recommended to set capture options to "save" and "canvas" option to "save initial status" to avoid a potential DOM error of the captured scripts. In some cases a slight modification can get the captured scripts work, but it tightly depends on how they have been written and there's no clear rule for it.


## Some web pages load images only after the screen is scrolled down. Is there a way to capture the complete page without scrolling the screen?

As the dererred loading technique differs among sites, there's no single way to work for all. `Capture helper` can be used for some simple pattern.

For example, some web pages set image source URL at `data-src` (or `data-srcset`) attribute, and sets to `src` (or `srcset`) after a scrolling is detected. A capture helper can be configured this way to automatically rewrite `src` to the value of `data-src`:

    [
      {
       "description": "save deferred images defined by data-*",
       "commands": [
         ["attr", {"css": "img[data-src]"}, "src", ["get_attr", null, "data-src"]],
         ["attr", {"css": "img[data-srcset]"}, "srcset", ["get_attr", null, "data-srcset"]]
       ]
      }
    ]


## How to capture a local web page (with file: protocol)?

For Chromium-based browsers, checking "Allow access to file URLs" option for WebScrapBook does the trick. On the other hand, Firefox does not allow extensions to access a file URL due to a security concern.


## How to open a HTZ or MAFF archive file?

Use the **built-in archive page viewer**, install **PyWebScrapBook or other assistant tools**, or **open after unzipping**. The least dependent way is using a Chromium-based browser with "Allow access to file URLs" option checked; while the best supported way is using PyWebScrapBook. See the [View Archive Files](./View) page for more details.

Note that every way has a limitation respectively, for example, for the built-in archive page viewer:
* A very large zip archive file (around 2 GiB) cannot be read by the browser.
* A large file in the zip archive (around 400~500 MiB) may exhaust the memory and crash the extension.
* Scripts cannot run in the archive page viewer due to a security concern and the rule of the browser extension stores.
* An archive page in a frame cannot be viewed via the archive page viewer directly due to an [unfixed bug](https://bugs.chromium.org/p/chromium/issues/detail?id=761341).


## How to choose the save format for the captured web page?

It depends, as every save format has its advantages and weak points, and that's why they all exist. You can read the tooltip for the related capture option for the characteristics of every save format, and here's a quick summary about them:

| Feature | Folder | HTZ | MAFF | Single HTML |
| --- | --- | --- | --- | --- |
| feasibility for capture<sup>[1]</sup> | **high** | moderate | moderate | low |
| performance for capture<sup>[2]</sup> | low | **highest** | high | moderate |
| size<sup>[3]</sup> | moderate | **smallest** | small | large |
| loading speed | **fast** | moderate | moderate | slow |
| convenience for viewing<sup>[4]</sup> | moderate | low | lowest | **high** |
| cross-platform compatibility<sup>[5]</sup> | **highest** | high | high | low |
| feasibility for editing<sup>[6]</sup> | **high** | moderate | moderate | low |
| feasibility for format conversion<sup>[7]</sup> | **highest** | high | moderate | low |
| dispatchability as a static site<sup>[8]</sup> | **yes** | no | no | **yes** |
| compatibility with a VCS<sup>[9]</sup> | **high** | low | low | moderate |

[1]\: Folder mimics the original web site structure and is most reliable and supports most usage, while other formats are single-file, don't work if total size is too large, and do not support merge capture. Single HTML has a size limitation for every embeded file (and even stricter to be loadable by older browsers) due to the data URL technique used; it also cannot retain certain complicated circular-referencing data structure in the source page, and does not support in-depth capture.

[2]\: "Folder" format is slow for capture due to large file entries the browser has to deal with. When saving the captured data to scrapbook folder in a Chromium-based browser, checking "Ask where to save each file before downloading" causes massive prompts when saving each file; and several file formats (such as .js or .exe) are blocked by the browser, and the user has to select "Keep" manually for each of them to download them. This issue can be bypassed by saving to the backend server rather than the scrapbook folder, though.

[3]\: File size is reduced in HTZ and MAFF as they both use compression. Size of every embedded file is increased to a 4/3 fold due to date URI technique used by single HTML. Additionally, the size of a single HTML file can bloat if the source page refers to a same large resource repeatedly, as no good deduplication technique is available.

[4]\: Single HTML file can be easily viewed with a supported browser. Folder requires the user to seek for the index page in the folder in prior and is less convenient. HTZ and MAFF requires an assistant tool, which is not available for all platforms, and is thus worse; MAFF is even worse as its schema is more complicated than HTZ and an assistant tool to support it is harder to write. If the sidebar and a backend server is used, all of them area equally easy to be viewed with, though.

[5]\: A ZIP-based archive can be decompressed and viewed as plain web pages anyway in the worst case. A single HTML file requires the browser to support certain techniques such as data URL, srcdoc attribute of iframe, and CSS variable, and is bad in cross-browser compatibility, especially for an old browser.

[6]\: The backend server doesn't perform well when saving changes to a ZIP-based archive file due to the need to decompress and recompress, and to a single HTML file due to its large size. For manually editing of the source code, on the other hand, a single HTML file is usually more difficult to edit due to the long embedded data URL strings, and the text editor may perform poorly or even crash when dealing with them.

[7]\: Folder and HTZ are essentially interchangeable, but the latter requires an additional support for ZIP manipulation. MAFF has a more complicated inner-structure and is harder for a tool to deal with. Single HTML file is much more complicated and cannot retain certain information in the source page, and is generally very difficult for an application to support format conversion.

[8]\: For HTZ or MAFF, the server must run PyWebScrapBook or another specially designed application, or the user has to install WebScrapBook in the browser or install another assistant tool to view the captured page directly.

[9]\: Most version control systems (VCS) like Git and Mercurial are text-based. For a ZIP-based archive, an extension is required to support diffing, and merging is generally not supported. For a single HTML file, the VCS should be able to handle the HTML code text, but may have a problem handling the large embedded data URL strings.


## Is there a way to specify a folder outside the default download folder to save captured data to?

Due to the security restriction of the browser, WebScrapBook can automatically download a file only to a subfolder of the browser default download folder. Here are some workarounds:

### 1. Save as a single file

If you simply want to capture as a single file, you can set `Save captured data to` to "File", and configure the browser to ask for saving location for each download. In this way you'll be able to pick any path (usually defaults to the previous picked one) to save the capture.

### 2. Use a symbolic link

To save captures automatically, you can create a symbolic link (or directory junction in Windows) to achieve this indirectly.

For example, to save to `D:\ScrapBooks` when `<default download folder>` is `C:\User\Test\Downloads` in Windows, set `Scrapbook folder:` to `WebScrapBook` and create a junction link using below command in CMD:

    MKLINK /J "C:\User\Test\Downloads\WebScrapBook" "D:\ScrapBooks"

Replace `/J` with `/D` to create a symbolic link instead, with similar effect. However, creating a symbolic link requires administrator privilege.

In Linux, use the command instead:

    ln -s /path/to/desired/directory ~/Downloads/WebScrapBook

### 3. Use backend server

Simply setup a backend server at the desired directory, and you'll be able to save captured data there. See [introduction page](./Intro#3-browser-sidebar-approach) for setup details.


## Why the web page captured by WebScrapBook is larger in size than the one captured by another tool?

WebScrapBook by default does its best to preserve complete information of the source page, and thus takes more space. If size is a concern, however, several options can be tweaked to eliminate minor information.

For example, setting `images`, `audios`, and `videos` to "save current", `rewrite styles` to `advanced tidy`, and/or setting `remove hidden elements` to "remove undisplayed elements" can significantly reduce size in most cases, and they are actually the default behavior of many other web page capture tools. Be sure to read the tooltip of a related option before making such decision, though, as there's a possible side effect.

Also consider about the data format, a ZIP-based archive format usually results in smaller size than other ones. Check [the related topic](#how-to-choose-the-save-format-for-the-captured-web-page) for more details.


## How to transfer data between scrapbooks?

Configure the backend server to [include related scrapbooks](./Backend#host-multiple-scrapbooks-under-the-backend-server) and run the server. Select items to transfer and use the [Copy to...] command to copy them to another scrapbook. Or open manage window using [Manage] command, select items to transfer, and drag them onto a window of another scrapbook to copy them.


## Can I use WebScrapBook with data made from legacy ScrapBook (X)?

They cannot be used directly due to different data scheme, but can be used after a conversion.

Just install [PyWebScrapBook](https://pypi.org/project/webscrapbook/) and then run the command in CLI to convert it into WebScrapBook-compliant format:

    wsb convert sb2wsb /path/to/scrapbook /path/to/webscrapbook

Backporting WebScrapBook to ScrapBook X is also available:

    wsb convert wsb2sb /path/to/webscrapbook /path/to/scrapbook

but some WebScrapBook-specific information may lose permanently.


## Is there a way to import web pages saved/captured using other tools into a scrapbook?

Yes. Put related web page files under a folder, install [PyWebScrapBook](https://pypi.org/project/webscrapbook/) and then run the command in CLI:

    wsb convert file2wsb /path/to/data-folder /path/to/webscrapbook

to import them into a newly generated scrapbook, and then transfer them to another scrapbook using the [above method](#how-to-transfer-data-between-scrapbooks).


## How do I add web pages captured to the local disk to the scrapbook of PyWebScrapBook backend server?

Copy physical file of these web pages to the configured `data` directory of the scrapbook, start backend server, go to the options page, check `Automatically generate metadata for detected new pages and add them to root TOC`, and run the checker.

Alternatively, enter the root directory of the scrapbook in the CLI and run `wsb check --resolve-unindexed-files`.

Or import them to a newly generated scrapbook and then transfer them to another scrapbook as [previously introduced](#how-to-transfer-data-between-scrapbooks).
