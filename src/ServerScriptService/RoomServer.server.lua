-- The Niku Club: private rooms with a short code.
-- CREATE ROOM sends the player to a new reserved server and gives it a 5-letter code.
-- Friends type the code to join the same server. Up to 4 players per room.
-- Codes live in a MemoryStore hash map: code -> { id = reserved server GUID, n = players, host = userId }.
-- Teleports and MemoryStore only work in the published game; in Studio a room is simulated in place.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local MemoryStoreService = game:GetService("MemoryStoreService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local MAX_PLAYERS = 4
local ROOM_TTL = 6 * 60 * 60
local CODE_CHARS = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789" -- no 0/O or 1/I
local CODE_LEN = 5
local COOLDOWN = 4

local state = ReplicatedStorage:WaitForChild("Mystery")
local remote = state:WaitForChild("Event")
local roomFn = Instance.new("RemoteFunction")
roomFn.Name = "Room"
roomFn.Parent = state

local isStudio = RunService:IsStudio()
local isRoom = game.PrivateServerId ~= "" and game.PrivateServerOwnerId == 0
state:SetAttribute("IsRoom", isRoom)
state:SetAttribute("RoomReady", false)
state:SetAttribute("MaxPlayers", MAX_PLAYERS)

local rooms = nil
local okMap, mapErr = pcall(function()
	rooms = MemoryStoreService:GetHashMap("NikuRooms")
end)
if not okMap then
	warn("Room codes unavailable: " .. tostring(mapErr))
end

local lastCall = {}

local function newCode()
	local t = table.create(CODE_LEN)
	for i = 1, CODE_LEN do
		local k = math.random(1, #CODE_CHARS)
		t[i] = string.sub(CODE_CHARS, k, k)
	end
	return table.concat(t)
end

local function cleanCode(raw)
	if type(raw) ~= "string" then return nil end
	local code = string.upper((string.gsub(raw, "%s", "")))
	if #code ~= CODE_LEN or string.find(code, "[^A-Z0-9]") then return nil end
	return code
end

local function teleportTo(player, id, code)
	local options = Instance.new("TeleportOptions")
	options.ReservedServerId = id
	options:SetTeleportData({ room = code })
	return pcall(function()
		return TeleportService:TeleportAsync(game.PlaceId, { player }, options)
	end)
end

local function becomeStudioRoom(player)
	local code = state:GetAttribute("RoomCode") or newCode()
	isRoom = true
	state:SetAttribute("IsRoom", true)
	state:SetAttribute("RoomCode", code)
	if not state:GetAttribute("RoomHost") then
		state:SetAttribute("RoomHost", player.UserId)
	end
	return code
end

local function createRoom(player)
	if isRoom then
		return { ok = true, code = state:GetAttribute("RoomCode"), here = true }
	end
	if isStudio then
		return { ok = true, code = becomeStudioRoom(player), here = true, studio = true }
	end
	if not rooms then
		return { ok = false, msg = "Rooms are not available right now. Try again soon." }
	end
	local id = HttpService:GenerateGUID(false)
	for _ = 1, 5 do
		local code = newCode()
		local ok, saved = pcall(function()
			return rooms:UpdateAsync(code, function(old)
				if old ~= nil then
					return nil -- code taken, try another
				end
				return { id = id, n = 0, host = player.UserId }
			end, ROOM_TTL)
		end)
		if ok and saved then
			local tpOk, err = teleportTo(player, id, code)
			if not tpOk then
				warn("Room teleport failed: " .. tostring(err))
				return { ok = false, msg = "Could not open the room. Try again." }
			end
			return { ok = true, code = code }
		elseif not ok then
			warn("Room code save failed: " .. tostring(saved))
			return { ok = false, msg = "Rooms are busy. Try again in a moment." }
		end
	end
	return { ok = false, msg = "Could not make a code. Try again." }
end

local function joinRoom(player, raw)
	local code = cleanCode(raw)
	if not code then
		return { ok = false, msg = "Room codes are " .. CODE_LEN .. " letters and numbers." }
	end
	if isRoom and code == state:GetAttribute("RoomCode") then
		return { ok = true, code = code, here = true }
	end
	if isStudio then
		return { ok = false, msg = "Joining by code works in the published game, not in Studio." }
	end
	if not rooms then
		return { ok = false, msg = "Rooms are not available right now. Try again soon." }
	end
	local ok, room = pcall(function()
		return rooms:GetAsync(code)
	end)
	if not ok then
		return { ok = false, msg = "Rooms are busy. Try again in a moment." }
	end
	if type(room) ~= "table" or type(room.id) ~= "string" then
		return { ok = false, msg = "No room has the code " .. code .. "." }
	end
	if (room.n or 0) >= MAX_PLAYERS then
		return { ok = false, msg = "Room " .. code .. " is full (" .. MAX_PLAYERS .. " players)." }
	end
	local tpOk, err = teleportTo(player, room.id, code)
	if not tpOk then
		warn("Join teleport failed: " .. tostring(err))
		return { ok = false, msg = "Could not join that room. Try again." }
	end
	return { ok = true, code = code }
end

roomFn.OnServerInvoke = function(player, action, arg)
	local now = os.clock()
	if now - (lastCall[player] or -100) < COOLDOWN then
		return { ok = false, msg = "One moment..." }
	end
	lastCall[player] = now
	if action == "Create" then
		return createRoom(player)
	elseif action == "Join" then
		return joinRoom(player, arg)
	elseif action == "Start" then
		lastCall[player] = nil
		local host = state:GetAttribute("RoomHost")
		local hostHere = host and Players:GetPlayerByUserId(host)
		if isRoom and (player.UserId == host or not hostHere) then
			state:SetAttribute("RoomReady", true)
			return { ok = true }
		end
		return { ok = false, msg = "Only the room's host can start the case." }
	end
	return { ok = false }
end

TeleportService.TeleportInitFailed:Connect(function(player, _, message)
	remote:FireClient(player, "Toast", { text = "Teleport failed: " .. tostring(message) })
end)

-- Inside a room server: learn the code, keep the player count up to date, cap at 4.
local function updateCount()
	local code = state:GetAttribute("RoomCode")
	if not (rooms and code and not isStudio) then return end
	local n = #Players:GetPlayers()
	pcall(function()
		rooms:UpdateAsync(code, function(old)
			if type(old) ~= "table" then return nil end
			old.n = n
			return old
		end, ROOM_TTL)
	end)
end

local function onPlayerAdded(player)
	if not isRoom then return end
	if #Players:GetPlayers() > MAX_PLAYERS then
		player:Kick("This Niku Club room is full (" .. MAX_PLAYERS .. " players).")
		return
	end
	if not state:GetAttribute("RoomCode") then
		local data = player:GetJoinData().TeleportData
		local code = type(data) == "table" and cleanCode(data.room)
		if code then
			state:SetAttribute("RoomCode", code)
		end
	end
	if not state:GetAttribute("RoomHost") then
		state:SetAttribute("RoomHost", player.UserId)
	end
	if #Players:GetPlayers() >= MAX_PLAYERS then
		state:SetAttribute("RoomReady", true)
	end
	updateCount()
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, p in Players:GetPlayers() do
	task.spawn(onPlayerAdded, p)
end

Players.PlayerRemoving:Connect(function(player)
	lastCall[player] = nil
	if not isRoom then return end
	if player.UserId == state:GetAttribute("RoomHost") then
		for _, p in Players:GetPlayers() do
			if p ~= player then
				state:SetAttribute("RoomHost", p.UserId)
				break
			end
		end
	end
	task.defer(updateCount)
end)

game:BindToClose(function()
	local code = state:GetAttribute("RoomCode")
	if rooms and code and isRoom and not isStudio then
		pcall(function()
			rooms:RemoveAsync(code)
		end)
	end
end)
