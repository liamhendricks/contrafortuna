extends Node

enum TRIGGER_TYPE {ON_GATHER, ON_DOOR_OPEN}

var scripts : Dictionary[String, String] = {
	"test": "res://components/custom_scripts/scripts/test.gd",
	"unlock_first_door": "res://components/custom_scripts/scripts/unlock_first_door.gd"
}
