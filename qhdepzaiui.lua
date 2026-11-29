--// QHUY HUB - FLUENT GLASS UI (NO BUG • 360 AVATAR FIXED • DEVICE MODAL • DYNAMIC ISLAND • NO EMOJI)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local env = (type(getgenv) == "function" and getgenv()) or _G

local function getGuiParent()
	if type(gethui) == "function" then
		local ok, ui = pcall(gethui)
		if ok and ui then
			return ui
		end
	end
	local ok, core = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok and core then
		local canAccess = pcall(function()
			local _ = core:GetChildren()
		end)
		if canAccess then
			return core
		end
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

for _, name in ipairs({ "Nousigi Hub GUI", "Nousigi Hub Notification", "Nousigi Hub Btn" }) do
	local old = GuiParent:FindFirstChild(name)
	if old then
		old:Destroy()
	end
end

env.Nousigi = true
env.UIToggled = false
env.ReadyForGuiLoaded = false

------------------------------------------------------------------------
-- CẤU HÌNH FLUENT GLASS & ANIMATION
------------------------------------------------------------------------
local Config = {
	DeviceMode = "Strong", -- "Strong" (Fluent Glass + Avatar 3D) | "Weak" (Nhẹ + Avatar 2D)
	AccentColor = Color3.fromRGB(225, 36, 78),
	BgColor = Color3.fromRGB(10, 11, 16),
	CardColor = Color3.fromRGB(18, 20, 29),
	CardHover = Color3.fromRGB(28, 31, 44),
	ElementColor = Color3.fromRGB(24, 26, 38),
	StrokeColor = Color3.fromRGB(62, 66, 88),
	TextMain = Color3.fromRGB(244, 246, 252),
	TextMuted = Color3.fromRGB(152, 158, 176),

	MainRadius = 22,
	CardRadius = 14,
	BgTransparency = 0.08,
	CardTransparency = 0.14,
	UIScale = 1.0,

	AnimSpeed = 1.0,
	AnimStyle = Enum.EasingStyle.Quint,
	EnableGlow = true,
	EnableIntro = true,
	EnableIsland = true,
	ToggleKey = Enum.KeyCode.LeftControl,
}

env.UIColor = {
	["Border Color"] = Config.AccentColor,
	["Click Effect Color"] = Color3.fromRGB(240, 240, 240),
	["Setting Icon Color"] = Config.AccentColor,
	["Logo Image"] = "rbxassetid://5009915795",
	["Search Icon Color"] = Color3.fromRGB(255, 255, 255),
	["Search Icon Highlight Color"] = Config.AccentColor,
	["GUI Text Color"] = Config.TextMain,
	["Text Color"] = Config.TextMain,
	["Placeholder Text Color"] = Config.TextMuted,
	["Title Text Color"] = Config.AccentColor,
	["Background Main Color"] = Config.BgColor,
	["Background 1 Color"] = Config.CardColor,
	["Background 1 Transparency"] = Config.CardTransparency,
	["Background 2 Color"] = Config.ElementColor,
	["Background 3 Color"] = Config.CardHover,
	["Background Image"] = "",
	["Page Selected Color"] = Config.AccentColor,
	["Section Text Color"] = Config.AccentColor,
	["Section Underline Color"] = Config.AccentColor,
	["Toggle Border Color"] = Config.AccentColor,
	["Toggle Checked Color"] = Color3.fromRGB(245, 245, 245),
	["Toggle Desc Color"] = Config.TextMuted,
	["Button Color"] = Config.AccentColor,
	["Label Color"] = Config.TextMain,
	["Dropdown Icon Color"] = Config.TextMuted,
	["Dropdown Selected Color"] = Config.AccentColor,
	["Dropdown Selected Check Color"] = Config.AccentColor,
	["Textbox Highlight Color"] = Config.AccentColor,
	["Box Highlight Color"] = Config.AccentColor,
	["Slider Line Color"] = Color3.fromRGB(54, 58, 76),
	["Slider Highlight Color"] = Config.AccentColor,
	["Tween Animation 1 Speed"] = 0.2,
	["Tween Animation 2 Speed"] = 0.22,
	["Tween Animation 3 Speed"] = 0.16,
	["Text Stroke Transparency"] = 0.85,
}

local LiveTheme = {
	Accents = {},
	AccentStrokes = {},
	MainCorners = {},
	CardCorners = {},
	CardFrames = {},
	GlowObjects = {},
}

local function registerAccent(obj, prop)
	prop = prop or "BackgroundColor3"
	table.insert(LiveTheme.Accents, { obj = obj, prop = prop })
	obj[prop] = Config.AccentColor
	return obj
end

local function registerCard(frame)
	table.insert(LiveTheme.CardFrames, frame)
	frame.BackgroundColor3 = Config.CardColor
	frame.BackgroundTransparency = Config.CardTransparency
	return frame
end

local function shallowClone(t)
	if type(t) ~= "table" then
		return t
	end
	local copy = {}
	for k, v in pairs(t) do
		copy[k] = v
	end
	return copy
end

local function create(className, props, parent)
	local inst = Instance.new(className)
	for k, v in pairs(props or {}) do
		inst[k] = v
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function addCorner(parent, radius, isMain)
	local c = create("UICorner", { CornerRadius = UDim.new(0, radius or Config.CardRadius) }, parent)
	if isMain then
		table.insert(LiveTheme.MainCorners, c)
	else
		table.insert(LiveTheme.CardCorners, c)
	end
	return c
end

local function addStroke(parent, color, thickness, transparency)
	return create("UIStroke", {
		Color = color or Config.StrokeColor,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, parent)
end

local function addGlassEdge(parent, thickness, transparency)
	return addStroke(parent, Color3.fromRGB(165, 175, 205), thickness or 1, transparency or 0.72)
end

-- Chỉ dùng trên Frame KHÔNG có UIListLayout để tránh làm lệch hàng
local function addTopShine(parent, zIndex)
	local shine = create("Frame", {
		Size = UDim2.new(1, -20, 0, 1),
		Position = UDim2.new(0, 10, 0, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.76,
		BorderSizePixel = 0,
		ZIndex = zIndex or 25,
	}, parent)
	create("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.25, 0.12),
			NumberSequenceKeypoint.new(0.75, 0.12),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, shine)
	return shine
end

local function tween(obj, baseTime, props, style, dir)
	if not obj or not obj.Parent then
		return nil
	end
	local duration = math.max(0.04, (baseTime or 0.22) / math.max(Config.AnimSpeed, 0.2))
	local info = TweenInfo.new(duration, style or Config.AnimStyle, dir or Enum.EasingDirection.Out)
	local ok, t = pcall(function()
		return TweenService:Create(obj, info, props)
	end)
	if ok and t then
		t:Play()
		return t
	end
	return nil
end

local function makeDraggable(dragHandle, targetFrame)
	local dragging = false
	local dragStart, startPos
	local didDrag = false

	dragHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			didDrag = false
			dragStart = input.Position
			startPos = targetFrame.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			if delta.Magnitude > 6 then
				didDrag = true
			end
			if didDrag then
				targetFrame.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
		end
	end)

	return function()
		return didDrag
	end
end

------------------------------------------------------------------------
-- VECTOR ICONS TỰ VẼ BẰNG FRAME (0 EMOJI)
------------------------------------------------------------------------
local function drawCloseIcon(parent, zIndex, color)
	local holder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 12, 0, 12),
		BackgroundTransparency = 1,
		ZIndex = zIndex,
	}, parent)
	for _, rot in ipairs({ 45, -45 }) do
		local bar = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 2),
			Rotation = rot,
			BackgroundColor3 = color or Config.TextMuted,
			BorderSizePixel = 0,
			ZIndex = zIndex,
		}, holder)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
	end
	return holder
end

local function drawBackArrowIcon(parent, zIndex, color)
	local holder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 12, 0, 12),
		BackgroundTransparency = 1,
		ZIndex = zIndex,
	}, parent)
	local top = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, -1, 0.5, -2.5),
		Size = UDim2.new(0, 7, 0, 2),
		Rotation = -42,
		BackgroundColor3 = color or Config.TextMain,
		BorderSizePixel = 0,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, top)
	local bot = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, -1, 0.5, 2.5),
		Size = UDim2.new(0, 7, 0, 2),
		Rotation = 42,
		BackgroundColor3 = color or Config.TextMain,
		BorderSizePixel = 0,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, bot)
	return holder
end

local function drawSearchIcon(parent, zIndex, color)
	local holder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 14, 0, 14),
		BackgroundTransparency = 1,
		ZIndex = zIndex,
	}, parent)
	local circle = create("Frame", {
		Position = UDim2.new(0, 1, 0, 1),
		Size = UDim2.new(0, 9, 0, 9),
		BackgroundTransparency = 1,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, circle)
	addStroke(circle, color or Config.TextMuted, 1.5, 0)
	local handle = create("Frame", {
		Position = UDim2.new(0, 8, 0, 10),
		Size = UDim2.new(0, 6, 0, 1.8),
		Rotation = 45,
		BackgroundColor3 = color or Config.TextMuted,
		BorderSizePixel = 0,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, handle)
	return holder
end

local function drawChevronIcon(parent, zIndex, color, useAccent)
	local holder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 12, 0, 12),
		BackgroundTransparency = 1,
		ZIndex = zIndex,
	}, parent)
	local top = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, -2),
		Size = UDim2.new(0, 6, 0, 1.8),
		Rotation = 42,
		BackgroundColor3 = color or Config.TextMuted,
		BorderSizePixel = 0,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, top)
	local bot = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 2),
		Size = UDim2.new(0, 6, 0, 1.8),
		Rotation = -42,
		BackgroundColor3 = color or Config.TextMuted,
		BorderSizePixel = 0,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, bot)
	if useAccent then
		registerAccent(top, "BackgroundColor3")
		registerAccent(bot, "BackgroundColor3")
	end
	return holder
end

local function drawBarsBadgeIcon(parent, zIndex)
	local holder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 14, 0, 12),
		BackgroundTransparency = 1,
		ZIndex = zIndex,
	}, parent)
	for idx, w in ipairs({ 14, 10, 12 }) do
		local bar = create("Frame", {
			Position = UDim2.new(0, 0, 0, (idx - 1) * 4.5),
			Size = UDim2.new(0, w, 0, 2),
			BorderSizePixel = 0,
			ZIndex = zIndex,
		}, holder)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
		registerAccent(bar, "BackgroundColor3")
	end
	return holder
end

------------------------------------------------------------------------
-- LIBRARY CORE & REGISTER OPTION
------------------------------------------------------------------------
local UILib = {}
UILib.Options = UILib.Options or {}
UILib._TitleMap = UILib._TitleMap or {}
local mainCreated = false

function UILib.RegisterOption(selfOrArg, arg2, arg3)
	local opt, cb = arg2, arg3
	if type(selfOrArg) == "table" and selfOrArg.Title then
		opt = selfOrArg
		cb = arg2
	end
	if type(opt) ~= "table" or not opt.Title then
		return nil
	end
	local title = opt.Title
	local entry = {
		title = title,
		callback = cb,
		Page_Name = opt.Page_Name or "",
		Section_Name = opt.Section_Name or "",
		search = opt.Search or false,
		priority = opt.Priority or false,
		selected = opt.Selected or false,
		box = opt.Box or false,
		slider = opt.Slider or false,
		button = opt.Button or false,
		textlabel = opt.TextLabel or false,
		min = opt.Min,
		max = opt.Max,
		step = opt.Step,
		list = opt.List,
		value = opt.Default,
		FunctionCreate = opt.FunctionCreate,
	}

	if opt.Box then
		entry.type = "box"
	elseif opt.Button then
		entry.type = "button"
	elseif opt.TextLabel then
		entry.type = "textlabel"
	elseif opt.Slider and opt.Min and opt.Max then
		entry.type = "slider"
	elseif typeof(opt.Default) == "boolean" then
		entry.type = "toggle"
	elseif opt.Slider and type(opt.List) == "table" then
		entry.type = "slider_dropdown"
	elseif opt.Priority then
		entry.type = "priority_dropdown"
	elseif opt.Selected then
		entry.type = "multi_toggle"
	else
		entry.type = "dropdown"
	end

	UILib.Options[title] = entry
	UILib._TitleMap[title] = opt
	return entry
end

------------------------------------------------------------------------
-- SCREENGUIS
------------------------------------------------------------------------
local MainGui = create("ScreenGui", {
	Name = "Nousigi Hub GUI",
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	DisplayOrder = 100,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = false,
}, GuiParent)

local BtnGui = create("ScreenGui", {
	Name = "Nousigi Hub Btn",
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	DisplayOrder = 150,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = true,
}, GuiParent)

local NotiGui = create("ScreenGui", {
	Name = "Nousigi Hub Notification",
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	DisplayOrder = 200,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = true,
}, GuiParent)

------------------------------------------------------------------------
-- DYNAMIC ISLAND
------------------------------------------------------------------------
local IslandBtn = create("TextButton", {
	Name = "DynamicIsland",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 10),
	Size = UDim2.new(0, 134, 0, 32),
	BackgroundColor3 = Color3.fromRGB(7, 8, 12),
	BackgroundTransparency = 0.08,
	Text = "",
	AutoButtonColor = false,
	ClipsDescendants = true,
	ZIndex = 100,
}, NotiGui)
create("UICorner", { CornerRadius = UDim.new(0, 22) }, IslandBtn)
addGlassEdge(IslandBtn, 1, 0.65)

local IslandDot = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 42, 0, 5),
	BackgroundColor3 = Color3.fromRGB(54, 58, 74),
	BorderSizePixel = 0,
	ZIndex = 101,
}, IslandBtn)
create("UICorner", { CornerRadius = UDim.new(1, 0) }, IslandDot)

local IslandContent = create("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Visible = false,
	ZIndex = 102,
}, IslandBtn)

