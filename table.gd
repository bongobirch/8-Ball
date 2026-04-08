extends Node2D # If this doesn't work, StaticBody2D

func _on_pocket_body_entered(body: Node2D):
	print(body.name + " pocketed")
	body.queue_free()
