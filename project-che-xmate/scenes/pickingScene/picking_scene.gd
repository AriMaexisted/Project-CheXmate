extends Control

func _on_button_pressed() -> void:
	if not FileAccess.file_exists("res://gamedata/boards/standard.json"):
		pass
		#Change this to an erro message or smth
		return
	
