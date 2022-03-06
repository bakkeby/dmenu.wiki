The `TabSeparatedValues` functionality, when enabled, will split input items at the first tab
character and only present the first part to the user.

In this scenario dmenu will match on, and return, the entire item string as usual.

This can be useful if representation and data should be separated. One example could be to have a
script that presents only audio track titles to the user, but still include the full filename in
the underlying script.

The functionality originates from the [tsv](https://tools.suckless.org/dmenu/patches/tsv/) patch
for dmenu.

Back to [Functionality](Functionality).
