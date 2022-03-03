The `PrintIndex` functionality, if enabled, will make dmenu output the index of the selected item
rather than the selected item text.

Practical example:

![PrintIndex.jpg](features/functionality/PrintIndex.jpg)

By default if hitting enter on this selection the item text of "config.def.h" will be returned:

```sh
$ ls | dmenu
config.def.h
```

vs `-k` (or alternatively `-PrintIndex`) which enables printing of index:

```sh
$ ls | dmenu -k
2
```

The `PrintIndex` and the [PrintInputText](PrintInputText) functionalities are mutually exclusive
with the latter taking precedence.

The functionality originates from the
[printindex](https://tools.suckless.org/dmenu/patches/printindex/) patch for dmenu.

Back to [Functionality](Functionality).
