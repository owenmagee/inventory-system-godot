extends Node2D


func _ready():
	make_list()

func make_list():
	$RichTextLabel.text = ""
	for slot in $Inventory.item_slots:
		if(slot.item != null):
			$RichTextLabel.text += slot.item.name
			if(slot.item is not WeaponData):
				$RichTextLabel.text += " (" +str(slot.quantity) + ")" 
			$RichTextLabel.text += "\n"


func _on_add_potion_button_pressed() -> void:
	$Inventory.add_item(load("res://Items/Resources/potion.tres"))

func _on_remove_potion_button_pressed() -> void:
	$Inventory.remove_item(load("res://Items/Resources/potion.tres"))

func _on_add_water_button_pressed() -> void:
	$Inventory.add_item(load("res://Items/Resources/water.tres"))

func _on_remove_water_button_pressed() -> void:
	$Inventory.remove_item(load("res://Items/Resources/water.tres"))

func _on_add_sword_button_pressed() -> void:
	$Inventory.add_item(load("res://Items/Resources/sword.tres"))

func _on_remove_sword_button_pressed() -> void:
	$Inventory.remove_item(load("res://Items/Resources/sword.tres"))

func _on_add_hammer_button_pressed() -> void:
	$Inventory.add_item(load("res://Items/Resources/hammer.tres"))

func _on_remove_hammer_button_pressed() -> void:
	$Inventory.remove_item(load("res://Items/Resources/hammer.tres"))
