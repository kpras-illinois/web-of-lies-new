class_name EvidenceInteractable
extends Interactable

# set per instance 
@export var evidence_id: String = ""


func _ready() -> void:

	if EvidenceDatabase.evidenceinventory.has_evidence(evidence_id):
		queue_free()


func _interact(_actor: Node) -> void:
	if EvidenceDatabase.collect_evidence(evidence_id):
		queue_free()
