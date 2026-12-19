extends Node

var currentGameSetting = ""

var pieceInFocus = null

@export var showCritical = true
@export var showWarning = true
@export var showDebug = true

@export var boardData = null

enum {CRITICAL, WARNING, DEBUG}

func debugPrint(msg, level):
	if(!showCritical):
		return
	if(level == CRITICAL):
		print(msg)
	
	if(!showWarning):
		return
	if(level == WARNING):
		print(msg)
		
	if(!showDebug):
		return
	if(level == DEBUG):
		print(msg)

func arrayToText(array: Array):
	return "[" + ", ".join(array) + "]"
	
	
@export var ROWS = 8
@export var COLS = 8

func boardPosToGlobalPos(x,y):
	return Vector2( (x*50+200), ((COLS-1-y)*50+200) )
