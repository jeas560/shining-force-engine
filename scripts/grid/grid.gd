extends Node2D
@export var tile_size := 32
@export var width := 15
@export var height := 10

func screen_to_grid(pos: Vector2) -> Vector2:
    return Vector2(
        int(pos.x / tile_size),
        int(pos.y / tile_size)
    )

func grid_to_screen(pos: Vector2) -> Vector2:
    return pos * tile_size