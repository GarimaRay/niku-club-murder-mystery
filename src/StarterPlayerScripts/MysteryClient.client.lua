-- The Niku Club client: welcome page, status bar, and the case file.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local CaseData = require(ReplicatedStorage:WaitForChild("CaseData"))
local WELCOME_IMAGE = "rbxassetid://100526930064204"

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local state = ReplicatedStorage:WaitForChild("Mystery")
local remote = state:WaitForChild("Event")

local C = Color3.fromRGB
local RED = C(180, 8, 21)
local DARK = C(33, 7, 23)
local CREAM = C(251, 219, 237)
local INK = C(46, 10, 30)
local PAPER = C(241, 209, 227)
local FOLDER = C(122, 101, 154)
local STAMP = C(129, 8, 17)
local TYPE_FONT = Enum.Font.Code

local function make(className, props, children)
	local inst = Instance.new(className)
	for k, v in props do
		if k ~= "Parent" then
			inst[k] = v
		end
	end
	for _, child in children or {} do
		child.Parent = inst
	end
	inst.Parent = props.Parent
	return inst
end
local function corner(r) return make("UICorner", { CornerRadius = UDim.new(0, r or 10) }) end
local function pad(t, l, b, r)
	return make("UIPadding", { PaddingTop = UDim.new(0, t), PaddingLeft = UDim.new(0, l or t), PaddingBottom = UDim.new(0, b or t), PaddingRight = UDim.new(0, r or l or t) })
end

----------------------------------------------------------------
-- Welcome page
----------------------------------------------------------------
local welcome = make("ScreenGui", { Name = "Welcome", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 10, Parent = playerGui })
local bg = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0, Parent = welcome }, {
	make("UIGradient", { Rotation = 35, Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, C(255, 214, 236)),
		ColorSequenceKeypoint.new(0.55, C(240, 200, 240)),
		ColorSequenceKeypoint.new(1, C(200, 175, 245)),
	}) }),
})
-- floating hearts, sparkles and crowns
do
	local deco = { "♥", "♥", "♥", "♥", "♥", "♥", "♥", "♥", "♥", "♥", "♥", "♥" }
	local spots = { {0.05,0.1}, {0.48,0.06}, {0.9,0.08}, {0.08,0.88}, {0.46,0.9}, {0.95,0.5}, {0.13,0.45}, {0.6,0.95}, {0.5,0.4}, {0.97,0.93}, {0.02,0.55}, {0.75,0.04} }
	local tints = { C(200, 20, 50), C(255, 255, 255), C(170, 120, 220) }
	for i, s in spots do
		local lbl = make("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(s[1], s[2]), Size = UDim2.fromScale(0.05, 0.07),
			BackgroundTransparency = 1, Text = deco[i], TextScaled = true, Font = Enum.Font.GothamBold,
			TextColor3 = tints[(i % 3) + 1], TextTransparency = 0.25, Rotation = (i % 2 == 0) and 12 or -12, Parent = bg,
		})
		TweenService:Create(lbl, TweenInfo.new(1.6 + (i % 4) * 0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
			Position = UDim2.fromScale(s[1], s[2] - 0.02), Rotation = -lbl.Rotation,
		}):Play()
	end
