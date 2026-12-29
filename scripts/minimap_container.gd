extends SubViewportContainer

@onready var minimap_viewport: SubViewport = $SubViewport
@onready var minimap_camera: Camera2D = $SubViewport/MinimapCamera

func _ready() -> void:
    minimap_viewport.world_2d = get_tree().root.world_2d
    # Make sure this camera is the active one inside the SubViewport
    minimap_camera.make_current()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
    pass
