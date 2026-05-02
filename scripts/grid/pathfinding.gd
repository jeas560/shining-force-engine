extends Node

func get_movable_tiles(start: Vector2, range: int) -> Array:
    var visited = []
    var queue = [[start, 0]]

    while queue.size() > 0:
        var current = queue.pop_front()
        var pos = current[0]
        var dist = current[1]

        if pos in visited:
            continue

        visited.append(pos)

        if dist >= range:
            continue

        for dir in [
            Vector2(1,0),
            Vector2(-1,0),
            Vector2(0,1),
            Vector2(0,-1)
        ]:
            queue.append([pos + dir, dist + 1])

    return visited