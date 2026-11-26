# Shader Examples

These small Godot CanvasItem shaders are optional examples, not required engine features. Attach a `ShaderMaterial` to a compatible CanvasItem to try one.

## `scanlines.gdshader`

A subtle screen overlay. The sample game scene applies it to a full-screen `ColorRect`. Adjust `strength` and `line_density` in the ShaderMaterial to tune the effect.

## `posterize.gdshader`

Reduces the number of color levels sampled from a texture. Attach it to a `Sprite2D` or another CanvasItem that draws a texture. Adjust `color_steps` and `effect_mix`.

## `sprite_outline.gdshader`

Samples neighboring texture pixels to draw a simple outline around opaque sprite pixels. It expects a texture with transparent edges. Adjust `outline_color` and `outline_width`; visual quality depends on the source texture and scaling.

## Notes

Shaders can affect readability and accessibility. Keep contrast strong, avoid rapid flashing, and provide a way to disable full-screen effects in a future settings menu. Test each shader in the actual scene and renderer you plan to support.
