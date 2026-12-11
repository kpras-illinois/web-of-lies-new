extends MarginContainer

@export var fast_travel_screen: MarginContainer

var morgueUnlocked: bool = true
var labUnlocked: bool = true

func toggle_visibility(object):
	if object.visible:
		# makes menu invisible
		object.visible = false
	else:
		# makes menu visible
		object.visible = true

func _on_webmobile_ui_toggle_pressed() -> void:
	toggle_visibility(fast_travel_screen)

func _on_morgue_pressed() -> void:
	#Hides screen to prevent it from being clicked multiple times
	toggle_visibility(fast_travel_screen)
	#Lets global know where player is travelling from
	EnteringGlobal.spawn_point = "ui"
	# checks if you unlocked the morgue
	if morgueUnlocked:
		# plays fading animation before moving
		SceneTransition.transition()
		await SceneTransition.on_transition_finished
		get_tree().change_scene_to_file("res://Rooms/morgue_reception.tscn")

func _on_laboratory_pressed() -> void:
	#Hides screen to prevent it from being clicked multiple times
	toggle_visibility(fast_travel_screen)
	#Lets global know where player is travelling from
	EnteringGlobal.spawn_point = "ui"
	# checks if you unlocked the lab
	if labUnlocked:
		# plays fading animation before moving
		SceneTransition.transition()
		await SceneTransition.on_transition_finished
		get_tree().change_scene_to_file("res://Rooms/lab_closet.tscn")
