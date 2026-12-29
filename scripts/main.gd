extends Node2D

@onready var player := $World/fih
@onready var hud := $UI/hud

func _ready() -> void:
    hud.setup(player)
