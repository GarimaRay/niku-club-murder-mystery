-- The Niku Club, Case 1: round server.
-- Players read the case file, search the manor for evidence, question suspects
-- (each unlocks documents), then make one sealed accusation each.
-- The solution is revealed when everyone has accused or time runs out.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CaseData = require(ReplicatedStorage:WaitForChild("CaseData"))

local ROUND_TIME = 20 * 60
local INTERMISSION = 15
local REVEAL_TIME = 90
local QUESTION_COOLDOWN = 1

local SOLUTION = {
	killer = "Ivy Larkspur",
	weapon = "The left-hand bronze horse's-head bookend from the study desk. It is missing from the desk {PH1} {P5}, was found washed in the conservatory fountain with blood and grey hairs in the mane {F2}, and its curved plinth matches the wound {F1}.",
	motive = "Ivy had forged three of the King's cheques, \u{00a3}1,420 in all, payable to \"I. Larkin & Co.\" {R1}. That account's address, 7 Mill Street, is Ivy's own lodging, and \"Larkin\" is the typing bureau she used to work for {R2}, though she denies knowing the name {W6}. The handwriting cannot exclude her and excludes the other women {F4}. The King had found out: he summoned her to bring the account books after Dr Finch left {PD3} {PD2}, and wrote that the cheques were in \"her hand\" and that he would call the Inspector in the morning {PD1}.",
	sequence = {
		"7:15  Dr Finch leaves the study. The King is alive and troubled about \"an unpleasant interview\" {W4}.",
		"7:20  The King rings the study bell. Ivy, in the kitchen making tea, says \"That'll be for me\" and goes, carrying a blue-and-white cup {W1} {W2}.",
		"7:22  Dr Finch begins her telephone call in the cloakroom {R5} {W8}.",
		"~7:25  The King confronts Ivy. Her blue-and-white teacup is left on the desk corner, though the King drank no tea after dinner {PH1} {F1}.",
		"7:28  As the King sits at his desk, Ivy strikes him from behind {F1}. His wrist hits the desk and his watch stops at 7:28 {F1} {P5}. Dr Finch hears the thud {W4}. Ivy takes the bank's letter (never found) {P5} but misses the impression on the fresh blotter {PD1}.",
		"~7:35  Ivy carries the bookend to the conservatory and washes it in the fountain {F2}. Her damp, mud-free prints run from the hall door to the fountain and back {PH2}.",
		"7:42  Dr Finch sees Ivy crossing the hall from the conservatory, shaking her hands dry {W4}. Ivy claims she watered the orchids {W6} {P2}, but every pot is bone dry {PH2}.",
		"7:50  Barnaby bolts the conservatory door and notices the fountain is murky {W2}. Mrs Pryce finds the typewriter covered and the Colonel asleep {W1}.",
		"~7:55  Ivy returns to the library and types to build an alibi. Only 1.5 letters exist, 15 to 25 minutes of work, not the four she claims {F3} {W1}.",
		"7:58  Silas arrives by taxi {W7} {R6}, finds his uncle dead and steals \u{00a3}50 from the open drawer {W5} {P2} {P3}.",
		"8:10  Mrs Pryce brings the nightly tea and finds them {W1} {P1}.",
	},
	others = {
		"Silas Crowe: arrived at 7:58, thirty minutes after the watch stopped {W7} {R6}. A thief that night, not a killer {W5} {P3}.",
		"Colonel Rusk: a motive, since his debt dies with the King {R3} {PD4}, but he was asleep in the library and did not even notice his cocoa arrive {W1} {W3}. His \"typing all evening\" is what he half-heard when he woke.",
		"Dr Finch: on the telephone from 7:22 to 7:39, which covers 7:28 {R5} {W8}. Her handwriting is excluded from the cheques {F4}.",
		"Agatha Pryce: in the kitchen with Barnaby until 7:30 {W1} {W2}, so covered at 7:28. Her handwriting is excluded {F4}.",
		"Barnaby Teague: in the kitchen with Mrs Pryce until 7:30 {W1} {W2}. His muddy prints only go from the garden door to the hall {PH2}.",
	},
}

local manor = workspace:WaitForChild("Manor")
local suspectSpots = manor:WaitForChild("SuspectSpots")
local evidenceSpots = manor:WaitForChild("EvidenceSpots")
local hallSpawn = manor:WaitForChild("Markers"):WaitForChild("HallSpawn")

