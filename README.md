# Batcave Fullscreen

A Chrome extension that makes two-page spreads use the full available screen height in the Batcave comic reader. It preserves the artwork’s proportions and keeps the page picker in the lower-left corner.

## Install in Chrome

1. Download the extension ZIP from [Releases](https://github.com/ariesyous/batcavefullscreen/releases/latest) and extract it.
2. Open `chrome://extensions` and turn on **Developer mode**.
3. Click **Load unpacked** and select the extracted folder that contains `manifest.json`.
4. Refresh your Batcave reader tab if it was already open.

Keep the extracted folder in place after loading it.

## Use the extension

In Batcave’s reader settings, choose **Spread** under **Reading Mode** and **Fit Height** under **Image Width**, then press **F11**. Use the arrow keys or the page picker to navigate. Move the pointer to the top edge to reveal the reader toolbar.

The extension applies automatically to comics that use Batcave’s standard reader. Black margins may remain at the sides, depending on the proportions of the spread and your screen. Press **F11** again to return to the standard layout and access comments below the comic.

The extension consists of a stylesheet scoped to Batcave reader pages and a Chrome extension manifest.
