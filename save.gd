extends Node

const SAVE_PATH := "user://ballGame.cfg"

var currentLVL: int = 1
var highScore: Array = []

func _ready() -> void:
	if highScore.is_empty():
		highScore.resize(16)
		highScore.fill(0)
	load_game()
	print("there are "+str(currentLVL)+ " unlocked levels with following scores: "+str(highScore))

func save_game() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("game", "currentLVL", currentLVL)
	cfg.set_value("game", "highScore", highScore)
	cfg.save(SAVE_PATH)

func load_game() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	currentLVL = cfg.get_value("game", "currentLVL", 1)
	highScore = cfg.get_value("game", "highScore", [])
	if highScore.size() < 16:
		highScore.resize(16)
		highScore.fill(0)
