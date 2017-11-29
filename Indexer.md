# Generate site index

A site indexer is built in and can be used to generate a list of the captured web pages.


## Usage

* The site indexer scans the data of a ScrapBook folder to generate index. The actual storage location is `<download folder>/<Scrapbook Folder>/data/` directory. You'd have to move the web page archive files that you want to be listed into it, if you didn't check "Save captured data in ScrapBook" when you captured pages.

* Enter the site indexer (toolbar button > Generate site index), drag and drop the ScrapBook folder into its tab (or pick it using the "pick a folder" or "pick ZIP files"), and wait for the indexing to complete.

* When the indexing process completes, a ZIP file is generated and downloadable. Extract its contents into the original ScrapBook folder and open the generated `tree/map.html` or `tree/frame.html` to view the list of captured pages.

* Files such as `tree/meta.js` and `tree/toc.js`, for metadata and table of contents (TOC) respectively, can be manually edited, as long as the data format is kept correct.

* The site indexer can be run repeatedly for a ScrapBook folder. Pages that are created, updated, or deleted after last indexing will be detected and the updated index files will be generated. A corresponding backup will be created for each file that should be updated (e.g. `tree.bak/meta.js` for `tree/meta.js`), and you can use the backup to restore it if something goes wrong. A zero-sized file will be created for each file that should be deleted, you can delete it or just leave it there (tip: locate them using the file manager with size sorting).

* After new pages are captured or metadata is edited, run this indexer repeatedly to add newly captured pages and to check for potential errors, and refresh `tree/map.html` or `tree/frame.html` to view the updated result.


## Tips

* You can check the "Auto download updated files" in the options page so that the updated files are downloaded and the old ones are overwritten automatically.

* You can add the generated `tree/map.html` or `tree/frame.html` to browser bookmarks for later use.

* You can create multiple ScrapBook folders as needed. To transfer data between them, move the item (a directory or archive file) from one ScrapBook folder to another, and run the site indexer for both ScrapBook folders to update the index. Additionally, you can drop multiple ScrapBook folders into the site indexer to index all of them at once.
