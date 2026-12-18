<p align="center">
  <img src="docs/media/marginlight-icon.png" width="112" height="112" alt="Marginlight icon: a mint stroke crossing a screen outline">
</p>
<h1 align="center">Marginlight</h1>
<p align="center"><strong>Draw over whatever’s on your Mac.</strong></p>
<p align="center">Circle a detail, mark up a mockup, or guide someone through a demo without leaving the app you’re showing.</p>
<p align="center">
  <img src="https://img.shields.io/badge/macOS-13%2B-182C34?logo=apple&amp;logoColor=white" alt="macOS 13 or later">
  <img src="https://img.shields.io/badge/native-Swift%20%2B%20AppKit-BA4C32?logo=swift&amp;logoColor=white" alt="Native Swift and AppKit">
  <img src="https://img.shields.io/badge/privacy-on--device-22745C" alt="On-device">
  <img src="https://img.shields.io/badge/install-from%20source-395471" alt="Build from source">
</p>
<p align="center"><a href="#quick-start">Quick start</a> · <a href="#features">Features</a> · <a href="#shortcuts">Shortcuts</a> · <a href="#privacy">Privacy</a></p>

![Marginlight drawing arrows, loops, and highlights over a staged macOS design review](docs/media/live-annotation.webp)

## Features

| When you want to… | Use |
| --- | --- |
| Mark up an app, slide, or document | Pen, highlighter, arrows, text, and eraser in a floating toolbar. Choose a color and stroke width, or open the custom color picker. |
| Clean up a rough shape | Draw and hold briefly. Snap recognizes lines, arrows, boxes, ellipses, triangles, and open polylines. Keep holding and drag to resize or rotate before committing. |
| Guide attention without drawing | Use the cursor halo or dim everything outside the pointer’s spotlight. Both work with Draw off, so you can still interact with the app underneath. |
| Keep or clear your marks | Undo, clear, set marks to fade, or export them as a transparent PNG. The desktop underneath is not part of the export. |

![Marginlight spotlight focusing on a control in a staged macOS document window](docs/media/spotlight.webp)

*Both examples use staged content with Marginlight’s native annotation and toolbar rendering; no personal desktop data is shown.*

## Quick start

**Requires macOS 13 or later and Xcode Command Line Tools.** From a checkout of this repository:

```sh
./build-app.sh
cp -R Marginlight.app /Applications/
open /Applications/Marginlight.app
```

Click **Draw** in the floating toolbar, mark up the screen, then press **Esc** to stop drawing. The **Draw** menu-bar item can show the toolbar again, customize the shortcut, or enable **Launch at Login**. The toolbar’s close button only hides it; choose **Quit Marginlight** to exit.

If you’re upgrading from **Screen Draw**, quit the old copy before opening Marginlight. If you enabled Launch at Login, check it again after installing the renamed app.

## Shortcuts

| Shortcut | Action |
| --- | --- |
| `Control Option D` | Enter or exit drawing mode while Marginlight is running. |
| `Escape` | Cancel the current action or leave drawing mode. |
| `P` / `H` / `A` / `T` / `E` | Pen / highlighter / arrow / text / eraser while drawing. |
| `Control Option H` | Toggle the cursor halo. |
| `Command Z` or right-click | Undo a mark. |
| Middle-click, then drag | Select and move a mark. |
| `Command Shift C` | Clear the annotations. |
| `Command Shift S` | Export the annotations as a PNG. |

## Privacy

No account, cloud service, screen recording, or Accessibility permission. Marginlight draws on a separate layer and exports only the annotations. Launch at Login is optional.

## Development

Run `swift run ScreenDrawStateTests` for the drawing-state and geometry checks. For an archive or a signed build, open `ScreenDraw.xcodeproj` in full Xcode and configure signing for the `ScreenDraw` scheme. See the [project report](docs/ScreenDraw-Project-Report.md) for architecture and gestures.
