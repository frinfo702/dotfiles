#!/usr/bin/env python3
"""Generate helix/themes/<name>.toml from the 16-color palettes below.

Syntax roles: keyword, string, function, type, number, operator, comment, as in
the preview page these were picked from. UI comes from vercel-dark (poolside-dark).
Then build the nvim colorschemes: python3 nvim/scripts/helix2nvim.py <names...>
"""
import pathlib

OUT = pathlib.Path(__file__).resolve().parent.parent / "helix" / "themes"

KEYS = "bg pn fg ln cm kw str fn ty num op acc sel cl warn err cur".split()  # cur is optional, defaults to acc
THEMES = {
    "indigo-monastery": "161a2e 1e2340 d6d8ea 4a5078 6b7199 a99be8 d9b872 8fb6f2 7ccfc4 e59a8a 9aa0c8 d9b872 2e3560 1c2138 e2b45f e5737a",
    "plum-lounge": "1c1520 261c2b e6d9e6 574760 7e6a85 d68bc7 e8c18c b7a0f0 8ccfd0 f0a08a a893ad d68bc7 3b2a42 231a28 e8c18c f07888",
    "teal-abyss": "0c171a 112126 c9e2e2 2f4c52 4f7177 3fd6c6 b8e986 7cc4ff c79bff ff9fb0 6f9aa0 3fd6c6 163a40 102024 f0d070 ff6b7a",
    "obsidian-shrine": "0e0e0f 17171a d8d6d0 3c3c40 66655f e8483a c7b88a f0ece2 8fa8a0 d9a066 8a8880 e8483a 2a2423 151516 d9a066 e8483a",
    "ash-lantern": "1c1b19 262422 dcd8d0 504c46 77726a f0943c c4c49a ece6da a3b8c8 f0b070 9a958c f0943c 36312a 22211e f0b070 e66a5a",
    "porcelain-morning": "f7f8fb e9ecf3 1f2633 a6aebe 8a93a5 1f4fd1 2b7a5a 0f2f7a 7a3fb0 c0532b 5a6477 1f4fd1 d6e0fa eef1f8 b07a00 c8303a",
    "linen-studio": "f6f2ea ebe4d6 2b2620 b3a892 958a76 3a5a8c 6b7a3a 7a3e2e 4b6e6a a8562e 7a7060 3a5a8c e2d8c2 efe9dc a87a10 b03a2e",
    "sage-greenhouse": "eef2ea e0e8da 22302a 9fb0a2 839486 3f7a4a 8a6a2a 1f5a6a 7a4a7a b85a3a 5f7064 3f7a4a cfe0cb e5ece0 a07800 b8403a",
    "rose-teahouse": "f8efee f0e0de 3a2a2c c0a2a4 a08a8c b84a6a 5a7a4a 7a3a4a 4a6a8a c06a3a 8a7072 b84a6a f0d4d8 f3e6e5 a87a20 c03040",
    "mint-atrium": "eef7f3 deefe7 1e2f2a 98b8ac 7fa093 0f8a7a c0702a 1f5a8a 8a4ab0 d0506a 5a7a70 0f8a7a c8eadf e3f1eb a07800 c83a4a",
    "lilac-daydream": "f4f1f9 e8e2f2 2c2638 b0a6c4 9488ab 6a4ac0 3a7a6a a0407a 2a6aa0 c0602a 7a7090 6a4ac0 e2daf4 ece7f5 a07a10 c03a50",
    "graphite-whiteboard": "fafaf8 ededea 1e1e1e b4b4ae 8e8e88 1f3fbf 1e7a3a b3261e 6a3fa0 c25e00 6a6a66 1f3fbf dfe4f5 f2f2ef c25e00 b3261e",
    "coral-coastline": "fdf6f2 f5e6de 2b2a33 c4ada4 a08e88 d0503c 2a7f8a 2c4f9a 5a7a2a b04a8a 7a6e70 d0503c f8d8cc f9ede7 a87000 c02f3a",
    "bone-abyss": "000000 0d0d0c d0cabd 2e2c28 4d4a44 f6f1e6 9f998d f6f1e6 d0cabd d0cabd 6a665e d0cabd 24221e 0a0a09 c9a85a c9605a",
    "fuchsia-noir": "000000 111111 e6e6e6 3a3a3a 6b6b6b ffffff a6a6a6 ffffff e6e6e6 e6e6e6 808080 e6e6e6 333333 0f0f0f d7af5f ff5f5f ff4fd8",
    "garnet-midnight": "0c0909 161010 c9bebe 3d3030 5e4e4e c8505a a89a9a eee4e4 c9bebe c8505a 726262 c8505a 2e1a1c 130e0e d0a050 e05a5a",
}

