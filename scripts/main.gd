extends Node2D

@onready var player := $World/fih
@onready var hud := $UI

func _ready() -> void:
    hud.setup(player)
