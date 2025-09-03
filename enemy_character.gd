extends Node2D
@export var max_health: int = 100
@export var current_health: int = 100

@onready var health_bar = $ProgressBar

func _ready():
	health_bar.max_value = max_health
	health_bar.value = current_health
	update_health_bar()

func take_damage(amount: int):
	current_health -= amount
	current_health = clampi(current_health, 0, max_health)
	update_health_bar()
	print("Player took %s damage. Current HP: %s" % [amount, current_health])

func update_health_bar():
	health_bar.value = current_health
	if current_health <= 0:
		pass#die() # Call the die function when health reaches 0 
