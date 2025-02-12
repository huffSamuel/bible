## Table of Contents
[x] Persist scroll state
[x] Persist book expanded state
[ ] Show verse picker after chapter select
[ ] Shift state off into Provider

## Reader
[ ] Tap to select verses
[ ] Verse actions
    - Highlight
    - Favorite
    - Share
    - Make notes
[ ] Refactor parsing paragraph components (like \d)
[ ] Sidebar that can align widgets with RichText.
    This will need to be 2 custom widgets, one for the Text, one for the Sidebar

## USFM Parsing
[ ] - Allow multi-line processing of markers. 
      Example:
        ```
        \v 1 Some thing that \add this is text  
        that should parse\add* even though they are separate lines
        ```