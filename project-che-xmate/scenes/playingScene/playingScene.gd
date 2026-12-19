extends Control

@onready var buttons = [];


var spacePath = preload("res://scenes/space/space.tscn")

var piecePath = preload("res://scenes/piece/piece.tscn")
var markerPath = preload("res://scenes/marker/marker.tscn")

var possibleSpaces = []
var spaces = []

func _ready() -> void:
	
	Global.ROWS = Global.boardData.get("board").size()
	print(Global.boardData.get("board").size())
	print(Global.boardData.get("board").values()[0])
	
	
	for row in range(Global.ROWS):
		for col in range(Global.boardData.get("board").values()[row].size()):
			var space = spacePath.instantiate()
			add_child(space)
			space.position = Vector2(col*50+200, row*50+200)
			space.setTileColor(Color(0,0,0) if (row+col)%2==1 else Color(1,1,1))
	var piece = piecePath.instantiate()
	add_child(piece)
	piece.showPossible.connect(_on_piece_show_possible)
	#piece.position = Vector2(0*50+200, 6*50+200)
	piece.position = Global.boardPosToGlobalPos(0,1)
	piece.z_index = 2


func _on_piece_show_possible(array) -> void:
	var currentRow = Global.pieceInFocus.boardPosition[0]
	var currentCol = Global.pieceInFocus.boardPosition[1]
	Global.debugPrint(array, Global.DEBUG)
	for position in array:	
		var row = position[0]
		var col = position[1]
		Global.debugPrint(Vector2((row+currentRow), (col+currentCol)), Global.DEBUG)
		if( (row+currentRow) < 0 || (row+currentRow) > Global.ROWS-1 || (col+currentCol) < 0 || (col+currentCol) > Global.COLS-1  ):
			continue
			
		if(position[3] == 1):
			if(!spaces[row][col].currentPiece):
				continue
		
		var posPosition = markerPath.instantiate()
		add_child(posPosition)
		posPosition.setBoardPos(Vector2((row+currentRow), (col+currentCol)))
		Global.debugPrint([row,col,currentRow,currentCol], Global.DEBUG)
		posPosition.position = Global.boardPosToGlobalPos((row+currentRow), (col+currentCol))
		possibleSpaces.append(posPosition)
		posPosition.killMarkers.connect(removePossibleMoves)
		

func createObject():
	pass
	
func movePiece(newPos):
	if (Global.pieceInFocus == null):
		return
	Global.pieceInFocus.boardPosition = newPos
	Global.pieceInFocus.movesMade += 1
	Global.pieceInFocus = null
	
func removePossibleMoves(newPos: Vector2):
	for move in possibleSpaces:
		move.queue_free()
	possibleSpaces = []
	movePiece(newPos)
	
