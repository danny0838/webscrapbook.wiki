# View Archive Files

Every HTZ or MAFF archive file saved by Web ScrapBook is essentially a ZIP-compressed file, and therefore you can always view the web page(s) by extracting them using a ZIP software and viewing the containing files.

The entry page of a HTZ file is always **index.html**. MAFF file will have each page inside a subfolder, and the entry is commonly **index.html**, but may also be otherwise specified by **index.rdf** and requires a further lookup.


## Using the archive page viewer

Web ScrapBook has a built-in archive page viewer, which can be entered via the dropdown commands of the toolbar button to enter it. After entering, drop one or more archive files to the tab and they will be opened. You can also use the "Pick ZIP files" button to select archive files as well.


## Open directly with the browser

Open HTZ or MAFF directly with the browser is supported on several platforms.

### Firefox:

#### Windows:

1. Right-click to download a desired command file from below links:
   * HTZ: [Open HTZ in Firefox](./files/OpenHtzInFirefox.cmd), [Open HTZ in Firefox Private Window](./files/OpenHtzInFirefoxPrivate.cmd)
   * MAFF: [Open MAFF in Firefox](./files/OpenMaffInFirefox.cmd), [Open MAFF in Firefox Private Window](./files/OpenMaffInFirefoxPrivate.cmd)
1. You can optionally install [7-Zip](http://www.developershome.com/7-zip/) for better support of MAFF.
   * This script opens internal pages which starts with `index.html` if 7-Zip is installed; and opens only the main internal directory if not installed.
   * This script will search 7-Zip installation at default path. If it's not installed there, its main directory must be added to PATH environment variable to work correctly.
1. Right-click on a HTZ or MAFF file, and select the downloaded command file as the default program.

#### Linux Desktop:

1. Right-click to download the script and launcher files from links below:
   * HTZ: [script](./files/firefox-htz.sh)、[launcher](./files/firefox-htz.desktop)
   * MAFF: [script](./files/firefox-maff.sh)、[launcher](./files/firefox-maff.desktop)
1. Move the script file to `~/.local/bin/` or `/usr/local/bin/`, and add executable permission.
1. Move the launcher file to `~/.local/share/applications/` or `/usr/share/applications/`, and add executable permission.
1. Set the launcher of HTZ or MAFF file to "Firefox HTZ" or "Firefox MAFF". To do that you can use "Open File With" context menu item of your Desktop Environment (KDE, XFCE, GNOME, MATE etc). Just choose a `launcher` as a program that you want to use to open a file.
* **NOTE**: For MAFF, currently this only supports opening internal pages which starts with `index.html`. On some operation systems (Ubuntu, Debian etc) you **may need to reboot** to let the operation system find a `script` and a `launcher` to use them through the "Open File With" context menu or the terminal.

#### Mac:

Pending.

#### Android:

Pending.

### Google Chrome:

1. Go to the Extensions page. Find Web ScrapBook, and check "**Allow access to file URLs**".
1. Right-click on a HTZ or MAFF file, and select Google Chrome as the default program.
