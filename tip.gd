extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_to_tip_2_pressed() -> void:
	$sfx.play()
	await $sfx.finished
	AndroidTransition.change_scene_to_file("res://tip2.tscn")


func _on_to_lvl_1_pressed() -> void:
	$sfx.play()
	await $sfx.finished
	AndroidTransition.change_scene_to_file("res://lvl1.tscn")


func _on_to_lvl_12_pressed() -> void:
	$sfx.play()
	await $sfx.finished
	AndroidTransition.change_scene_to_file("res://lvl12.tscn")


func _on_message_pressed() -> void:
	$sfx.play()
	await $sfx.finished
	AndroidTransition.change_scene_to_file("res://menu.tscn")


func _on_to_lvl_7_pressed() -> void:
	$sfx.play()
	await $sfx.finished
	AndroidTransition.change_scene_to_file("res://lvl7.tscn")
