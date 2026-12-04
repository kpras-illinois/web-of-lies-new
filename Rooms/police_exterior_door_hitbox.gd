extends Area2D

var entered = false

func _on_body_entered(_body: Node2D) -> void:
	if entered:
		return
	entered = true
	SceneTransition.transition()
	await SceneTransition.on_transition_finished
	EnteringGlobal.spawn_point = "exterior"
	get_tree().change_scene_to_file("res://police_station_corridor.tscn")

func _on_body_exited(_body: Node2D) -> void:
	entered = false
