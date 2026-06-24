extends Node

signal player_damaged(player_id, amount, source)
signal player_healed(player_id, amount)
signal player_died(player_id)
signal player_respawned(player_id)
signal player_leveled_up(player_id, new_level)
signal experience_gained(player_id, amount)

signal enemy_damaged(enemy_id, amount)
signal enemy_died(enemy_id, killer_id)
signal enemy_spawned(enemy_id, enemy_type, position)

signal quest_accepted(quest_id)
signal quest_completed(quest_id)
signal quest_objective_updated(quest_id, objective_type, progress)

signal item_collected(item_id, owner_id)
signal item_used(item_id, user_id)
signal inventory_changed(owner_id)

signal guild_created(guild_name, leader_id)
signal guild_message(sender_id, message)
signal member_joined(player_id)
signal member_left(player_id)

signal game_state_changed(new_state)
signal scene_changed(scene_name)
signal ui_toggle(ui_name, visible)
