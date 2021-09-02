# Known Issues

## All browsers
* Due to a security restriction, a page in the extension store and several related sites of the browser cannot be captured. (Consider capturing with another browser)
* Current content of an embedded page via `<object>` element cannot be captured (automatically fallback to capture source).
* Current content of a frame page using `data:` protocol cannot be captured (automatically fallback to capture source). See related issue reports for [Chromium](https://bugs.chromium.org/p/chromium/issues/detail?id=55084) and [Firefox](https://bugzilla.mozilla.org/show_bug.cgi?id=1475831).
* Due to a [security restriction](https://developer.mozilla.org/en-US/docs/Web/HTML/CORS_enabled_image), a canvas drawn based on cross-site data cannot be captured.
* The image representation of a canvas drawn using certain advanced techniques may not be captured after a clearance of the buffer.
* A streamed video (usually presented as a `<video>` with `blob:` protocol) cannot be captured.
* `save used` for fonts or style images may fail to capture some referenced fonts or style images when the web page indirectly references some fonts or CSS animinations using CSS variables. See [this issue](https://github.com/danny0838/webscrapbook/issues/145) for details.
* The captured scripts may not work as in the original web site even if scripts are configured to be saved due to a change of the environment.
* A blob that is revoked after loaded by a script cannot be captured.
* A font that is dynamically loaded by a script cannot be captured.
* Closed shadow DOMs in a web page cannot be captured.
* Internal stylesheets of another extension cannot be captured. This could cause an issue like ads hidden by an ad-blocker extension be still visible in the captured page.
* Only a path under the default downloading folder can be specified as the folder to save scrapbook data. (Can be workaround via a symbolic link)
* Associated resources of the content erased by the page editor cannot be captured.
* Content of the frame cannot be reliably recovered after it or its parent element has be removed from DOM using the undo or revert erase functionality of the editor.
* Due to a security restriction, scripts cannot be run in a web page opened by the archive page viewer.

## Chromium-based browsers
* When capturing as single HTML, links or redirections to a resource file (which can exist when capturing a file or capturing linked files) will be blocked by the browser due to security restriction. (Can be workaround via opening in a new tab or manually pasting the link in the address bar)
* A web page whose HTML content exceeds about 64 MB of UTF-16 characters cannot be captured or saved due to the size limitation of an inter-process communation. See [this issue](https://github.com/danny0838/webscrapbook/issues/200) for details.
* Checking `Ask where to save each file before downloading` causes all pending saved page be prompted for confirmation. [This issue](https://bugs.chromium.org/p/chromium/issues/detail?id=417112) has been raised in 2014, but regarded as a normal behavior by the developers and not yet considered a subject to fix. Some derived browsers like Edge has dealt with it, however.
* When saving to the scrapbook folder, downloading of certain files (such as `*.js` or `*.exe`) may be considered unsafe and blocked by the browser, and a confirmation for each file is required for them to be downloaded.
* Capture selection does not work when an element in a shadow DOM is selected.
* An archive page in a frame cannot be viewed by the archive page viewer. See [this issue](https://bugs.chromium.org/p/chromium/issues/detail?id=761341) for details.

## Firefox
* The content of a sandboxed frame (`<iframe sandbox="...">`) cannot be captured (will fallback to capture source content). See [this issue](https://bugzilla.mozilla.org/show_bug.cgi?id=1411641) for details.
* A page opened with `file:` protocol cannot be captured. See [this issue](https://bugzilla.mozilla.org/show_bug.cgi?id=1246236) for details.
* A page opened with `file:` protocol cannot be viewed with the archive page viewer.
* When performing a capture selection with selecting an element in a shadow DOM, the captured range will be expanded to the outermost shadow host element.
* Geolocation cannot be obtained in the sidebar. See [this issue](https://bugzilla.mozilla.org/show_bug.cgi?id=1705144) for details. (Open a window using the `manage` command to workaround)
* The switch of scrapbooks in the search page may be rendered badly in Windows. See [this issue](https://bugzilla.mozilla.org/show_bug.cgi?id=1667929) for details.

## Firefox for Android
* The extension framework has changed largely since version 79 onwards. [More complicated steps](https://blog.mozilla.org/addons/2020/09/29/expanded-extension-support-in-firefox-for-android-nightly/) are required to install this extension, and some features can't work corretly. (Consider using an older version for now)
