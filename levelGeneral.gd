extends Node2D

@export var levelID: int

var timerSeconds = 100
var currentStarScore = 0
var currentStar = 0

var freeze : bool
var x2 : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#because of level editing
	$GUI.show()
	$GUI.move_to_front()
	
	#to erase currentScore
	Global.score = 0
	Global.x2Collect = false
	Global.lvl = levelID


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if freeze == false:
		$GUI/TimerText.text = str(timerSeconds)
		$GUI/StarScore.text = str(0+(120*currentStar))
		if timerSeconds <= 0:
			gameOver()
			freeze = true
		
		if currentStar == 1:
			star1Get()
		elif currentStar == 2:
			star2Get()
		elif currentStar == 3:
			star3Get()

func gameOver() -> void:
	$GUI/loseSFX.play()
	$GUI/timeUp.show()

func win():
	#(timer * amounts of stars collected/3) * (x2 if it was collected)
	Global.score = int(timerSeconds * maxf(1.0, currentStarScore / 4.0))
	if x2:
		Global.x2Collect = true
	print(Global.score)
	get_tree().change_scene_to_file("res://winScreen.tscn")

func _on_timer_countdown_timeout() -> void:
	if timerSeconds > 0:
		timerSeconds -= 1
		
func star1Get() -> void:
	$GUI/StarGrey1.hide()
	$GUI/Star1.show()

func star2Get() -> void:
	$GUI/StarGrey2.hide()
	$GUI/Star2.show()

func star3Get() -> void:
	$GUI/StarGrey3.hide()
	$GUI/Star3.show()


func _on_texture_button_pressed() -> void:
	$GUI/TextureButton.hide()
	$GUI/TimerCountdown.start()


func _on_time_up_pressed() -> void:
	get_tree().reload_current_scene()
