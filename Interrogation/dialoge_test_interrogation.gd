extends Node2D

@onready var _dialogue_drawer = $HUD/DialogueDrawer

var num = 0
var _return_row: int = 0
var _in_reaction: bool = false
func _ready() -> void:
	EvidenceDatabase.present_mode = true
	EvidenceDatabase.evidence_presented.connect(_on_evidence_presented)
	advance_dialogue()

func _exit_tree() -> void:
	EvidenceDatabase.present_mode = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and not event.is_echo():
		advance_dialogue()
			
func advance_dialogue() -> void:
	var shown := num
	if _dialogue_drawer.next(num):
		num += 1
		match _dialogue_drawer.row_value(shown, 4):
			"back":
				num = _return_row   # reaction finished, resume where we were
				_in_reaction = false
			"stop":
				num = -1            # nothing more plays after this row

func optionChoose(_op: int) -> void:
	advance_dialogue()

func _on_evidence_presented(evidence_id: String) -> void:
	if _in_reaction:
		return
	var row: int = _dialogue_drawer.find_evidence_row(evidence_id)
	if row == -1:
		row = _dialogue_drawer.find_evidence_row("default")
	if row == -1:
		return
	_return_row = num
	_in_reaction = true
	num = row
	advance_dialogue()

"""func _input(event: InputEvent) -> void:
		if event.is_action_pressed("ui_accept"):
				if _dialogue_drawer.next(num):
					num += 1
		elif event.is_action_pressed():
			if _dialogue_drawer.next(num):
				num -= 1
"""

"""func optionChoose(op: int) -> void:
	if op == 1:
		if _dialogue_drawer.optional(num):
			if _dialogue_drawer.next(num+2):
				num += 3
		else:
			if _dialogue_drawer.next(num):
				num +=1
	elif op == 2:
		if _dialogue_drawer.next(num):
			num +=1
"""
