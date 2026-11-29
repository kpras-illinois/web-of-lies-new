extends Node2D

@export var morgue_music: AudioStream

func _ready():
	if EnteringGlobal.spawn_point == "main morgue":
		$Player.position = $MainSpawnPoint.position
	else:
		$Player.position = $BaseSpawnPoint.position
	if morgue_music:
		BackgroundMusicManager.play_music(morgue_music)
