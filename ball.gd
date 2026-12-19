extends CharacterBody2D

@export var ballSide = 1
@export var ballSideMovement : bool
@export var ballMovementBySide = 1
@export var ballMovementOpposite = -1

var SPEED = 500.0
var JUMP_VELOCITY = -400.0

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("return"):
		AndroidTransition.change_scene_to_file("menu.tscn")
	
	if Input.is_action_just_pressed("ballSideSwitch") and $"../GUI/TextureButton".visible == false:
		ballSideMovement = not ballSideMovement
		ballSide = 0+(1*int(ballSideMovement))
	
	if $"../GUI/TextureButton".visible == false and $"../GUI/timeUp".visible == false:
		var direction = ballMovementBySide * ballMovementOpposite
		#print("current ball position " + str(Vector2($".".position.x, $".".position.y)))
		
		if direction:
			if ballSide == 0:
				velocity = Vector2(-direction * SPEED, 0) #because i found out direction for ball is different lol
			elif ballSide == 1:
				velocity = Vector2(0, direction * SPEED)
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.y = move_toward(velocity.y, 0, SPEED)

		var collision = move_and_collide(velocity * delta)
		
		if collision:
			var normal = collision.get_normal()
			var collider = collision.get_collider()
			
			if collider.is_in_group("doorSwitch"):
				collider.doAffectDoor()
				$"../doorSwitch".play()
			
			if (ballSide == 0 and normal.x != 0) or (ballSide == 1 and normal.y != 0):
				doMovementSwitch()

func doMovementSwitch() -> void:
	ballMovementBySide *= -1

func doMovementMirror() -> void:
	ballMovementOpposite *= -1


func _on_star_body_entered(body: Node2D) -> void:
	$"../Star".queue_free()
	$"..".currentStar += 1
	$"..".currentStarScore = 120*$"..".currentStar
	$"../star get".play()
	$"..".timerSeconds += 30


func _on_star_2_body_entered(body: Node2D) -> void:
	$"../Star2".queue_free()
	$"..".currentStar += 1
	$"..".currentStarScore = 120*$"..".currentStar
	$"../star get".play()
	$"..".timerSeconds += 30


func _on_star_3_body_entered(body: Node2D) -> void:
	$"../Star3".queue_free()
	$"..".currentStar += 1
	$"..".currentStarScore = 120*$"..".currentStar
	$"../star get".play()
	$"..".timerSeconds += 30


func _on_goal_body_entered(body: Node2D) -> void:
	if body.name == "Ball":
		$"..".win()


func _on_wall_body_entered(body: Node2D) -> void:
	doMovementSwitch()
	print("wall hit")


func _on_x_2_area_entered(area: Area2D) -> void:
	$"../X2".queue_free()
	$"../x2 get".play()
	$"..".x2 = true
