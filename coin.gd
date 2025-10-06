extends Area2D

# Get a reference to the AudioStreamPlayer node you added,
# which you named "CoinSound".
@onready var coin_sound = $CoinSound

func _on_body_entered(body: Node2D) -> void:
	# Check if the colliding body is the player.
	if body.name == "Player":
		# Increase the player's score.
		body.score += 10
		
		# Hide the coin's sprite to make it invisible.
		if has_node("Sprite2D"):
			get_node("Sprite2D").hide()
		
		# Play the sound effect.
		coin_sound.play()
		
		# Wait for the sound to finish playing before freeing the node.
		await coin_sound.finished
		
		# Free the coin node once the sound has finished.
		self.queue_free()