# vercel-dark maps these differently from the preview; pin them to the preview roles.
SCOPES = """\
"comment" = { fg = "comment", modifiers = ["italic"] }
"comment.line" = { fg = "comment", modifiers = ["italic"] }
"comment.block" = { fg = "comment", modifiers = ["italic"] }
"comment.documentation" = { fg = "comment", modifiers = ["italic"] }
"constant" = "orange"
"constant.numeric" = "orange"
"constant.builtin" = "orange"
"constant.builtin.boolean" = "orange"
"keyword.operator" = "pink"
"keyword.control.import" = "pink"
"function.builtin" = "purple"
"variable.other.member" = "editor_foreground"
# vercel-dark paints popups in the selection color, which hides the selected row in pickers;
# use the panel color instead so floats stay distinct from both the editor and the selection
"ui.popup" = { fg = "text", bg = "surface" }
"""


def mix(a, b, t):
    """a blended toward b by t (0..1)."""
    x = [int(a[i : i + 2], 16) for i in (1, 3, 5)]
    y = [int(b[i : i + 2], 16) for i in (1, 3, 5)]
    return "#" + "".join(f"{round(p + (q - p) * t):02x}" for p, q in zip(x, y))


def palette(c):
    bg, fg = c["bg"], c["fg"]
    dark = sum(int(bg[i : i + 2], 16) for i in (1, 3, 5)) < 384
    return {
        "background": bg,
        "surface": c["pn"],
        "elevated_surface": mix(c["pn"], fg, 0.06),
        "element_hover": mix(bg, fg, 0.05),
        "element_selected": mix(c["pn"], fg, 0.2),  # selected row in floats (pickers, completion)
        "active_line": c["cl"],
        "highlighted_line": c["sel"],
        "selection": c["sel"],
        "border": mix(bg, fg, 0.25),
        "focused_border": c["acc"],
        "text": fg,
        "text_bright": mix(fg, "#ffffff" if dark else "#000000", 0.4),
        "text_muted": mix(bg, fg, 0.6),
        "text_disabled": c["ln"],
        "editor_foreground": fg,
        "icon_muted": c["cm"],
        "line_number": c["ln"],
        "active_line_number": fg,
        "invisible": mix(bg, fg, 0.15),
        "wrap_guide": mix(bg, fg, 0.15),
        "indent_guide": mix(bg, fg, 0.08),
        "predictive": c["cm"],
        "accent": c["acc"],
        "pink": c["kw"],
        "red": c["err"],
        "green": c["str"],
        "orange": c["num"],
        "blue": c["ty"],
        "purple": c["fn"],
        "cyan": c["ty"],
        "muted_blue": c["str"],
        "comment": c["cm"],
        "syntax_punctuation": c["op"],
        "cursor": c.get("cur", c["acc"]),
        "diagnostic_error": c["err"],
        "diagnostic_warning": c["warn"],
        "diagnostic_info": c["ty"],
        "diagnostic_hint": c["str"],
        "search_match": mix(bg, c["acc"], 0.25),
    }


def main():
    for name, hexes in THEMES.items():
        c = dict(zip(KEYS, ("#" + h for h in hexes.split())))
        lines = [
            f"# {name} — generated by scripts/gen-palette-helix-themes.py; edit the script, not this file.",
            'inherits = "vercel-dark"',
            "",
            SCOPES,
            "[palette]",
            *(f'{k} = "{v}"' for k, v in palette(c).items()),
        ]
        (OUT / f"{name}.toml").write_text("\n".join(lines) + "\n")
    print(" ".join(THEMES))


if __name__ == "__main__":
    main()