local IslandIconBox = create("Frame", {
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0, 14, 0.5, 0),
	Size = UDim2.new(0, 42, 0, 42),
	BackgroundColor3 = Color3.fromRGB(22, 24, 34),
	ZIndex = 103,
}, IslandContent)
create("UICorner", { CornerRadius = UDim.new(0, 12) }, IslandIconBox)

local IslandIconText = create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "QH",
	Font = Enum.Font.GothamBlack,
	TextSize = 15,
	ZIndex = 104,
}, IslandIconBox)
registerAccent(IslandIconText, "TextColor3")

local IslandTitle = create("TextLabel", {
	Position = UDim2.new(0, 68, 0, 14),
	Size = UDim2.new(1, -155, 0, 20),
	BackgroundTransparency = 1,
	Text = "Trạng Thái",
	Font = Enum.Font.GothamBold,
	TextSize = 15,
	TextColor3 = Color3.new(1, 1, 1),
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	ZIndex = 103,
}, IslandContent)

local IslandDesc = create("TextLabel", {
	Position = UDim2.new(0, 68, 0, 36),
	Size = UDim2.new(1, -84, 0, 20),
	BackgroundTransparency = 1,
	Text = "Chưa bật chức năng nào. Mở hub để bật.",
	Font = Enum.Font.Gotham,
	TextSize = 13,
	TextColor3 = Color3.fromRGB(170, 174, 185),
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	ZIndex = 103,
}, IslandContent)

local IslandBadge = create("TextLabel", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -16, 0, 15),
	Size = UDim2.new(0, 95, 0, 18),
	BackgroundTransparency = 1,
	Text = "0 đang bật",
	Font = Enum.Font.GothamMedium,
	TextSize = 12,
	TextColor3 = Color3.fromRGB(160, 164, 175),
	TextXAlignment = Enum.TextXAlignment.Right,
	ZIndex = 103,
}, IslandContent)

local activeToggles = {}
local islandToken = 0

local function countActiveToggles()
	local c = 0
	for _, v in pairs(activeToggles) do
		if v then
			c += 1
		end
	end
	return c
end

local function showIsland(title, desc, compactMode, duration)
	if not Config.EnableIsland then
		return
	end
	islandToken += 1
	local myToken = islandToken

	local count = countActiveToggles()
	IslandTitle.Text = title or ("Trạng Thái - " .. count)
	IslandDesc.Text = desc or (count == 0 and "Chưa bật chức năng nào. Mở hub để bật." or ("Đang chạy " .. count .. " chức năng"))
	IslandBadge.Text = count .. " đang bật"

	IslandDot.Visible = false
	IslandContent.Visible = true

	if compactMode then
		IslandDesc.Visible = false
		IslandBadge.Visible = false
		IslandIconBox.Size = UDim2.new(0, 24, 0, 24)
		IslandIconBox.Position = UDim2.new(0, 10, 0.5, 0)
		IslandIconText.TextSize = 10
		IslandTitle.Position = UDim2.new(0, 42, 0.5, -10)
		IslandTitle.Size = UDim2.new(1, -52, 0, 20)
		tween(IslandBtn, 0.34, { Size = UDim2.new(0, 220, 0, 38) }, Enum.EasingStyle.Back)
	else
		IslandDesc.Visible = true
		IslandBadge.Visible = true
		IslandIconBox.Size = UDim2.new(0, 42, 0, 42)
		IslandIconBox.Position = UDim2.new(0, 14, 0.5, 0)
		IslandIconText.TextSize = 15
		IslandTitle.Position = UDim2.new(0, 68, 0, 14)
		IslandTitle.Size = UDim2.new(1, -155, 0, 20)
		tween(IslandBtn, 0.36, { Size = UDim2.new(0, 430, 0, 74) }, Enum.EasingStyle.Back)
	end

	task.delay(duration or 2.5, function()
		if islandToken == myToken then
			IslandContent.Visible = false
			IslandDot.Visible = true
			tween(IslandBtn, 0.32, { Size = UDim2.new(0, 134, 0, 32) }, Enum.EasingStyle.Quint)
		end
	end)
end

IslandBtn.MouseButton1Click:Connect(function()
	local count = countActiveToggles()
	local names = {}
	for k, v in pairs(activeToggles) do
		if v then
			table.insert(names, k)
		end
	end
	local txt = count == 0 and "Chưa bật chức năng nào. Mở hub để bật." or ("Đang bật: " .. table.concat(names, ", "))
	showIsland("Trạng Thái - " .. count, txt, false, 3.0)
end)

function UILib.CreateNoti(arg, _force)
	if type(arg) ~= "table" then
		return
	end
	local title = tostring(arg.Title or "QHuy Hub")
	local desc = tostring(arg.Desc or arg.Description or "")
	local showTime = tonumber(arg.ShowTime) or 3.5
	showIsland(title, desc, false, math.min(showTime, 6))
end

------------------------------------------------------------------------
-- NÚT ICON NỔI QH
------------------------------------------------------------------------
local ToggleIconFrame = create("Frame", {
	Name = "ToggleIconButton",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 56),
	Size = UDim2.new(0, 52, 0, 52),
	BackgroundColor3 = Color3.fromRGB(16, 18, 26),
	BackgroundTransparency = 0.08,
	Visible = false,
	ZIndex = 90,
}, BtnGui)
create("UICorner", { CornerRadius = UDim.new(0, 15) }, ToggleIconFrame)
addGlassEdge(ToggleIconFrame, 1.3, 0.55)

local ToggleIconInner = create("TextButton", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "",
	ZIndex = 91,
}, ToggleIconFrame)

create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "QH",
	Font = Enum.Font.GothamBlack,
	TextSize = 19,
	TextColor3 = Color3.new(1, 1, 1),
	ZIndex = 92,
}, ToggleIconInner)

local LogoAccentBar = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 1),
	Position = UDim2.new(0.5, 0, 1, -6),
	Size = UDim2.new(0, 22, 0, 3),
	BorderSizePixel = 0,
	ZIndex = 92,
}, ToggleIconInner)
create("UICorner", { CornerRadius = UDim.new(1, 0) }, LogoAccentBar)
registerAccent(LogoAccentBar, "BackgroundColor3")

------------------------------------------------------------------------
-- API CHUNG BẬT / TẮT
------------------------------------------------------------------------
local currentToggleFn = nil

function UILib.ToggleUI()
	if currentToggleFn then
		currentToggleFn()
	end
end

function UILib.DestroyUI()
	for _, name in ipairs({ "Nousigi Hub GUI", "Nousigi Hub Notification", "Nousigi Hub Btn" }) do
		local g = GuiParent:FindFirstChild(name)
		if g then
			g:Destroy()
		end
	end
end

