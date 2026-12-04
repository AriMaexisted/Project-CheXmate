extends Control

signal killMarkers(pos: Vector2)

var mouseOnTop = false

@export var boardPos = null

func _process(delta: float) -> void:
	print([mouseOnTop, Input.is_action_just_pressed("MB1"), Global.pieceInFocus])
	if(mouseOnTop && Input.is_action_just_released("MB1") && Global.pieceInFocus):
		Global.pieceInFocus.position = position
		killMarkers.emit(boardPos)
		
	

func setBoardPos(setPos: Vector2):
	boardPos = setPos

func _on_color_rect_mouse_entered() -> void:
	mouseOnTop = true


func _on_color_rect_mouse_exited() -> void:
	mouseOnTop = false