local state = ReplicatedStorage:FindFirstChild("Mystery") or Instance.new("Folder")
state.Name = "Mystery"
state.Parent = ReplicatedStorage
local remote = state:FindFirstChild("Event") or Instance.new("RemoteEvent")
remote.Name = "Event"
remote.Parent = state
state:SetAttribute("Phase", "Waiting")
state:SetAttribute("TimeLeft", 0)

local C = Color3.fromRGB
local HAIR_COLORS = { Black = C(25, 22, 20), Blonde = C(232, 200, 110), Red = C(175, 65, 30), Grey = C(175, 175, 175) }
local COAT_COLORS = { Green = C(40, 110, 60), Navy = C(30, 45, 105), Maroon = C(115, 25, 40), Mustard = C(210, 165, 40) }
local SKIN = C(234, 190, 150)

local suspectNames = {}
for _, s in CaseData.Suspects do
	suspectNames[s.name] = true
end

-- round state
local round = nil -- { ended, unlocked = {[Player]={[id]=true}}, accused = {[Player]=name}, lastQuestion = {}, folder }

local function send(player, kind, data)
	remote:FireClient(player, kind, data)
end

local function newPart(parent, name, size, cf, color, material)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = parent
	return p
end

local function startIdsFor()
	local ids = {}
	for _, d in CaseData.Documents do
		if d.unlock == "start" then
			ids[d.id] = true
		end
	end
	return ids
end

local function ensurePlayer(player)
	local r = round
	if r and not r.unlocked[player] then
		r.unlocked[player] = startIdsFor()
	end
end

local function idList(set)
	local list = {}
	for id in set do
		table.insert(list, id)
	end
	return list
end

local function unlock(player, key, sourceText)
	local r = round
	if not r or r.ended then
		return
	end
	ensurePlayer(player)
	local set = r.unlocked[player]
	local new = {}
	for _, d in CaseData.Documents do
		if d.unlock == key and not set[d.id] then
			set[d.id] = true
			table.insert(new, d.id)
		end
	end
	send(player, "Unlock", { ids = new, source = sourceText })
end

local function snapshotFor(player)
	local r = round
	if not r then
		return { active = false }
	end
	ensurePlayer(player)
	return {
		active = true,
		ended = r.ended,
		unlocked = idList(r.unlocked[player]),
		accused = r.accused[player],
	}
end

local function reveal(reason)
	local r = round
	if not r or r.ended then
		return
	end
	r.ended = true
	state:SetAttribute("Phase", "Reveal")
	local verdicts = {}
	for _, p in Players:GetPlayers() do
		local name = r.accused[p]
		table.insert(verdicts, {
			player = p.DisplayName,
			accused = name or "(no accusation)",
			correct = name == SOLUTION.killer,
		})
	end
	local model = r.folder:FindFirstChild(SOLUTION.killer, true)
	if model then
		local hl = Instance.new("Highlight")
		hl.FillColor = C(200, 30, 30)
		hl.OutlineColor = C(255, 255, 255)
		hl.Parent = model
	end
	remote:FireAllClients("Reveal", {
		reason = reason,
		killer = SOLUTION.killer,
		weapon = SOLUTION.weapon,
		motive = SOLUTION.motive,
		sequence = SOLUTION.sequence,
		others = SOLUTION.others,
		verdicts = verdicts,
	})
end

local function checkAllAccused()
	local r = round
	if not r or r.ended then
		return
	end
	local players = Players:GetPlayers()
	if #players == 0 then
		return
	end
	for _, p in players do
		if not r.accused[p] then
			return
		end
	end
	reveal("Every detective has made an accusation.")
end

