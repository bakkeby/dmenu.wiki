The `InstantReturn` functionality, if enabled, makes dmenu select and return an item immediately
if there is only one matching option left.

As an example here is a menu that asks for "Yes" or "No". The `-n` parameter (alternatively
`-InstantReturn`) enables this functionality while the `-i` (alternatively `-NoCaseSensitive`)
makes the matching case insensitive.

```sh
$ echo "Yes\nNo" | dmenu -n -i
Yes
```

As the selection is instant the user only needs to press `y` or `n` on the keyboard. If the
functionality is disabled then the user has to confirm the selection by pressing enter (return).

This functionality originates from the [instant](https://tools.suckless.org/dmenu/patches/instant/)
patch for dmenu.

Back to [Functionality](Functionality).
