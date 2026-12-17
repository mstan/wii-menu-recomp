# Wii Menu Recomp

The Wii Menu as a native desktop application, with its own startup launcher,
system-data import, controller assignments and peripheral settings. This
repository owns the Menu's presentation and release configuration and pins the
[wiillr engine](https://github.com/mstan/wiillr) as a Git submodule.

Provide your own supported Wii Menu 4.3U NAND backup or extracted system folder.
Firmware, console keys, installed channel content and generated guest code are
external inputs. Preserve your managed NAND and per-user settings when updating.

![Wii Menu launcher](docs/images/wii-menu-launcher.png)

![Original Wii Menu channel grid](docs/images/wii-menu-running.png)

## Adaptive Fit to screen

Enable **Adaptive channel grid (experimental)** in **Mods** and select **Fit to
screen**, then resize the window. The original three rows remain, with two
columns in portrait and up to six in wider windows. The Menu viewport is capped
at 21:9; wider windows retain their size with side margins. Neighboring columns peek
through at the sides, and paging uses the original sliding animation. Channels
keep their original identities and NAND order.

The pointer, clock and bottom controls retain their proportions. Channel frames
blend with the original backdrop. Stock presentation remains available; channel
rearrangement is disabled while the adaptive mod is active. Other Menu screens
retain their original layouts. Android support is not implied.

![Adaptive Fit at 21:9 with the expanded-library page counter](docs/images/wii-menu-expanded-wide.png)

<img src="docs/images/wii-menu-fit-portrait.png" width="320" alt="Fit to screen with two columns and three rows in a portrait window">

[Setup, controls and peripherals](docs/wii-menu.md)
include four Wii Remote assignments, two USB ports and an SD Card slot. Keyboard
typing uses the USB keyboard peripheral independently of Wii Remote buttons.

## Expanded channel library

**Expanded channel library (experimental)** is available in **Mods**, disabled
by default. Choose 2x through 128x the stock 48 positions and
restart Wii Menu. Installed overflow channels appear after the stock positions;
the three rows, adaptive columns and original page transitions remain.
The main grid shows a Wii-style **X / Y** page counter that recalculates when
resizing changes the column count. At maximum capacity, six columns gives 342
pages, five gives 410, and two gives 1,024. The counter stays below the date;
stock capacity and other Menu screens keep their original presentation.
[Library setup, ordering, shortcuts and limits](docs/channel-library.md) explains
how this stays separate from native saves and stock channel order. Execution
support for each launched title remains a separate requirement.

## Run the Windows preview

Download the [0.1.4 Windows preview](https://github.com/mstan/wii-menu-recomp/releases/tag/v0.1.4),
extract the complete archive and open **Wii Menu**. Import your supported NAND
backup or extracted system folder in the launcher. The source-build arguments
below are not needed to run the downloaded application.

## Source build

Initialize the pinned engine recursively, then use its shared entry:

```powershell
git submodule update --init --recursive
python wiillr/tools/title.py --title product.json build --source ORIGINAL_NAND --build-dir WORK --output-dir OUTPUT --jobs 2
```

The engine verifies the original channel/system content, generates its native
catalog and fetches the pinned public source providers. No private catalog
download is required. Original inputs stay read-only. Windows builds use
MinGW-w64 and a Rust toolchain with the x86_64-pc-windows-gnu target for
the shared LZ11 decoder. Release builds are optimized. Keep `WORK` outside the source tree.
The engine also owns packaging, dependency closure and license notices.

The default branch and its pins describe the source build. Existing historical
release instructions describe their corresponding release, not this recipe.
Build success is separate from gameplay acceptance. Preserve native saves and
player settings when updating.
