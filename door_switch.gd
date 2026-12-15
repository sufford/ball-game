extends StaticBody2D

#a door that should be affected. Note: it should be door's hitbox, not Node itself.
@export var affectedDoor : Node2D
@export var inchAmounts : int
var isItAffected : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	affectedDoor.position.x = 0-(inchAmounts*(1*int(isItAffected)))



func doAffectDoor() -> void:
	isItAffected = not isItAffected
	print("affected door is ", affectedDoor)
