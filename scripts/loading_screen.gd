extends Control

@onready var loading_fih = $LoadingFih

var main_path = "res://scenes/main/Main.tscn"

func _ready():
    loading_fih.play("swim")

    ResourceLoader.load_threaded_request(main_path)

func _process(_delta):
    var status = ResourceLoader.load_threaded_get_status(main_path)
    
    if status == ResourceLoader.THREAD_LOAD_LOADED:
        set_process(false)
        await get_tree().create_timer(2.0).timeout
        var loaded_scene = ResourceLoader.load_threaded_get(main_path)
        get_tree().change_scene_to_packed(loaded_scene)
    elif status == ResourceLoader.THREAD_LOAD_FAILED:
        push_error("Failed to load the main game scene.")
