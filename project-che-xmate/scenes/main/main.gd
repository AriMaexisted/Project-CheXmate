extends Control

@onready var buttons = [];

var spacePath = preload("res://scenes/space/space.tscn")

func _ready() -> void:
	for row in range(8):
		for col in range(8):
			var space = spacePath.instantiate()
			add_child(space)
			space.position = Vector2(row*50+200, col*50+200)
			space.setTileColor(Color(0,0,0) if (row+col)%2==1 else Color(1,1,1))
