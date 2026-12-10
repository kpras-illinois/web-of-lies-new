extends Node
var evidencelog: Dictionary = {}
var evidenceinventory = EvidenceInventory.new()#new inventory
signal evidence_presented(evidence_id: String)
signal present_mode_changed(enabled: bool)

var present_mode: bool = false:
	set(value):
		present_mode = value
		present_mode_changed.emit(value)

func _ready() -> void:
	register_items()
	

func register_items() -> void:
	var all_evidence = [
		preload("res://items/evidence_test_1.tres"),
		preload("res://items/evidence_test_2.tres"),
		preload("res://items/evidence_test_3.tres"),
		preload("res://items/evidence_test_4.tres"),
	]

	for evidence in all_evidence:
		evidencelog[evidence.id] = evidence
func get_evidence(item_id: String) -> EvidenceItem:
	return evidencelog.get(item_id)
	
func collect_evidence(item_id: String) -> bool:
	var evidence = get_evidence(item_id)
	if evidence == null:
		push_warning("Unknown evidence id: " + item_id)
		return false
	if evidenceinventory.add_item(evidence):
		evidenceinventory.save_inventory()
		print("Collected: ", evidence.item_name)
		return true
	print("You already have this evidence!")
	return false
