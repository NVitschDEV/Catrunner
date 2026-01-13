extends Node2D

@onready var audio_stream: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time sinced the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed('exit'):
		get_tree().change_scene_to_file("res://scenes/control.tscn")
		