------------------------------------------------------------------------
-- CREATE MAIN (FLUENT GLASS UI + DEVICE MODAL + 360 AVATAR FIXED)
------------------------------------------------------------------------
function UILib.CreateMain(mainArgs)
	mainCreated = true
	mainArgs = mainArgs or {}
	local subTitle = tostring(mainArgs.Desc or "BLOX FRUITS"):gsub("^%s*%-?%s*", "")
	if subTitle == "" then
		subTitle = "BLOX FRUITS"
	end

	local MainWindow = create("Frame", {
		Name = "MainWindow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.52, 0),
		Size = UDim2.new(0, 820, 0, 510),
		BackgroundColor3 = Config.BgColor,
		BackgroundTransparency = Config.BgTransparency,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 10,
	}, MainGui)
	addCorner(MainWindow, Config.MainRadius, true)
	addGlassEdge(MainWindow, 1.4, 0.52)
	addTopShine(MainWindow, 30)

	create("UIGradient", {
		Rotation = 135,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 220, 238)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 170, 198)),
		}),
	}, MainWindow)

	local TopGlow = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.32, 0, -0.26, 0),
		Size = UDim2.new(0.75, 0, 0.55, 0),
		BackgroundTransparency = 0.89,
		BorderSizePixel = 0,
		ZIndex = 11,
	}, MainWindow)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, TopGlow)
	registerAccent(TopGlow, "BackgroundColor3")
	table.insert(LiveTheme.GlowObjects, TopGlow)

	local BottomGlow = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.8, 0, 1.25, 0),
		Size = UDim2.new(0.65, 0, 0.5, 0),
		BackgroundColor3 = Color3.fromRGB(70, 110, 220),
		BackgroundTransparency = 0.93,
		BorderSizePixel = 0,
		ZIndex = 11,
	}, MainWindow)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, BottomGlow)
	table.insert(LiveTheme.GlowObjects, BottomGlow)

	local MainUIScale = create("UIScale", { Scale = Config.UIScale }, MainWindow)

	local function updateResponsiveScale()
		local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local maxFit = math.min((vp.X - 30) / 820, (vp.Y - 60) / 510, 1)
		MainUIScale.Scale = math.clamp(maxFit * Config.UIScale, 0.5, 1.25)
	end
	if workspace.CurrentCamera then
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
	end
	updateResponsiveScale()

	-- Intro Overlay
	local IntroOverlay = create("Frame", {
		Name = "IntroOverlay",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(6, 7, 11),
		Visible = false,
		ZIndex = 80,
	}, MainWindow)

	local IntroBrand = create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.46, 0),
		Size = UDim2.new(0.9, 0, 0, 56),
		BackgroundTransparency = 1,
		RichText = true,
		Text = 'QHUY <font color="#E11D48">HUB</font>',
		Font = Enum.Font.GothamBlack,
		TextSize = 48,
		TextColor3 = Color3.new(1, 1, 1),
		TextTransparency = 1,
		ZIndex = 82,
	}, IntroOverlay)

	local IntroSub = create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.54, 0),
		Size = UDim2.new(0.8, 0, 0, 20),
		BackgroundTransparency = 1,
		Text = "FLUENT GLASS INTERFACE",
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Config.TextMuted,
		TextTransparency = 1,
		ZIndex = 82,
	}, IntroOverlay)

	local IntroLine = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.59, 0),
		Size = UDim2.new(0, 0, 0, 3),
		BorderSizePixel = 0,
		ZIndex = 82,
	}, IntroOverlay)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, IntroLine)
	registerAccent(IntroLine, "BackgroundColor3")

	--------------------------------------------------------------------
	-- HEADER BAR (TRANG CHỦ | TRANG | CÀI ĐẶT)
	--------------------------------------------------------------------
	local Header = create("Frame", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 66),
		BackgroundTransparency = 1,
		ZIndex = 20,
	}, MainWindow)

	local BrandBox = create("Frame", {
		Position = UDim2.new(0, 22, 0, 14),
		Size = UDim2.new(0, 230, 0, 40),
		BackgroundTransparency = 1,
		ZIndex = 21,
	}, Header)

	local BrandIcon = create("Frame", {
		Size = UDim2.new(0, 36, 0, 36),
		Position = UDim2.new(0, 0, 0.5, -18),
		BackgroundColor3 = Color3.fromRGB(22, 24, 34),
		BackgroundTransparency = 0.15,
		ZIndex = 22,
	}, BrandBox)
	create("UICorner", { CornerRadius = UDim.new(0, 10) }, BrandIcon)
	addGlassEdge(BrandIcon, 1.1, 0.55)
	create("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "QH",
		Font = Enum.Font.GothamBlack,
		TextSize = 15,
		TextColor3 = Color3.new(1, 1, 1),
		ZIndex = 23,
	}, BrandIcon)

	create("TextLabel", {
		Position = UDim2.new(0, 46, 0, 2),
		Size = UDim2.new(0, 175, 0, 20),
		BackgroundTransparency = 1,
		Text = "QHUY HUB",
		Font = Enum.Font.GothamBlack,
		TextSize = 15,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 22,
	}, BrandBox)

	local SubBrand = create("TextLabel", {
		Position = UDim2.new(0, 46, 0, 21),
		Size = UDim2.new(0, 175, 0, 14),
		BackgroundTransparency = 1,
		Text = string.upper(subTitle),
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 22,
	}, BrandBox)
	registerAccent(SubBrand, "TextColor3")

	local CloseBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -20, 0.5, 2),
		Size = UDim2.new(0, 32, 0, 32),
		BackgroundColor3 = Color3.fromRGB(22, 24, 34),
		BackgroundTransparency = 0.2,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, CloseBtn)
	addGlassEdge(CloseBtn, 1, 0.6)
	drawCloseIcon(CloseBtn, 23, Config.TextMuted)

	local NavPill = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -62, 0.5, 2),
		Size = UDim2.new(0, 266, 0, 38),
		BackgroundColor3 = Color3.fromRGB(16, 18, 26),
		BackgroundTransparency = 0.18,
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, NavPill)
	addGlassEdge(NavPill, 1, 0.6)

	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 4),
	}, NavPill)
	create("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }, NavPill)

	makeDraggable(Header, MainWindow)

	local ContentArea = create("Frame", {
		Position = UDim2.new(0, 0, 0, 68),
		Size = UDim2.new(1, 0, 1, -96),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 15,
	}, MainWindow)

	create("TextLabel", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 22, 1, -7),
		Size = UDim2.new(0.6, 0, 0, 16),
		BackgroundTransparency = 1,
		Text = "v20.1.5 Sec2 - QHuy Hub Fluent",
		Font = Enum.Font.Code,
		TextSize = 11,
		TextColor3 = Color3.fromRGB(108, 112, 128),
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 20,
	}, MainWindow)

	local KeyHintLabel = create("TextLabel", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -22, 1, -7),
		Size = UDim2.new(0.4, 0, 0, 16),
		BackgroundTransparency = 1,
		Text = "[LeftControl] Tắt / Mở UI",
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		TextColor3 = Color3.fromRGB(122, 126, 142),
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 20,
	}, MainWindow)

	--------------------------------------------------------------------
	-- CHUYỂN TAB (TrangChu | Trang | CaiDat | DetailPage)
	--------------------------------------------------------------------
	local Pages = {}
	local NavButtons = {}
	local currentPageKey = "TrangChu"

	local function createView(name)
		local f = create("Frame", {
			Name = name,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 16,
		}, ContentArea)
		Pages[name] = f
		return f
	end

	local function switchView(viewName, navHighlight)
		if not Pages[viewName] then
			return
		end
		currentPageKey = viewName
		for name, f in pairs(Pages) do
			if name == viewName then
				f.Visible = true
				f.Position = UDim2.new(0, 0, 0, 16)
				tween(f, 0.28, { Position = UDim2.new(0, 0, 0, 0) })
			else
				f.Visible = false
			end
		end
		local activeTab = navHighlight or viewName
		for tabKey, btn in pairs(NavButtons) do
			local isActive = (tabKey == activeTab)
			if isActive then
				tween(btn, 0.24, { BackgroundColor3 = Config.AccentColor, BackgroundTransparency = 0 }, Enum.EasingStyle.Back)
				btn.TextColor3 = Color3.new(1, 1, 1)
			else
				tween(btn, 0.2, { BackgroundColor3 = Color3.fromRGB(28, 30, 40), BackgroundTransparency = 1 })
				btn.TextColor3 = Config.TextMuted
			end
		end
	end

	for _, item in ipairs({
		{ key = "TrangChu", label = "Trang Chủ", width = 88 },
		{ key = "Trang", label = "Trang", width = 76 },
		{ key = "CaiDat", label = "Cài Đặt", width = 84 },
	}) do
		local btn = create("TextButton", {
			Size = UDim2.new(0, item.width, 0, 28),
			BackgroundColor3 = Config.AccentColor,
			BackgroundTransparency = (item.key == "TrangChu") and 0 or 1,
			Text = item.label,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = (item.key == "TrangChu") and Color3.new(1, 1, 1) or Config.TextMuted,
			AutoButtonColor = false,
			ZIndex = 23,
		}, NavPill)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, btn)
		NavButtons[item.key] = btn
		btn.MouseButton1Click:Connect(function()
			switchView(item.key, item.key)
		end)
	end

	--------------------------------------------------------------------
	-- VIEW 1: TRANG CHỦ (KHUNG PLAYER + AVATAR 360° ĐÃ FIX TÓC + TẠO NHANH)
	--------------------------------------------------------------------
	local HomePage = createView("TrangChu")

	local PlayerCard = registerCard(create("Frame", {
		Position = UDim2.new(0, 26, 0, 12),
		Size = UDim2.new(1, -52, 0, 265),
		ZIndex = 18,
	}, HomePage))
	addCorner(PlayerCard, Config.CardRadius)
	addGlassEdge(PlayerCard, 1.15, 0.55)
	addTopShine(PlayerCard, 21)

	local PlayerInfoCol = create("Frame", {
		Position = UDim2.new(0, 22, 0, 18),
		Size = UDim2.new(1, -290, 1, -36),
		BackgroundTransparency = 1,
		ZIndex = 19,
	}, PlayerCard)

	create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundTransparency = 1,
		Text = "PLAYER",
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 20,
	}, PlayerInfoCol)

	create("TextLabel", {
		Position = UDim2.new(0, 0, 0, 20),
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		RichText = true,
		Text = 'QHUY <font color="#E11D48">HUB SERIES</font>',
		Font = Enum.Font.GothamBlack,
		TextSize = 30,
		TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 20,
	}, PlayerInfoCol)

	local HeroLine = create("Frame", {
		Position = UDim2.new(0, 0, 0, 64),
		Size = UDim2.new(0, 32, 0, 2),
		BorderSizePixel = 0,
		ZIndex = 20,
	}, PlayerInfoCol)
	registerAccent(HeroLine, "BackgroundColor3")

	local HeroSubTxt = create("TextLabel", {
		Position = UDim2.new(0, 40, 0, 56),
		Size = UDim2.new(1, -40, 0, 18),
		BackgroundTransparency = 1,
		RichText = true,
		Text = '<font color="#E11D48">FLUENT GLASS</font> - KÉO AVATAR ĐỂ XOAY 360 ĐỘ',
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Config.TextMain,
		ZIndex = 20,
	}, PlayerInfoCol)

	create("TextLabel", {
		Position = UDim2.new(0, 0, 0, 90),
		Size = UDim2.new(1, 0, 0, 24),
		BackgroundTransparency = 1,
		Text = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")",
		Font = Enum.Font.GothamBlack,
		TextSize = 16,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 20,
	}, PlayerInfoCol)

	local HeroActiveLbl = create("TextLabel", {
		Position = UDim2.new(0, 0, 0, 120),
		Size = UDim2.new(1, 0, 0, 18),
		BackgroundTransparency = 1,
		Text = "Chức năng đang bật: 0",
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 20,
	}, PlayerInfoCol)

	local HeroKeyLbl = create("TextLabel", {
		Position = UDim2.new(0, 0, 0, 142),
		Size = UDim2.new(1, 0, 0, 18),
		BackgroundTransparency = 1,
		Text = "Phím tắt: LeftControl (hoặc bấm nút QH)",
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 20,
	}, PlayerInfoCol)

	local OpenAllPagesBtn = create("TextButton", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(0, 210, 0, 36),
		Text = "Mở Danh Sách Chức Năng",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = Color3.new(1, 1, 1),
		AutoButtonColor = false,
		ClipsDescendants = true,
		ZIndex = 20,
	}, PlayerInfoCol)
	create("UICorner", { CornerRadius = UDim.new(0, 10) }, OpenAllPagesBtn)
	registerAccent(OpenAllPagesBtn, "BackgroundColor3")
	OpenAllPagesBtn.MouseButton1Click:Connect(function()
		switchView("Trang", "Trang")
	end)

	-- Khung Avatar Player
	local AvatarBox = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -18, 0.5, 0),
		Size = UDim2.new(0, 235, 1, -28),
		BackgroundColor3 = Color3.fromRGB(12, 13, 20),
		BackgroundTransparency = 0.15,
		ClipsDescendants = true,
		ZIndex = 19,
	}, PlayerCard)
	addCorner(AvatarBox, Config.CardRadius)
	local AvatarStroke = addStroke(AvatarBox, Config.AccentColor, 1.2, 0.35)
	table.insert(LiveTheme.AccentStrokes, AvatarStroke)

	local AvatarViewport = create("ViewportFrame", {
		Size = UDim2.new(1, 0, 1, -24),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Ambient = Color3.fromRGB(185, 188, 205),
		LightColor = Color3.fromRGB(255, 245, 250),
		LightDirection = Vector3.new(-1, -1, -1),
		ZIndex = 20,
	}, AvatarBox)

	local AvatarWorld = create("WorldModel", {}, AvatarViewport)
	local AvatarCam = create("Camera", { FieldOfView = 34 }, AvatarViewport)
	AvatarViewport.CurrentCamera = AvatarCam

	local Avatar2D = create("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.45),
		Position = UDim2.new(0.5, 0, 0.45, 0),
		Size = UDim2.new(0, 150, 0, 150),
		BackgroundColor3 = Color3.fromRGB(20, 22, 32),
		Visible = false,
		ZIndex = 20,
	}, AvatarBox)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, Avatar2D)
	addGlassEdge(Avatar2D, 1.5, 0.45)

	local AvatarFooterLbl = create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -6),
		Size = UDim2.new(1, -12, 0, 16),
		BackgroundTransparency = 1,
		Text = "PLAYER 360 VIEW",
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = Config.TextMuted,
		ZIndex = 21,
	}, AvatarBox)

	local avatarCenter = Vector3.new(0, 0.5, 0)
	local avatarCamDist = 6.4
	local avatarYaw = 0
	local draggingAvatar = false
	local avatarDragLastX = 0
	local avatarLoaded3D = false

	AvatarBox.InputBegan:Connect(function(inp)
		if Config.DeviceMode == "Strong" and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
			draggingAvatar = true
			avatarDragLastX = inp.Position.X
		end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if draggingAvatar and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			local dx = inp.Position.X - avatarDragLastX
			avatarDragLastX = inp.Position.X
			avatarYaw += dx * 0.015
		end
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if draggingAvatar and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
			draggingAvatar = false
		end
	end)

	-- FIX TUYỆT ĐỐI AVATAR BỊ BAY TÓC: Đưa cả khối về gốc (0,0,0) bằng ma trận delta + Snap khớp Motor6D & AccessoryWeld
	local function placeAndSnapAvatar(model)
		local hrp = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model.PrimaryPart
		if hrp then
			local delta = CFrame.new(0, 0, 0) * hrp.CFrame:Inverse()
			for _, d in ipairs(model:GetDescendants()) do
				if d:IsA("BasePart") then
					d.CFrame = delta * d.CFrame
				end
			end
		else
			model:PivotTo(CFrame.new(0, 0, 0))
		end

		local jointsByPart0 = {}
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("Motor6D") and d.Part0 and d.Part1 then
				jointsByPart0[d.Part0] = jointsByPart0[d.Part0] or {}
				table.insert(jointsByPart0[d.Part0], d)
			end
		end
		if hrp then
			local queue = { hrp }
			local visited = { [hrp] = true }
			local idx = 1
			while idx <= #queue do
				local cur = queue[idx]
				idx += 1
				for _, m6d in ipairs(jointsByPart0[cur] or {}) do
					local p1 = m6d.Part1
					if p1 and not visited[p1] then
						visited[p1] = true
						p1.CFrame = cur.CFrame * m6d.C0 * m6d.C1:Inverse()
						table.insert(queue, p1)
					end
				end
			end
		end

		local head = model:FindFirstChild("Head")
		for _, acc in ipairs(model:GetChildren()) do
			if acc:IsA("Accessory") then
				local handle = acc:FindFirstChild("Handle")
				if handle and handle:IsA("BasePart") then
					local weld = handle:FindFirstChildWhichIsA("Weld")
					if weld and weld.Part0 and weld.Part1 then
						if weld.Part0 == handle then
							handle.CFrame = weld.Part1.CFrame * weld.C1 * weld.C0:Inverse()
						elseif weld.Part1 == handle then
							handle.CFrame = weld.Part0.CFrame * weld.C0 * weld.C1:Inverse()
						end
					else
						local hAtt = handle:FindFirstChildOfClass("Attachment")
						local matchedPart, matchedAtt = nil, nil
						if hAtt then
							for _, part in ipairs(model:GetChildren()) do
								if part:IsA("BasePart") then
									local targetAtt = part:FindFirstChild(hAtt.Name)
									if targetAtt and targetAtt:IsA("Attachment") then
										matchedPart, matchedAtt = part, targetAtt
										break
									end
								end
							end
						end
						if matchedPart and matchedAtt and hAtt then
							handle.CFrame = matchedPart.CFrame * matchedAtt.CFrame * hAtt.CFrame:Inverse()
						elseif head then
							handle.CFrame = head.CFrame
						end
					end
				end
			end
		end
	end

	local function loadPlayerAvatars()
		task.spawn(function()
			local okImg, thumb = pcall(function()
				return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size420x420)
			end)
			if okImg and thumb and Avatar2D.Parent then
				Avatar2D.Image = thumb
			end
		end)

		if avatarLoaded3D then
			return
		end
		avatarLoaded3D = true

		task.spawn(function()
			for _, ch in ipairs(AvatarWorld:GetChildren()) do
				ch:Destroy()
			end
			local model
			if LocalPlayer.UserId > 0 then
				local ok, res = pcall(function()
					return Players:CreateHumanoidModelFromUserId(LocalPlayer.UserId)
				end)
				if ok and res then
					model = res
				end
			end
			if not model then
				local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
				if char then
					local prevArch = char.Archivable
					char.Archivable = true
					model = char:Clone()
					char.Archivable = prevArch
				end
			end
			if not model or not AvatarWorld.Parent then
				avatarLoaded3D = false
				return
			end

			for _, d in ipairs(model:GetDescendants()) do
				if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Sound") or d:IsA("ForceField") then
					d:Destroy()
				end
			end

			local hum = model:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				hum.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
				hum.PlatformStand = true
			end

			model.Parent = AvatarWorld
			placeAndSnapAvatar(model)

			for _, d in ipairs(model:GetDescendants()) do
				if d:IsA("BasePart") then
					d.Anchored = true
					d.CanCollide = false
					d.AssemblyLinearVelocity = Vector3.zero
					d.AssemblyAngularVelocity = Vector3.zero
				end
			end

			local hrp = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model.PrimaryPart
			if hrp then
				avatarCenter = hrp.Position + Vector3.new(0, 0.35, 0)
			else
				local cf = model:GetBoundingBox()
				avatarCenter = cf.Position
			end
			avatarCamDist = 6.4
		end)
	end

	local function applyDeviceModeVisual()
		local isStrong = (Config.DeviceMode == "Strong")
		AvatarViewport.Visible = isStrong
		Avatar2D.Visible = not isStrong
		AvatarFooterLbl.Text = isStrong and "PLAYER 360 VIEW" or "PLAYER AVATAR (NHẸ)"
		HeroSubTxt.Text = isStrong
			and '<font color="#E11D48">FLUENT GLASS</font> - KÉO AVATAR ĐỂ XOAY 360 ĐỘ'
			or '<font color="#E11D48">CHẾ ĐỘ NHẸ</font> - TỐI ƯU HIỆU NĂNG'

		local showGlow = isStrong and Config.EnableGlow
		for _, g in ipairs(LiveTheme.GlowObjects) do
			if g and g.Parent then
				g.Visible = showGlow
			end
		end
		loadPlayerAvatars()
	end

	create("TextLabel", {
		Position = UDim2.new(0, 26, 1, -118),
		Size = UDim2.new(0, 200, 0, 16),
		BackgroundTransparency = 1,
		Text = "TẠO NHANH",
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 19,
	}, HomePage)

	local QuickRow = create("Frame", {
		Position = UDim2.new(0, 26, 1, -96),
		Size = UDim2.new(1, -52, 0, 82),
		BackgroundTransparency = 1,
		ZIndex = 19,
	}, HomePage)
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 12),
	}, QuickRow)

	--------------------------------------------------------------------
	-- VIEW 2: TRANG (LƯỚI 3 CỘT + TÌM KIẾM)
	--------------------------------------------------------------------
	local AllTabsPage = createView("Trang")

	create("TextLabel", {
		Position = UDim2.new(0, 26, 0, 6),
		Size = UDim2.new(0, 200, 0, 16),
		BackgroundTransparency = 1,
		Text = "TẤT CẢ TAB",
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 18,
	}, AllTabsPage)

	create("TextLabel", {
		Position = UDim2.new(0, 26, 0, 22),
		Size = UDim2.new(0, 200, 0, 30),
		BackgroundTransparency = 1,
		Text = "Trang",
		Font = Enum.Font.GothamBlack,
		TextSize = 24,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 18,
	}, AllTabsPage)

	local SearchBoxFrame = create("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -26, 0, 14),
		Size = UDim2.new(0, 260, 0, 36),
		BackgroundColor3 = Color3.fromRGB(16, 18, 26),
		BackgroundTransparency = 0.15,
		ZIndex = 19,
	}, AllTabsPage)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, SearchBoxFrame)
	addGlassEdge(SearchBoxFrame, 1, 0.55)

	local SearchIconBox = create("Frame", {
		Position = UDim2.new(0, 10, 0, 0),
		Size = UDim2.new(0, 22, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 20,
	}, SearchBoxFrame)
	drawSearchIcon(SearchIconBox, 21, Config.TextMuted)

	local SearchInput = create("TextBox", {
		Position = UDim2.new(0, 36, 0, 0),
		Size = UDim2.new(1, -48, 1, 0),
		BackgroundTransparency = 1,
		PlaceholderText = "Search any feature...",
		PlaceholderColor3 = Config.TextMuted,
		Text = "",
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ZIndex = 20,
	}, SearchBoxFrame)

	local CardsGridScroll = create("ScrollingFrame", {
		Position = UDim2.new(0, 26, 0, 62),
		Size = UDim2.new(1, -52, 1, -68),
		BackgroundTransparency = 1,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Config.AccentColor,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 18,
	}, AllTabsPage)
	create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 4) }, CardsGridScroll)
	create("UIGridLayout", {
		CellSize = UDim2.new(0.333, -9, 0, 76),
		CellPadding = UDim2.new(0, 12, 0, 12),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, CardsGridScroll)

	--------------------------------------------------------------------
	-- VIEW 3: TRANG CHI TIẾT (TRANG / <TÊN PAGE>)
	--------------------------------------------------------------------
	local DetailView = createView("DetailPage")

	local BackBtn = create("TextButton", {
		Position = UDim2.new(0, 26, 0, 10),
		Size = UDim2.new(0, 34, 0, 34),
		BackgroundColor3 = Color3.fromRGB(22, 24, 34),
		BackgroundTransparency = 0.2,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 19,
	}, DetailView)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, BackBtn)
	addGlassEdge(BackBtn, 1, 0.55)
	drawBackArrowIcon(BackBtn, 20, Config.TextMain)

	local BreadcrumbLbl = create("TextLabel", {
		Position = UDim2.new(0, 72, 0, 6),
		Size = UDim2.new(0, 400, 0, 14),
		BackgroundTransparency = 1,
		Text = "TRANG / PAGE",
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 19,
	}, DetailView)

	local DetailTitle = create("TextLabel", {
		Position = UDim2.new(0, 72, 0, 20),
		Size = UDim2.new(0, 420, 0, 26),
		BackgroundTransparency = 1,
		Text = "PAGE",
		Font = Enum.Font.GothamBlack,
		TextSize = 22,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 19,
	}, DetailView)

	local PageSearchBoxFrame = create("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -26, 0, 10),
		Size = UDim2.new(0, 220, 0, 32),
		BackgroundColor3 = Color3.fromRGB(16, 18, 26),
		BackgroundTransparency = 0.15,
		ZIndex = 19,
	}, DetailView)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, PageSearchBoxFrame)
	addGlassEdge(PageSearchBoxFrame, 1, 0.55)

	local PageSearchInput = create("TextBox", {
		Position = UDim2.new(0, 14, 0, 0),
		Size = UDim2.new(1, -28, 1, 0),
		BackgroundTransparency = 1,
		PlaceholderText = "Search in page...",
		PlaceholderColor3 = Config.TextMuted,
		Text = "",
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ZIndex = 20,
	}, PageSearchBoxFrame)

	local SubTabScroll = create("ScrollingFrame", {
		Position = UDim2.new(0, 26, 0, 52),
		Size = UDim2.new(1, -52, 0, 34),
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.X,
		ZIndex = 19,
	}, DetailView)
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 8),
	}, SubTabScroll)

	local DetailPagesHolder = create("Frame", {
		Position = UDim2.new(0, 26, 0, 92),
		Size = UDim2.new(1, -52, 1, -98),
		BackgroundTransparency = 1,
		ZIndex = 18,
	}, DetailView)

	BackBtn.MouseButton1Click:Connect(function()
		switchView("Trang", "Trang")
	end)

	--------------------------------------------------------------------
	-- VIEW 4: CÀI ĐẶT FLUENT GLASS & ANIMATION
	--------------------------------------------------------------------
	local SettingsPage = createView("CaiDat")
	local SettingsCols = create("Frame", {
		Position = UDim2.new(0, 26, 0, 10),
		Size = UDim2.new(1, -52, 1, -18),
		BackgroundTransparency = 1,
		ZIndex = 18,
	}, SettingsPage)

	local SetLeft = registerCard(create("ScrollingFrame", {
		Size = UDim2.new(0.5, -6, 1, 0),
		ScrollBarThickness = 2,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 19,
	}, SettingsCols))
	addCorner(SetLeft, Config.CardRadius)
	addGlassEdge(SetLeft, 1, 0.55)
	create("UIPadding", { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }, SetLeft)
	create("UIListLayout", { Padding = UDim.new(0, 10) }, SetLeft)

	local SetRight = registerCard(create("ScrollingFrame", {
		Position = UDim2.new(0.5, 6, 0, 0),
		Size = UDim2.new(0.5, -6, 1, 0),
		ScrollBarThickness = 2,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 19,
	}, SettingsCols))
	addCorner(SetRight, Config.CardRadius)
	addGlassEdge(SetRight, 1, 0.55)
	create("UIPadding", { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }, SetRight)
	create("UIListLayout", { Padding = UDim.new(0, 10) }, SetRight)

	local function applyAccentLive(newColor)
		Config.AccentColor = newColor
		env.UIColor["Page Selected Color"] = newColor
		env.UIColor["Title Text Color"] = newColor
		env.UIColor["Section Text Color"] = newColor
		env.UIColor["Toggle Border Color"] = newColor
		env.UIColor["Slider Highlight Color"] = newColor
		for _, entry in ipairs(LiveTheme.Accents) do
			if entry.obj and entry.obj.Parent then
				entry.obj[entry.prop] = newColor
			end
		end
		for _, st in ipairs(LiveTheme.AccentStrokes) do
			if st and st.Parent then
				st.Color = newColor
			end
		end
		for key, btn in pairs(NavButtons) do
			if key == currentPageKey or (currentPageKey == "DetailPage" and key == "Trang") then
				btn.BackgroundColor3 = newColor
			end
		end
	end

	--------------------------------------------------------------------
	-- WIDGET BUILDERS
	--------------------------------------------------------------------
	local function addCardHeader(parent, title, subtitle)
		local h = create("Frame", {
			Size = UDim2.new(1, 0, 0, 44),
			BackgroundTransparency = 1,
			ZIndex = 20,
		}, parent)
		create("TextLabel", {
			Size = UDim2.new(1, -46, 0, 18),
			BackgroundTransparency = 1,
			Text = title,
			Font = Enum.Font.GothamBlack,
			TextSize = 13,
			TextColor3 = Config.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 21,
		}, h)
		create("TextLabel", {
			Position = UDim2.new(0, 0, 0, 20),
			Size = UDim2.new(1, -46, 0, 16),
			BackgroundTransparency = 1,
			Text = subtitle or "",
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextColor3 = Config.TextMuted,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 21,
		}, h)
		local iconF = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 32, 0, 32),
			BackgroundColor3 = Color3.fromRGB(48, 16, 28),
			BackgroundTransparency = 0.15,
			ZIndex = 21,
		}, h)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, iconF)
		drawBarsBadgeIcon(iconF, 22)
		create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Config.StrokeColor,
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
			ZIndex = 21,
		}, h)
		return h
	end

	local function createToggleWidget(parent, arg, callback, trackInIsland)
		local title = tostring(arg.Title or "Toggle")
		local desc = arg.Desc
		local state = (arg.Default == true)
		local fn = callback or function() end

		local row = create("Frame", {
			Name = title .. "_Toggle",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 20,
		}, parent)

		local inner = create("Frame", {
			Size = UDim2.new(1, 0, 0, desc and 42 or 32),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 20,
		}, row)

		local titleLbl = create("TextLabel", {
			Name = "TextColor",
			Position = UDim2.new(0, 0, 0, 4),
			Size = UDim2.new(1, -56, 0, 18),
			BackgroundTransparency = 1,
			Text = title,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Config.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextWrapped = true,
			AutomaticSize = Enum.AutomaticSize.Y,
			RichText = true,
			ZIndex = 21,
		}, inner)

		if desc and tostring(desc) ~= "" then
			create("TextLabel", {
				Position = UDim2.new(0, 0, 0, 23),
				Size = UDim2.new(1, -56, 0, 14),
				BackgroundTransparency = 1,
				Text = tostring(desc),
				Font = Enum.Font.Gotham,
				TextSize = 10,
				TextColor3 = Config.TextMuted,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextWrapped = true,
				AutomaticSize = Enum.AutomaticSize.Y,
				RichText = true,
				ZIndex = 21,
			}, inner)
		end

		local switch = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 44, 0, 24),
			BackgroundColor3 = state and Config.AccentColor or Color3.fromRGB(42, 44, 56),
			Text = "",
			AutoButtonColor = false,
			ZIndex = 21,
		}, inner)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, switch)

		local knob = create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
			Size = UDim2.new(0, 18, 0, 18),
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 22,
		}, switch)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

		local function applyState(val, notify)
			state = val and true or false
			if trackInIsland then
				activeToggles[title] = state or nil
				HeroActiveLbl.Text = "Chức năng đang bật: " .. countActiveToggles()
			end
			tween(switch, 0.2, { BackgroundColor3 = state and Config.AccentColor or Color3.fromRGB(42, 44, 56) })
			tween(knob, 0.22, { Position = state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }, Enum.EasingStyle.Back)
			if notify and trackInIsland then
				showIsland(title, state and "Đã bật" or "Đã tắt", true, 1.8)
			end
			task.spawn(fn, state)
		end

		if state and trackInIsland then
			activeToggles[title] = true
			HeroActiveLbl.Text = "Chức năng đang bật: " .. countActiveToggles()
		end
		if callback then
			task.spawn(fn, state)
		end

		switch.MouseButton1Click:Connect(function()
			applyState(not state, true)
		end)

		return {
			SetStage = function(a, b)
				local targetVal = (type(a) == "table") and b or a
				if targetVal ~= state then
					applyState(targetVal, false)
				end
			end,
			GetText = function()
				return titleLbl
			end,
		}, row
	end

	local function createDropdownWidget(parent, arg, callback)
		local title = tostring(arg.Title or "Dropdown")
		local list = arg.List or {}
		local useSearch = arg.Search or false
		local isMulti = arg.Selected or false
		local isSliderDD = arg.Slider or false
		local isPriority = arg.Priority or false
		local default = arg.Default
		local sortPairs = arg.SortPairs or pairs
		local fn = callback or function() end

		local expanded = false
		local selectedVal = (typeof(default) == "string") and default or ""
		local priorityList = {}
		local sliderStates = {}
		local subSliders = {}

		if isPriority and typeof(default) == "table" then
			for _, v in ipairs(default) do
				table.insert(priorityList, v)
			end
		elseif isSliderDD and type(default) == "table" then
			for k, v in sortPairs(default) do
				sliderStates[k] = v
			end
		end

		local wrapper = create("Frame", {
			Name = title .. "_Dropdown",
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundColor3 = Config.ElementColor,
			BackgroundTransparency = 0.22,
			ClipsDescendants = true,
			ZIndex = 20,
		}, parent)
		create("UICorner", { CornerRadius = UDim.new(0, 10) }, wrapper)
		addGlassEdge(wrapper, 1, 0.6)

		local headerBtn = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 21,
		}, wrapper)

		create("TextLabel", {
			Name = "TextColorPlaceholder",
			Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(0.55, -10, 1, 0),
			BackgroundTransparency = 1,
			Text = title,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Config.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 21,
		}, headerBtn)

		local valLbl = create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -28, 0.5, 0),
			Size = UDim2.new(0.45, -22, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextColor3 = Config.TextMuted,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 21,
		}, headerBtn)

		local arrowBox = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			Size = UDim2.new(0, 14, 0, 14),
			BackgroundTransparency = 1,
			ZIndex = 21,
		}, headerBtn)
		drawChevronIcon(arrowBox, 22, Config.TextMuted, false)

		local listHolder = create("Frame", {
			Position = UDim2.new(0, 6, 0, 38),
			Size = UDim2.new(1, -12, 0, 165),
			BackgroundColor3 = Color3.fromRGB(13, 14, 21),
			BackgroundTransparency = 0.1,
			ZIndex = 21,
		}, wrapper)
		create("UICorner", { CornerRadius = UDim.new(0, 8) }, listHolder)
		addGlassEdge(listHolder, 1, 0.65)

		local ddSearchInput = nil
		local scrollTop = 4
		if useSearch and not isSliderDD then
			scrollTop = 34
			ddSearchInput = create("TextBox", {
				Position = UDim2.new(0, 6, 0, 5),
				Size = UDim2.new(1, -12, 0, 24),
				BackgroundColor3 = Config.ElementColor,
				PlaceholderText = "Tìm kiếm...",
				PlaceholderColor3 = Config.TextMuted,
				Text = "",
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextColor3 = Config.TextMain,
				ClearTextOnFocus = false,
				ZIndex = 22,
			}, listHolder)
			create("UICorner", { CornerRadius = UDim.new(0, 6) }, ddSearchInput)
		end

		local ddScroll = create("ScrollingFrame", {
			Position = UDim2.new(0, 4, 0, scrollTop),
			Size = UDim2.new(1, -8, 1, -(scrollTop + 4)),
			BackgroundTransparency = 1,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = Config.AccentColor,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 22,
		}, listHolder)
		create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, ddScroll)

		local function updateHeaderDisplay(txt)
			valLbl.Text = tostring(txt or "")
		end

		if isPriority then
			updateHeaderDisplay(#priorityList > 0 and table.concat(priorityList, " > ") or "None")
		elseif isMulti or isSliderDD then
			updateHeaderDisplay("...")
		elseif typeof(default) == "string" then
			updateHeaderDisplay(default)
			task.spawn(fn, default)
		else
			updateHeaderDisplay("None")
		end

		local function rebuildItems(newSort)
			local sp = newSort or sortPairs
			for _, ch in ipairs(ddScroll:GetChildren()) do
				if not ch:IsA("UIListLayout") then
					ch:Destroy()
				end
			end
			table.clear(subSliders)

			if isMulti then
				for k, v in sp(list) do
					local on = (v == true)
					local itemBtn = create("TextButton", {
						Name = string.lower(tostring(k)),
						Size = UDim2.new(1, -4, 0, 26),
						BackgroundColor3 = on and Color3.fromRGB(48, 16, 28) or Color3.fromRGB(24, 26, 36),
						BackgroundTransparency = on and 0.1 or 0.4,
						Text = "",
						AutoButtonColor = false,
						ZIndex = 23,
					}, ddScroll)
					create("UICorner", { CornerRadius = UDim.new(0, 6) }, itemBtn)
					create("TextLabel", {
						Position = UDim2.new(0, 8, 0, 0),
						Size = UDim2.new(1, -28, 1, 0),
						BackgroundTransparency = 1,
						Text = tostring(k),
						Font = Enum.Font.GothamMedium,
						TextSize = 11,
						TextColor3 = on and Color3.new(1, 1, 1) or Config.TextMuted,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 24,
					}, itemBtn)
					local dot = create("Frame", {
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -8, 0.5, 0),
						Size = UDim2.new(0, 8, 0, 8),
						BackgroundColor3 = on and Config.AccentColor or Color3.fromRGB(64, 68, 84),
						BorderSizePixel = 0,
						ZIndex = 24,
					}, itemBtn)
					create("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)

					itemBtn.MouseButton1Click:Connect(function()
						on = not on
						list[k] = on
						itemBtn.BackgroundColor3 = on and Color3.fromRGB(48, 16, 28) or Color3.fromRGB(24, 26, 36)
						itemBtn.BackgroundTransparency = on and 0.1 or 0.4
						dot.BackgroundColor3 = on and Config.AccentColor or Color3.fromRGB(64, 68, 84)
						task.spawn(fn, k, on)
					end)
				end
			elseif isSliderDD then
				for k, v in sp(list) do
					local sTitle = tostring(v.Title or k)
					local sKey = v.KeyName or k
					local sMin = tonumber(v.Min) or 0
					local sMax = tonumber(v.Max) or 100
					local sVal = tonumber(v.Default) or sMin
					local sPrecise = v.Precise or false
					sliderStates[k] = sVal

					local box = create("Frame", {
						Name = string.lower(sTitle),
						Size = UDim2.new(1, -4, 0, 44),
						BackgroundColor3 = Color3.fromRGB(22, 24, 34),
						ZIndex = 23,
					}, ddScroll)
					create("UICorner", { CornerRadius = UDim.new(0, 6) }, box)
					create("TextLabel", {
						Position = UDim2.new(0, 8, 0, 3),
						Size = UDim2.new(0.65, 0, 0, 16),
						BackgroundTransparency = 1,
						Text = sTitle,
						Font = Enum.Font.GothamBold,
						TextSize = 11,
						TextColor3 = Config.TextMain,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 24,
					}, box)
					local vTxt = create("TextLabel", {
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, -8, 0, 3),
						Size = UDim2.new(0.3, 0, 0, 16),
						BackgroundTransparency = 1,
						Text = tostring(sVal),
						Font = Enum.Font.GothamBold,
						TextSize = 11,
						TextColor3 = Config.AccentColor,
						TextXAlignment = Enum.TextXAlignment.Right,
						ZIndex = 24,
					}, box)
					local tr = create("TextButton", {
						Position = UDim2.new(0, 8, 0, 28),
						Size = UDim2.new(1, -16, 0, 6),
						BackgroundColor3 = Color3.fromRGB(40, 42, 54),
						Text = "",
						AutoButtonColor = false,
						ZIndex = 24,
					}, box)
					create("UICorner", { CornerRadius = UDim.new(1, 0) }, tr)
					local pct = math.clamp((sVal - sMin) / math.max(0.001, sMax - sMin), 0, 1)
					local fl = create("Frame", {
						Size = UDim2.new(pct, 0, 1, 0),
						BackgroundColor3 = Config.AccentColor,
						BorderSizePixel = 0,
						ZIndex = 25,
					}, tr)
					create("UICorner", { CornerRadius = UDim.new(1, 0) }, fl)

					local draggingS = false
					local function setSub(rawNum, fireCb)
						local c = math.clamp(rawNum, sMin, sMax)
						c = sPrecise and (math.floor(c * 10 + 0.5) / 10) or math.floor(c + 0.5)
						sVal = c
						v.Default = c
						sliderStates[k] = c
						vTxt.Text = tostring(c)
						fl.Size = UDim2.new(math.clamp((c - sMin) / math.max(0.001, sMax - sMin), 0, 1), 0, 1, 0)
						if fireCb then
							local payload = {
								Type = "SliderDropdown",
								KeyName = sKey,
								Value = c,
								Default = c,
								State = shallowClone(sliderStates),
							}
							task.spawn(fn, payload, payload)
						end
					end

					tr.InputBegan:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							draggingS = true
							local rel = math.clamp((inp.Position.X - tr.AbsolutePosition.X) / math.max(1, tr.AbsoluteSize.X), 0, 1)
							setSub(sMin + (sMax - sMin) * rel, true)
						end
					end)
					UserInputService.InputEnded:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							draggingS = false
						end
					end)
					UserInputService.InputChanged:Connect(function(inp)
						if draggingS and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
							local rel = math.clamp((inp.Position.X - tr.AbsolutePosition.X) / math.max(1, tr.AbsoluteSize.X), 0, 1)
							setSub(sMin + (sMax - sMin) * rel, true)
						end
					end)

					local subApi = { Set = setSub }
					subSliders[k] = subApi
					subSliders[sKey] = subApi
				end
			else
				for _, opt in sp(list) do
					if typeof(opt) == "string" then
						local orderIdx = isPriority and table.find(priorityList, opt) or nil
						local isSelected = isPriority and (orderIdx ~= nil) or (selectedVal == opt)
						local itemBtn = create("TextButton", {
							Name = string.lower(opt),
							LayoutOrder = orderIdx or (isSelected and 0 or 999),
							Size = UDim2.new(1, -4, 0, 26),
							BackgroundColor3 = isSelected and Color3.fromRGB(48, 16, 28) or Color3.fromRGB(24, 26, 36),
							BackgroundTransparency = isSelected and 0.1 or 0.4,
							Text = "",
							AutoButtonColor = false,
							ZIndex = 23,
						}, ddScroll)
						create("UICorner", { CornerRadius = UDim.new(0, 6) }, itemBtn)
						create("TextLabel", {
							Position = UDim2.new(0, 8, 0, 0),
							Size = UDim2.new(1, -16, 1, 0),
							BackgroundTransparency = 1,
							Text = (orderIdx and ("[" .. orderIdx .. "] ") or "") .. opt,
							Font = Enum.Font.GothamMedium,
							TextSize = 11,
							TextColor3 = isSelected and Color3.new(1, 1, 1) or Config.TextMuted,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							ZIndex = 24,
						}, itemBtn)

						itemBtn.MouseButton1Click:Connect(function()
							if isPriority then
								local idx = table.find(priorityList, opt)
								if idx then
									table.remove(priorityList, idx)
								else
									table.insert(priorityList, opt)
								end
								updateHeaderDisplay(#priorityList > 0 and table.concat(priorityList, " > ") or "None")
								rebuildItems()
								task.spawn(fn, priorityList)
							else
								selectedVal = opt
								updateHeaderDisplay(opt)
								expanded = false
								tween(wrapper, 0.22, { Size = UDim2.new(1, 0, 0, 36) })
								tween(arrowBox, 0.2, { Rotation = 0 })
								rebuildItems()
								task.spawn(fn, opt)
							end
						end)
					end
				end
			end
		end

		if ddSearchInput then
			ddSearchInput:GetPropertyChangedSignal("Text"):Connect(function()
				local q = string.lower(ddSearchInput.Text)
				for _, ch in ipairs(ddScroll:GetChildren()) do
					if not ch:IsA("UIListLayout") then
						ch.Visible = (q == "" or string.find(ch.Name, q, 1, true) ~= nil)
					end
				end
			end)
		end

		headerBtn.MouseButton1Click:Connect(function()
			expanded = not expanded
			if expanded then
				rebuildItems()
			end
			tween(wrapper, 0.24, { Size = UDim2.new(1, 0, 0, expanded and 210 or 36) })
			tween(arrowBox, 0.2, { Rotation = expanded and 90 or 0 })
		end)

		local function unwrap(a, b)
			return (type(a) == "table") and b or a
		end

		return {
			rf = function(a, b)
				rebuildItems(unwrap(a, b))
			end,
			ClearText = function(a, b)
				local txt = unwrap(a, b)
				if isPriority and typeof(txt) == "table" then
					updateHeaderDisplay(#txt > 0 and table.concat(txt, " > ") or "None")
				else
					updateHeaderDisplay(txt or "")
				end
			end,
			SetValue = function(a, b)
				local v = unwrap(a, b)
				if isPriority and typeof(v) == "table" then
					priorityList = shallowClone(v)
					updateHeaderDisplay(#priorityList > 0 and table.concat(priorityList, " > ") or "None")
					rebuildItems()
				elseif typeof(v) == "string" then
					selectedVal = v
					updateHeaderDisplay(v)
					rebuildItems()
					task.spawn(fn, v)
				end
			end,
			SetSubValue = function(a, b, c)
				local key, num = b, c
				if type(a) ~= "table" then
					key, num = a, b
				end
				if subSliders[key] and tonumber(num) then
					subSliders[key].Set(tonumber(num), true)
				end
			end,
			GetNewList = function(a, b)
				local newL = unwrap(a, b)
				if type(newL) == "table" then
					list = newL
					selectedVal = ""
					updateHeaderDisplay("None")
					expanded = false
					tween(wrapper, 0.2, { Size = UDim2.new(1, 0, 0, 36) })
					tween(arrowBox, 0.2, { Rotation = 0 })
					rebuildItems()
				end
			end,
		}, wrapper
	end

	local function createSliderWidget(parent, arg, callback)
		local title = tostring(arg.Title or "Slider")
		local minV = tonumber(arg.Min) or 0
		local maxV = tonumber(arg.Max) or 100
		local precise = arg.Precise or false
		local val = math.clamp(tonumber(arg.Default) or minV, minV, maxV)
		local fn = callback or function() end

		local holder = create("Frame", {
			Name = title .. "_Slider",
			Size = UDim2.new(1, 0, 0, arg.Desc and 62 or 48),
			BackgroundTransparency = 1,
			ZIndex = 20,
		}, parent)

		local titleLbl = create("TextLabel", {
			Name = "TextColor",
			Size = UDim2.new(0.66, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = title,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Config.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			RichText = true,
			ZIndex = 21,
		}, holder)

		local valBox = create("TextBox", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, 0, 0, 0),
			Size = UDim2.new(0.32, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = tostring(val),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Right,
			ClearTextOnFocus = false,
			ZIndex = 21,
		}, holder)
		registerAccent(valBox, "TextColor3")

		if arg.Desc then
			create("TextLabel", {
				Position = UDim2.new(0, 0, 0, 18),
				Size = UDim2.new(1, 0, 0, 14),
				BackgroundTransparency = 1,
				Text = tostring(arg.Desc),
				Font = Enum.Font.Gotham,
				TextSize = 10,
				TextColor3 = Config.TextMuted,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 21,
			}, holder)
		end

		local trackY = arg.Desc and 42 or 28
		local track = create("TextButton", {
			Position = UDim2.new(0, 0, 0, trackY),
			Size = UDim2.new(1, 0, 0, 6),
			BackgroundColor3 = Color3.fromRGB(40, 42, 54),
			Text = "",
			AutoButtonColor = false,
			ZIndex = 21,
		}, holder)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, track)

		local pct = math.clamp((val - minV) / math.max(0.001, maxV - minV), 0, 1)
		local fill = create("Frame", {
			Size = UDim2.new(pct, 0, 1, 0),
			BorderSizePixel = 0,
			ZIndex = 22,
		}, track)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)
		registerAccent(fill, "BackgroundColor3")

		local thumb = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(pct, 0, 0.5, 0),
			Size = UDim2.new(0, 13, 0, 13),
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 23,
		}, track)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, thumb)

		local function setValue(raw, fire)
			local c = math.clamp(tonumber(raw) or minV, minV, maxV)
			if precise and (maxV - minV) <= 10 then
				c = math.floor(c * 100 + 0.5) / 100
			elseif precise then
				c = math.floor(c * 10 + 0.5) / 10
			else
				c = math.floor(c + 0.5)
			end
			val = c
			valBox.Text = tostring(c)
			local rel = math.clamp((c - minV) / math.max(0.001, maxV - minV), 0, 1)
			fill.Size = UDim2.new(rel, 0, 1, 0)
			thumb.Position = UDim2.new(rel, 0, 0.5, 0)
			if fire then
				task.spawn(fn, c)
			end
		end

		setValue(val, true)

		local dragging = false
		track.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				tween(thumb, 0.12, { Size = UDim2.new(0, 16, 0, 16) }, Enum.EasingStyle.Back)
				local rel = math.clamp((inp.Position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
				setValue(minV + (maxV - minV) * rel, true)
			end
		end)
		UserInputService.InputEnded:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				tween(thumb, 0.14, { Size = UDim2.new(0, 13, 0, 13) })
			end
		end)
		UserInputService.InputChanged:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
				local rel = math.clamp((inp.Position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
				setValue(minV + (maxV - minV) * rel, true)
			end
		end)

		valBox.FocusLost:Connect(function()
			setValue(valBox.Text, true)
		end)

		return {
			SetValue = function(a, b)
				local target = (type(a) == "table") and b or a
				setValue(target, true)
			end,
			GetText = function()
				return titleLbl
			end,
		}, holder
	end

	--------------------------------------------------------------------
	-- NẠP TAB CÀI ĐẶT FLUENT GLASS & ANIMATION
	--------------------------------------------------------------------
	addCardHeader(SetLeft, "FLUENT GLASS & THIẾT BỊ", "Chỉnh thiết bị, màu sắc, độ trong suốt & bo góc")

	createDropdownWidget(SetLeft, {
		Title = "Chế Độ Thiết Bị",
		List = { "Máy Mạnh (Glass + 3D)", "Máy Yếu (Nhẹ + 2D)" },
		Default = "Máy Mạnh (Glass + 3D)",
	}, function(opt)
		Config.DeviceMode = (opt == "Máy Mạnh (Glass + 3D)") and "Strong" or "Weak"
		applyDeviceModeVisual()
		showIsland("Cài Đặt", "Đã chuyển sang: " .. opt, false, 2.2)
	end)

	local accentPresets = {
		["Đỏ QHuy Hub"] = Color3.fromRGB(225, 36, 78),
		["Tím Cyber"] = Color3.fromRGB(168, 85, 247),
		["Xanh Biển"] = Color3.fromRGB(59, 130, 246),
		["Xanh Ngọc"] = Color3.fromRGB(16, 185, 129),
		["Vàng Gold"] = Color3.fromRGB(245, 158, 11),
	}
	createDropdownWidget(SetLeft, {
		Title = "Màu Chủ Đạo",
		List = { "Đỏ QHuy Hub", "Tím Cyber", "Xanh Biển", "Xanh Ngọc", "Vàng Gold" },
		Default = "Đỏ QHuy Hub",
	}, function(opt)
		if accentPresets[opt] then
			applyAccentLive(accentPresets[opt])
		end
	end)

	createSliderWidget(SetLeft, { Title = "Độ Trong Suốt Nền (Glass)", Min = 0, Max = 0.75, Default = Config.BgTransparency, Precise = true }, function(v)
		Config.BgTransparency = v
		MainWindow.BackgroundTransparency = v
	end)

	createSliderWidget(SetLeft, { Title = "Độ Trong Suốt Thẻ", Min = 0, Max = 0.75, Default = Config.CardTransparency, Precise = true }, function(v)
		Config.CardTransparency = v
		for _, cf in ipairs(LiveTheme.CardFrames) do
			if cf and cf.Parent then
				cf.BackgroundTransparency = v
			end
		end
	end)

	createSliderWidget(SetLeft, { Title = "Độ Bo Góc Cửa Sổ", Min = 4, Max = 32, Default = Config.MainRadius }, function(v)
		Config.MainRadius = v
		for _, c in ipairs(LiveTheme.MainCorners) do
			c.CornerRadius = UDim.new(0, v)
		end
	end)

	createSliderWidget(SetLeft, { Title = "Độ Bo Góc Thẻ", Min = 4, Max = 22, Default = Config.CardRadius }, function(v)
		Config.CardRadius = v
		for _, c in ipairs(LiveTheme.CardCorners) do
			c.CornerRadius = UDim.new(0, v)
		end
	end)

	createSliderWidget(SetLeft, { Title = "Kích Thước UI (Scale)", Min = 0.7, Max = 1.25, Default = 1.0, Precise = true }, function(v)
		Config.UIScale = v
		updateResponsiveScale()
	end)

	addCardHeader(SetRight, "ANIMATION & ĐIỀU KHIỂN", "Tốc độ animation, ánh sáng kính & phím tắt")

	createSliderWidget(SetRight, { Title = "Tốc Độ Animation", Desc = "1.0 = Mặc định | 2.0 = Nhanh gấp đôi", Min = 0.5, Max = 2.0, Default = 1.0, Precise = true }, function(v)
		Config.AnimSpeed = v
	end)

	local easingMap = {
		["Quint (Mượt)"] = Enum.EasingStyle.Quint,
		["Back (Nảy nhẹ)"] = Enum.EasingStyle.Back,
		["Exponential"] = Enum.EasingStyle.Exponential,
		["Sine (Êm)"] = Enum.EasingStyle.Sine,
	}
	createDropdownWidget(SetRight, {
		Title = "Kiểu Animation",
		List = { "Quint (Mượt)", "Back (Nảy nhẹ)", "Exponential", "Sine (Êm)" },
		Default = "Quint (Mượt)",
	}, function(opt)
		Config.AnimStyle = easingMap[opt] or Enum.EasingStyle.Quint
	end)

	createToggleWidget(SetRight, { Title = "Bật Ánh Sáng Glass Glow", Default = true }, function(s)
		Config.EnableGlow = s
		applyDeviceModeVisual()
	end, false)

	createToggleWidget(SetRight, { Title = "Bật Intro Khi Mở", Default = true }, function(s)
		Config.EnableIntro = s
	end, false)

	createToggleWidget(SetRight, { Title = "Bật Dynamic Island", Default = true }, function(s)
		Config.EnableIsland = s
		IslandBtn.Visible = s
	end, false)

	local keyOptions = {
		["LeftControl"] = Enum.KeyCode.LeftControl,
		["RightControl"] = Enum.KeyCode.RightControl,
		["RightShift"] = Enum.KeyCode.RightShift,
		["Insert"] = Enum.KeyCode.Insert,
	}
	createDropdownWidget(SetRight, {
		Title = "Phím Tắt Tắt / Mở UI",
		List = { "LeftControl", "RightControl", "RightShift", "Insert" },
		Default = "LeftControl",
	}, function(opt)
		Config.ToggleKey = keyOptions[opt] or Enum.KeyCode.LeftControl
		KeyHintLabel.Text = "[" .. opt .. "] Tắt / Mở UI"
		HeroKeyLbl.Text = "Phím tắt: " .. opt .. " (hoặc bấm nút QH)"
	end)

	--------------------------------------------------------------------
	-- TÌM KIẾM TRÊN "TRANG" & TRONG TRANG CHI TIẾT
	--------------------------------------------------------------------
	local gridCards = {}
	local activeDetailData = nil
	local quickCardCount = 0
	local pageCount = 0

	SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
		local q = string.lower(SearchInput.Text)
		for _, item in ipairs(gridCards) do
			item.card.Visible = (q == "" or string.find(item.search, q, 1, true) ~= nil)
		end
	end)

	local function filterDetailSections()
		if not activeDetailData then
			return
		end
		local q = string.lower(PageSearchInput.Text)
		for _, sec in ipairs(activeDetailData.sections) do
			local matchSub = (activeDetailData.selectedSection == "ALL" or activeDetailData.selectedSection == sec.name)
			if not matchSub then
				sec.card.Visible = false
			elseif q == "" then
				sec.card.Visible = true
				for _, item in ipairs(sec.items) do
					item.frame.Visible = true
				end
			else
				local secMatch = string.find(string.lower(sec.name), q, 1, true) ~= nil
				local anyChild = false
				for _, item in ipairs(sec.items) do
					local hit = secMatch or (string.find(item.search, q, 1, true) ~= nil)
					item.frame.Visible = hit
					if hit then
						anyChild = true
					end
				end
				sec.card.Visible = secMatch or anyChild
			end
		end
	end

	PageSearchInput:GetPropertyChangedSignal("Text"):Connect(filterDetailSections)

	local function openDetailPage(pageData)
		activeDetailData = pageData
		BreadcrumbLbl.Text = "TRANG / " .. string.upper(pageData.name)
		DetailTitle.Text = string.upper(pageData.title)
		PageSearchInput.Text = ""

		for _, ch in ipairs(SubTabScroll:GetChildren()) do
			if ch:IsA("TextButton") then
				ch:Destroy()
			end
		end
		for _, ch in ipairs(DetailPagesHolder:GetChildren()) do
			ch.Visible = (ch == pageData.container)
		end

		pageData.selectedSection = "ALL"
		local subBtns = {}

		local function updateSubTabs()
			for key, b in pairs(subBtns) do
				local act = (key == pageData.selectedSection)
				tween(b, 0.18, { BackgroundColor3 = act and Config.AccentColor or Color3.fromRGB(22, 24, 34) })
				b.TextColor3 = act and Color3.new(1, 1, 1) or Config.TextMuted
			end
			filterDetailSections()
		end

		local allBtn = create("TextButton", {
			Size = UDim2.new(0, 74, 0, 28),
			BackgroundColor3 = Config.AccentColor,
			Text = "Tất Cả",
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = Color3.new(1, 1, 1),
			AutoButtonColor = false,
			ZIndex = 20,
		}, SubTabScroll)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, allBtn)
		subBtns["ALL"] = allBtn
		allBtn.MouseButton1Click:Connect(function()
			pageData.selectedSection = "ALL"
			updateSubTabs()
		end)

		for _, sec in ipairs(pageData.sections) do
			local w = math.clamp(#sec.name * 7 + 26, 72, 190)
			local sb = create("TextButton", {
				Size = UDim2.new(0, w, 0, 28),
				BackgroundColor3 = Color3.fromRGB(22, 24, 34),
				Text = sec.name,
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				TextColor3 = Config.TextMuted,
				AutoButtonColor = false,
				ZIndex = 20,
			}, SubTabScroll)
			create("UICorner", { CornerRadius = UDim.new(1, 0) }, sb)
			subBtns[sec.name] = sb
			sb.MouseButton1Click:Connect(function()
				pageData.selectedSection = sec.name
				updateSubTabs()
			end)
		end

		filterDetailSections()
		switchView("DetailPage", "Trang")
	end

	--------------------------------------------------------------------
	-- ĐÓNG / MỞ UI (CHỈ CTRL TRÁI, NÚT QH HOẶC NÚT X)
	--------------------------------------------------------------------
	local toggleToken = 0
	local isOpen = false
	local devicePicked = false

	local function setHubOpen(open)
		if not devicePicked then
			return
		end
		toggleToken += 1
		local myToken = toggleToken
		isOpen = open
		env.UIToggled = open

		if open then
			MainGui.Enabled = true
			MainWindow.Visible = true
			MainWindow.BackgroundTransparency = 1
			updateResponsiveScale()
			local targetScale = MainUIScale.Scale
			MainUIScale.Scale = targetScale * 0.88
			tween(MainUIScale, 0.3, { Scale = targetScale }, Enum.EasingStyle.Back)
			tween(MainWindow, 0.25, { BackgroundTransparency = Config.BgTransparency })
		else
			local prevScale = MainUIScale.Scale
			tween(MainUIScale, 0.22, { Scale = prevScale * 0.88 }, Enum.EasingStyle.Quint)
			local t = tween(MainWindow, 0.2, { BackgroundTransparency = 1 })
			if t then
				t.Completed:Connect(function()
					if toggleToken == myToken then
						MainWindow.Visible = false
						MainGui.Enabled = false
						MainUIScale.Scale = prevScale
					end
				end)
			else
				MainWindow.Visible = false
				MainGui.Enabled = false
				MainUIScale.Scale = prevScale
			end
		end
	end

	currentToggleFn = function()
		setHubOpen(not isOpen)
	end

	CloseBtn.MouseButton1Click:Connect(function()
		setHubOpen(false)
	end)

	local wasIconDragged = makeDraggable(ToggleIconInner, ToggleIconFrame)
	ToggleIconInner.MouseButton1Click:Connect(function()
		if wasIconDragged() then
			return
		end
		setHubOpen(not isOpen)
	end)

	local lastKeyToggle = 0
	UserInputService.InputBegan:Connect(function(input)
		if not devicePicked or UserInputService:GetFocusedTextBox() ~= nil then
			return
		end
		if Config.ToggleKey and input.KeyCode == Config.ToggleKey then
			local now = tick()
			if now - lastKeyToggle < 0.15 then
				return
			end
			lastKeyToggle = now
			setHubOpen(not isOpen)
		end
	end)

	-- Xoay Avatar 360° + Nhịp thở ánh sáng Fluent Glass (chỉ chạy khi UI đang mở)
	local glowAcc = 0
	RunService.RenderStepped:Connect(function(dt)
		if not isOpen then
			return
		end
		if Config.DeviceMode == "Strong" and Config.EnableGlow then
			glowAcc += dt
			TopGlow.Position = UDim2.new(0.32 + math.sin(glowAcc * 0.5) * 0.08, 0, -0.26, 0)
			BottomGlow.Position = UDim2.new(0.8 + math.cos(glowAcc * 0.4) * 0.07, 0, 1.25, 0)
		end
		if HomePage.Visible and Config.DeviceMode == "Strong" and AvatarWorld.Parent then
			if not draggingAvatar then
				avatarYaw += dt * 0.65
			end
			local camPos = Vector3.new(
				avatarCenter.X + math.sin(avatarYaw) * avatarCamDist,
				avatarCenter.Y + 0.55,
				avatarCenter.Z + math.cos(avatarYaw) * avatarCamDist
			)
			AvatarCam.CFrame = CFrame.lookAt(camPos, avatarCenter + Vector3.new(0, 0.15, 0))
		end
	end)

	--------------------------------------------------------------------
	-- BẢNG CHỌN THIẾT BỊ LÚC MỞ ("THIẾT BỊ CỦA BẠN")
	--------------------------------------------------------------------
	local function runIntroAndOpenHub()
		devicePicked = true
		ToggleIconFrame.Visible = true
		MainGui.Enabled = true
		MainWindow.Visible = true
		MainWindow.BackgroundTransparency = Config.BgTransparency
		isOpen = true
		env.UIToggled = true

		applyDeviceModeVisual()

		if Config.EnableIntro then
			IntroOverlay.Visible = true
			IntroOverlay.BackgroundTransparency = 0
			IntroBrand.TextTransparency = 1
			IntroSub.TextTransparency = 1
			IntroLine.Size = UDim2.new(0, 0, 0, 3)

			tween(IntroBrand, 0.36, { TextTransparency = 0 })
			tween(IntroSub, 0.4, { TextTransparency = 0 })
			tween(IntroLine, 0.44, { Size = UDim2.new(0, 160, 0, 3) })
			task.wait(0.75)

			tween(IntroBrand, 0.25, { TextTransparency = 1 })
			tween(IntroSub, 0.25, { TextTransparency = 1 })
			tween(IntroLine, 0.25, { Size = UDim2.new(0, 0, 0, 3) })
			local fadeOut = tween(IntroOverlay, 0.32, { BackgroundTransparency = 1 })
			if fadeOut then
				fadeOut.Completed:Wait()
			else
				task.wait(0.32)
			end
			IntroOverlay.Visible = false
		end

		switchView("TrangChu", "TrangChu")
		showIsland("QHuy Hub", "Nhấn LeftControl hoặc nút QH để bật/tắt UI.", false, 3.5)
	end

	task.spawn(function()
		local ModalDim = create("Frame", {
			Name = "DeviceModal",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			ZIndex = 120,
		}, NotiGui)

		local ModalBox = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 400, 0, 198),
			BackgroundColor3 = Color3.fromRGB(16, 18, 26),
			BackgroundTransparency = 0.08,
			ZIndex = 121,
		}, ModalDim)
		create("UICorner", { CornerRadius = UDim.new(0, 20) }, ModalBox)
		addGlassEdge(ModalBox, 1.3, 0.45)
		addTopShine(ModalBox, 123)

		local ModalScale = create("UIScale", { Scale = 0.86 }, ModalBox)
		tween(ModalDim, 0.25, { BackgroundTransparency = 0.38 })
		tween(ModalScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)

		create("TextLabel", {
			Position = UDim2.new(0, 24, 0, 20),
			Size = UDim2.new(1, -48, 0, 22),
			BackgroundTransparency = 1,
			Text = "THIẾT BỊ CỦA BẠN",
			Font = Enum.Font.GothamBlack,
			TextSize = 15,
			TextColor3 = Color3.new(1, 1, 1),
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 122,
		}, ModalBox)

		create("TextLabel", {
			Position = UDim2.new(0, 24, 0, 48),
			Size = UDim2.new(1, -48, 0, 74),
			BackgroundTransparency = 1,
			Text = "Máy mạnh: hiệu ứng Fluent Glass đầy đủ + Avatar Player 3D xoay 360 độ.\nMáy yếu / điện thoại: giảm ánh sáng nền, dùng Avatar 2D siêu nhẹ.\nĐổi lại được bất cứ lúc nào trong Cài Đặt.",
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextColor3 = Config.TextMuted,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextWrapped = true,
			ZIndex = 122,
		}, ModalBox)

		local WeakBtn = create("TextButton", {
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -138, 1, -20),
			Size = UDim2.new(0, 102, 0, 36),
			BackgroundColor3 = Color3.fromRGB(32, 35, 48),
			Text = "Máy Yếu",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Color3.new(1, 1, 1),
			AutoButtonColor = false,
			ZIndex = 122,
		}, ModalBox)
		create("UICorner", { CornerRadius = UDim.new(0, 11) }, WeakBtn)

		local StrongBtn = create("TextButton", {
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -24, 1, -20),
			Size = UDim2.new(0, 104, 0, 36),
			BackgroundColor3 = Config.AccentColor,
			Text = "Máy Mạnh",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Color3.new(1, 1, 1),
			AutoButtonColor = false,
			ZIndex = 122,
		}, ModalBox)
		create("UICorner", { CornerRadius = UDim.new(0, 11) }, StrongBtn)

		local picked = false
		local function selectDevice(mode)
			if picked then
				return
			end
			picked = true
			Config.DeviceMode = mode
			tween(ModalScale, 0.22, { Scale = 0.88 })
			tween(ModalBox, 0.22, { BackgroundTransparency = 1 })
			local t = tween(ModalDim, 0.24, { BackgroundTransparency = 1 })
			for _, d in ipairs(ModalBox:GetDescendants()) do
				if d:IsA("TextLabel") or d:IsA("TextButton") then
					tween(d, 0.18, { TextTransparency = 1 })
				end
			end
			if t then
				t.Completed:Wait()
			else
				task.wait(0.24)
			end
			ModalDim:Destroy()
			runIntroAndOpenHub()
		end

		WeakBtn.MouseButton1Click:Connect(function()
			selectDevice("Weak")
		end)
		StrongBtn.MouseButton1Click:Connect(function()
			selectDevice("Strong")
		end)
	end)

	env.ReadyForGuiLoaded = true

	--------------------------------------------------------------------
	-- API: CreatePage -> CreateSection -> Widgets
	--------------------------------------------------------------------
	return {
		CreatePage = function(pageArg)
			pageArg = pageArg or {}
			local pageName = tostring(pageArg.Page_Name or ("Page " .. (pageCount + 1)))
			local pageTitle = tostring(pageArg.Page_Title or pageName)
			pageCount += 1

			local numStr = string.format("%02d", pageCount)

			local container = create("ScrollingFrame", {
				Name = pageName .. "_Detail",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				ScrollBarThickness = 3,
				ScrollBarImageColor3 = Config.AccentColor,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Visible = false,
				ZIndex = 18,
			}, DetailPagesHolder)
			create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 6) }, container)

			local twoCols = create("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ZIndex = 18,
			}, container)

			local colLeft = create("Frame", {
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(0.5, -6, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ZIndex = 18,
			}, twoCols)
			create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, colLeft)

			local colRight = create("Frame", {
				Position = UDim2.new(0.5, 6, 0, 0),
				Size = UDim2.new(0.5, -6, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ZIndex = 18,
			}, twoCols)
			create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, colRight)

			local pageData = {
				name = pageName,
				title = pageTitle,
				container = container,
				sections = {},
				selectedSection = "ALL",
			}

			local gridCard = registerCard(create("TextButton", {
				Name = pageName,
				LayoutOrder = pageCount,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 19,
			}, CardsGridScroll))
			addCorner(gridCard, Config.CardRadius)
			local gStroke = addGlassEdge(gridCard, 1, 0.58)
			addTopShine(gridCard, 21)

			local gIconBox = create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 14, 0.5, 0),
				Size = UDim2.new(0, 38, 0, 38),
				BackgroundColor3 = Color3.fromRGB(48, 16, 28),
				BackgroundTransparency = 0.15,
				ZIndex = 20,
			}, gridCard)
			create("UICorner", { CornerRadius = UDim.new(0, 11) }, gIconBox)
			drawBarsBadgeIcon(gIconBox, 21)

			create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -12, 0, 10),
				Size = UDim2.new(0, 26, 0, 14),
				BackgroundTransparency = 1,
				Text = numStr,
				Font = Enum.Font.Code,
				TextSize = 10,
				TextColor3 = Color3.fromRGB(102, 106, 122),
				TextXAlignment = Enum.TextXAlignment.Right,
				ZIndex = 20,
			}, gridCard)

			create("TextLabel", {
				Position = UDim2.new(0, 62, 0, 18),
				Size = UDim2.new(1, -92, 0, 18),
				BackgroundTransparency = 1,
				Text = string.upper(pageName),
				Font = Enum.Font.GothamBlack,
				TextSize = 13,
				TextColor3 = Config.TextMain,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 20,
			}, gridCard)

			create("TextLabel", {
				Position = UDim2.new(0, 62, 0, 38),
				Size = UDim2.new(1, -74, 0, 24),
				BackgroundTransparency = 1,
				Text = pageTitle,
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextColor3 = Config.TextMuted,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 20,
			}, gridCard)

			gridCard.MouseEnter:Connect(function()
				tween(gridCard, 0.16, { BackgroundColor3 = Config.CardHover })
				tween(gStroke, 0.16, { Color = Config.AccentColor, Transparency = 0.05 })
			end)
			gridCard.MouseLeave:Connect(function()
				tween(gridCard, 0.16, { BackgroundColor3 = Config.CardColor })
				tween(gStroke, 0.16, { Color = Color3.fromRGB(165, 175, 205), Transparency = 0.58 })
			end)
			gridCard.MouseButton1Click:Connect(function()
				openDetailPage(pageData)
			end)

			table.insert(gridCards, { card = gridCard, search = string.lower(pageName .. " " .. pageTitle) })

			if quickCardCount < 4 then
				quickCardCount += 1
				local qCard = registerCard(create("TextButton", {
					Size = UDim2.new(0.25, -9, 1, 0),
					Text = "",
					AutoButtonColor = false,
					ZIndex = 20,
				}, QuickRow))
				addCorner(qCard, Config.CardRadius)
				local qSt = addGlassEdge(qCard, 1, 0.58)
				addTopShine(qCard, 22)

				create("TextLabel", {
					Position = UDim2.new(0, 14, 0, 14),
					Size = UDim2.new(1, -60, 0, 18),
					BackgroundTransparency = 1,
					Text = string.upper(pageName),
					Font = Enum.Font.GothamBlack,
					TextSize = 13,
					TextColor3 = Config.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 21,
				}, qCard)

				create("TextLabel", {
					Position = UDim2.new(0, 14, 0, 35),
					Size = UDim2.new(1, -60, 0, 36),
					BackgroundTransparency = 1,
					Text = pageTitle,
					Font = Enum.Font.Gotham,
					TextSize = 11,
					TextColor3 = Config.TextMuted,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					TextWrapped = true,
					ZIndex = 21,
				}, qCard)

				local qBadge = create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.new(0, 34, 0, 34),
					BackgroundColor3 = Color3.fromRGB(48, 16, 28),
					BackgroundTransparency = 0.15,
					ZIndex = 21,
				}, qCard)
				create("UICorner", { CornerRadius = UDim.new(0, 10) }, qBadge)
				drawBarsBadgeIcon(qBadge, 22)

				qCard.MouseEnter:Connect(function()
					tween(qCard, 0.16, { BackgroundColor3 = Config.CardHover })
					tween(qSt, 0.16, { Color = Config.AccentColor, Transparency = 0.05 })
				end)
				qCard.MouseLeave:Connect(function()
					tween(qCard, 0.16, { BackgroundColor3 = Config.CardColor })
					tween(qSt, 0.16, { Color = Color3.fromRGB(165, 175, 205), Transparency = 0.58 })
				end)
				qCard.MouseButton1Click:Connect(function()
					openDetailPage(pageData)
				end)
			end

			local secIdx = 0

			return {
				CreateSection = function(secTitle, _collapsible, _gap, customColor)
					secTitle = tostring(secTitle or "Section")
					secIdx += 1
					local targetCol = (secIdx % 2 == 1) and colLeft or colRight

					local secCard = registerCard(create("Frame", {
						Name = secTitle .. "_Dot",
						LayoutOrder = secIdx,
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						ZIndex = 19,
					}, targetCol))
					addCorner(secCard, Config.CardRadius)
					addGlassEdge(secCard, 1, 0.58)
					create("UIPadding", { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, secCard)
					create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, secCard)

					local secHeader = addCardHeader(secCard, string.upper(secTitle), pageName)
					if customColor then
						for _, d in ipairs(secHeader:GetChildren()) do
							if d:IsA("TextLabel") and d.Text == string.upper(secTitle) then
								d.TextColor3 = customColor
							end
						end
					end

					local secData = { name = secTitle, card = secCard, items = {} }
					table.insert(pageData.sections, secData)

					local function trackItem(frame, textSearch)
						table.insert(secData.items, { frame = frame, search = string.lower(tostring(textSearch or "")) })
					end

					return {
						CreateToggle = function(arg6, arg7)
							arg6 = arg6 or {}
							local cb = arg7 or function() end
							local fnObj, rowFrame = createToggleWidget(secCard, arg6, cb, true)
							trackItem(rowFrame, tostring(arg6.Title or "") .. " " .. tostring(arg6.Desc or ""))
							arg6.FunctionCreate = fnObj
							arg6.Page_Name = pageName
							arg6.Section_Name = secTitle
							UILib:RegisterOption(arg6, cb)
							return fnObj
						end,

						CreateButton = function(arg6, arg7)
							arg6 = arg6 or {}
							local bTitle = tostring(arg6.Title or "Button")
							local cb = arg7 or function() end

							local btnRow = create("TextButton", {
								Name = bTitle .. "_Btn",
								Size = UDim2.new(1, 0, 0, 36),
								BackgroundColor3 = Config.ElementColor,
								BackgroundTransparency = 0.22,
								Text = "",
								AutoButtonColor = false,
								ClipsDescendants = true,
								ZIndex = 20,
							}, secCard)
							create("UICorner", { CornerRadius = UDim.new(0, 10) }, btnRow)
							local bSt = addGlassEdge(btnRow, 1, 0.58)

							local tLbl = create("TextLabel", {
								Name = "TextColor",
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(1, -46, 1, 0),
								BackgroundTransparency = 1,
								Text = bTitle,
								Font = Enum.Font.GothamBold,
								TextSize = 12,
								TextColor3 = Config.TextMain,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								ZIndex = 21,
							}, btnRow)

							local chevHolder = create("Frame", {
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 14, 0, 14),
								BackgroundTransparency = 1,
								ZIndex = 21,
							}, btnRow)
							drawChevronIcon(chevHolder, 22, Config.AccentColor, true)

							btnRow.MouseEnter:Connect(function()
								tween(btnRow, 0.14, { BackgroundColor3 = Config.CardHover })
								tween(bSt, 0.14, { Color = Config.AccentColor, Transparency = 0.1 })
								tween(chevHolder, 0.14, { Position = UDim2.new(1, -9, 0.5, 0) })
							end)
							btnRow.MouseLeave:Connect(function()
								tween(btnRow, 0.14, { BackgroundColor3 = Config.ElementColor })
								tween(bSt, 0.14, { Color = Color3.fromRGB(165, 175, 205), Transparency = 0.58 })
								tween(chevHolder, 0.14, { Position = UDim2.new(1, -12, 0.5, 0) })
							end)
							btnRow.MouseButton1Click:Connect(function()
								local ripple = create("Frame", {
									AnchorPoint = Vector2.new(0.5, 0.5),
									Position = UDim2.new(0.5, 0, 0.5, 0),
									Size = UDim2.new(0, 0, 0, 0),
									BackgroundColor3 = Config.AccentColor,
									BackgroundTransparency = 0.6,
									ZIndex = 22,
								}, btnRow)
								create("UICorner", { CornerRadius = UDim.new(1, 0) }, ripple)
								local rt = tween(ripple, 0.32, { Size = UDim2.new(1.2, 0, 2.5, 0), BackgroundTransparency = 1 })
								if rt then
									rt.Completed:Connect(function()
										ripple:Destroy()
									end)
								else
									ripple:Destroy()
								end
								task.spawn(cb)
							end)

							trackItem(btnRow, bTitle)
							local fnObj = {
								GetText = function()
									return tLbl
								end,
							}
							arg6.FunctionCreate = fnObj
							arg6.Page_Name = pageName
							arg6.Section_Name = secTitle
							arg6.Button = true
							UILib:RegisterOption(arg6, cb)
							return fnObj
						end,

						CreateLabel = function(arg6)
							arg6 = arg6 or {}
							local lTitle = tostring(arg6.Title or "Label")
							local lHolder = create("Frame", {
								Name = "LabelFrame",
								Size = UDim2.new(1, 0, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								BackgroundColor3 = arg6.Color or Color3.fromRGB(22, 24, 34),
								BackgroundTransparency = arg6.Invisible and 1 or 0.3,
								ZIndex = 20,
							}, secCard)
							create("UICorner", { CornerRadius = UDim.new(0, 9) }, lHolder)
							local lSt = addStroke(lHolder, Config.StrokeColor, 1, arg6.Invisible and 1 or 0.4)
							create("UIPadding", { PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, lHolder)

							local lText = create("TextLabel", {
								Name = "TextColor",
								Size = UDim2.new(1, 0, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								BackgroundTransparency = 1,
								Text = lTitle,
								Font = Enum.Font.GothamSemibold,
								TextSize = 12,
								TextColor3 = arg6.TextColor or Config.TextMain,
								TextTransparency = arg6.Invisible and 1 or 0,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextWrapped = true,
								RichText = true,
								ZIndex = 21,
							}, lHolder)

							trackItem(lHolder, lTitle)
							local function unwrap(a, b)
								return (type(a) == "table") and b or a
							end
							local fnObj = {
								SetText = function(a, b)
									lText.Text = tostring(unwrap(a, b) or "")
								end,
								GetText = function()
									return lText.Text
								end,
								SetColor = function(a, b)
									lText.TextColor3 = unwrap(a, b)
								end,
								Highlight = function(a, b)
									local col = unwrap(a, b) or Config.AccentColor
									tween(lSt, 0.25, { Color = col, Transparency = 0.1 })
								end,
							}
							arg6.Page_Name = pageName
							arg6.Section_Name = secTitle
							arg6.TextLabel = true
							arg6.FunctionCreate = fnObj
							UILib:RegisterOption(arg6, function() end)
							return fnObj
						end,

						CreateDropdown = function(arg6, arg7)
							arg6 = arg6 or {}
							local cb = arg7 or function() end
							local fnObj, ddFrame = createDropdownWidget(secCard, arg6, cb)
							trackItem(ddFrame, tostring(arg6.Title or ""))
							arg6.FunctionCreate = fnObj
							arg6.Page_Name = pageName
							arg6.Section_Name = secTitle
							UILib:RegisterOption(arg6, cb)
							return fnObj
						end,

						CreateBind = function(arg6, arg7)
							arg6 = arg6 or {}
							local bTitle = tostring(arg6.Title or "Keybind")
							local curKey = arg6.Default or arg6.Key or Enum.KeyCode.LeftControl
							local cb = arg7 or function() end

							local isMainToggleBind = (bTitle == "Toggle GUI")

							local row = create("Frame", {
								Name = bTitle .. "_Bind",
								Size = UDim2.new(1, 0, 0, 34),
								BackgroundTransparency = 1,
								ZIndex = 20,
							}, secCard)

							create("TextLabel", {
								Name = "TextColor",
								Size = UDim2.new(1, -120, 1, 0),
								BackgroundTransparency = 1,
								Text = bTitle,
								Font = Enum.Font.GothamBold,
								TextSize = 12,
								TextColor3 = Config.TextMain,
								TextXAlignment = Enum.TextXAlignment.Left,
								ZIndex = 21,
							}, row)

							local keyBtn = create("TextButton", {
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, 0, 0.5, 0),
								Size = UDim2.new(0, 110, 0, 26),
								BackgroundColor3 = Config.ElementColor,
								Text = tostring(curKey):gsub("Enum%.KeyCode%.", ""):gsub("Enum%.UserInputType%.", ""),
								Font = Enum.Font.GothamBold,
								TextSize = 11,
								TextColor3 = Config.TextMain,
								AutoButtonColor = false,
								ZIndex = 21,
							}, row)
							create("UICorner", { CornerRadius = UDim.new(0, 8) }, keyBtn)
							addGlassEdge(keyBtn, 1, 0.58)

							local mouseMap = {
								[Enum.UserInputType.MouseButton1] = "Mouse1",
								[Enum.UserInputType.MouseButton2] = "Mouse2",
								[Enum.UserInputType.MouseButton3] = "Mouse3",
							}

							keyBtn.MouseButton1Click:Connect(function()
								keyBtn.Text = "..."
								local conn
								conn = UserInputService.InputBegan:Connect(function(inp)
									if mouseMap[inp.UserInputType] then
										keyBtn.Text = mouseMap[inp.UserInputType]
										task.delay(0.1, function()
											curKey = inp.UserInputType
											if isMainToggleBind then
												Config.ToggleKey = curKey
												KeyHintLabel.Text = "[" .. keyBtn.Text .. "] Tắt / Mở UI"
												HeroKeyLbl.Text = "Phím tắt: " .. keyBtn.Text .. " (hoặc bấm nút QH)"
											end
										end)
										conn:Disconnect()
									elseif inp.KeyCode ~= Enum.KeyCode.Unknown then
										local kName = tostring(inp.KeyCode):gsub("Enum%.KeyCode%.", "")
										keyBtn.Text = kName
										task.delay(0.1, function()
											curKey = inp.KeyCode
											if isMainToggleBind then
												Config.ToggleKey = curKey
												KeyHintLabel.Text = "[" .. kName .. "] Tắt / Mở UI"
												HeroKeyLbl.Text = "Phím tắt: " .. kName .. " (hoặc bấm nút QH)"
											end
										end)
										conn:Disconnect()
									end
								end)
							end)

							if not isMainToggleBind then
								UserInputService.InputBegan:Connect(function(inp)
									if UserInputService:GetFocusedTextBox() ~= nil then
										return
									end
									if curKey == inp.UserInputType or curKey == inp.KeyCode then
										task.spawn(cb, curKey)
									end
								end)
							end

							trackItem(row, bTitle)
						end,

						CreateBox = function(arg6, arg7)
							arg6 = arg6 or {}
							local bTitle = tostring(arg6.Title or "Input")
							local placeholder = tostring(arg6.Placeholder or "Type here...")
							local numOnly = arg6.Number or false
							local cb = arg7 or function() end

							local holder = create("Frame", {
								Name = bTitle .. "_Box",
								Size = UDim2.new(1, 0, 0, 56),
								BackgroundTransparency = 1,
								ZIndex = 20,
							}, secCard)

							create("TextLabel", {
								Name = "TextColor",
								Size = UDim2.new(1, 0, 0, 18),
								BackgroundTransparency = 1,
								Text = bTitle,
								Font = Enum.Font.GothamBold,
								TextSize = 12,
								TextColor3 = Config.TextMain,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								ZIndex = 21,
							}, holder)

							local boxBg = create("Frame", {
								Position = UDim2.new(0, 0, 0, 22),
								Size = UDim2.new(1, 0, 0, 30),
								BackgroundColor3 = Config.ElementColor,
								BackgroundTransparency = 0.15,
								ZIndex = 21,
							}, holder)
							create("UICorner", { CornerRadius = UDim.new(0, 8) }, boxBg)
							local boxSt = addStroke(boxBg, Config.StrokeColor, 1, 0.2)

							local tb = create("TextBox", {
								Position = UDim2.new(0, 10, 0, 0),
								Size = UDim2.new(1, -20, 1, 0),
								BackgroundTransparency = 1,
								PlaceholderText = placeholder,
								PlaceholderColor3 = Config.TextMuted,
								Text = (arg6.Default and type(arg6.Default) == "string") and arg6.Default or "",
								Font = Enum.Font.Gotham,
								TextSize = 12,
								TextColor3 = Config.TextMain,
								TextXAlignment = Enum.TextXAlignment.Left,
								ClearTextOnFocus = false,
								ZIndex = 22,
							}, boxBg)

							tb.Focused:Connect(function()
								tween(boxSt, 0.15, { Color = Config.AccentColor, Transparency = 0 })
							end)

							if numOnly then
								tb:GetPropertyChangedSignal("Text"):Connect(function()
									if tb.Text ~= "" and not tonumber(tb.Text) then
										tb.Text = ""
									end
								end)
							end

							tb.FocusLost:Connect(function()
								tween(boxSt, 0.15, { Color = Config.StrokeColor, Transparency = 0.2 })
								if tb.Text ~= "" then
									task.spawn(cb, tb.Text)
								end
							end)

							if arg6.Default and arg6.Default ~= false then
								tb.Text = tostring(arg6.Default)
								task.spawn(cb, tb.Text)
							end

							trackItem(holder, bTitle)
							local fnObj = {
								SetValue = function(a, b)
									local val = (type(a) == "table") and b or a
									tb.Text = tostring(val or "")
									task.spawn(cb, tb.Text)
								end,
							}
							UILib:RegisterOption({
								Title = arg6.Title,
								Default = arg6.Default or false,
								Box = true,
								Page_Name = pageName,
								Section_Name = secTitle,
								FunctionCreate = fnObj,
							}, cb)
							return fnObj
						end,

						CreateSlider = function(arg6, arg7)
							arg6 = arg6 or {}
							local cb = arg7 or function() end
							local fnObj, slFrame = createSliderWidget(secCard, arg6, cb)
							trackItem(slFrame, tostring(arg6.Title or ""))
							UILib:RegisterOption({
								Title = arg6.Title,
								Default = tonumber(arg6.Default) or tonumber(arg6.Min) or 0,
								Slider = true,
								Min = tonumber(arg6.Min) or 0,
								Max = tonumber(arg6.Max) or 100,
								Precise = arg6.Precise or false,
								Page_Name = pageName,
								Section_Name = secTitle,
								FunctionCreate = fnObj,
							}, cb)
							return fnObj
						end,
					}
				end,
			}
		end,
	}
