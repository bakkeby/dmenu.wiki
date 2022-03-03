The `PrintInputText` functionality, if enabled, will make dmenu output the input text rather than
the text of the selected item.

Practical example:

![PrintInputText.jpg](features/functionality/PrintInputText.jpg)

By default if hitting enter on this selection the item text of "config.def.h" will be returned:

```sh
$ ls | dmenu
config.def.h
```

vs `-PrintInputText` which enables printing of input text:

```sh
$ ls | dmenu -PrintInputText
conf
```

The exception to this is when there is no input when the user hits enter then the text of the
selected will be returned instead.

The `PrintInputText` and the [PrintIndex](PrintIndex) functionalities are mutually exclusive
with the former taking precedence.

The functionality implies [continuos output](ContinuousOutput).

The functionality originates from the
[printinputtext](https://tools.suckless.org/dmenu/patches/printinputtext/) patch for dmenu.

Back to [Functionality](Functionality).
