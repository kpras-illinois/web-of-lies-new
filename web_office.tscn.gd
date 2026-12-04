extends Node2D

@export var web_office_music: AudioStream

func _ready():
	if EnteringGlobal.spawn_point == "corridor":
		$Player.position = $CorridorSpawnPoint.position
	else:
		$Player.position = $BaseSpawnPoint.position
	if web_office_music:
		BackgroundMusicManager.play_music(web_office_music)
