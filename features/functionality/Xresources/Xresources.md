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

The Xresource name will be on the form of `dmenu.<resource prefix>.(fg|bg).color`.

Taking the "norm" prefix from the `SchemeNorm` scheme as an example, this will lead to
the following resource strings for the foreground and background colours:
   - dmenu.norm.fg.color
   - dmenu.norm.bg.color

Here is a list of the resources read, what colour scheme they belong to and whether they affect the
foreground or background colours. The resources have a `dmenu.` prefix.

| Colour Scheme                              | dmenu.\<foreground\>   | dmenu.\<background\>   |
|--------------------------------------------|------------------------|------------------------|
| [SchemeNorm](SchemeNorm)                   | norm.fg.color            | norm.bg.color        |
| [SchemeSel](SchemeSel)                     | sel.fg.color             | sel.bg.color         |
| [SchemeOut](SchemeOut)                     | out.fg.color             | out.bg.color         |
| [SchemeBorder](SchemeBorder)               | border.fg.color          | border.bg.color      |
| [SchemePrompt](SchemePrompt)               | prompt.fg.color          | prompt.bg.color      |
| [SchemeAdjacent](SchemeAdjacent)           | adjacent.fg.color        | adjacent.bg.color    |
| [SchemeSelHighlight](SchemeSelHighlight)   | selhl.fg.color           | selhl.bg.color       |
| [SchemeNormHighlight](SchemeNormHighlight) | normhl.fg.color          | normhl.bg.color      |
| [SchemeHp](SchemeHp)                       | hp.fg.color              | hp.bg.color          |

Optionally the fonts used by dmenu can be specified using the following resource strings:
   - dmenu.font
   - dmenu.selfont
   - dmenu.outfont

---

### Example setup

```
! === dmenu foreground colors ===
dmenu.norm.fg.color: #bbbbbb
dmenu.sel.fg.color: #eeeeee
dmenu.out.fg.color: #333333
dmenu.border.fg.color: #000000
dmenu.prompt.fg.color: #eeeeee
dmenu.adjacent.fg.color: #eeeeee
dmenu.selhl.fg.color: #333333
dmenu.normhl.fg.color: #222222
dmenu.hp.fg.color: #333333

! === dmenu background colors ===
dmenu.norm.bg.color: #533A51
dmenu.sel.bg.color: #AF515A
dmenu.out.bg.color: #CBAB6B
dmenu.border.bg.color: #AF515A
dmenu.prompt.bg.color: #333333
dmenu.adjacent.bg.color: #BF616A
dmenu.selhl.bg.color: #EBCB8B
dmenu.normhl.bg.color: #CBAB6B
dmenu.hp.bg.color: #A3BE8C
```

![dmenu_example_xresources.jpg](features/functionality/Xresources/dmenu_example_xresources.jpg)

---

For general information about Xresources refer to:
   - https://wiki.archlinux.org/title/X_resources

Back to [Functionality](Functionality).
