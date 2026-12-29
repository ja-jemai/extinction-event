extends Control

@onready var start_button = $MenuContainer/StartButton
@onready var leave_button = $MenuContainer/LeaveButton

func _ready():
    start_button.pressed.connect(_on_start_pressed)
    leave_button.pressed.connect(_on_leave_pressed)

func _on_start_pressed():
    get_tree().change_scene_to_file("res://scenes/main/loading_screen.tscn")

func _on_leave_pressed():
    get_tree().quit()
