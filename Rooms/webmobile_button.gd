extends TextureButton

@export var fast_travel_screen: MarginContainer

func toggle_visibility(object):
	if object.visible:
		# makes menu invisible
		object.visible = false
	else:
		# makes menu visible
		object.visible = true

func _on_pressed() -> void:
	toggle_visibility(fast_travel_screen)
