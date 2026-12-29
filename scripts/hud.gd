extends Control

@onready var health_label = $PlayerStats/HealthLabel
@onready var health_bar = $PlayerStats/HealthBar
@onready var stamina_label = $PlayerStats/StaminaLabel
@onready var stamina_bar = $PlayerStats/StaminaBar
@onready var status_label = $PlayerStats/StatusLabel
@onready var death_label = $PlayerStats/DeathLabel

func setup(player: Node) -> void:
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
