extends Control

func _ready():
	$LEVEL1.grab_focus()
	
func _on_level_1_pressed() -> void:
	get_tree().change_scene_to_file('res://scenes/level_one.tscn')


func _on_level_3_pressed() -> void:
	get_tree().change_scene_to_file('res://scenes/level_three.tscn')


func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file('res://scenes/level_two.tscn')
