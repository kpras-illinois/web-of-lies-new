extends Area2D

var entered: bool = false

func _on_body_entered(_body: Node2D) -> void:
	if entered:
		return
	entered = true

func _on_body_exited(_body: Node2D) -> void:
	entered = false

func _physics_process(_delta: float) -> void:
	if entered:
		if Input.is_action_just_pressed("Interact"):
			SceneTransition.transition()
			await SceneTransition.on_transition_finished
			get_tree().change_scene_to_file("res://Rooms/police_exterior.tscn")
