extends Node

var currentGameSetting = ""

var pieceInFocus = null

@export var showCritical = true
@export var showWarning = true
@export var showDebug = true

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
	
	
