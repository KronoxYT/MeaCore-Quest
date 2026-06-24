extends Node
class_name GuildManager

# GuildManager.gd
# Sistema de Gremios/Clanes para MeaCore Quest
# Maneja la creación, roster, y tesorería del gremio.

signal guild_created(guild_name, leader_id)
signal member_joined(player_id)
signal member_left(player_id)

enum Rank { MEMBER, OFFICER, LEADER }

# Diccionario con los datos en vivo del gremio actual del jugador
var current_guild = {}

func create_guild(guild_name: String, leader_id: String) -> bool:
	# En un P2P o servidor real, validaríamos si el nombre existe
	if current_guild.is_empty():
		current_guild = {
			"name": guild_name,
			"leader_id": leader_id,
			"members": {leader_id: {"rank": Rank.LEADER}},
			"treasury": {"gold": 0, "items": []},
			"motd": "Bienvenidos a " + guild_name
		}
		emit_signal("guild_created", guild_name, leader_id)
		print("[GuildSystem] Gremio creado: ", guild_name)
		return true
	return false

func add_member(player_id: String, rank: int = Rank.MEMBER):
	if not current_guild.is_empty() and not current_guild["members"].has(player_id):
		current_guild["members"][player_id] = {"rank": rank}
		emit_signal("member_joined", player_id)
		print("[GuildSystem] Miembro añadido: ", player_id)

func remove_member(player_id: String):
	if current_guild.has("members") and current_guild["members"].has(player_id):
		current_guild["members"].erase(player_id)
		emit_signal("member_left", player_id)
		print("[GuildSystem] Miembro eliminado: ", player_id)

func deposit_gold_to_treasury(amount: int):
	if not current_guild.is_empty():
		# Integración con el inventario/economía del jugador
		current_guild["treasury"]["gold"] += amount
		print("[GuildSystem] Depositado ", amount, " oro a la tesorería.")

func send_guild_message(sender_id: String, message: String):
	# Integrar esto con el Channel/Chat P2P
	print("[GuildChat] [", sender_id, "]: ", message)
