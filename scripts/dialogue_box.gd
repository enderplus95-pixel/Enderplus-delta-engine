extends Control

@onready var message_label: Label = $PanelContainer/Message

func show_message(message: String) -> void:
	message_label.text = message
	show()

func dismiss() -> void:
	hide()
