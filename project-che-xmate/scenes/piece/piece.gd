extends Control

enum {JUMPING, SLIDING}
enum {CAPTMOVE, CAPTURING, MOVING}

@export var pieceType = "Pawn"
@export var pieceOwner = 1
@export var pieceEnemy = [2]

@export var firstMoveDifference = true
@export var firstMove = [[0, 2, SLIDING, MOVING]]

@export var possibleMoves = [[0,1, SLIDING, MOVING], [1,1,SLIDING, CAPTURING], [-1,1,SLIDING, CAPTURING]]
#@export var possibleMoves = []

@export var moveCredit = 1

@onready var pieceTexture = $TextureRect

var movesMade = 0
var capturesMade = 0
var boardPosition = Vector2(0,1)

var mouseOnTop = false

var offset = Vector2.ZERO

var held = false

signal showPossible(possible: Array)

func _process(delta: float) -> void:
	Global.debugPrint(movesMade, Global.DEBUG)
	if(mouseOnTop || held):
		if Input.is_action_just_pressed("MB1"):
			offset = Vector2(get_global_mouse_position().x-position.x, get_global_mouse_position().y-position.y)
			size *= 1.5
			Global.pieceInFocus = self
			showPossibleMoves()
	
		if Input.is_action_just_released("MB1"):
			held = false
			size /= 1.5
			position =  Global.boardPosToGlobalPos(boardPosition.x,boardPosition.y )
			
		if Input.is_action_pressed("MB1"):
			position = get_global_mouse_position() - offset
			held = true

func showPossibleMoves():
	var msg = possibleMoves.duplicate()
	if(movesMade == 0):
		for move in firstMove:
			msg.append(move)
	Global.debugPrint(Global.arrayToText(msg),Global.DEBUG)
	Global.debugPrint(msg,Global.DEBUG)
	showPossible.emit(msg)

func _on_mouse_entered() -> void:
	mouseOnTop = true


func _on_mouse_exited() -> void:
	mouseOnTop = false
	
