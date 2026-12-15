extends TextureButton

@export var levelID : int
var highScore : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = str(levelID)
	$"../HS".text = str(Save.highScore[levelID-1])
	pressed.connect(_on_pressed.bind(levelID))
	
	if Save.currentLVL < levelID:
		self.disabled = true
	else:
		self.disabled = false


func _on_pressed(id: int) -> void:
	$"../../sfx".play()
	await $"../../sfx".finished
	AndroidTransition.change_scene_to_file("lvl" + str(id) + ".tscn")