end
make("ImageLabel", {
	Name = "Avatar", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.3, 0.52), Size = UDim2.fromScale(0.34, 0.75),
	BackgroundColor3 = C(255, 240, 248), Image = WELCOME_IMAGE, ScaleType = Enum.ScaleType.Fit, Parent = bg,
}, { corner(40), make("UIStroke", { Color = C(235, 120, 175), Thickness = 6 }), make("UIAspectRatioConstraint", { AspectRatio = 457 / 463 }) })
local textCol = make("Frame", {
	AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0.52, 0.5), Size = UDim2.fromScale(0.42, 0.86), BackgroundTransparency = 1, Parent = bg,
}, { make("UIListLayout", { Padding = UDim.new(0, 10), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder }) })
make("TextLabel", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0.1, 0), BackgroundTransparency = 1, Text = "♥ WELCOME TO ♥", TextScaled = true, Font = Enum.Font.FredokaOne, TextColor3 = C(150, 90, 200), TextXAlignment = Enum.TextXAlignment.Left, Parent = textCol })
make("TextLabel", { LayoutOrder = 2, Size = UDim2.new(1, 0, 0.2, 0), BackgroundTransparency = 1, Text = "The Niku Club", TextScaled = true, Font = Enum.Font.FredokaOne, TextColor3 = C(190, 10, 40), TextXAlignment = Enum.TextXAlignment.Left, Parent = textCol }, {
	make("UIStroke", { Color = C(255, 255, 255), Thickness = 4 }),
})
make("TextLabel", { LayoutOrder = 3, Size = UDim2.new(0.55, 0, 0.09, 0), BackgroundColor3 = RED, Text = "♥ 1st Edition ♥", TextScaled = true, Font = Enum.Font.FredokaOne, TextColor3 = C(255, 255, 255), Parent = textCol }, { corner(30), pad(6) })
make("TextLabel", { LayoutOrder = 4, Size = UDim2.new(1, 0, 0.12, 0), BackgroundTransparency = 1, Text = "Case 1: The King Is Dead. Read the case file, search the castle, question the royal court, and name the killer.", TextScaled = true, TextWrapped = true, Font = Enum.Font.GothamMedium, TextColor3 = C(90, 30, 70), TextXAlignment = Enum.TextXAlignment.Left, Parent = textCol })
-- PLAY / CREATE ROOM, then the join-by-code row, then a message line
local function bigButton(order, parent, label, width, filled)
	return make("TextButton", {
		LayoutOrder = order, Size = UDim2.new(width, 0, 1, 0), BackgroundColor3 = if filled then C(190, 10, 40) else C(190, 160, 240), Text = label, TextScaled = true,
		Font = Enum.Font.FredokaOne, TextColor3 = C(255, 255, 255), AutoButtonColor = true, Parent = parent,
	}, { corner(40), pad(8), make("UIStroke", { Color = C(255, 255, 255), Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
end
local function row(order, h)
	return make("Frame", { LayoutOrder = order, Size = UDim2.new(1, 0, h, 0), BackgroundTransparency = 1, Parent = textCol }, {
		make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0.03, 0), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
end
local row1 = row(5, 0.11)
local playButton = bigButton(1, row1, "PLAY", 0.42, true)
local createButton = bigButton(2, row1, "CREATE ROOM", 0.55, false)
local row2 = row(6, 0.09)
local codeBox = make("TextBox", {
	LayoutOrder = 1, Size = UDim2.new(0.6, 0, 1, 0), BackgroundColor3 = C(255, 255, 255), PlaceholderText = "Friend's room code", Text = "", ClearTextOnFocus = false,
	TextScaled = true, Font = Enum.Font.GothamBold, TextColor3 = INK, PlaceholderColor3 = C(190, 150, 210), Parent = row2,
}, { corner(40), pad(6, 16), make("UIStroke", { Color = C(235, 120, 175), Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
local joinButton = bigButton(2, row2, "JOIN", 0.37, false)
local roomMsg = make("TextLabel", { LayoutOrder = 7, Size = UDim2.new(1, 0, 0.07, 0), BackgroundTransparency = 1, Text = "Every case is a private room. Press PLAY to open yours and share the code, or type a friend's code to join them (up to 4 players).", TextScaled = true, TextWrapped = true, Font = Enum.Font.GothamMedium, TextColor3 = C(110, 60, 120), TextXAlignment = Enum.TextXAlignment.Left, Parent = textCol })

codeBox:GetPropertyChangedSignal("Text"):Connect(function()
	local clean = string.sub(string.upper((string.gsub(codeBox.Text, "[^%w]", ""))), 1, 5)
	if clean ~= codeBox.Text then codeBox.Text = clean end
end)

local function showRoomOnWelcome()
	local code = state:GetAttribute("RoomCode")
	if state:GetAttribute("IsRoom") and code then
		createButton.Text = "ROOM " .. code
		createButton.Active = false
		roomMsg.Text = "You're in room " .. code .. ". Send this code to your friends so they can join (up to 4). Press PLAY to go in."
	end
end
state:GetAttributeChangedSignal("RoomCode"):Connect(showRoomOnWelcome)
showRoomOnWelcome()

local busy = false
local function roomCall(action, arg, waitingText)
	if busy then return end
	busy = true
	roomMsg.Text = waitingText
	local roomFn = state:WaitForChild("Room", 10)
	local ok, res = pcall(function() return roomFn:InvokeServer(action, arg) end)
	busy = false
	if not ok or type(res) ~= "table" then
		roomMsg.Text = "Something went wrong. Try again."
	elseif not res.ok then
		roomMsg.Text = res.msg or "That didn't work."
	elseif res.here then
		showRoomOnWelcome()
		if res.studio then
			roomMsg.Text = "Studio test: room " .. tostring(res.code) .. " made here. In the published game this opens a new private server."
		end
	else
		roomMsg.Text = "Taking you to room " .. tostring(res.code) .. "..."
	end
end
createButton.Activated:Connect(function()
	if createButton.Active then roomCall("Create", nil, "Opening a new room...") end
end)
local function tryJoin()
	if #codeBox.Text > 0 then roomCall("Join", codeBox.Text, "Looking for room " .. codeBox.Text .. "...") end
end
joinButton.Activated:Connect(tryJoin)
codeBox.FocusLost:Connect(function(enter) if enter then tryJoin() end end)

playButton.Activated:Connect(function()
	-- every game is a private room: on the public server PLAY opens your own room first
	if not state:GetAttribute("IsRoom") and not game:GetService("RunService"):IsStudio() then
		roomCall("Create", nil, "Opening your private room...")
		return
	end
	playButton.Active = false
	local fade = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(255, 214, 236), BackgroundTransparency = 1, ZIndex = 50, Parent = welcome })
	local t = TweenService:Create(fade, TweenInfo.new(0.4), { BackgroundTransparency = 0 })
	t:Play()
	t.Completed:Wait()
	bg.Visible = false
	TweenService:Create(fade, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
	task.delay(0.6, function() welcome:Destroy() end)
end)

----------------------------------------------------------------
-- HUD
----------------------------------------------------------------
local hud = make("ScreenGui", { Name = "MysteryHUD", ResetOnSpawn = false, DisplayOrder = 1, Parent = playerGui })
local status = make("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(440, 40),
	BackgroundColor3 = DARK, BackgroundTransparency = 0.15, TextColor3 = CREAM, Font = Enum.Font.GothamBold, TextSize = 18, Text = "", Parent = hud,
}, { corner(10), make("UIStroke", { Color = RED, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
local fileButton = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 60), Size = UDim2.fromOffset(190, 44),
	BackgroundColor3 = FOLDER, TextColor3 = C(255, 255, 255), Font = Enum.Font.GothamBlack, TextSize = 17, Text = "CASE FILE", Parent = hud,
}, { corner(8), make("UIStroke", { Color = C(68, 40, 65), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
local roomLabel = make("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 52), Size = UDim2.fromOffset(300, 26), Visible = false,
	BackgroundColor3 = RED, TextColor3 = C(255, 255, 255), Font = Enum.Font.GothamBlack, TextSize = 15, Text = "", Parent = hud,
}, { corner(8) })
local startButton = make("TextButton", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 84), Size = UDim2.fromOffset(220, 44), Visible = false,
	BackgroundColor3 = CREAM, TextColor3 = C(112, 3, 14), Font = Enum.Font.GothamBlack, TextSize = 18, Text = "START THE CASE", Parent = hud,
}, { corner(10), make("UIStroke", { Color = RED, Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
startButton.Activated:Connect(function()
	local roomFn = state:FindFirstChild("Room")
	if not roomFn then return end
	local ok, res = pcall(function() return roomFn:InvokeServer("Start") end)
	if ok and type(res) == "table" and not res.ok and res.msg then
		startButton.Text = "HOST STARTS"
	end
end)
local toast = make("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -110), Size = UDim2.fromOffset(560, 0), AutomaticSize = Enum.AutomaticSize.Y,
	BackgroundColor3 = DARK, BackgroundTransparency = 0.15, TextColor3 = CREAM, Font = Enum.Font.GothamMedium, TextSize = 18, TextWrapped = true, Visible = false, Parent = hud,
}, { corner(10), pad(10) })
local toastToken = 0
local function showToast(text, seconds)
	toastToken += 1
	local my = toastToken
	toast.Text = text
	toast.Visible = true
	task.delay(seconds or 4, function()
		if toastToken == my then toast.Visible = false end
	end)
end

----------------------------------------------------------------
-- Case state
----------------------------------------------------------------
local case = { active = false, unlocked = {}, read = {}, accused = nil, reveal = nil }
local TOTAL = #CaseData.Documents
local DOCNUM = {}
for i, d in CaseData.Documents do
	DOCNUM[d.id] = string.format("%02d", i)
end

local function countRead()
	local n = 0
	for id in case.read do
		if case.unlocked[id] then n += 1 end
	end
	return n
end
local function countUnread()
	local n = 0
	for id in case.unlocked do
		if not case.read[id] then n += 1 end
	end
	return n
end
local function updateFileButton()
	local unread = countUnread()
	fileButton.Text = if case.active and unread > 0 then ("CASE FILE  (" .. unread .. " new)") else "CASE FILE"
end

----------------------------------------------------------------
-- Case file window
----------------------------------------------------------------
local fileGui = make("ScreenGui", { Name = "CaseFile", ResetOnSpawn = false, DisplayOrder = 5, Enabled = false, Parent = playerGui })
local dim = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(0, 0, 0), BackgroundTransparency = 0.45, Text = "", AutoButtonColor = false, Parent = fileGui })
local folderFrame = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.53), Size = UDim2.fromScale(0.72, 0.86), BackgroundColor3 = FOLDER, Parent = fileGui,
}, { corner(6), make("UISizeConstraint", { MaxSize = Vector2.new(1000, 2000) }) })
make("TextLabel", {
	Position = UDim2.new(0, 10, 0, -28), Size = UDim2.fromOffset(170, 30), BackgroundColor3 = C(213, 176, 255), Text = CaseData.FileNumber,
	Font = Enum.Font.Oswald, TextSize = 18, TextColor3 = INK, Parent = folderFrame,
}, { corner(4) })
local closeButton = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, -30), Size = UDim2.fromOffset(110, 28), BackgroundColor3 = DARK,
	Text = "CLOSE  X", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = CREAM, Parent = folderFrame,
}, { corner(6) })
local paper = make("Frame", { Position = UDim2.fromOffset(18, 18), Size = UDim2.new(1, -36, 1, -36), BackgroundColor3 = PAPER, ClipsDescendants = true, Parent = folderFrame })
local stamp = make("TextLabel", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -24, 0, 18), Size = UDim2.fromOffset(200, 54), Rotation = 7, ZIndex = 5,
	BackgroundTransparency = 1, Text = "UNSOLVED", Font = Enum.Font.Oswald, TextSize = 36, TextColor3 = STAMP, Parent = paper,
}, { make("UIStroke", { Color = STAMP, Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }), corner(3) })
local scroll = make("ScrollingFrame", {
	Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 8, ScrollBarImageColor3 = C(115, 95, 145),
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = paper,
})
local content -- current page frame

local function openFile()
	fileGui.Enabled = true
end
local function closeFile()
	fileGui.Enabled = false
end
fileButton.Activated:Connect(function()
	if fileGui.Enabled then closeFile() else openFile() end
end)
closeButton.Activated:Connect(closeFile)
dim.Activated:Connect(closeFile)

-- page building helpers
local order = 0
local docStamp
local function newPage()
	if content then content:Destroy() end
	if docStamp then docStamp.Visible = false end
	stamp.Visible = false
	order = 0
	scroll.CanvasPosition = Vector2.zero
	content = make("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = scroll }, {
		pad(30, 40, 30, 40),
		make("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	return content
end
local function nextOrder()
	order += 1
	return order
end
local function text(str, opts)
	opts = opts or {}
	return make("TextLabel", {
		LayoutOrder = nextOrder(), Size = UDim2.new(opts.width or 1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
		Text = str, RichText = true, TextWrapped = true, TextXAlignment = opts.align or Enum.TextXAlignment.Left,
		Font = opts.font or TYPE_FONT, TextSize = opts.size or 17, TextColor3 = opts.color or INK, LineHeight = opts.lineHeight or 1.35,
		Parent = opts.parent or content,
	})
end
local function heading(str)
	text("<u><b>" .. str .. "</b></u>", { size = 17 })
end
local function rule(thickness)
	make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, thickness or 3), BackgroundColor3 = INK, BorderSizePixel = 0, Parent = content })
end
local function button(str, onClick, opts)
	opts = opts or {}
	local b = make("TextButton", {
		LayoutOrder = nextOrder(), Size = opts.size or UDim2.fromOffset(220, 38), BackgroundColor3 = opts.bg or C(224, 185, 255),
		Text = str, Font = opts.font or Enum.Font.GothamBold, TextSize = opts.textSize or 15, TextColor3 = opts.color or INK,
		TextXAlignment = opts.align or Enum.TextXAlignment.Center, TextWrapped = true, Parent = opts.parent or content,
	}, { corner(3), make("UIStroke", { Color = opts.stroke or C(157, 130, 198), Thickness = opts.strokeThickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }), pad(4, 12) })
	b.Activated:Connect(onClick)
	return b
end

local function folderCounts(folderId)
	local total, readN = 0, 0
	for _, d in CaseData.Documents do
		if d.folder == folderId then
			total += 1
			if case.read[d.id] and case.unlocked[d.id] then readN += 1 end
		end
	end
	return readN, total
end

local showCover, showFolder, showDoc, showAccuse, showReveal, showProfile, showAsk, showNotes

function showCover()
	newPage()
	stamp.Visible = true
	stamp.Text = if case.reveal then "CLOSED" else "UNSOLVED"
	text(CaseData.Agency, { size = 14, color = C(81, 48, 78) })
	text(CaseData.Title, { font = Enum.Font.Oswald, size = 40, lineHeight = 1 })
	text(CaseData.Subtitle, { size = 14, color = C(81, 48, 78) })
	rule(3)
	local rows = table.clone(CaseData.Summary)
	table.insert(rows, { "Documents", TOTAL .. " in " .. #CaseData.Folders .. " folders" })
	local statusText = if case.reveal then "Closed" elseif case.accused then ("Accusation sealed: " .. case.accused) else "Open"
	table.insert(rows, { "Status", statusText .. ": " .. countRead() .. " of " .. TOTAL .. " documents read" })
	for _, row in rows do
		local line = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = content })
		make("TextLabel", { Size = UDim2.new(0, 150, 0, 22), BackgroundTransparency = 1, Text = row[1], Font = TYPE_FONT, TextSize = 17, TextColor3 = C(95, 56, 91), TextXAlignment = Enum.TextXAlignment.Left, Parent = line })
		make("TextLabel", { Position = UDim2.fromOffset(150, 0), Size = UDim2.new(1, -150, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = "<b>" .. row[2] .. "</b>", RichText = true, TextWrapped = true, Font = TYPE_FONT, TextSize = 17, TextColor3 = INK, TextXAlignment = Enum.TextXAlignment.Left, Parent = line })
	end
	text(CaseData.Intro)
	heading("YOUR TASK")
	text(CaseData.Task)
	heading("HOW TO WORK THE FILE")
	text(CaseData.HowTo)

	local grid = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = content }, {
		make("UIGridLayout", { CellSize = UDim2.new(0.315, 0, 0, 104), CellPadding = UDim2.new(0.02, 0, 0, 14), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	for i, f in CaseData.Folders do
		local readN, total = folderCounts(f.id)
		local card = make("TextButton", { LayoutOrder = i, BackgroundColor3 = C(226, 194, 212), Text = "", AutoButtonColor = true, Parent = grid }, {
			make("UIStroke", { Color = C(169, 139, 213), Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
			pad(12, 16),
		})
		make("TextLabel", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = f.icon, Font = Enum.Font.GothamBold, TextSize = 24, TextColor3 = STAMP, TextXAlignment = Enum.TextXAlignment.Left, Parent = card })
		make("TextLabel", { Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = f.name, Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = INK, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = card })
		make("TextLabel", { Position = UDim2.fromOffset(0, 56), Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = readN .. "/" .. total, Font = TYPE_FONT, TextSize = 15, TextColor3 = C(95, 56, 91), TextXAlignment = Enum.TextXAlignment.Left, Parent = card })
		card.Activated:Connect(function() showFolder(f.id) end)
	end
	do
		local notes = make("TextButton", { LayoutOrder = #CaseData.Folders + 1, BackgroundColor3 = C(231, 199, 217), Text = "", AutoButtonColor = true, Parent = grid }, {
			make("UIStroke", { Color = STAMP, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
			pad(12, 16),
		})
		make("TextLabel", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "Q&A", Font = Enum.Font.GothamBlack, TextSize = 20, TextColor3 = STAMP, TextXAlignment = Enum.TextXAlignment.Left, Parent = notes })
		make("TextLabel", { Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "Interview Notes", Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = INK, TextXAlignment = Enum.TextXAlignment.Left, Parent = notes })
		local asked = 0
		for _, list in case.asked or {} do asked += #list end
		make("TextLabel", { Position = UDim2.fromOffset(0, 56), Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = asked .. " answers", Font = TYPE_FONT, TextSize = 15, TextColor3 = C(95, 56, 91), TextXAlignment = Enum.TextXAlignment.Left, Parent = notes })
		notes.Activated:Connect(function() showNotes() end)
	end

	if case.reveal then
		button("READ THE SOLUTION", showReveal, { size = UDim2.fromOffset(300, 46), bg = STAMP, color = C(255, 255, 255), stroke = C(71, 17, 46), textSize = 17 })
	elseif case.accused then
		text("<b>Your accusation is sealed: " .. case.accused .. ".</b> The solution is revealed when every detective has accused, or when time runs out.", { color = STAMP })
	elseif case.active then
		button("MAKE YOUR ACCUSATION", showAccuse, { size = UDim2.fromOffset(300, 46), bg = C(248, 216, 234), color = STAMP, stroke = STAMP, strokeThickness = 2, textSize = 17 })
	end
	text(CaseData.Signature, { font = Enum.Font.IndieFlower, size = 26, color = C(30, 45, 110) })
end

local function lockedHint(d)
	local kind, what = string.match(d.unlock, "^(%w+):(.+)$")
	if kind == "question" then
		return "Not yet in the file. Find " .. what .. " in the castle and press E to open their profile."
	end
	return "Not yet in the file. This one is still somewhere in the castle."
end

function showFolder(folderId)
	newPage()
	local folder
	for _, f in CaseData.Folders do
		if f.id == folderId then folder = f end
	end
	button("← Back to the file", showCover, { size = UDim2.fromOffset(200, 34) })
	local readN, total = folderCounts(folderId)
	text(folder.icon .. "  " .. string.upper(folder.name), { font = Enum.Font.Oswald, size = 34, lineHeight = 1 })
	text(readN .. " of " .. total .. " read", { size = 14, color = C(95, 56, 91) })
	rule(2)
	for _, d in CaseData.Documents do
		if d.folder == folderId then
			if case.unlocked[d.id] then
				local mark = if case.read[d.id] then "   ✓" else "   ● new"
				button("DOC " .. DOCNUM[d.id] .. "   " .. d.title .. mark, function() showDoc(d.id) end, {
					size = UDim2.new(1, 0, 0, 46), font = TYPE_FONT, textSize = 16, align = Enum.TextXAlignment.Left, bg = C(251, 219, 237),
				})
			else
				local b = button("🔒  " .. lockedHint(d), function() end, {
					size = UDim2.new(1, 0, 0, 46), font = TYPE_FONT, textSize = 15, align = Enum.TextXAlignment.Left, bg = C(225, 186, 255), color = C(115, 95, 145),
				})
				b.AutoButtonColor = false
			end
		end
	end
end

local function escape(s)
	return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

docStamp = make("TextLabel", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -30, 0, 26), Size = UDim2.fromOffset(0, 46), AutomaticSize = Enum.AutomaticSize.X, Rotation = -6, ZIndex = 6,
	BackgroundTransparency = 1, Text = "", Font = Enum.Font.Oswald, TextSize = 28, TextColor3 = STAMP, Visible = false, Parent = paper,
}, { make("UIStroke", { Color = STAMP, Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }), corner(3), pad(2, 12) })

local function letterhead(style)
	local row = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, -200, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = content })
	make("TextLabel", {
		Size = UDim2.fromOffset(58, 58), BackgroundTransparency = 1, Text = style.badge or "ACC", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = INK, Parent = row,
	}, { make("UICorner", { CornerRadius = UDim.new(1, 0) }), make("UIStroke", { Color = INK, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
	local col = make("Frame", { Position = UDim2.fromOffset(74, 2), Size = UDim2.new(1, -74, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = row }, {
		make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	make("TextLabel", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = escape(style.docType or ""), RichText = true, TextWrapped = true, Font = TYPE_FONT, TextSize = 17, TextColor3 = INK, TextXAlignment = Enum.TextXAlignment.Left, Parent = col }, {})
		.FontFace = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Bold)
	make("TextLabel", { LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = escape(style.meta or ""), RichText = true, TextWrapped = true, Font = TYPE_FONT, TextSize = 14, TextColor3 = C(95, 56, 91), TextXAlignment = Enum.TextXAlignment.Left, Parent = col })
end

local function evidenceTable(tbl)
	local widths = { 0.08, 0.38, 0.24, 0.30 }
	local holder = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = content }, {
		make("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local function addRow(cells, i, isHeader)
		local row = make("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = if isHeader then C(224, 185, 255) else PAPER, BorderSizePixel = 0, Parent = holder }, {
			make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder }),
		})
		for c, cell in cells do
			make("TextLabel", {
				LayoutOrder = c, Size = UDim2.new(widths[c], 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
				Text = if isHeader then ("<b>" .. escape(cell) .. "</b>") else escape(cell), RichText = true, TextWrapped = true,
				Font = TYPE_FONT, TextSize = 15, TextColor3 = INK, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = row,
			}, { pad(6, 8), make("UIStroke", { Color = C(125, 103, 157), Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
		end
		-- make every cell in the row as tall as the tallest one, so the grid lines meet
		task.defer(function()
			task.wait()
			local tallest = 0
			for _, cell in row:GetChildren() do
				if cell:IsA("TextLabel") then tallest = math.max(tallest, cell.AbsoluteSize.Y) end
			end
			for _, cell in row:GetChildren() do
				if cell:IsA("TextLabel") then
					cell.AutomaticSize = Enum.AutomaticSize.None
					cell.Size = UDim2.new(cell.Size.X.Scale, 0, 0, tallest)
				end
			end
		end)
	end
	addRow(tbl.header, 0, true)
	for i, r in tbl.rows do
		addRow(r, i, false)
	end
end

-- floor sketch of the manor, laid out like the real house (north at the top)
local function floorSketch()
	local card = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 330), BackgroundColor3 = C(227, 195, 213), Parent = content }, {
		make("UIStroke", { Color = C(169, 139, 213), Thickness = 1 }),
	})
	local function room(name, notes, x, y, w, h, highlight)
		make("TextLabel", {
			Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(w, h), BackgroundColor3 = if highlight then C(228, 188, 255) else C(235, 203, 221),
			Text = "<b>" .. name .. "</b>\n" .. notes, RichText = true, TextWrapped = true, Font = TYPE_FONT, TextSize = 13, TextColor3 = INK,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = card,
		}, { make("UIStroke", { Color = INK, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }), pad(6, 8) })
	end
	room("LIBRARY", "typewriter on table\nColonel's armchair", 0.04, 0.06, 0.3, 0.42)
	room("KITCHEN", "bell indicator board\nback door (locked)", 0.04, 0.52, 0.3, 0.42)
	room("HALL", "cloakroom + telephone (NW)\n\n\n\n\n\nfront door (S)", 0.35, 0.06, 0.3, 0.88)
	room("STUDY", "fireplace (N wall)\ndesk in front, bell push\nbody X west of desk", 0.66, 0.06, 0.3, 0.42, true)
	room("CONSERVATORY", "fountain (centre)\ngarden door E (bolted)\norchid shelf (S)", 0.66, 0.52, 0.3, 0.42)
	make("TextLabel", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(0.95, 0, 0.47, 0), Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 1, Text = "X", Font = Enum.Font.GothamBold, TextSize = 24, TextColor3 = STAMP, Parent = card })
end

-- a black-and-white "photograph" of a suspect, rendered live from their model in the castle
local function portrait(name, parent, size, layoutOrder)
	local vp = make("ViewportFrame", {
		LayoutOrder = layoutOrder or 0, Size = size, BackgroundColor3 = C(212, 175, 255), Ambient = C(195, 162, 247), LightColor = C(255, 255, 255),
		LightDirection = Vector3.new(-1, -1, -1), ImageColor3 = C(250, 218, 236), Parent = parent,
	}, { make("UIStroke", { Color = C(255, 236, 254), Thickness = 5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
	local caseFolder = workspace:FindFirstChild("Case")
	local src = caseFolder and caseFolder:FindFirstChild("Suspects") and caseFolder.Suspects:FindFirstChild(name)
	if src then
		local clone = src:Clone()
		for _, x in clone:GetDescendants() do
			if x:IsA("BillboardGui") or x:IsA("ProximityPrompt") or x:IsA("Highlight") then x:Destroy() end
		end
		clone.Parent = vp
		local head = clone:FindFirstChild("Head")
		if head then
			local cam = Instance.new("Camera")
			cam.FieldOfView = 30
			local target = head.Position - Vector3.new(0, 1.3, 0)
			cam.CFrame = CFrame.lookAt(target + head.CFrame.LookVector * 10 + Vector3.new(0, 0.6, 0), target)
			cam.Parent = vp
			vp.CurrentCamera = cam
		end
	else
		make("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "(photograph\nnot available)", Font = TYPE_FONT, TextSize = 13, TextColor3 = C(115, 68, 111), Parent = vp })
	end
	return vp
end

local function portraitCards(d)
	local grid = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = content }, {
		make("UIGridLayout", { CellSize = UDim2.new(0.5, -8, 0, 170), CellPadding = UDim2.fromOffset(16, 16), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	for i, s in CaseData.Suspects do
		local card = make("Frame", { LayoutOrder = i, BackgroundColor3 = C(251, 219, 237), Parent = grid }, {
			make("UIStroke", { Color = C(169, 139, 213), Thickness = 1 }),
		})
		portrait(s.name, card, UDim2.fromOffset(120, 150), 0).Position = UDim2.fromOffset(10, 10)
		make("TextLabel", {
			Position = UDim2.fromOffset(142, 12), Size = UDim2.new(1, -150, 1, -20), BackgroundTransparency = 1,
			Text = "<b>" .. escape(string.upper(s.name)) .. "</b>\n" .. escape(s.role) .. "\n\n" .. escape((d.notes and d.notes[s.name]) or ""),
			RichText = true, TextWrapped = true, Font = TYPE_FONT, TextSize = 15, TextColor3 = INK,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = card,
		})
	end
end

local function newspaperPage(d)
	text("THE ROSEWOOD GAZETTE", { font = Enum.Font.Garamond, size = 46, align = Enum.TextXAlignment.Center, lineHeight = 1 })
	text("SATURDAY, 15 NOVEMBER 1930  ·  No. 4,112  ·  ONE PENNY", { size = 13, align = Enum.TextXAlignment.Center, color = C(81, 48, 78) })
	rule(3)
	text(escape(d.headline), { font = Enum.Font.Oswald, size = 36, align = Enum.TextXAlignment.Center, lineHeight = 1 })
	text("<i>" .. escape(d.subhead) .. "</i>", { font = Enum.Font.Garamond, size = 20, align = Enum.TextXAlignment.Center })
	rule(1)
	local paras = string.split(d.text, "\n\n")
	local half = math.ceil(#paras / 2)
	local cols = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = content }, {
		make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0.03, 0), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local function column(order, first, last, withPhoto)
		local col = make("Frame", { LayoutOrder = order, Size = UDim2.new(0.485, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = cols }, {
			make("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
		})
		if withPhoto and d.photo then
			portrait(d.photo, col, UDim2.new(1, 0, 0, 220), 0)
			make("TextLabel", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = "<i>" .. escape(d.caption or "") .. "</i>", RichText = true, TextWrapped = true, Font = Enum.Font.Garamond, TextSize = 16, TextColor3 = C(74, 44, 72), TextXAlignment = Enum.TextXAlignment.Left, Parent = col })
		end
		for i = first, last do
			make("TextLabel", { LayoutOrder = 10 + i, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = escape(paras[i]), RichText = true, TextWrapped = true, Font = Enum.Font.Garamond, TextSize = 19, LineHeight = 1.2, TextColor3 = INK, TextXAlignment = Enum.TextXAlignment.Left, Parent = col })
		end
	end
	column(1, 1, half, false)
	column(2, half + 1, #paras, true)
end

-- suspect profile, opened with E on a suspect in the castle
-- every question this suspect can be asked: the common ones, then the ones from their statement
local function interviewQuestions(name, statementId)
	local list = {}
	for _, qa in (CaseData.Interviews and CaseData.Interviews[name]) or {} do
		table.insert(list, { q = qa.q, a = qa.a })
	end
	local d = statementId and CaseData.ById[statementId]
	if d then
		for _, para in string.split(d.text, "\n\n") do
			local q, a = string.match(para, "^Q: (.-) \u{2014} A: (.+)$")
			if q then table.insert(list, { q = (CaseData.QuestionText and CaseData.QuestionText[q]) or q, a = a }) end
		end
	end
	return list
end

local function suspectByName(name)
	for _, x in CaseData.Suspects do
		if x.name == name then return x end
	end
end
local function statementFor(name)
	for _, d in CaseData.Documents do
		if d.unlock == "question:" .. name then return d.id end
	end
end
-- answers the player has asked, kept in their case file ("Interview Notes")
local function askedList(name)
	case.asked = case.asked or {}
	case.asked[name] = case.asked[name] or {}
	return case.asked[name]
end

-- suspect profile, opened with E on a suspect in the castle
function showProfile(name)
	local s = suspectByName(name)
	if not s then return end
	newPage()
	button("\u{2190} Back to the file", showCover, { size = UDim2.fromOffset(200, 34) })
	text("ROSEWOOD ROYAL GUARD  \u{00b7}  PERSON OF INTEREST", { size = 14, color = C(81, 48, 78) })
	rule(3)
	local prof = (CaseData.Profiles and CaseData.Profiles[name]) or {}
	local card = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 290), BackgroundColor3 = C(251, 219, 237), Parent = content }, {
		make("UIStroke", { Color = C(169, 139, 213), Thickness = 1 }),
	})
	portrait(s.name, card, UDim2.fromOffset(220, 270), 0).Position = UDim2.fromOffset(10, 10)
	local lines = { "<font size='30'><b>" .. escape(s.name) .. "</b></font>", escape(s.role), "" }
	for _, row in prof.details or {} do
		table.insert(lines, "<b>" .. escape(row[1]) .. ":</b> " .. escape(row[2]))
	end
	make("TextLabel", {
		Position = UDim2.fromOffset(250, 14), Size = UDim2.new(1, -262, 1, -24), BackgroundTransparency = 1,
		Text = table.concat(lines, "\n"), RichText = true, TextWrapped = true, Font = TYPE_FONT, TextSize = 17, LineHeight = 1.3, TextColor3 = INK,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = card,
	})
	if prof.during then
		heading("DURING THE MURDER")
		text(escape(prof.during))
	end
	if not case.active then
		text("No case is open right now.", { color = C(108, 64, 104) })
		return
	end
	rule(1)
	local n = #askedList(name)
	if n > 0 then
		text("You have asked " .. n .. " question" .. (if n == 1 then "" else "s") .. ". The answers are in <b>Interview Notes</b> in your case file.", { color = C(108, 64, 104) })
	end
	button("ASK A QUESTION", function() showAsk(name) end, { size = UDim2.fromOffset(300, 46), bg = C(248, 216, 234), color = STAMP, stroke = STAMP, strokeThickness = 2, textSize = 17 })
end

-- the question options; picking one shows the answer and files it in Interview Notes
function showAsk(name, justAsked)
	local s = suspectByName(name)
	if not s then return end
	newPage()
	button("\u{2190} Back to " .. s.name .. "'s profile", function() showProfile(name) end, { size = UDim2.fromOffset(320, 34) })
	text("<b>QUESTION " .. escape(string.upper(s.name)) .. "</b>", { size = 20 })
	rule(1)
	local questions = interviewQuestions(name, statementFor(name))
	local asked = askedList(name)
	if justAsked and questions[justAsked] then
		local qa = questions[justAsked]
		text("<b>Q: " .. escape(qa.q) .. "</b>", { color = C(68, 40, 65) })
		text("<i>" .. escape(s.name) .. ":</i> " .. escape(qa.a))
		text("Saved to <b>Interview Notes</b> in your case file.", { size = 14, color = C(30, 110, 50) })
		rule(1)
	end
	local askedSet = {}
	for _, i in asked do askedSet[i] = true end
	local remaining = 0
	for i, qa in questions do
		if not askedSet[i] then
			remaining += 1
			button("\u{201c}" .. qa.q .. "\u{201d}", function()
				table.insert(asked, i)
				showAsk(name, i)
			end, { size = UDim2.new(1, 0, 0, 36), align = Enum.TextXAlignment.Left, font = TYPE_FONT, bg = C(253, 221, 239) })
		end
	end
	if remaining == 0 then
		text("You have asked " .. escape(s.name) .. " everything.", { color = C(108, 64, 104) })
	elseif not justAsked then
		text("Pick a question to ask.", { color = C(108, 64, 104) })
	end
end

-- the player's own notes: every answer they have asked for, by suspect
function showNotes()
	newPage()
	button("\u{2190} Back to the file", showCover, { size = UDim2.fromOffset(200, 34) })
	text("INTERVIEW NOTES", { font = Enum.Font.Oswald, size = 34, lineHeight = 1 })
	text("Your own notes from questioning the suspects. Only you can see these.", { size = 14, color = C(81, 48, 78) })
	rule(3)
	local any = false
	for _, s in CaseData.Suspects do
		local asked = (case.asked or {})[s.name]
		if asked and #asked > 0 then
			any = true
			heading(string.upper(s.name))
			local questions = interviewQuestions(s.name, statementFor(s.name))
			for _, i in asked do
				local qa = questions[i]
				if qa then
					text("<b>Q: " .. escape(qa.q) .. "</b>", { color = C(68, 40, 65) })
					text("<i>A:</i> " .. escape(qa.a))
				end
			end
		end
	end
	if not any then
		text("Nothing yet. Find a suspect in the castle, press E, then ASK A QUESTION.", { color = C(108, 64, 104) })
	end
end

function showDoc(id)
	local d = CaseData.ById[id]
	if not d or not case.unlocked[id] then return end
	case.read[id] = true
	updateFileButton()
	newPage()
	local style = CaseData.Style[id] or {}
	-- navigation: back, previous / next unlocked document in this folder
	local siblings = {}
	for _, other in CaseData.Documents do
		if other.folder == d.folder and case.unlocked[other.id] then
			table.insert(siblings, other.id)
		end
	end
	local index = table.find(siblings, id) or 1
	local nav = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Parent = content }, {
		make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	button("← Back to folder", function() showFolder(d.folder) end, { size = UDim2.fromOffset(180, 34), parent = nav })
	if index > 1 then
		button("‹ Prev", function() showDoc(siblings[index - 1]) end, { size = UDim2.fromOffset(90, 34), parent = nav })
	end
	if index < #siblings then
		button("Next ›", function() showDoc(siblings[index + 1]) end, { size = UDim2.fromOffset(90, 34), parent = nav })
	end
	if d.newspaper then
		newspaperPage(d)
		return
	end
	letterhead(style)
	rule(3)
	local fields = CaseData.Fields and CaseData.Fields[id]
	if fields then
		local grid = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = content }, {
			make("UIGridLayout", { CellSize = UDim2.new(0.5, -6, 0, 24), CellPadding = UDim2.fromOffset(6, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		})
		for i, f in fields do
			make("TextLabel", { LayoutOrder = i, BackgroundTransparency = 1, Text = "<b>" .. escape(f[1]) .. ":</b> " .. escape(f[2]), RichText = true, TextWrapped = true, Font = TYPE_FONT, TextSize = 15, TextColor3 = INK, TextXAlignment = Enum.TextXAlignment.Left, Parent = grid })
		end
	end
	text("<b>" .. escape(string.upper(d.title)) .. "</b>", { size = 18 })
	local body = if d.rich or d.sketch then d.text else escape(d.text)
	body = ("\n" .. body):gsub("\nQ: ", "\n<b>Q:</b> "):gsub(" — A: ", " — <b>A:</b> "):sub(2)
	text(body, { size = 17, lineHeight = 1.45 })
	if d.sketch then
		floorSketch()
	end
	if d.portraits then
		portraitCards(d)
	end
	if d.image then
		local holder = make("Frame", { LayoutOrder = nextOrder(), Size = UDim2.new(1, 0, 0, 360), BackgroundTransparency = 1, Parent = content })
		make("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(520, 340), Rotation = -1.5,
			BackgroundColor3 = C(255, 236, 254), Image = d.image, ImageColor3 = C(234, 202, 220), ScaleType = Enum.ScaleType.Crop, Parent = holder,
		}, { make("UIStroke", { Color = C(255, 236, 254), Thickness = 10, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
	end
	if d.table then
		evidenceTable(d.table)
	end
	if style.sig then
		text(style.sig, { font = Enum.Font.IndieFlower, size = 28, color = C(30, 45, 110) })
	end
	if style.stamp then
		docStamp.Text = style.stamp
		docStamp.Visible = true
	end
end

local pendingAccuse = nil
function showAccuse()
	if case.accused or case.reveal or not case.active then
		showCover()
		return
	end
	newPage()
	button("← Back to the file", showCover, { size = UDim2.fromOffset(200, 34) })
	text("THE ACCUSATION", { font = Enum.Font.Oswald, size = 34, lineHeight = 1 })
	text("Name the person who killed King Hollis. You have one accusation and it cannot be changed. You have read " .. countRead() .. " of " .. TOTAL .. " documents.")
	rule(2)
	for _, s in CaseData.Suspects do
		local chosen = pendingAccuse == s.name
		button("<b>" .. s.name .. "</b>   " .. s.role, function()
			pendingAccuse = s.name
			showAccuse()
		end, {
			size = UDim2.new(1, 0, 0, 44), font = TYPE_FONT, textSize = 17, align = Enum.TextXAlignment.Left,
			bg = if chosen then C(237, 205, 223) else C(251, 219, 237), stroke = if chosen then STAMP else C(157, 130, 198), strokeThickness = if chosen then 2 else 1,
		}).RichText = true
	end
	if pendingAccuse then
		text("Accuse <b>" .. pendingAccuse .. "</b> of the murder of King Hollis? This cannot be undone.", { color = STAMP })
		button("SEAL MY ACCUSATION", function()
			if pendingAccuse then
				remote:FireServer("Accuse", pendingAccuse)
			end
		end, { size = UDim2.fromOffset(300, 46), bg = STAMP, color = C(255, 255, 255), stroke = C(71, 17, 46), textSize = 17 })
	end
end

function showReveal()
	local r = case.reveal
	if not r then return end
	newPage()
	stamp.Visible = true
	stamp.Text = "CLOSED"
	button("← Back to the file", showCover, { size = UDim2.fromOffset(200, 34) })
	text("THE SOLUTION", { font = Enum.Font.Oswald, size = 40, lineHeight = 1 })
	text(r.reason, { size = 14, color = C(95, 56, 91) })
	rule(3)
	local mine = case.accused
	if mine == r.killer then
		text("<b>You were RIGHT.</b> You accused " .. mine .. ".", { color = C(30, 110, 50), size = 20 })
	elseif mine then
		text("<b>You were WRONG.</b> You accused " .. mine .. ".", { color = STAMP, size = 20 })
	else
		text("<b>You made no accusation.</b>", { color = STAMP, size = 20 })
	end
	local function cite(s)
		return (escape(s):gsub("{(%w+)}", function(id)
			return if DOCNUM[id] then ("<font color=\"#8C1E23\">[Doc " .. DOCNUM[id] .. "]</font>") else ""
		end))
	end
	heading("THE KILLER")
	text("<b>" .. r.killer .. "</b>", { size = 22 })
	heading("THE WEAPON")
	text(cite(r.weapon))
	heading("THE MOTIVE")
	text(cite(r.motive))
	heading("WHAT HAPPENED")
	for _, line in r.sequence do
		text(cite(line))
	end
	heading("WHY IT WAS NOT THE OTHERS")
	for _, line in r.others do
		text(cite(line))
	end
	heading("THE DETECTIVES")
	for _, v in r.verdicts do
		text((if v.correct then "✓  " else "✗  ") .. v.player .. " accused " .. v.accused, { color = if v.correct then C(30, 110, 50) else STAMP })
	end
end

local function refreshOpenPage()
	if fileGui.Enabled then
		showCover()
	end
end

----------------------------------------------------------------
-- Server events
----------------------------------------------------------------
remote.OnClientEvent:Connect(function(kind, data)
	if kind == "Start" then
		if data.active then
			local wasActive = case.active
			case.active = not data.ended
			case.unlocked = {}
			for _, id in data.unlocked do
				case.unlocked[id] = true
			end
			case.accused = data.accused
			if not wasActive then
				case.read = {}
				case.asked = {}
				case.reveal = nil
				pendingAccuse = nil
				showToast("A new case is open. Press CASE FILE to read it.", 6)
			end
		else
			case = { active = false, unlocked = {}, read = {}, accused = nil, reveal = nil }
		end
		updateFileButton()
		showCover()
	elseif kind == "Unlock" then
		for _, id in data.ids do
			case.unlocked[id] = true
		end
		if #data.ids > 0 then
			local titles = {}
			for _, id in data.ids do
				table.insert(titles, CaseData.ById[id].title)
			end
			showToast(data.source .. " Added to the case file: " .. table.concat(titles, "; "), 6)
		else
			showToast(data.source .. " Nothing new.", 3)
		end
		updateFileButton()
		refreshOpenPage()
	elseif kind == "Accused" then
		case.accused = data.name
		showCover()
	elseif kind == "OpenDoc" then
		if case.unlocked[data.id] then
			openFile()
			showDoc(data.id)
		end
	elseif kind == "Profile" then
		openFile()
		showProfile(data.name)
	elseif kind == "Toast" then
		showToast(data.text)
	elseif kind == "Reveal" then
		case.reveal = data
		case.active = false
		updateFileButton()
		openFile()
		showReveal()
	elseif kind == "Reset" then
		case = { active = false, unlocked = {}, read = {}, accused = nil, reveal = case.reveal }
		updateFileButton()
	end
end)

local function updateStatus()
	local phase = state:GetAttribute("Phase")
	local t = state:GetAttribute("TimeLeft") or 0
	if phase == "Intermission" then
		status.Text = "Next case opens in " .. t .. "s"
	elseif phase == "Investigation" then
		status.Text = string.format("Investigation  %d:%02d", t // 60, t % 60)
	elseif phase == "Reveal" then
		status.Text = "Case closed. Next case in " .. t .. "s"
	elseif state:GetAttribute("IsRoom") then
		local n = #Players:GetPlayers()
		local isHost = state:GetAttribute("RoomHost") == player.UserId
		status.Text = (if isHost then "Start when your friends are in" else "Waiting for the host to start") .. "  (" .. n .. "/" .. (state:GetAttribute("MaxPlayers") or 3) .. ")"
	else
		status.Text = "Waiting for players..."
	end
	local code = state:GetAttribute("RoomCode")
	roomLabel.Visible = state:GetAttribute("IsRoom") == true and code ~= nil
	roomLabel.Text = "ROOM CODE: " .. tostring(code)
	startButton.Visible = state:GetAttribute("IsRoom") == true and phase == "Waiting" and not state:GetAttribute("RoomReady")
	startButton.Text = if state:GetAttribute("RoomHost") == player.UserId then "START THE CASE" else "HOST STARTS"
	startButton.Active = state:GetAttribute("RoomHost") == player.UserId
end
for _, attr in { "IsRoom", "RoomCode", "RoomHost", "RoomReady" } do
	state:GetAttributeChangedSignal(attr):Connect(updateStatus)
end
Players.PlayerAdded:Connect(updateStatus)
Players.PlayerRemoving:Connect(function() task.defer(updateStatus) end)
state:GetAttributeChangedSignal("Phase"):Connect(updateStatus)
state:GetAttributeChangedSignal("TimeLeft"):Connect(updateStatus)
updateStatus()
showCover()
remote:FireServer("Sync")

-- Notes bag: always on screen, opens the player's Interview Notes
do
	local bagButton = make("TextButton", {
		Name = "NotesBag", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 114), Size = UDim2.fromOffset(84, 92),
		BackgroundColor3 = DARK, BackgroundTransparency = 0.15, Text = "", AutoButtonColor = true, Parent = hud,
	}, { corner(12), make("UIStroke", { Color = C(68, 40, 65), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
	-- the bag: a strap arc on top of a leather body with a flap and a clasp
	make("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(28, 26), BackgroundTransparency = 1, Parent = bagButton }, {
		make("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
		make("UIStroke", { Color = C(235, 110, 172), Thickness = 4 }),
	})
	local body = make("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 20), Size = UDim2.fromOffset(52, 40), BackgroundColor3 = FOLDER, Parent = bagButton }, {
		corner(8), make("UIStroke", { Color = C(63, 37, 61), Thickness = 2 }),
	})
	make("Frame", { Size = UDim2.new(1, 0, 0, 16), BackgroundColor3 = C(108, 64, 104), BorderSizePixel = 0, Parent = body }, { corner(8) })
	make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 16), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = C(235, 126, 170), Parent = body }, { corner(3) })
	make("TextLabel", { Position = UDim2.new(0, 0, 1, -26), Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "NOTES", Font = Enum.Font.GothamBlack, TextSize = 14, TextColor3 = CREAM, Parent = bagButton })
	local badge = make("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -6, 0, 6), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = RED, Visible = false,
		Text = "0", Font = Enum.Font.GothamBlack, TextSize = 13, TextColor3 = C(255, 255, 255), Parent = bagButton,
	}, { make("UICorner", { CornerRadius = UDim.new(1, 0) }) })
	bagButton.Activated:Connect(function()
		openFile()
		showNotes()
	end)
	-- keep the count of saved answers on the bag
	task.spawn(function()
		while bagButton.Parent do
			local n = 0
			for _, list in case.asked or {} do n += #list end
			badge.Text = tostring(n)
			badge.Visible = n > 0
			task.wait(0.5)
		end
	end)
end

-- Studio-only page opener, used for testing layouts.
if game:GetService("RunService"):IsStudio() then
	local debugOpen = Instance.new("BindableEvent")
	debugOpen.Name = "DebugOpen"
	debugOpen.Parent = fileGui
	debugOpen.Event:Connect(function(kind, arg)
		openFile()
		if kind == "doc" then showDoc(arg) elseif kind == "folder" then showFolder(arg) elseif kind == "accuse" then showAccuse() elseif kind == "notes" then showNotes() elseif kind == "ask" then
			case.asked = case.asked or {}
			case.asked[arg[1]] = case.asked[arg[1]] or {}
			table.insert(case.asked[arg[1]], arg[2])
			showAsk(arg[1], arg[2])
		else showCover() end
	end)
end