local function buildSuspect(r, s, parent)
	local spot = suspectSpots:FindFirstChild(s.spot)
	if not spot then
		warn("No suspect spot named " .. s.spot)
		return
	end
	local base = spot.CFrame
	local scale = if s.height == "Tall" then 1.2 else 0.85
	local model = Instance.new("Model")
	model.Name = s.name
	local legH, torsoH = 2.2 * scale, 2.4 * scale
	local coat = COAT_COLORS[s.coat]
	newPart(model, "Legs", Vector3.new(1.8, legH, 1), base * CFrame.new(0, legH / 2, 0), C(45, 40, 40))
	local torso = newPart(model, "Torso", Vector3.new(2.4, torsoH, 1.2), base * CFrame.new(0, legH + torsoH / 2, 0), coat, Enum.Material.Fabric)
	for _, x in { -1.6, 1.6 } do
		newPart(model, "Arm", Vector3.new(0.75, torsoH * 0.95, 0.9), base * CFrame.new(x, legH + torsoH / 2, 0), coat:Lerp(C(0, 0, 0), 0.15), Enum.Material.Fabric)
	end
	local headY = legH + torsoH + 0.75
	local head = newPart(model, "Head", Vector3.new(1.4, 1.4, 1.4), base * CFrame.new(0, headY, 0), SKIN)
	local face = Instance.new("Decal")
	face.Texture = "rbxasset://textures/face.png"
	face.Face = Enum.NormalId.Front
	face.Parent = head
	local hairColor = HAIR_COLORS[s.hair]
	newPart(model, "Hair", Vector3.new(1.55, 0.45, 1.55), base * CFrame.new(0, headY + 0.85, 0.05), hairColor)
	newPart(model, "HairBack", Vector3.new(1.55, 1.1, 0.3), base * CFrame.new(0, headY + 0.25, 0.72), hairColor)
	model.PrimaryPart = torso

	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.fromOffset(220, 44)
	bb.StudsOffset = Vector3.new(0, 2, 0)
	bb.MaxDistance = 40
	bb.Parent = head
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.RichText = true
	label.Text = s.name .. "\n<font size=\"12\">" .. s.role .. "</font>"
	label.TextSize = 18
	label.Font = Enum.Font.GothamBold
	label.TextColor3 = C(255, 240, 210)
	label.TextStrokeTransparency = 0.4
	label.Parent = bb

	local question = Instance.new("ProximityPrompt")
	question.Name = "Question"
	question.ActionText = "Show profile"
	question.ObjectText = s.name
	question.KeyboardKeyCode = Enum.KeyCode.E
	question.MaxActivationDistance = 11
	question.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
	question.RequiresLineOfSight = false
	question.Parent = torso
	question.Triggered:Connect(function(player)
		if r.ended then return end
		local now = os.clock()
		if now - (r.lastQuestion[player] or 0) < QUESTION_COOLDOWN then return end
		r.lastQuestion[player] = now
		-- opening a profile also takes the suspect's statement for the file
		unlock(player, "question:" .. s.name, "You spoke to " .. s.name .. ".")
		send(player, "Profile", { name = s.name })
	end)

	model.Parent = parent
end

-- searching a spot (R) or clicking its object files the documents and opens the main one
local function searchEvidence(player, spotName)
	local r = round
	if not r or r.ended then return end
	local label = CaseData.Evidence[spotName]
	if not label then return end
	local key = "evidence:" .. spotName
	local msg = if spotName == "Body" then "You checked the body. The post-mortem report is in your Forensics folder." else "You examined " .. string.lower(label) .. "."
	unlock(player, key, msg)
	for _, d in CaseData.Documents do
		if d.unlock == key then
			send(player, "OpenDoc", { id = d.id })
			break
		end
	end
end

local function buildEvidence(r, spot, parent)
	local label = CaseData.Evidence[spot.Name]
	if not label then return end
	local anchor = newPart(parent, "Evidence_" .. spot.Name, Vector3.new(1, 1, 1), spot.CFrame, C(255, 230, 120))
	anchor.Transparency = 1
	anchor.CanCollide = false
	anchor.CanQuery = false
	local glow = Instance.new("PointLight")
	glow.Color = C(255, 225, 140)
	glow.Range = 6
	glow.Brightness = 1
	glow.Parent = anchor
	local sparkle = Instance.new("ParticleEmitter")
	sparkle.Rate = 4
	sparkle.Lifetime = NumberRange.new(1, 1.6)
	sparkle.Speed = NumberRange.new(0.4, 0.9)
	sparkle.SpreadAngle = Vector2.new(180, 180)
	sparkle.Size = NumberSequence.new(0.15)
	sparkle.Color = ColorSequence.new(C(255, 235, 150))
	sparkle.LightEmission = 1
	sparkle.Parent = anchor

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "Search"
	prompt.ActionText = if spot.Name == "Body" then "Check body" else "Search"
	prompt.ObjectText = label
	prompt.HoldDuration = 0.6
	prompt.MaxActivationDistance = 10
	prompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
	-- spots that sit next to each other use different keys: body E (desk R), towel T (fountain R)
	prompt.KeyboardKeyCode = if spot.Name == "Body" then Enum.KeyCode.E elseif spot.Name == "Towel" then Enum.KeyCode.T else Enum.KeyCode.R
	prompt.GamepadKeyCode = if spot.Name == "Body" then Enum.KeyCode.ButtonY elseif spot.Name == "Towel" then Enum.KeyCode.ButtonB else Enum.KeyCode.ButtonX
	prompt.RequiresLineOfSight = false
	prompt.Parent = anchor
	prompt.Triggered:Connect(function(player)
		searchEvidence(player, spot.Name)
	end)
