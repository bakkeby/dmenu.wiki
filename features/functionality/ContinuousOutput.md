The `ContinuousOutput` functionality, if enabled, makes dmenu print out the selected item
immediately as soon as it is selected.

This means that if you press `Ctrl+Return` to select more than one item then the selected item
will be output by dmenu directly. The highlighting in this case indicates that the menu item has
been selected. Doing `Ctrl+Return` on the menu item again to unselect it will result in the item
being output by dmenu a second time.

This behaviour originates from dmenu (the upstream suckless version).

If the functionality is disabled then dmenu will wait until the very end to output all the
selections. This behaviour originates from the
[multi-selection](https://tools.suckless.org/dmenu/patches/multi-selection/) patch for dmenu.

Back to [Functionality](Functionality).
