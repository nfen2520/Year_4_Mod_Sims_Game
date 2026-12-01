extends Node
class_name Placeholder

@export var state : String = "Requires"
@export var Condition_Resource : Conditions
var yes : bool = true

func collect():
	yes = true
	for i in Condition_Resource.condition:
		if not WorldRoot.check_event(i):
			yes = false
			EventBus.Top_Text.emit(state + " " + i.text, 2)
			break
	if yes:
		Condition_Resource.outcome.action(1)
