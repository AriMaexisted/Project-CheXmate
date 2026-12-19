class Space extends Control

@export var boardPosition: String
@export var currentPiece: Control

@onready var tile = $TileColor	

func getBoardPosition():
	return boardPosition
	
func setBoardPosition(newSpace):
	boardPosition = newSpace
	
func getCurrentPiece():
	return currentPiece

func setCurrentPiece(newPiece):
	currentPiece = newPiece
	
func setTileColor(newColor):
	if(typeof(newColor) != TYPE_COLOR):
		printerr("Incorrect data type used for setTileColor")
		return
	tile.color = newColor
