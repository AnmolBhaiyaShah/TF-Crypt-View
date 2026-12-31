# TF Crypt View

A lightweight **x64 Notepad++ plugin** that lets you view, edit, and save encrypted High Moon Studios *Transformers* (`WFC` / `FOC` / `DOTM`) & Edge Of Reality's `ROTDS` `Coalesced.*` files directly inside a side panel — no need to manually decrypt and re-encrypt files with an external tool every time.

---

## Features

- **Editable side panel** — press **`Ctrl+T`** to open a docked right-side editor showing the decrypted text (similar to a preview pane, except fully editable).
- **One-step Save & Encrypt** — press **`Ctrl+S`** inside the panel (or click **Save & Encrypt**) to encrypt your changes back into the original file and automatically refresh the tab in Notepad++.
- **PC & Console support** — automatically detects and preserves **Little Endian** (PC) and **Big Endian** (Xbox 360 / PS3) formats.
- **Full block & encoding support** — preserves `CP1252` ANSI blocks, `UNICODE16BITBLOCK` UTF-16 blocks, and `EMPTYBLOCK` entries.
- **Safe atomic saves** — writes through a temporary file before replacing the target so an interrupted save will not corrupt your game file.
- **Built-in Find bar** — press **`Ctrl+F`** inside the panel (`Enter` / `Shift+Enter` for next/previous, `Esc` to close).
- **Word Wrap & theme matching** — toggle line wrapping and automatically match Notepad++'s light or dark editor colors.
- **Unsaved edit protection** — switching tabs preserves unsaved edits in the panel, and closing Notepad++ prompts before discarding changes.

---

## Requirements

- **Notepad++ (64-bit / x64)** on Windows

---

## Installation

### Option 1: Automated Installer (Recommended)
1. Download and extract this folder/release.
2. Double-click **`install.bat`**.
3. Accept the Administrator prompt if Notepad++ is installed in `Program Files`.
4. Restart Notepad++.

### Option 2: Manual Install
1. Copy `TFCryptView.dll` into a folder named `TFCryptView` inside your Notepad++ `plugins` directory:
   ```text
   <Notepad++ folder>\plugins\TFCryptView\TFCryptView.dll
   ```
   For a default 64-bit install:
   ```text
   C:\Program Files\Notepad++\plugins\TFCryptView\TFCryptView.dll
   ```
2. Restart Notepad++.

---

## Usage

1. Open an encrypted `Coalesced.int`, `Coalesced.ini`, or compatible TFGames configuration file in Notepad++.
2. Press **`Ctrl+T`** (or select **Plugins → TF Crypt View → Toggle Decrypted View**).
3. Edit the decrypted text in the right-side panel.
4. Press **`Ctrl+S`** while focused in the panel, click **Save & Encrypt**, or press **`Ctrl+Shift+S`** anywhere to encrypt and save back to the original file.

### Keyboard Shortcuts

| Shortcut | Where | Action |
| :--- | :--- | :--- |
| `Ctrl+T` | Notepad++ / Panel | Toggle decrypted side panel |
| `Ctrl+S` | Side Panel | Encrypt & save back to original file |
| `Ctrl+Shift+S` | Notepad++ | Encrypt & save back to original file |
| `Ctrl+F` | Side Panel | Open inline Find bar |
| `Enter` / `Shift+Enter` | Find Bar | Find next / previous |
| `Esc` | Find Bar | Close Find bar |
| `Ctrl+C` / `V` / `X` / `A` / `Z` / `Y` | Side Panel | Standard editing inside the decrypted panel |

> **Shortcut tip:** Notepad++ assigns `Ctrl+T` to `SCI_LINETRANSPOSE` by default. If `Ctrl+T` transposes lines instead of opening the panel, clear that shortcut in **Settings → Shortcut Mapper → Scintilla commands → `SCI_LINETRANSPOSE`**.

---

## Decrypted Text Markers

The side panel displays the standard `TFGames_Util_4.0` decrypted format:

| Marker | Meaning |
| :--- | :--- |
| `..LE` / `..BE` | Windows-1252 (`CP1252`) file — Little Endian (PC) / Big Endian (Xbox 360, PS3) |
| `LE` / `BE` | File containing one or more UTF-16 blocks |
| `ENDBLOCK` | Separator between blocks |
| `EMPTYBLOCK` | Zero-length block |
| `UNICODE16BITBLOCK` | Marks a UTF-16 block |

---

## Credits

- Based on the encryption/decryption format of **TFGames_Util_4.0** by Patrik Nusszer.
- Built for the [Notepad++](https://notepad-plus-plus.org/) plugin interface by Don Ho (GPLv3).
