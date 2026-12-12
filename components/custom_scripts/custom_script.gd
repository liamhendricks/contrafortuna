@abstract class_name CustomScript extends Resource

# single use custom scripts that need to run arbitrary functionality

signal script_executed(success : bool)

var executed : bool = false

@abstract func execute() -> void
