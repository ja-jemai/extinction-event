extends CharacterBody2D

signal health_changed(current_health: float, maximum_health: float)
signal stamina_changed(current_stamina: float, maximum_stamina: float)
signal attack_performed(damage: float, attack_position: Vector2, attack_direction: Vector2)
signal died

@export var move_acceleration: float = 300
@export var friction: float = 100
@export var max_speed: float = 50.0

@export var max_health: float = 100
var health: float = 100

@export var attack_damage: float = 10

@export var max_stamina: float = 100
@export var stamina_regen: float = 10
var stamina: float = 100

var is_swimming := false
var move_direction := Vector2.ZERO
var move_sensitivity_radius := 30
var wobble_intensity := 0.03
var wobble_speed := 5

var phase_angle := 0.0

var is_dead := false

@onready var sprite := $Sprite2D

func _ready() -> void: #sets initial stats and changes
	health = max_health
	stamina = max_stamina

	health_changed = emit(health, max_health)
	stamina_changed = emit(stamina, max_stamina)

func _input(event):
	if is_dead: #if the fih is dead then the function doesn't run 
		return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			is_swimming = event.pressed

func _physics_process(_delta):
	if is_dead:
		return

	if Input.is_action_just_pressed("attack"):
		attack()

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

func attack() -> void: #attack function of fih
	if is_dead:
		return

	var direction := (get_global_mouse_position() - global_position).normalized()

	attack_performed.emit(attack_damage, global_position, direction)

func take_damage(amount: float) -> void: #handles taking damage of fih
	if is_dead or is_amount <= 0.0:
		return
	
	health = maxf(0.0, health - amount)
	health_changed = emit(health, max_health)

	if health <= 0.0:
		die()

func heal(amount: float) -> void: #only used for taste the sun
	if is_dead or is_amount <= 0.0:
		return

	health = minf(max_health, health + amount)
	health_changed.emit(health, max_health)

func die() -> void: #used when the fih dies 
	if is_dead:
		return

	is_dead = true
	is_swimming = false
	velocity = Vector2.ZERO

	sprite.visible = false
	$CollissionShape2D.set_deferred("disbaled", true)

	died.emit()
	set_physics_process(false)