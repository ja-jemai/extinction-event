extends CharacterBody2D

@export var move_speed: float = 175.0

var is_swimming := false
var move_direction := Vector2.ZERO

func _input(event):
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT:
            is_swimming = event.pressed

func _physics_process(_delta):

    if is_swimming:
        var mouse_position = get_global_mouse_position()

        move_direction = (
            mouse_position - global_position
        ).normalized()

    else:
        move_direction = Vector2.ZERO

    velocity = move_direction * move_speed

    move_and_slide()
