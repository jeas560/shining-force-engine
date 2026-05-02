extends Node
signal tile_selected(position)

func _input(event):
    if event is InputEventScreenTouch and event.pressed:
        emit_signal('tile_selected', event.position)
    elif event is InputEventMouseButton and event.pressed:
        emit_signal('tile_selected', event.position)
