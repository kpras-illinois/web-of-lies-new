extends Area2D

# variable to see if "door" has been interacted with
var entered = false

func _on_body_entered(_body: PhysicsBody2D):
	entered = true # door is being contacted
	EnteringGlobal.spawn_point = "reception"
	SceneTransition.transition()
	await SceneTransition.on_transition_finished
	entered = false
	get_tree().change_scene_to_file("res://Rooms/main_morgue.tscn")
