# Caveats for Web ScrapBook

* JavaScript and embedded objects in a captured web page may not work correctly and can cause a security risk. This risk is even higher if the page is viewed using the archive page viewer, as they are run in a privileged environment. Related options are all off by default. Use them very carefully and at your own risk.

* When using the archive page viewer, a vary large zip archive file (around 2 GiB) cannot be read by the browser, and a large file in the zip archive (around 400~500 MiB) may exhaust the memory and crash the extension.

* A large resource file (around 196 MiB) cannot be embedded in a (sripted) single HTML file.

* For Firefox:
  * The GUI may not work well when viewing multiple archive pages at once in a private window.
  * Local links to an HTZ or MAFF file cannot be opened normally since "Allow access to file URLs" is not supported by the browser.

* For Chrome:
  * An archive page in a frame cannot be viewed via the archive page viewer directly due to an unfixed bug.
  * Prompts for file saving cannot be supressed if "Ask where to save each file before downloading" is checked.
  * Security warning for specific files downloaded cannot be suppressed.
  * Some sites show WebP images for Chrome and fallback to JPEG or so for unsupported browsers. This could cause a page captured by Chrome fail to show images on other browsers.
