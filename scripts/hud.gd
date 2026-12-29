extends Control

var player: Node
var initial_position: Vector2

@onready var health_label = $PlayerStats/HealthLabel
@onready var health_bar = $PlayerStats/HealthBar
@onready var stamina_label = $PlayerStats/StaminaLabel
@onready var stamina_bar = $PlayerStats/StaminaBar
@onready var status_label = $PlayerStats/StatusLabel
@onready var death_label = $PlayerStats/DeathLabel

func setup(p: Node2D) -> void:
    player = p
    initial_position = player.position
    player.stamina_changed.connect(update_stamina)
    player.died.connect(show_death)

    update_health(player.health, player.max_health)
    update_stamina(player.stamina, player.max_stamina)

func update_health(current: float, maximum: float) -> void:
    health_bar.value = current
    health_bar.max_value = maximum
    health_label.text = "Health: %.0f / %.0f" % [current, maximum]

func update_stamina(current: float, maximum: float) -> void:
    stamina_bar.value = current
    stamina_bar.max_value = maximum
    stamina_label.text = "Stamina: %.0f / %.0f" % [current, maximum]

func show_death() -> void:
    death_label.visible = true
    status_label.text = "Status: Dead"

func revive_player() -> void:
    if player == null:
        return
    
    # Revive the player
    player.health = player.max_health
    player.position = initial_position
    player.collision_shape.set_deferred("disabled", false)
    player.sprite.show()
    player.is_dead = false
    player.set_physics_process(true)
    player.set_process_input(true)
    
    # Change whichever property you want on revive
    player.max_speed = 300.0 # <-- replace with your property & value
    
    # Hide the label again
    status_label.text = "Status: Alive"
    death_label.hide() # or $ReviveLabel.hide() if this script is on the parent HUD

func _on_revive_button_pressed(event: InputEvent) -> void:
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
            revive_player()
            
