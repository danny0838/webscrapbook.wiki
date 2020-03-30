# Sidebar and Backend Server

Due to the security restriction of the browser, several advanced features of WebScrapBook requires a running collaborating backend server to work. The backend server can be set up using our [PyWebScrapBook](https://pypi.org/project/webscrapbook/), with basic instruction in the [Intro](./Intro#4-browser-sidebar-approach).

PyWebScrapBook supports many configuration that can be adjusted by editing `config.ini`. You can run `wsb help config` under CLI to see available configs. Below are some useful configurations:

## Host a scrapbook with default PyWebScrapBook directory structure
The data structure of legacy ScrapBook X is to store captured pages under `data/` and metadata under `tree/`, while the default data structure of PyWebScrapBook is to store captured pages under root directory and metadata under `.wsb/tree/`, so that all metadata are under `.wsb/` and is easier to manage.

To use the default data structure of PyWebScrapBook, simply omit `wsb config -ba` before running `wsb serve` for a directory. If it has been run, you can edit `.wsb/config.ini` and comment out `[book ""]` section like this:

```
; [book ""]
; name = scrapbook
; top_dir = 
; data_dir = data
; tree_dir = tree
; index = tree/map.html
; no_tree = false
```

Or reassign values for them, like:

```
[book ""]
name = scrapbook
top_dir = 
data_dir = 
tree_dir = .wsb/tree
index = .wsb/tree/map.html
no_tree = false
```

## Host a chrooted scrapbook
By default the backend server is allowed to access the special `.wsb` directory. For better security and error-proofing, the root directory of the backend server can be configured to not include `.wsb`.

For example, for the following directory structure:

```
C:\Users\MyUserName\ScrapBooks
C:\Users\MyUserName\ScrapBooks\.wsb
C:\Users\MyUserName\ScrapBooks\public
C:\Users\MyUserName\ScrapBooks\public\tree
C:\Users\MyUserName\ScrapBooks\public\data
```

below configuration uses `C:\Users\MyUserName\ScrapBooks\public` as the root directory of the backend server and `C:\Users\MyUserName\ScrapBooks\.wsb` is never accessible:

```
[app]
root = public

[book ""]
name = scrapbook
top_dir = 
data_dir = data
tree_dir = tree
index = tree/map.html
no_tree = false
```

## Host multiple scrapbooks under the backend server
For example, to host `C:\Users\MyUserName\ScrapBooks` as the root directory of the backend server, with 3 scrapbooks at `C:\Users\MyUserName\ScrapBooks\scrapbook1`, `C:\Users\MyUserName\ScrapBooks\scrapbook2`, and `C:\Users\MyUserName\ScrapBooks\scrapbook2`.

Enter CLI, change working directory to `C:\Users\MyUserName\ScrapBooks`, and run `wsb config -ba` to generate config files, and edit `C:\Users\MyUserName\ScrapBooks\.wsb\config.ini` with text editor and modify `[book ""]` to the following:
> Above steps can be simplified to running `wsb --root "C:\Users\MyUserName\ScrapBooks" config -bae`.

```
[book ""]
name = Book1
top_dir = scrapbook1
data_dir = 
tree_dir = .wsb/tree
index = .wsb/tree/map.html
no_tree = false

[book "scrapbook2"]
name = Book2
top_dir = scrapbook2
data_dir = 
tree_dir = .wsb/tree
index = .wsb/tree/map.html
no_tree = false

[book "scrapbook3"]
name = Book3
top_dir = scrapbook3
data_dir = 
tree_dir = .wsb/tree
index = .wsb/tree/map.html
no_tree = false
```

And run `C:\Users\MyUserName\ScrapBooks\.wsb\serve.py` to start the backend server. Different scrapbooks can be switched form the sidebar (their display name are determined by the `name`s above).
