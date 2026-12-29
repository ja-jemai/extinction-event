class_name FihBody2D extends CharacterBody2D

signal health_changed(current: float, maximum: float)
signal stamina_changed(current: float, maximum: float)
signal attack_performed(damage: float, attack_position: Vector2, attack_direction: Vector2)
signal died

@export var move_acceleration: float = 300
@export var friction: float = 100
@export var max_speed: float = 50.0
@export var max_health: float = 100.0
@export var max_stamina: float = 100.0
@export var attack_damage: float = 10.0

var health: float
var stamina: float 
var is_swimming := false
var is_dead := false
var move_direction := Vector2.ZERO
var move_sensitivity_radius := 30
var wobble_intensity := 0.05
var wobble_speed := 5
var turn_speed: float = 15.0

var phase_angle := 0.0

@onready var sprite := $Sprite2D
@onready var collision_shape := $CollisionShape2D

func _ready():
    health = max_health
    stamina = max_stamina

    health_changed.emit(health, max_health)
    stamina_changed.emit(stamina, max_stamina)

func _input(event):
    if is_dead:
        return
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT:
            is_swimming = event.pressed

func _physics_process(delta):
    if is_dead:
        return

    if InputMap.has_action("attack") and Input.is_action_just_pressed("attack"):
        attack()

    if is_swimming:
        # Hi jemai if ur reading this i made it more of an accelerating motion so its more slippery
        
        # Accelerate toward a particular point
        # Set a max velocity cap
        var mouse_position = get_global_mouse_position()
        var direction_vector = mouse_position - global_position
        move_direction = direction_vector.normalized() * min(direction_vector.length() / move_sensitivity_radius, 1)
        
        velocity += move_direction * move_acceleration * delta
        
        rotation = rotate_toward(rotation, direction_vector.angle(), turn_speed * delta)
        
        phase_angle += delta * 2.0 * PI * wobble_speed
        
        sprite.rotation = sin(phase_angle) * wobble_intensity
        
    else:
        # Add friction; just put velocity toward zero
        move_direction = Vector2.ZERO
        velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
    
    # Cap velocity at a particular speed
    velocity = velocity.limit_length(max_speed)
    
    #print("vel:", velocity, " wall:", is_on_wall())
    #print("phase_angle:", phase_angle)
        
    move_and_slide()

func attack() -> void:
    if is_dead:
        return
    # Emit a signal to notify other nodes that an attack has been performed
    var attack_position = global_position + Vector2(cos(rotation), sin(rotation)) * 20
    var attack_direction = Vector2(cos(rotation), sin(rotation))
    attack_performed.emit(attack_damage, attack_position, attack_direction)

func take_damage(damage: float) -> void:
    if is_dead:
        return
    health -= damage
    health_changed.emit(health, max_health)
    
    var damage_flash_tween: Tween = create_tween()
    
    const total_duration: float = 0.2
    const flashes: int = 3
    
    for i in flashes:
        damage_flash_tween.tween_property(sprite, "modulate", Color.RED, total_duration/(flashes*2))
        damage_flash_tween.tween_property(sprite, "modulate", Color.WHITE, total_duration/(flashes*2))
        
        
    if health <= 0:
        die()

func die() -> void:
    is_dead = true
    velocity = Vector2.ZERO

    sprite.hide()

    collision_shape.set_deferred("disabled", true)

    died.emit()

    set_physics_process(false)
    set_process_input(false)
