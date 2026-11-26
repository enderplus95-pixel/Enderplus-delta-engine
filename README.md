# Godot Starter Prototype

This repository now includes a minimal **Godot 4.x** starter prototype with original placeholder visuals, basic movement, a sample interaction, a menu, and example CanvasItem shaders. It is a foundation to experiment with—not a finished game-making editor or a recreation of Undertale or Deltarune.

## Run it

1. Install Godot 4.x from the official Godot website.
2. In Godot, choose **Import** and select this repository’s `project.godot` file.
3. Open the project and press **F6** to run the current scene or **F5** to run the project.
4. Choose **Start Prototype**. Move with arrow keys or WASD, press **E** to interact, **Space** to dismiss the sample text, and **Esc** to return to the menu.

The first run may take a moment while Godot imports project files. There is no separate build script or automated test suite yet.

## Project map

- `scenes/` — main menu, sample room, player, and reusable dialogue UI.
- `scripts/` — menu navigation, movement, interaction, dialogue helper, and JSON save helper.
- `shaders/` — optional scanline, posterize, and sprite-outline shader examples.
- `data/` — small JSON examples for room and dialogue content.
- `assets/` — place original or appropriately licensed media here.
- `docs/` — planning, setup, controls, shader, and asset guidance.

See [Godot Setup](docs/GODOT_SETUP.md), [Controls](docs/CONTROLS.md), and [Shader Guide](docs/SHADERS.md) for details. All example visuals and text are placeholders intended to be replaced with your own original work.

## Important

This is an unofficial fan-project toolkit starter and is not affiliated with or endorsed by the Undertale or Deltarune rights holders. This repository does not include their assets. Check current official policies and asset licenses before using any third-party material. Non-commercial intent by itself does not grant permission.
