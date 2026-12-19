extends Control

func _on_button_pressed() -> void:
	if not FileAccess.file_exists("res://gamedata/boards/standard.json"):
		pass
		#Change this to an erro message or smth
		return
	
	var boardDataRawRaw = FileAccess.open("res://gamedata/boards/standard.json", FileAccess.READ)
	var boardDataRaw = boardDataRawRaw.get_as_text()
	
	var json = JSON.new()
	
	var error = json.parse(boardDataRaw)
	
	if error == OK:
		var data_received = json.data
		if typeof(data_received) == TYPE_DICTIONARY:
			Global.boardData = data_received
		else:
			print("Unexpected data")
	else:
		print("JSON Parse Error: ", json.get_error_message(), " in ", boardDataRaw, " at line ", json.get_error_line())
	
	print(Global.boardData)
	print(typeof(json.data))
	
	
	
	get_tree().change_scene_to_file("res://scenes/playingScene/playingScene.tscn")
