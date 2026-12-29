extends CharacterBody2D

@export var move_acceleration: float = 300
@export var friction: float = 100
@export var max_speed: float = 50.0

var is_swimming := false
var move_direction := Vector2.ZERO
var move_sensitivity_radius := 30
var wobble_intensity := 0.03
var wobble_speed := 5

var phase_angle := 0.0

@onready var sprite := $Sprite2D

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			is_swimming = event.pressed

func _physics_process(_delta):
	if is_swimming:
		# Hi jemai if ur reading this i made it more of an accelerating motion so its more slippery
		
		# Accelerate toward a particular point
		# Set a max velocity cap
		var mouse_position = get_global_mouse_position()
		var direction_vector = mouse_position - global_position
		move_direction = direction_vector.normalized() * min(direction_vector.length() / move_sensitivity_radius, 1)
		
		velocity += move_direction * move_acceleration * _delta
		
		sprite.rotation = direction_vector.angle() + sin(phase_angle)*wobble_intensity
		
		phase_angle += _delta * 2.0 * PI * wobble_speed
	else:
		# Add friction; just put velocity toward zero
		move_direction = Vector2.ZERO
		velocity = velocity.move_toward(Vector2.ZERO, friction * _delta)
	
	# Cap velocity at a particular speed
	velocity = velocity.limit_length(max_speed)
	
	print("vel:", velocity, " wall:", is_on_wall())
	print("phase_angle:", phase_angle)
		
	move_and_slide()