end

-- the real objects in the castle can be clicked too, and each opens its report
local CLICKABLE = {
	Body = { "Victim" },
	Fountain = { "FountainBookend" },
	Towel = { "Towel" },
	Typewriter = { "Typewriter", "TypewriterPaper" },
	Desk = { "Desk", "Teacup", "Bookend" },
	Diary = { "Diary" },
}
for spotName, names in CLICKABLE do
	for _, name in names do
		local furniture = manor:FindFirstChild("Furniture")
		local obj = (furniture and furniture:FindFirstChild(name)) or manor:FindFirstChild(name)
		if obj then
			local click = Instance.new("ClickDetector")
			click.Name = "EvidenceClick"
			click.MaxActivationDistance = 16
			click.CursorIcon = "rbxasset://SystemCursors/PointingHand"
			click.Parent = obj
			click.MouseClick:Connect(function(player)
				searchEvidence(player, spotName)
			end)
		else
			warn("Evidence object missing: " .. name)
		end
	end
end

local function startRound()
	local folder = Instance.new("Folder")
	folder.Name = "Case"
	local r = { ended = false, unlocked = {}, accused = {}, lastQuestion = {}, folder = folder }
	round = r
	local suspectsFolder = Instance.new("Folder")
	suspectsFolder.Name = "Suspects"
	suspectsFolder.Parent = folder
	for _, s in CaseData.Suspects do
		buildSuspect(r, s, suspectsFolder)
	end
	local evidenceFolder = Instance.new("Folder")
	evidenceFolder.Name = "Evidence"
	evidenceFolder.Parent = folder
	for _, spot in evidenceSpots:GetChildren() do
		buildEvidence(r, spot, evidenceFolder)
	end
	folder.Parent = workspace

	for i, p in Players:GetPlayers() do
		local character = p.Character
		if character then
			character:PivotTo(hallSpawn.CFrame * CFrame.new((i - 2) * 4, 0, 0))
		end
		send(p, "Start", snapshotFor(p))
	end
end

local function cleanup()
	if round then
		round.folder:Destroy()
	end
	round = nil
	remote:FireAllClients("Reset")
end

remote.OnServerEvent:Connect(function(player, kind, arg)
	if kind == "Sync" then
		send(player, "Start", snapshotFor(player))
	elseif kind == "Accuse" then
		local r = round
		if not r or r.ended or type(arg) ~= "string" or not suspectNames[arg] then
			return
		end
		if r.accused[player] then
			return
		end
		r.accused[player] = arg
		send(player, "Accused", { name = arg })
		remote:FireAllClients("Toast", { text = player.DisplayName .. " has sealed their accusation." })
		checkAllAccused()
	end
end)

Players.PlayerRemoving:Connect(function(player)
	local r = round
	if r then
		r.unlocked[player] = nil
		r.accused[player] = nil
		task.defer(checkAllAccused)
	end
end)

while true do
	state:SetAttribute("Phase", "Waiting")
	-- In a private room the case waits for the host's START (or a full room of 4).
	-- the case only runs inside a private room server (anywhere in Studio, for testing)
	while #Players:GetPlayers() < 1
		or (state:GetAttribute("IsRoom") and not state:GetAttribute("RoomReady"))
		or (not state:GetAttribute("IsRoom") and not game:GetService("RunService"):IsStudio()) do
		task.wait(1)
	end
	state:SetAttribute("Phase", "Intermission")
	for t = INTERMISSION, 1, -1 do
		state:SetAttribute("TimeLeft", t)
		task.wait(1)
	end
	if #Players:GetPlayers() >= 1 then
		local ok, err = pcall(startRound)
		if not ok then
			warn("Round failed to start: " .. tostring(err))
			cleanup()
			continue
		end
		state:SetAttribute("Phase", "Investigation")
		for t = ROUND_TIME, 0, -1 do
			if not round or round.ended then
				break
			end
			state:SetAttribute("TimeLeft", t)
			if t == 0 then
				reveal("Time is up.")
				break
			end
			task.wait(1)
		end
		for t = REVEAL_TIME, 1, -1 do
			state:SetAttribute("TimeLeft", t)
			task.wait(1)
		end
		cleanup()
		state:SetAttribute("RoomReady", false)
	end
end

