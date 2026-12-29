extends Node2D #this file acts as a connector to update the player's health and stamina values

@onready var player = $World/fih
@onready var hud = $UI

func _ready() -> void:
    hud.setup(player)