extends Control

@onready var buttons = [];

const ROWS = 8
const COLS = 8

var spacePath = preload("res://scenes/space/space.tscn")

var piecePath = preload("res://scenes/piece/piece.tscn")
var markerPath = preload("res://scenes/marker/marker.tscn")

var possibleSpaces = []

func _ready() -> void:
	for row in range(ROWS):
		for col in range(COLS):
			var space = spacePath.instantiate()
			add_child(space)
			space.position = Vector2(row*50+200, col*50+200)
			space.setTileColor(Color(0,0,0) if (row+col)%2==1 else Color(1,1,1))
	var piece = piecePath.instantiate()
	add_child(piece)
	piece.showPossible.connect(_on_piece_show_possible)
	piece.position = Vector2(0*50+200, 6*50+200)


func _on_piece_show_possible(array) -> void:
	var currentCol = Global.pieceInFocus.boardPosition[0]
	var currentRow = Global.pieceInFocus.boardPosition[1]
	Global.debugPrint(array, Global.DEBUG)
	for position in array:
		var row = position[0]
		var col = position[1]
		Global.debugPrint(Vector2((row+currentRow), (col+currentCol)), Global.DEBUG)
		if( (row+currentRow) < 0 || (row+currentRow) > ROWS-1 || (col+currentCol) < 0 || (col+currentCol) > COLS-1  ):
			continue
		
		var posPosition = markerPath.instantiate()
		add_child(posPosition)
		posPosition.position = Vector2((row+currentRow)*50+200, (col+currentCol)*50+200)
		

func createObject():
	pass
