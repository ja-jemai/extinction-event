extends RigidBody2D

var max_health: float = 100.0
var health: float = max_health
var attack: float = 50.0

var time: float = 0.0
var last_attacked: Dictionary
var damage_cooldown = 1.00
var damage_flash_tween: Tween

@onready var sprite: Sprite2D = $Sprite2D
@onready var healthbar: ProgressBar = $ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta

func _physics_process(_delta: float) -> void:
	#var bodies = $Hurtbox.get_overlapping_bodies()
	#if bodies.size() > 0:
	#	print("OVERLAPPING: ", bodies)
	pass
	
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE:
			take_damage(15.0, null)

# Function that handles damage taking logic; health subtraction, color modulation for some period, cooldowns,
# Outside entities call this function to deal damage to this enemy.
# I would make this into components but whatever its for a prototype
func take_damage(dmg: float, attacker: CharacterBody2D) -> void:
	if attacker != null and attacker.name in last_attacked:
		if last_attacked[attacker.name] - time < damage_cooldown:
			# Don't take damage.
			return
			
	health -= dmg
	
	# Uses godot tweens to do the flashing bit
	damage_flash_tween = create_tween()
	
	const total_duration: float = 0.2
	const flashes: int = 3
	
	for i in flashes:
		damage_flash_tween.tween_property(sprite, "modulate", Color.RED, total_duration/(flashes*2))
		damage_flash_tween.tween_property(sprite, "modulate", Color.WHITE, total_duration/(flashes*2))
		
	# Record the time the entity was attacked
	if attacker != null:
		last_attacked[attacker.name] = time
		
	# Update the health bar
	healthbar.value = health/max_health*100
	# Handle death
	if health <= 0:
		# Kill self
		self.queue_free()


func _on_hurtbox_body_entered(body: Node2D) -> void:
	if body is FihBody2D:
		body.take_damage(attack)
