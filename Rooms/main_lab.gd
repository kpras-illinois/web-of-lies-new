extends Node2D

func _ready():
	if EnteringGlobal.spawn_point == "closet":
		$Player.position = $ClosetSpawnPoint.position
	else:
		$Player.position = $BoilerSpawnPoint.position
