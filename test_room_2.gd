extends Node2D

@export var police_corridor_music: AudioStream

func _ready():
	if EnteringGlobal.spawn_point == "office":
		$Player.position = $OfficeSpawnPoint.position
	else:
		$Player.position = $ExteriorSpawnPoint.position
	if police_corridor_music:
		BackgroundMusicManager.play_music(police_corridor_music)

func _on_entering_from_outside():
	$Player.position = $ExteriorSpawnPoint.position

func _on_entering_from_office():
	$Player.position = $OfficeSpawnPoint.position
