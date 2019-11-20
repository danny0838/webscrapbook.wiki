# Import ScrapBook X Data

The [site indexer](Indexer) of WebScrapBook supports reading metadata from ScrapBook X. You can simply enter the site indexer and pick a ScrapBook X folder to build a site index. After that the original ScrapBook X data tree will be available using the generated `tree/map.html` or `tree/frame.html`.

After the site index is built, ScrapBook X config files can, and would better, be deleted, especially the `scrapbook.rdf` file in the main directory, to avoid a potential confusion when you build site index repeatedly in the future.

A demo procedure for reference:
1. Copy the ScrapBook X folder to a new location. (WebScrapBook doesn't rely on the original location. And it's always good to make a full backup.)
1. All files and folders other than `data/`, `icon/`, `scrapbook.rdf`, and manually created ones in the copied ScrapBook X folder are meaningless for WebScrapBook (and there's no plan to support them in the future), and you can delete them or leave them alone for future reference.
1. Enter the site indexer (toolbar button > Generate site index).
1. Drag the copied ScrapBook X folder into the tab of the site indexer, and wait for the indexing to complete.
1. Download the generated ZIP pack and extract the contents to the copied ScrapBook X folder.
1. Enter the copied ScrapBook X folder. Open `tree/map.html` or `tree/frame.html` to check if you can see the original ScrapBook X data tree. If yes, you are done.
1. Delete `scrapbook.rdf` to avoid a conflict on future indexing.
