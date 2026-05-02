extends Node2D
@export var move_range := 3
@export var attack_range := 1
var has_acted := false

func move_to(grid_pos: Vector2):
    position = grid_pos * 32
