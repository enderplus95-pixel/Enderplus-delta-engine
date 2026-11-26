# Godot Setup and Project Structure

## Requirements

- Godot **4.x** (the project uses the Godot 4 scene and shader formats).
- A desktop system supported by your installed Godot build.

## Import and run

1. Download or clone the repository.
2. Open Godot and select **Import**.
3. Browse to `project.godot` and import it.
4. Press **F5** to run the configured main scene.

The project uses Godot's built-in UI actions (`ui_left`, `ui_right`, `ui_up`, and `ui_down`) for movement. These normally include arrow keys; add WASD bindings in **Project > Project Settings > Input Map** if they are not present in your Godot installation.

## Project structure

- `scenes/` contains `.tscn` scene files.
- `scripts/` contains GDScript files attached to the scenes or registered as an autoload.
- `shaders/` contains optional Godot CanvasItem shader examples.
- `data/` contains editable JSON examples; the starter scene does not yet load these files automatically.
- `assets/` is intentionally free of bundled franchise media.

## Save helper

`SaveManager` is registered as an autoload and writes JSON to Godot's user data directory, not into the project folder. Use `SaveManager.save_game({"chapter": 1})` to save a dictionary and `SaveManager.load_game()` to read it. The sample menu does not create save data by itself.

## Known limitations

- This is a tiny sample room, not a full editor, combat system, dialogue authoring tool, or export pipeline.
- The player has a simple colored polygon and no room-boundary collision yet.
- The JSON samples are examples and are not connected to the scene at runtime.
- No automated tests or platform-specific export presets are included.
