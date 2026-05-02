extends Node

var units = []
var current_index := 0

func next_turn():
    current_index = (current_index + 1) % units.size()
    print("Turn:", current_index)