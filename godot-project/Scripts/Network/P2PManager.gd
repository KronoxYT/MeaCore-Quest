extends Node
# P2PManager.gd
# Handles Zerotier / OpenVPN virtual LAN integration for P2P MMO communication.
# Connected to the Web API Matchmaker.

var peer = ENetMultiplayerPeer.new()
const PORT = 7777
var current_match_id = ""

func _ready():
	print("[Network] Initializing ZeroTier / OpenVPN P2P module...")
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)

func join_matchmaking_queue(player_id: String, elo: int):
	# Call the React/Node.js web server API to queue up
	var http = HTTPRequest.new()
	add_child(http)
	http.request_completed.connect(_on_matchmaking_response)
	
	var data = JSON.stringify({"playerId": player_id, "elo": elo})
	var headers = ["Content-Type: application/json"]
	http.request("http://localhost:3000/api/matchmaking/queue", headers, HTTPClient.METHOD_POST, data)

func _on_matchmaking_response(_result, response_code, _headers, body):
	if response_code == 200:
		var response = JSON.parse_string(body.get_string_from_utf8())
		print("[Network] Matchmaking joined. Protocol: ", response.protocol)
	else:
		print("[Network Error] Failed to contact matchmaking API.")

func setup_host():
	var error = peer.create_server(PORT, 32)
	if error == OK:
		multiplayer.multiplayer_peer = peer
		print("[Network] Hosting P2P session on port ", PORT)
	else:
		print("[Network Error] Cannot host P2P Server.")

func join_session(ip_address: String):
	var error = peer.create_client(ip_address, PORT)
	if error == OK:
		multiplayer.multiplayer_peer = peer
		print("[Network] Connecting to P2P Ring via ", ip_address)

func _on_peer_connected(id):
	print("[Network] Player Connected: ", id)

func _on_peer_disconnected(id):
	print("[Network] Player Disconnected: ", id)
