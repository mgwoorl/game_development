extends Node2D

var speed: float = 0
var max_speed: float = 500
@onready var shield_sprite: Sprite2D = get_node("ShipArea/ShipSprite/ShieldSprite")
@onready var flame_sprite: Sprite2D = get_node("FlameSprite")

func _process(delta):
	var label: Label = get_node("PositionLabel")
	label.text = "Position %v" % position
	
	if Input.is_action_pressed("ui_left"):
		rotation -= 0.1
	
	if Input.is_action_pressed("ui_right"):
		rotation += 0.1

	if Input.is_action_pressed("ui_up"):
		speed += 5
		
		if speed > max_speed:
			speed = max_speed
	
	if Input.is_action_pressed("ui_down"):
		speed -= 5

		if speed < 0:
			speed = 0
			
	var x = 0.1 * cos(rotation + PI/2)
	var y = 0.1 * sin(rotation + PI/2)
	print(rotation)
	position += speed * delta * Vector2(x, y).normalized()
	
	if speed > 0:
		flame_sprite.visible = true
		var flame_scale = 0.5 + (speed / max_speed)
		flame_sprite.scale = Vector2(1, flame_scale)
	else:
		flame_sprite.visible = false

func damage():
	shield_sprite.visible = false
	
	var timer = Timer.new()
	timer.wait_time = 3.0
	timer.one_shot = true
	timer.timeout.connect(_restore_shield)
	add_child(timer)
	timer.start()

func _restore_shield():
	shield_sprite.visible = true
