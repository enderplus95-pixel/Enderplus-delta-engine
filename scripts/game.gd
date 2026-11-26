extends Node2D

@onready var dialogue_box: PanelContainer = $UI/DialogueBox
@onready var dialogue_text: Label = $UI/DialogueBox/DialogueText

var has_seen_intro := false

func _ready() -> void:
	dialogue_box.hide()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE:
			get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		elif event.keycode == KEY_E:
			_show_interaction()

func _show_interaction() -> void:
	if not has_seen_intro:
		dialogue_text.text = "A quiet room, waiting for a story. Replace this sample with your own original dialogue."
		has_seen_intro = true
	else:
		dialogue_text.text = "You already explored this spot. Add another interaction in scripts/game.gd."
	dialogue_box.show()

func _process(_delta: float) -> void:
	if dialogue_box.visible and Input.is_key_pressed(KEY_SPACE):
		dialogue_box.hide()
