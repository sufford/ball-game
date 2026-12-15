extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_how_pressed() -> void:
	$GUI.hide()
	$HowText.show()
	$HowMenyOpen.play()


func _on_texture_button_pressed() -> void:
	if $HowText.visible == true:
		$HowText.hide()
		$GUI.show()
		$HowMenyClosed.play()


func _on_close_pressed() -> void:
	get_tree().quit()


func _on_levels_pressed() -> void:
	$playSFX.play()
	await $playSFX.finished
	AndroidTransition.change_scene_to_file("res://levelSelect.tscn")


func _on_play_pressed() -> void:
	$playSFX.play()
	await $playSFX.finished
	AndroidTransition.change_scene_to_file("res://tip1.tscn")
