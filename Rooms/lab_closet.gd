extends Node2D

func _ready():
	if EnteringGlobal.spawn_point == "lab":
		$Player.position = $LabSpawnPoint.position
	else:
		$Player.position = $BaseSpawnPoint.position
