extends Node2D

@export var morgue_music: AudioStream

func _ready():
	if EnteringGlobal.spawn_point == "reception":
		$Player.position = $ReceptionSpawnPoint.position
	else:
		$Player.position = $OfficeSpawnPoint.position
	if morgue_music:
		BackgroundMusicManager.play_music(morgue_music)
