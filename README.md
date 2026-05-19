# Google Sans Code — Nerd Font

Patches the [Google Sans Code](https://fonts.google.com/specimen/Google+Sans+Code) static monospace fonts with [Nerd Fonts](https://www.nerdfonts.com/) symbols using Docker. No local Python or FontForge installation required.

## Requirements

- Docker

## Usage

Unzip `Google_Sans_Code.zip` then run;

```bash
bash patch.sh
```

The script will:

1. Pull the `nerdfonts/patcher` Docker image (first run only)
2. Patch each of the 12 static monospace weights with `--mono --complete`
3. Write the patched TTFs to `./output/`

## Output

Patched fonts land in `./output/` and are named by the patcher, e.g. `GoogleSansCodeNerdFont-Bold.ttf`.

## Patcher options

| Flag | Effect |
|------|--------|
| `--mono` | Forces all Nerd Font glyphs to single-cell width — best for terminal emulators |
| `--complete` | Includes all available Nerd Font symbol sets |

## Font variants patched

The 12 static monospace weights (Regular, Light, Medium, SemiBold, Bold, ExtraBold — each with an Italic counterpart). The proportional and variable font files included in the original download are not patched.

## License

Google Sans Code is licensed under the [SIL Open Font License 1.1](OFL.txt).
