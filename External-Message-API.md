# External Message API
WebExtensions allow addons [send message] to other addons,
so addons can expose API and cooperate with other.
To do so, addon should call `browser.runtime.sendMessage`
with the other addon's **id** as the first argument.
Id can be found in addon's [manifest]; if not specified,
browser will generate a random id while installation.

[send message]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/API/runtime/sendMessage
[manifest]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/manifest.json/browser_specific_settings

The message from other extensions are handled in the
[browser.runtime.onMessageExternal] event.
Webscrapbook allow two type of messages:
`{cmd: "invokeCapture"}` and `{cmd: "invokeCaptureEx"}`.
Both of them require arguments in `args` property.

[browser.runtime.onMessageExternal]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/API/runtime/onMessageExternal 

## Invoke Capture
A message with `cmd: 'invokeCapture'` property should specify
the tabs to captured with its [tab id], and webscrapbook will
capture the tabs in default options.
The `args` should be a array of object which hold a integer `tabId` property.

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