end

-- Tự khởi chạy giao diện xem trước nếu chạy file UI độc lập trong 
task.delay(1.0, function()
	if not mainCreated then
		local Main = UILib.CreateMain({ Title = "QHuy Hub", Desc = "" })
		local p1 = Main.CreatePage({ Page_Name = "Farming", Page_Title = "Cấp, nguyên liệu, thông thạo" })
		local s1 = p1.CreateSection("Auto Farm")
		s1.CreateDropdown({ Title = "Chọn Chế Độ", List = { "Cấp", "Xương", "Katakuri", "Gần nhất" }, Default = "Cấp" }, function() end)
		s1.CreateToggle({ Title = "Tự Động Farm", Default = false }, function() end)
		s1.CreateSlider({ Title = "Phạm Vi Aura", Min = 100, Max = 1500, Default = 600 }, function() end)
		local p2 = Main.CreatePage({ Page_Name = "Shop", Page_Title = "Cửa hàng & vật phẩm" })
		local s2 = p2.CreateSection("Misc Shop")
		s2.CreateButton({ Title = "Redeem Code" }, function()
			UILib.CreateNoti({ Title = "QHuy Hub", Desc = "Đã chạy thử nút thành công.", ShowTime = 3 })
		end)
		Main.CreatePage({ Page_Name = "Sea Event", Page_Title = "Sự kiện biển và đảo" })
		Main.CreatePage({ Page_Name = "Setting", Page_Title = "Cấu hình hệ thống" })
	end
end)

return UILib
