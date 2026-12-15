extends Node2D
var finished : bool

var nextLevel = Global.lvl+1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("next level is ", nextLevel)
	print("current level is ", Global.lvl)
	if Save.currentLVL > Global.lvl:
			$Next.show()
			print("level already beaten")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if finished:
		return
	if $Label.text == str(Global.score):
		$"score counting".stop()
		if Global.x2Collect and $X2.visible == false:
			$X2.show()
			$x2.play()
			Global.score *= 2
			$Label.text = str(Global.score)
		if Save.highScore[Global.lvl-1] < Global.score and Save.highScore[Global.lvl-1] != 0:
			Save.highScore[Global.lvl-1] = Global.score
			Save.save_game()
			$ScoreSign.hide()
			$NewHighscoreSign2.show()
			$newScore.play()
			print("new high score for this level is "+str(Save.highScore[Global.lvl-1]))
		if Global.score > 10000 and Save.currentLVL < nextLevel:
			$Next.show()
			Save.currentLVL += 1
			Save.highScore[Global.lvl-1] = Global.score
			Save.save_game()
			print("level is beated, current unlocked level is "+str(Save.currentLVL))
		finished = true
		$Timer.stop()

func _on_next_pressed() -> void:
	$next.play()
	await $next.finished
	if nextLevel == 12:
		AndroidTransition.change_scene_to_file("tip3.tscn")
	elif nextLevel == 7:
		AndroidTransition.change_scene_to_file("tip4.tscn")
	elif nextLevel > 16:
		AndroidTransition.change_scene_to_file("dvloperMessage.tscn")
	else:
		AndroidTransition.change_scene_to_file("lvl"+str(nextLevel)+".tscn")


func _on_home_pressed() -> void:
	$home.play()
	await $home.finished
	AndroidTransition.change_scene_to_file("res://menu.tscn")


func _on_retry_pressed() -> void:
	$restart.play()
	await $restart.finished
	AndroidTransition.change_scene_to_file("lvl"+str(Global.lvl)+".tscn")


func _on_timer_timeout() -> void:
	if not finished:
		$Label.text = str(mini(Global.score, int(snapped(move_toward(int($Label.text), Global.score, 50), 50)) if int($Label.text) + 50 < Global.score else Global.score))
