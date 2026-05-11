extends Node

var items := {
	"cigar": preload("res://assets/cigar.tres")
}

func get_item(item_id: String) -> ItemData:
	return items.get(item_id, null)
