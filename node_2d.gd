extends Node2D

var score = 0
var multiplier = 1
var turns = 10

var upgrade_pool = [
	"multiplier",
	"big_score",
	"double_click"
]

var current_choices = []

@onready var label = $Label
@onready var button1 = $Button
@onready var button2 = $Button2
@onready var button3 = $Button3


func _ready():
	generate_choices()
	update_label()


func update_label():
	label.text = "Score: " + str(score) + "\nTurn: " + str(turns)


func generate_choices():
	current_choices.clear()

	for i in range(3):
		current_choices.append(upgrade_pool.pick_random())

	button1.text = get_upgrade_text(current_choices[0])
	button2.text = get_upgrade_text(current_choices[1])
	button3.text = get_upgrade_text(current_choices[2])


func get_upgrade_text(upgrade):

	if upgrade == "multiplier":
		return "+1 multiplier"

	elif upgrade == "big_score":
		return "+5 score"

	elif upgrade == "double_click":
		return "double click"

	return "?"


func choose_upgrade(upgrade):

	if upgrade == "multiplier":
		multiplier += 1

	elif upgrade == "big_score":
		score += 5

	elif upgrade == "double_click":
		score += multiplier * 2

	turns -= 1

	update_label()
	check_game_over()
	generate_choices()


func _on_button_pressed():
	if turns <= 0:
		return

	choose_upgrade(current_choices[0])


func _on_button_2_pressed():
	if turns <= 0:
		return

	choose_upgrade(current_choices[1])


func _on_button_3_pressed():
	if turns <= 0:
		return

	choose_upgrade(current_choices[2])


func check_game_over():
	if turns <= 0:
		label.text = "GAME OVER\nScore: " + str(score)
