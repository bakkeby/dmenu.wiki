The `Xresources` functionality enables loading of colours from the X resources dotfile (typically
located at `~/.Xresources`).

This allows for colours for the bar and window borders to be changed without the need to recompile
dmenu.

The resource string for each colour scheme is defined as part of the `colors` array in the
configuration file, e.g.:

```c
static char *colors[SchemeLast][ColCount] = {
   /*                        fg         bg         resource prefix */
   [SchemeNorm]          = { "#bbbbbb", "#222222", "norm" },
   [SchemeSel]           = { "#eeeeee", "#005577", "sel" },
   [SchemeOut]           = { "#000000", "#00ffff", "out" },
   [SchemeBorder]        = { "#000000", "#005577", "border" },
   [SchemePrompt]        = { "#eeeeee", "#005577", "prompt" },
   [SchemeAdjacent]      = { "#eeeeee", "#770000", "adjacent" },
   [SchemeSelHighlight]  = { "#ffc978", "#005577", "selhl" },
   [SchemeNormHighlight] = { "#ffc978", "#222222", "normhl" },
   [SchemeHp]            = { "#bbbbbb", "#333333", "hp" },
};
```

The Xresource name will be on the form of `dmenu.<resource prefix>(fg|bg)color`.

Taking the "norm" prefix from the `SchemeNorm` scheme as an example, this will lead to
the following resource strings for the foreground and background colours:
   - dmenu.normfgcolor
   - dmenu.normbgcolor

Here is a list of the resources read, what colour scheme they belong to and whether they affect the
foreground or background colours. The resources have a `dmenu.` prefix.

| Colour Scheme                              | dmenu.\<foreground\>   | dmenu.\<background\>   |
|--------------------------------------------|------------------------|------------------------|
| [SchemeNorm](SchemeNorm)                   | normfgcolor            | normbgcolor            |
| [SchemeSel](SchemeSel)                     | selfgcolor             | selbgcolor             |
| [SchemeOut](SchemeOut)                     | outfgcolor             | outbgcolor             |
| [SchemeBorder](SchemeBorder)               | borderfgcolor          | borderbgcolor          |
| [SchemePrompt](SchemePrompt)               | promptfgcolor          | promptbgcolor          |
| [SchemeAdjacent](SchemeAdjacent)           | adjacentfgcolor        | adjacentbgcolor        |
| [SchemeSelHighlight](SchemeSelHighlight)   | selhlfgcolor           | selhlbgcolor           |
| [SchemeNormHighlight](SchemeNormHighlight) | normhlfgcolor          | normhlbgcolor          |
| [SchemeHp](SchemeHp)                       | hpfgcolor              | hpbgcolor              |

Additionally the font used by dmenu can be specified using the following resource string:
   - dmenu.font
---

### Example setup

```
! === dmenu foreground colors ===
dmenu.normfgcolor: #bbbbbb
dmenu.selfgcolor: #eeeeee
dmenu.outfgcolor: #333333
dmenu.borderfgcolor: #000000
dmenu.promptfgcolor: #eeeeee
dmenu.adjacentfgcolor: #eeeeee
dmenu.selhlfgcolor: #333333
dmenu.normhlfgcolor: #222222
dmenu.hpfgcolor: #333333

! === dmenu background colors ===
dmenu.normbgcolor: #533A51
dmenu.selbgcolor: #AF515A
dmenu.outbgcolor: #CBAB6B
dmenu.borderbgcolor: #AF515A
dmenu.promptbgcolor: #333333
dmenu.adjacentbgcolor: #BF616A
dmenu.selhlbgcolor: #EBCB8B
dmenu.normhlbgcolor: #CBAB6B
dmenu.hpbgcolor: #A3BE8C
```

![dmenu_example_xresources.jpg](features/functionality/Xresources/dmenu_example_xresources.jpg)

---

For general information about Xresources refer to:
   - https://wiki.archlinux.org/title/X_resources

Back to [Functionality](Functionality).
