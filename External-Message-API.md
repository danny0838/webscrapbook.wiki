# External Message API
WebExtensions allow addons [send message] to other addons,
so addons can expose API and cooperate with other.
To do so, addon should call `browser.runtime.sendMessage`
with the other addon's **id** as the first argument.
The message from other extensions are handled in the
[browser.runtime.onMessageExternal] event.
Webscrapbook allow two type of messages:
`{cmd: "invokeCapture"}` and `{cmd: "invokeCaptureEx"}`.
Both of them require arguments in `args` property.

[send message]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/API/runtime/sendMessage

[browser.runtime.onMessageExternal]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/API/runtime/onMessageExternal 


## Extension Id
Extension id can be found in `about:debugging#/runtime/this-firefox` (firefox) or `chrome://extensions` in developer mode (chromium).
Firefox allow specify a id in addon's [manifest],
so webscrapbook's id should always be `webscrapbook@danny0838.addons.mozilla.org` 
(defined in [webscrapbook's manifest]).
Chromium will always generate a random id while installation.

[manifest]: https://developer.mozilla.org/zh-TW/docs/Mozilla/Add-ons/WebExtensions/manifest.json/browser_specific_settings 
[webscrapbook's manifest]: https://github.com/danny0838/webscrapbook/blob/master/src/manifest-firefox.json#L11

Addons can look up other addons' id
from WebExtensions [management.getAll] api.
This requires a management permission in manifest.
Note webscrapbook's ExtensionInfo is localized,
so you may need to test on the non-localized properties
like `homepageUrl`.

[management.getAll]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/API/management/getAll

```js
const addons = await browser.management.getAll();
const webscrapbook = addons.find(info =>
    /danny0838.webscrapbook/.test(info.homepageUrl)
);
const id = webscrapbook.id;
```

## Invoke Capture
A message with `cmd: 'invokeCapture'` property should specify
the tabs to captured with its [tab id], and webscrapbook will
capture the tabs in default options.
The `args` should be a array of objects which hold a integer `tabId` property.

[tab id]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/API/tabs/Tab#id

While capturing, webscrapbook will open a capture window,
and capture every tab specified in args in sequence in that capture window.

### Example
This example will capture the current focused tab.
Note the `browser.tabs` api will not work in content page.

```js
const tabs = await browser.tabs.query({active: true, currentWindow: true});
const tabId = tabs[0].id;
await browser.runtime.sendMessage("webscrapbook@danny0838.addons.mozilla.org", {
  cmd: "invokeCapture",
  args: [{tabId: tabId}]
});
```

## Invoke Capture EX
To be continue...
