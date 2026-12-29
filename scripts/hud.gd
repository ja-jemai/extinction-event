player_stamina_changed.connect(hud.update_stamina)
player_died.connect(show_death)

update_health(player.health, player.max_health)
update_stamina(player.stamina, player.max_stamina)

func update_health(current: float, maximum: float) -> void:
    health_bar.value = current
    health_bar.max_value = maximum
    health_label.text = "Health: %.0f / %.0f" % [current, maximum]

func update_stamina(current: float, maximum: float) -> void:
    stamina_bar.value = current
    stamina_ba.max_value = maximum
    stamina_label.text = "Stamina: %.0f / %.0f" % [current, maximum]

func show_death() -> void:
    death_label.visible = true
