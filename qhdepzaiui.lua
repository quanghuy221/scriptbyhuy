--// QHUY HUB - MODERN OBSIDIAN UI LIBRARY (NO EMOJI • NO CAR • DYNAMIC ISLAND • BUG-FREE)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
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
env.UIToggled = true
env.ReadyForGuiLoaded = false

------------------------------------------------------------------------
-- CẤU HÌNH GIAO DIỆN & ANIMATION (CHỈNH LIVE TRONG UI SETTINGS)
------------------------------------------------------------------------
local Config = {
	AccentColor = Color3.fromRGB(225, 45, 78),
	BgColor = Color3.fromRGB(11, 12, 16),
	SidebarColor = Color3.fromRGB(15, 16, 22),
	CardColor = Color3.fromRGB(20, 22, 29),
	ElementColor = Color3.fromRGB(27, 29, 38),
	ElementHover = Color3.fromRGB(35, 38, 49),
	StrokeColor = Color3.fromRGB(44, 47, 60),
	TextMain = Color3.fromRGB(242, 244, 248),
	TextMuted = Color3.fromRGB(142, 147, 164),

	MainRadius = 16,
	CardRadius = 12,
	BgTransparency = 0.04,
	CardTransparency = 0.08,
	UIScale = 1.0,

	AnimSpeed = 1.0,
	AnimStyle = Enum.EasingStyle.Quint,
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
	["Background 3 Color"] = Config.ElementHover,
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
	["Slider Line Color"] = Color3.fromRGB(54, 58, 72),
	["Slider Highlight Color"] = Config.AccentColor,
	["Tween Animation 1 Speed"] = 0.2,
	["Tween Animation 2 Speed"] = 0.22,
	["Tween Animation 3 Speed"] = 0.16,
	["Text Stroke Transparency"] = 0.85,
}

local LiveTheme = {
	Accents = {},       -- { {obj = Instance, prop = "BackgroundColor3"} }
	AccentStrokes = {}, -- { UIStroke }
	MainCorners = {},   -- { UICorner }
	CardCorners = {},   -- { UICorner }
	CardFrames = {},    -- { Frame }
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

local function tween(obj, baseTime, props, style, dir)
	if not obj or not obj.Parent then
		return nil
	end
	local duration = math.max(0.04, (baseTime or 0.2) / math.max(Config.AnimSpeed, 0.2))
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

local function makeDraggable(dragHandle, targetFrame, onClickCallback)
	local dragging = false
	local dragStart, startPos
	local moved = false

	dragHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			moved = false
			dragStart = input.Position
			startPos = targetFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					if not moved and onClickCallback then
						onClickCallback()
					end
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			if delta.Magnitude > 5 then
				moved = true
			end
			targetFrame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

------------------------------------------------------------------------
-- VECTOR ICONS TỰ VẼ (KHÔNG EMOJI)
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

local function drawChevronIcon(parent, zIndex, color)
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
		Rotation = 40,
		BackgroundColor3 = color or Config.TextMuted,
		BorderSizePixel = 0,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, top)
	local bot = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 2),
		Size = UDim2.new(0, 6, 0, 1.8),
		Rotation = -40,
		BackgroundColor3 = color or Config.TextMuted,
		BorderSizePixel = 0,
		ZIndex = zIndex,
	}, holder)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, bot)
	return holder
end

local function drawSlidersIcon(parent, zIndex, color)
	local holder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 14, 0, 12),
		BackgroundTransparency = 1,
		ZIndex = zIndex,
	}, parent)
	local offsets = { { y = 2, x = 3 }, { y = 6, x = 9 }, { y = 10, x = 5 } }
	for _, info in ipairs(offsets) do
		local line = create("Frame", {
			Position = UDim2.new(0, 0, 0, info.y),
			Size = UDim2.new(1, 0, 0, 1.5),
			BackgroundColor3 = color or Config.TextMuted,
			BorderSizePixel = 0,
			ZIndex = zIndex,
		}, holder)
		local dot = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0, info.x, 0.5, 0),
			Size = UDim2.new(0, 4, 0, 4),
			BackgroundColor3 = color or Config.TextMain,
			BorderSizePixel = 0,
			ZIndex = zIndex + 1,
		}, line)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
	end
	return holder
end

------------------------------------------------------------------------
-- LIBRARY CORE & REGISTER OPTION
------------------------------------------------------------------------
local UILib = {}
UILib.Options = UILib.Options or {}
UILib._TitleMap = UILib._TitleMap or {}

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
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = true,
}, GuiParent)

local NotiGui = create("ScreenGui", {
	Name = "Nousigi Hub Notification",
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = true,
}, GuiParent)

local BtnGui = create("ScreenGui", {
	Name = "Nousigi Hub Btn",
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Enabled = true,
}, GuiParent)

------------------------------------------------------------------------
-- DYNAMIC ISLAND (GIỮ NGUYÊN Ở ĐỈNH MÀN HÌNH, KHÔNG EMOJI)
------------------------------------------------------------------------
local IslandBtn = create("TextButton", {
	Name = "DynamicIsland",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 10),
	Size = UDim2.new(0, 134, 0, 30),
	BackgroundColor3 = Color3.fromRGB(6, 6, 9),
	Text = "",
	AutoButtonColor = false,
	ClipsDescendants = true,
	ZIndex = 100,
}, NotiGui)
create("UICorner", { CornerRadius = UDim.new(0, 20) }, IslandBtn)
addStroke(IslandBtn, Color3.fromRGB(38, 40, 50), 1, 0.15)

local IslandIdleBar = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 46, 0, 4),
	BackgroundColor3 = Color3.fromRGB(48, 50, 62),
	BorderSizePixel = 0,
	ZIndex = 101,
}, IslandBtn)
create("UICorner", { CornerRadius = UDim.new(1, 0) }, IslandIdleBar)

local IslandContent = create("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Visible = false,
	ZIndex = 102,
}, IslandBtn)

local IslandBadgeBox = create("Frame", {
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0, 12, 0.5, 0),
	Size = UDim2.new(0, 38, 0, 38),
	BackgroundColor3 = Color3.fromRGB(22, 24, 32),
	ZIndex = 103,
}, IslandContent)
create("UICorner", { CornerRadius = UDim.new(0, 10) }, IslandBadgeBox)

local IslandBadgeDot = create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "QH",
	Font = Enum.Font.GothamBlack,
	TextSize = 14,
	ZIndex = 104,
}, IslandBadgeBox)
registerAccent(IslandBadgeDot, "TextColor3")

local IslandTitle = create("TextLabel", {
	Position = UDim2.new(0, 60, 0, 12),
	Size = UDim2.new(1, -145, 0, 18),
	BackgroundTransparency = 1,
	Text = "QHuy Hub",
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	TextColor3 = Color3.new(1, 1, 1),
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	ZIndex = 103,
}, IslandContent)

local IslandDesc = create("TextLabel", {
	Position = UDim2.new(0, 60, 0, 33),
	Size = UDim2.new(1, -74, 0, 20),
	BackgroundTransparency = 1,
	Text = "Chưa bật chức năng nào.",
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextColor3 = Color3.fromRGB(170, 175, 190),
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	ZIndex = 103,
}, IslandContent)

local IslandCountLbl = create("TextLabel", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -14, 0, 13),
	Size = UDim2.new(0, 88, 0, 16),
	BackgroundTransparency = 1,
	Text = "0 đang bật",
	Font = Enum.Font.GothamMedium,
	TextSize = 11,
	TextColor3 = Color3.fromRGB(150, 155, 170),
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
	IslandTitle.Text = title or ("QHuy Hub • " .. count .. " bật")
	IslandDesc.Text = desc or (count == 0 and "Chưa bật chức năng nào." or ("Đang chạy " .. count .. " chức năng"))
	IslandCountLbl.Text = count .. " đang bật"

	IslandIdleBar.Visible = false
	IslandContent.Visible = true

	if compactMode then
		IslandDesc.Visible = false
		IslandCountLbl.Visible = false
		IslandBadgeBox.Size = UDim2.new(0, 24, 0, 24)
		IslandBadgeBox.Position = UDim2.new(0, 9, 0.5, 0)
		IslandBadgeDot.TextSize = 10
		IslandTitle.Position = UDim2.new(0, 40, 0.5, -9)
		IslandTitle.Size = UDim2.new(1, -50, 0, 18)
		tween(IslandBtn, 0.32, { Size = UDim2.new(0, 225, 0, 36) }, Enum.EasingStyle.Back)
	else
		IslandDesc.Visible = true
		IslandCountLbl.Visible = true
		IslandBadgeBox.Size = UDim2.new(0, 38, 0, 38)
		IslandBadgeBox.Position = UDim2.new(0, 12, 0.5, 0)
		IslandBadgeDot.TextSize = 14
		IslandTitle.Position = UDim2.new(0, 60, 0, 12)
		IslandTitle.Size = UDim2.new(1, -145, 0, 18)
		tween(IslandBtn, 0.35, { Size = UDim2.new(0, 420, 0, 68) }, Enum.EasingStyle.Back)
	end

	task.delay(duration or 2.6, function()
		if islandToken == myToken then
			IslandContent.Visible = false
			IslandIdleBar.Visible = true
			tween(IslandBtn, 0.32, { Size = UDim2.new(0, 134, 0, 30) }, Enum.EasingStyle.Quint)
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
	local txt = count == 0 and "Chưa bật chức năng nào." or ("Đang bật: " .. table.concat(names, ", "))
	showIsland("QHuy Hub • Trạng Thái", txt, false, 3.0)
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
-- ICON NỔI ĐỂ BẬT / TẮT UI (KÉO THẢ + CLICK BẬT/TẮT)
------------------------------------------------------------------------
local ToggleIconFrame = create("Frame", {
	Name = "QHuyToggleIcon",
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 18, 1, -18),
	Size = UDim2.new(0, 48, 0, 48),
	BackgroundColor3 = Color3.fromRGB(16, 17, 23),
	ZIndex = 90,
}, BtnGui)
create("UICorner", { CornerRadius = UDim.new(0, 14) }, ToggleIconFrame)
local IconStroke = addStroke(ToggleIconFrame, Config.AccentColor, 1.5, 0.25)
table.insert(LiveTheme.AccentStrokes, IconStroke)

local ToggleIconBtn = create("TextButton", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "",
	ZIndex = 91,
}, ToggleIconFrame)

local IconLabel = create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "QH",
	Font = Enum.Font.GothamBlack,
	TextSize = 18,
	TextColor3 = Color3.new(1, 1, 1),
	ZIndex = 92,
}, ToggleIconBtn)

local IconBar = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 1),
	Position = UDim2.new(0.5, 0, 1, -6),
	Size = UDim2.new(0, 20, 0, 3),
	BorderSizePixel = 0,
	ZIndex = 92,
}, ToggleIconBtn)
create("UICorner", { CornerRadius = UDim.new(1, 0) }, IconBar)
registerAccent(IconBar, "BackgroundColor3")

------------------------------------------------------------------------
-- API CHUNG BẬT / TẮT UI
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
-- CREATE MAIN (GIAO DIỆN QHUY HUB MỚI - MODERN SIDEBAR OBSIDIAN)
------------------------------------------------------------------------
function UILib.CreateMain(mainArgs)
	mainArgs = mainArgs or {}
	local subTitle = tostring(mainArgs.Desc or "Blox Fruits"):gsub("^%s*%-?%s*", "")
	if subTitle == "" then
		subTitle = "Blox Fruits"
	end

	-- Cửa sổ chính
	local MainWindow = create("Frame", {
		Name = "MainWindow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.52, 0),
		Size = UDim2.new(0, 740, 0, 470),
		BackgroundColor3 = Config.BgColor,
		BackgroundTransparency = Config.BgTransparency,
		ClipsDescendants = true,
		Visible = true,
		ZIndex = 10,
	}, MainGui)
	addCorner(MainWindow, Config.MainRadius, true)
	local MainStroke = addStroke(MainWindow, Config.StrokeColor, 1.3, 0)

	-- Viền nhấn nhẹ phía trên cửa sổ
	local TopAccentLine = create("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		ZIndex = 30,
	}, MainWindow)
	registerAccent(TopAccentLine, "BackgroundColor3")

	local MainUIScale = create("UIScale", { Scale = Config.UIScale }, MainWindow)

	local function updateResponsiveScale()
		local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local maxFit = math.min((vp.X - 24) / 740, (vp.Y - 60) / 470, 1)
		MainUIScale.Scale = math.clamp(maxFit * Config.UIScale, 0.52, 1.25)
	end
	if workspace.CurrentCamera then
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
	end
	updateResponsiveScale()

	--------------------------------------------------------------------
	-- TOP HEADER BAR
	--------------------------------------------------------------------
	local Header = create("Frame", {
		Name = "TopHeader",
		Size = UDim2.new(1, 0, 0, 50),
		BackgroundColor3 = Config.SidebarColor,
		BackgroundTransparency = 0.25,
		ZIndex = 20,
	}, MainWindow)

	create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Config.StrokeColor,
		BorderSizePixel = 0,
		ZIndex = 21,
	}, Header)

	-- Logo & Brand QHuy Hub
	local BrandLogo = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.new(0, 30, 0, 30),
		BorderSizePixel = 0,
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(0, 8) }, BrandLogo)
	registerAccent(BrandLogo, "BackgroundColor3")
	create("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "QH",
		Font = Enum.Font.GothamBlack,
		TextSize = 13,
		TextColor3 = Color3.new(1, 1, 1),
		ZIndex = 23,
	}, BrandLogo)

	local BrandTitle = create("TextLabel", {
		Position = UDim2.new(0, 52, 0, 8),
		Size = UDim2.new(0, 160, 0, 18),
		BackgroundTransparency = 1,
		Text = "QHuy Hub",
		Font = Enum.Font.GothamBlack,
		TextSize = 15,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 22,
	}, Header)

	local BrandSub = create("TextLabel", {
		Position = UDim2.new(0, 52, 0, 26),
		Size = UDim2.new(0, 160, 0, 14),
		BackgroundTransparency = 1,
		Text = subTitle,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 22,
	}, Header)
	registerAccent(BrandSub, "TextColor3")

	-- Thanh tìm kiếm chức năng ở Top Bar
	local SearchFrame = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -88, 0.5, 0),
		Size = UDim2.new(0, 240, 0, 30),
		BackgroundColor3 = Config.ElementColor,
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(0, 9) }, SearchFrame)
	local SearchStroke = addStroke(SearchFrame, Config.StrokeColor, 1, 0.25)

	local SearchIconHolder = create("Frame", {
		Position = UDim2.new(0, 6, 0, 0),
		Size = UDim2.new(0, 24, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 23,
	}, SearchFrame)
	drawSearchIcon(SearchIconHolder, 24, Config.TextMuted)

	local GlobalSearchBox = create("TextBox", {
		Position = UDim2.new(0, 32, 0, 0),
		Size = UDim2.new(1, -38, 1, 0),
		BackgroundTransparency = 1,
		PlaceholderText = "Search features...",
		PlaceholderColor3 = Config.TextMuted,
		Text = "",
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ZIndex = 23,
	}, SearchFrame)

	GlobalSearchBox.Focused:Connect(function()
		tween(SearchStroke, 0.15, { Color = Config.AccentColor, Transparency = 0 })
	end)
	GlobalSearchBox.FocusLost:Connect(function()
		tween(SearchStroke, 0.15, { Color = Config.StrokeColor, Transparency = 0.25 })
	end)

	-- Nút mở cài đặt UI ở góc trên phải
	local UISettingsBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -50, 0.5, 0),
		Size = UDim2.new(0, 30, 0, 30),
		BackgroundColor3 = Config.ElementColor,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(0, 9) }, UISettingsBtn)
	addStroke(UISettingsBtn, Config.StrokeColor, 1, 0.25)
	drawSlidersIcon(UISettingsBtn, 23, Config.TextMain)

	-- Nút Đóng (X) ở góc trên phải
	local CloseBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.new(0, 30, 0, 30),
		BackgroundColor3 = Config.ElementColor,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(0, 9) }, CloseBtn)
	addStroke(CloseBtn, Config.StrokeColor, 1, 0.25)
	drawCloseIcon(CloseBtn, 23, Config.TextMuted)

	makeDraggable(Header, MainWindow)

	--------------------------------------------------------------------
	-- THÂN GIAO DIỆN: LEFT SIDEBAR + RIGHT CONTENT AREA
	--------------------------------------------------------------------
	local Body = create("Frame", {
		Position = UDim2.new(0, 0, 0, 50),
		Size = UDim2.new(1, 0, 1, -72),
		BackgroundTransparency = 1,
		ZIndex = 15,
	}, MainWindow)

	local Sidebar = create("Frame", {
		Size = UDim2.new(0, 186, 1, 0),
		BackgroundColor3 = Config.SidebarColor,
		BackgroundTransparency = 0.25,
		ZIndex = 16,
	}, Body)

	create("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = Config.StrokeColor,
		BorderSizePixel = 0,
		ZIndex = 17,
	}, Sidebar)

	local TabScroll = create("ScrollingFrame", {
		Position = UDim2.new(0, 0, 0, 8),
		Size = UDim2.new(1, 0, 1, -16),
		BackgroundTransparency = 1,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = Config.AccentColor,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 17,
	}, Sidebar)
	create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 6) }, TabScroll)
	create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, TabScroll)

	local RightPanel = create("Frame", {
		Position = UDim2.new(0, 186, 0, 0),
		Size = UDim2.new(1, -186, 1, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 16,
	}, Body)

	-- Footer Bar
	local Footer = create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 22),
		BackgroundColor3 = Config.SidebarColor,
		BackgroundTransparency = 0.35,
		ZIndex = 20,
	}, MainWindow)
	create("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Config.StrokeColor,
		BorderSizePixel = 0,
		ZIndex = 21,
	}, Footer)

	create("TextLabel", {
		Position = UDim2.new(0, 14, 0, 0),
		Size = UDim2.new(0.55, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "QHuy Hub • Modern Edition",
		Font = Enum.Font.Code,
		TextSize = 10,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 21,
	}, Footer)

	local KeyHintLbl = create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 0),
		Size = UDim2.new(0.45, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "[LeftControl] Toggle UI",
		Font = Enum.Font.GothamMedium,
		TextSize = 10,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 21,
	}, Footer)

	--------------------------------------------------------------------
	-- QUẢN LÝ CHUYỂN TAB & TÌM KIẾM
	--------------------------------------------------------------------
	local AllTabs = {} -- { name, frame, btn, indicator, label, sections = { ... } }
	local currentTab = nil

	local function selectTab(tabData)
		if not tabData then
			return
		end
		currentTab = tabData
		for _, t in ipairs(AllTabs) do
			local active = (t == tabData)
			if active then
				t.frame.Visible = true
				t.frame.Position = UDim2.new(0, 0, 0, 10)
				tween(t.frame, 0.22, { Position = UDim2.new(0, 0, 0, 0) })
				tween(t.btn, 0.18, { BackgroundColor3 = Config.ElementColor, BackgroundTransparency = 0.05 })
				tween(t.indicator, 0.2, { Size = UDim2.new(0, 3, 0, 18), BackgroundTransparency = 0 })
				t.label.TextColor3 = Color3.new(1, 1, 1)
			else
				t.frame.Visible = false
				tween(t.btn, 0.18, { BackgroundColor3 = Config.ElementColor, BackgroundTransparency = 1 })
				tween(t.indicator, 0.18, { Size = UDim2.new(0, 3, 0, 0), BackgroundTransparency = 1 })
				t.label.TextColor3 = Config.TextMuted
			end
		end
	end

	local function applySearchFilter()
		local q = string.lower(GlobalSearchBox.Text)
		if not currentTab then
			return
		end
		for _, sec in ipairs(currentTab.sections) do
			if q == "" then
				sec.card.Visible = true
				for _, item in ipairs(sec.items) do
					item.frame.Visible = true
				end
			else
				local secHit = string.find(string.lower(sec.name), q, 1, true) ~= nil
				local anyItem = false
				for _, item in ipairs(sec.items) do
					local hit = secHit or (string.find(item.search, q, 1, true) ~= nil)
					item.frame.Visible = hit
					if hit then
						anyItem = true
					end
				end
				sec.card.Visible = secHit or anyItem
			end
		end
	end

	GlobalSearchBox:GetPropertyChangedSignal("Text"):Connect(applySearchFilter)

	local function createTabObject(tabName, tabTitle, orderOverride)
		local btn = create("TextButton", {
			Name = tabName .. "_TabBtn",
			LayoutOrder = orderOverride or (#AllTabs + 1),
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundColor3 = Config.ElementColor,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 18,
		}, TabScroll)
		create("UICorner", { CornerRadius = UDim.new(0, 9) }, btn)

		local indicator = create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 4, 0.5, 0),
			Size = UDim2.new(0, 3, 0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 19,
		}, btn)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, indicator)
		registerAccent(indicator, "BackgroundColor3")

		local lbl = create("TextLabel", {
			Position = UDim2.new(0, 14, 0, 0),
			Size = UDim2.new(1, -20, 1, 0),
			BackgroundTransparency = 1,
			Text = tabName,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = Config.TextMuted,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 19,
		}, btn)

		local pageFrame = create("Frame", {
			Name = tabName .. "_Page",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 17,
		}, RightPanel)

		create("TextLabel", {
			Position = UDim2.new(0, 16, 0, 10),
			Size = UDim2.new(1, -32, 0, 22),
			BackgroundTransparency = 1,
			Text = tabTitle,
			Font = Enum.Font.GothamBlack,
			TextSize = 16,
			TextColor3 = Config.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 18,
		}, pageFrame)

		local scroll = create("ScrollingFrame", {
			Name = "PageList",
			Position = UDim2.new(0, 12, 0, 38),
			Size = UDim2.new(1, -24, 1, -46),
			BackgroundTransparency = 1,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = Config.AccentColor,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 18,
		}, pageFrame)
		create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 6) }, scroll)
		create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)

		local tabData = {
			name = tabName,
			title = tabTitle,
			btn = btn,
			indicator = indicator,
			label = lbl,
			frame = pageFrame,
			scroll = scroll,
			sections = {},
		}
		table.insert(AllTabs, tabData)

		btn.MouseEnter:Connect(function()
			if currentTab ~= tabData then
				tween(btn, 0.14, { BackgroundTransparency = 0.55 })
			end
		end)
		btn.MouseLeave:Connect(function()
			if currentTab ~= tabData then
				tween(btn, 0.14, { BackgroundTransparency = 1 })
			end
		end)
		btn.MouseButton1Click:Connect(function()
			selectTab(tabData)
			applySearchFilter()
		end)

		return tabData
	end

	------------------------------------------------------------------------
	-- WIDGET BUILDERS (TOGGLE, BUTTON, LABEL, DROPDOWN, BIND, BOX, SLIDER)
	------------------------------------------------------------------------
	local function makeSectionCard(tabData, secTitle, customColor)
		local secCard = registerCard(create("Frame", {
			Name = secTitle .. "_Dot",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			ZIndex = 19,
		}, tabData.scroll))
		addCorner(secCard, Config.CardRadius)
		addStroke(secCard, Config.StrokeColor, 1, 0.2)
		create("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, secCard)
		create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, secCard)

		local topSec = create("Frame", {
			Name = "Topsec",
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			ZIndex = 20,
		}, secCard)

		local secLbl = create("TextLabel", {
			Name = "Sectiontitle",
			Size = UDim2.new(1, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = secTitle,
			Font = Enum.Font.GothamBlack,
			TextSize = 13,
			TextColor3 = customColor or Config.AccentColor,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 21,
		}, topSec)
		if not customColor then
			registerAccent(secLbl, "TextColor3")
		end

		local secLine = create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundTransparency = 0.65,
			BorderSizePixel = 0,
			ZIndex = 21,
		}, topSec)
		if not customColor then
			registerAccent(secLine, "BackgroundColor3")
		else
			secLine.BackgroundColor3 = customColor
		end

		local secData = { name = secTitle, card = secCard, items = {} }
		table.insert(tabData.sections, secData)

		local function trackItem(frame, searchStr)
			table.insert(secData.items, { frame = frame, search = string.lower(tostring(searchStr or "")) })
		end

		return secCard, trackItem
	end

	local function buildToggle(parent, arg, callback, trackIsland)
		local title = tostring(arg.Title or "Toggle")
		local desc = arg.Desc
		local state = (arg.Default == true)
		local fn = callback or function() end

		local row = create("Frame", {
			Name = title .. "_Toggle",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Config.ElementColor,
			BackgroundTransparency = 0.45,
			ZIndex = 20,
		}, parent)
		create("UICorner", { CornerRadius = UDim.new(0, 9) }, row)
		create("UIPadding", { PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, row)

		local inner = create("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 20,
		}, row)

		local titleLbl = create("TextLabel", {
			Name = "TextColor",
			Position = UDim2.new(0, 0, 0, 1),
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
				Position = UDim2.new(0, 0, 0, 20),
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
			Size = UDim2.new(0, 42, 0, 22),
			BackgroundColor3 = state and Config.AccentColor or Color3.fromRGB(48, 51, 64),
			Text = "",
			AutoButtonColor = false,
			ZIndex = 21,
		}, inner)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, switch)

		local knob = create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
			Size = UDim2.new(0, 16, 0, 16),
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 22,
		}, switch)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

		local function applyState(val, notify)
			state = val and true or false
			if trackIsland then
				activeToggles[title] = state or nil
			end
			tween(switch, 0.18, { BackgroundColor3 = state and Config.AccentColor or Color3.fromRGB(48, 51, 64) })
			tween(knob, 0.2, { Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }, Enum.EasingStyle.Back)
			if notify and trackIsland then
				showIsland(title, state and "Đã bật" or "Đã tắt", true, 1.8)
			end
			task.spawn(fn, state)
		end

		if state and trackIsland then
			activeToggles[title] = true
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

	local function buildDropdown(parent, arg, callback)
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
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundColor3 = Config.ElementColor,
			BackgroundTransparency = 0.25,
			ClipsDescendants = true,
			ZIndex = 20,
		}, parent)
		create("UICorner", { CornerRadius = UDim.new(0, 9) }, wrapper)
		addStroke(wrapper, Config.StrokeColor, 1, 0.35)

		local headerBtn = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 34),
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
		drawChevronIcon(arrowBox, 22, Config.TextMuted)

		local listHolder = create("Frame", {
			Position = UDim2.new(0, 6, 0, 36),
			Size = UDim2.new(1, -12, 0, 162),
			BackgroundColor3 = Config.SidebarColor,
			ZIndex = 21,
		}, wrapper)
		create("UICorner", { CornerRadius = UDim.new(0, 8) }, listHolder)
		addStroke(listHolder, Config.StrokeColor, 1, 0.25)

		local ddSearchInput = nil
		local scrollTop = 4
		if useSearch and not isSliderDD then
			scrollTop = 34
			ddSearchInput = create("TextBox", {
				Position = UDim2.new(0, 6, 0, 5),
				Size = UDim2.new(1, -12, 0, 24),
				BackgroundColor3 = Config.ElementColor,
				PlaceholderText = "Search...",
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

		local function updateHeader(txt)
			valLbl.Text = tostring(txt or "")
		end

		if isPriority then
			updateHeader(#priorityList > 0 and table.concat(priorityList, " > ") or "None")
		elseif isMulti or isSliderDD then
			updateHeader("Select")
		elseif typeof(default) == "string" then
			updateHeader(default)
			task.spawn(fn, default)
		else
			updateHeader("None")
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
						Size = UDim2.new(1, -4, 0, 25),
						BackgroundColor3 = on and Color3.fromRGB(45, 22, 30) or Config.ElementColor,
						BackgroundTransparency = on and 0 or 0.45,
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
						BackgroundColor3 = on and Config.AccentColor or Color3.fromRGB(60, 64, 78),
						BorderSizePixel = 0,
						ZIndex = 24,
					}, itemBtn)
					create("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)

					itemBtn.MouseButton1Click:Connect(function()
						on = not on
						list[k] = on
						itemBtn.BackgroundColor3 = on and Color3.fromRGB(45, 22, 30) or Config.ElementColor
						itemBtn.BackgroundTransparency = on and 0 or 0.45
						dot.BackgroundColor3 = on and Config.AccentColor or Color3.fromRGB(60, 64, 78)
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
						Size = UDim2.new(1, -4, 0, 42),
						BackgroundColor3 = Config.ElementColor,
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
						Position = UDim2.new(0, 8, 0, 26),
						Size = UDim2.new(1, -16, 0, 6),
						BackgroundColor3 = Color3.fromRGB(45, 48, 60),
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

					subSliders[k] = { Set = setSub }
				end
			else
				for _, opt in sp(list) do
					if typeof(opt) == "string" then
						local orderIdx = isPriority and table.find(priorityList, opt) or nil
						local isSel = isPriority and (orderIdx ~= nil) or (selectedVal == opt)
						local itemBtn = create("TextButton", {
							Name = string.lower(opt),
							LayoutOrder = orderIdx or (isSel and 0 or 999),
							Size = UDim2.new(1, -4, 0, 25),
							BackgroundColor3 = isSel and Color3.fromRGB(45, 22, 30) or Config.ElementColor,
							BackgroundTransparency = isSel and 0 or 0.45,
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
							TextColor3 = isSel and Color3.new(1, 1, 1) or Config.TextMuted,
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
								updateHeader(#priorityList > 0 and table.concat(priorityList, " > ") or "None")
								rebuildItems()
								task.spawn(fn, priorityList)
							else
								selectedVal = opt
								updateHeader(opt)
								expanded = false
								tween(wrapper, 0.2, { Size = UDim2.new(1, 0, 0, 34) })
								tween(arrowBox, 0.18, { Rotation = 0 })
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
			tween(wrapper, 0.22, { Size = UDim2.new(1, 0, 0, expanded and 204 or 34) })
			tween(arrowBox, 0.18, { Rotation = expanded and 90 or 0 })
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
					updateHeader(#txt > 0 and table.concat(txt, " > ") or "None")
				else
					updateHeader(txt or "")
				end
			end,
			SetValue = function(a, b)
				local v = unwrap(a, b)
				if isPriority and typeof(v) == "table" then
					priorityList = shallowClone(v)
					updateHeader(#priorityList > 0 and table.concat(priorityList, " > ") or "None")
					rebuildItems()
				elseif typeof(v) == "string" then
					selectedVal = v
					updateHeader(v)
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
					updateHeader("None")
					expanded = false
					tween(wrapper, 0.2, { Size = UDim2.new(1, 0, 0, 34) })
					tween(arrowBox, 0.18, { Rotation = 0 })
					rebuildItems()
				end
			end,
		}, wrapper
	end

	local function buildSlider(parent, arg, callback)
		local title = tostring(arg.Title or "Slider")
		local minV = tonumber(arg.Min) or 0
		local maxV = tonumber(arg.Max) or 100
		local precise = arg.Precise or false
		local val = math.clamp(tonumber(arg.Default) or minV, minV, maxV)
		local fn = callback or function() end

		local holder = create("Frame", {
			Name = title .. "_Slider",
			Size = UDim2.new(1, 0, 0, arg.Desc and 62 or 48),
			BackgroundColor3 = Config.ElementColor,
			BackgroundTransparency = 0.45,
			ZIndex = 20,
		}, parent)
		create("UICorner", { CornerRadius = UDim.new(0, 9) }, holder)
		create("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, holder)

		local titleLbl = create("TextLabel", {
			Name = "TextColor",
			Size = UDim2.new(0.68, 0, 0, 16),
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
			Size = UDim2.new(0.3, 0, 0, 16),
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
				Position = UDim2.new(0, 0, 0, 17),
				Size = UDim2.new(1, 0, 0, 12),
				BackgroundTransparency = 1,
				Text = tostring(arg.Desc),
				Font = Enum.Font.Gotham,
				TextSize = 10,
				TextColor3 = Config.TextMuted,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 21,
			}, holder)
		end

		local trackY = arg.Desc and 36 or 24
		local track = create("TextButton", {
			Position = UDim2.new(0, 0, 0, trackY),
			Size = UDim2.new(1, 0, 0, 6),
			BackgroundColor3 = Color3.fromRGB(45, 48, 60),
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
			Size = UDim2.new(0, 12, 0, 12),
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
				local rel = math.clamp((inp.Position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
				setValue(minV + (maxV - minV) * rel, true)
			end
		end)
		UserInputService.InputEnded:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				dragging = false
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

	------------------------------------------------------------------------
	-- TAB CÀI ĐẶT UI & ANIMATION (CHỈNH MÀU, TRONG SUỐT, BO GÓC, ANIMATION)
	------------------------------------------------------------------------
	local uiSettingsTab = createTabObject("UI Settings", "UI & Animation Settings", 999)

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
	end

	local secAppearance = makeSectionCard(uiSettingsTab, "Theme & Transparency")
	local accentPresets = {
		["Crimson Red"] = Color3.fromRGB(225, 45, 78),
		["Electric Blue"] = Color3.fromRGB(59, 130, 246),
		["Royal Purple"] = Color3.fromRGB(168, 85, 247),
		["Emerald Green"] = Color3.fromRGB(16, 185, 129),
		["Amber Gold"] = Color3.fromRGB(245, 158, 11),
	}
	buildDropdown(secAppearance, {
		Title = "Accent Color",
		List = { "Crimson Red", "Electric Blue", "Royal Purple", "Emerald Green", "Amber Gold" },
		Default = "Crimson Red",
	}, function(opt)
		if accentPresets[opt] then
			applyAccentLive(accentPresets[opt])
		end
	end)

	buildSlider(secAppearance, { Title = "Background Transparency", Min = 0, Max = 0.75, Default = Config.BgTransparency, Precise = true }, function(v)
		Config.BgTransparency = v
		MainWindow.BackgroundTransparency = v
	end)

	buildSlider(secAppearance, { Title = "Card Transparency", Min = 0, Max = 0.75, Default = Config.CardTransparency, Precise = true }, function(v)
		Config.CardTransparency = v
		for _, cf in ipairs(LiveTheme.CardFrames) do
			if cf and cf.Parent then
				cf.BackgroundTransparency = v
			end
		end
	end)

	buildSlider(secAppearance, { Title = "Window Corner Radius", Min = 4, Max = 28, Default = Config.MainRadius }, function(v)
		Config.MainRadius = v
		for _, c in ipairs(LiveTheme.MainCorners) do
			c.CornerRadius = UDim.new(0, v)
		end
	end)

	buildSlider(secAppearance, { Title = "Card Corner Radius", Min = 4, Max = 20, Default = Config.CardRadius }, function(v)
		Config.CardRadius = v
		for _, c in ipairs(LiveTheme.CardCorners) do
			c.CornerRadius = UDim.new(0, v)
		end
	end)

	buildSlider(secAppearance, { Title = "UI Scale", Min = 0.7, Max = 1.25, Default = 1.0, Precise = true }, function(v)
		Config.UIScale = v
		updateResponsiveScale()
	end)

	local secAnim = makeSectionCard(uiSettingsTab, "Animation & Controls")
	buildSlider(secAnim, { Title = "Animation Speed", Desc = "1.0 = Normal | 2.0 = Fast", Min = 0.5, Max = 2.0, Default = 1.0, Precise = true }, function(v)
		Config.AnimSpeed = v
	end)

	local easingMap = {
		["Quint"] = Enum.EasingStyle.Quint,
		["Back"] = Enum.EasingStyle.Back,
		["Exponential"] = Enum.EasingStyle.Exponential,
		["Sine"] = Enum.EasingStyle.Sine,
	}
	buildDropdown(secAnim, {
		Title = "Easing Style",
		List = { "Quint", "Back", "Exponential", "Sine" },
		Default = "Quint",
	}, function(opt)
		Config.AnimStyle = easingMap[opt] or Enum.EasingStyle.Quint
	end)

	buildToggle(secAnim, { Title = "Enable Dynamic Island", Default = true }, function(s)
		Config.EnableIsland = s
		IslandBtn.Visible = s
	end, false)

	local keyOptions = {
		["LeftControl"] = Enum.KeyCode.LeftControl,
		["RightControl"] = Enum.KeyCode.RightControl,
		["RightShift"] = Enum.KeyCode.RightShift,
		["Insert"] = Enum.KeyCode.Insert,
	}
	buildDropdown(secAnim, {
		Title = "Toggle Keybind",
		List = { "LeftControl", "RightControl", "RightShift", "Insert" },
		Default = "LeftControl",
	}, function(opt)
		Config.ToggleKey = keyOptions[opt] or Enum.KeyCode.LeftControl
		KeyHintLbl.Text = "[" .. opt .. "] Toggle UI"
	end)

	UISettingsBtn.MouseButton1Click:Connect(function()
		selectTab(uiSettingsTab)
		applySearchFilter()
	end)

	------------------------------------------------------------------------
	-- LOGIC BẬT / TẮT UI CHỐNG RACE CONDITION & CHỐNG XUNG ĐỘT CTRL
	------------------------------------------------------------------------
	local toggleToken = 0
	local isOpen = true

	local function setHubOpen(open)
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
			MainUIScale.Scale = targetScale * 0.9
			tween(MainUIScale, 0.26, { Scale = targetScale }, Enum.EasingStyle.Back)
			tween(MainWindow, 0.22, { BackgroundTransparency = Config.BgTransparency })
		else
			local prevScale = MainUIScale.Scale
			tween(MainUIScale, 0.2, { Scale = prevScale * 0.9 }, Enum.EasingStyle.Quint)
			local t = tween(MainWindow, 0.18, { BackgroundTransparency = 1 })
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

	makeDraggable(ToggleIconBtn, ToggleIconFrame, function()
		setHubOpen(not isOpen)
	end)

	-- 1 listener duy nhất cho LeftControl (không trùng với CreateBind("Toggle GUI"))
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end
		if input.KeyCode == Config.ToggleKey then
			setHubOpen(not isOpen)
		end
	end)

	-- Hiệu ứng mở lần đầu mượt mà
	MainWindow.BackgroundTransparency = 1
	local startTargetScale = MainUIScale.Scale
	MainUIScale.Scale = startTargetScale * 0.9
	tween(MainUIScale, 0.32, { Scale = startTargetScale }, Enum.EasingStyle.Back)
	tween(MainWindow, 0.28, { BackgroundTransparency = Config.BgTransparency })

	env.ReadyForGuiLoaded = true

	------------------------------------------------------------------------
	-- API TRẢ VỀ: CreatePage -> CreateSection -> Widgets
	------------------------------------------------------------------------
	local userTabCount = 0

	return {
		CreatePage = function(pageArg)
			pageArg = pageArg or {}
			local pName = tostring(pageArg.Page_Name or ("Page " .. (userTabCount + 1)))
			local pTitle = tostring(pageArg.Page_Title or pName)
			userTabCount += 1

			local tabData = createTabObject(pName, pTitle, userTabCount)
			if userTabCount == 1 then
				selectTab(tabData)
			end

			return {
				CreateSection = function(secTitle, _collapsible, _gap, customColor)
					secTitle = tostring(secTitle or "Section")
					local secCard, trackItem = makeSectionCard(tabData, secTitle, customColor)

					return {
						CreateToggle = function(arg6, arg7)
							arg6 = arg6 or {}
							local cb = arg7 or function() end
							local fnObj, row = buildToggle(secCard, arg6, cb, true)
							trackItem(row, tostring(arg6.Title or "") .. " " .. tostring(arg6.Desc or ""))
							arg6.FunctionCreate = fnObj
							arg6.Page_Name = pName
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
								Size = UDim2.new(1, 0, 0, 34),
								BackgroundColor3 = Config.ElementColor,
								BackgroundTransparency = 0.25,
								Text = "",
								AutoButtonColor = false,
								ClipsDescendants = true,
								ZIndex = 20,
							}, secCard)
							create("UICorner", { CornerRadius = UDim.new(0, 9) }, btnRow)
							local bSt = addStroke(btnRow, Config.StrokeColor, 1, 0.3)

							local tLbl = create("TextLabel", {
								Name = "TextColor",
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(1, -44, 1, 0),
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
								Position = UDim2.new(1, -10, 0.5, 0),
								Size = UDim2.new(0, 14, 0, 14),
								BackgroundTransparency = 1,
								ZIndex = 21,
							}, btnRow)
							drawChevronIcon(chevHolder, 22, Config.AccentColor)

							btnRow.MouseEnter:Connect(function()
								tween(btnRow, 0.14, { BackgroundColor3 = Config.ElementHover })
								tween(bSt, 0.14, { Color = Config.AccentColor, Transparency = 0.1 })
							end)
							btnRow.MouseLeave:Connect(function()
								tween(btnRow, 0.14, { BackgroundColor3 = Config.ElementColor })
								tween(bSt, 0.14, { Color = Config.StrokeColor, Transparency = 0.3 })
							end)
							btnRow.MouseButton1Click:Connect(function()
								local ripple = create("Frame", {
									AnchorPoint = Vector2.new(0.5, 0.5),
									Position = UDim2.new(0.5, 0, 0.5, 0),
									Size = UDim2.new(0, 0, 0, 0),
									BackgroundColor3 = Config.AccentColor,
									BackgroundTransparency = 0.65,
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
							arg6.Page_Name = pName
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
								BackgroundColor3 = arg6.Color or Config.ElementColor,
								BackgroundTransparency = arg6.Invisible and 1 or 0.45,
								ZIndex = 20,
							}, secCard)
							create("UICorner", { CornerRadius = UDim.new(0, 9) }, lHolder)
							local lSt = addStroke(lHolder, Config.StrokeColor, 1, arg6.Invisible and 1 or 0.45)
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
									tween(lSt, 0.25, { Color = unwrap(a, b) or Config.AccentColor, Transparency = 0.1 })
								end,
							}
							arg6.Page_Name = pName
							arg6.Section_Name = secTitle
							arg6.TextLabel = true
							arg6.FunctionCreate = fnObj
							UILib:RegisterOption(arg6, function() end)
							return fnObj
						end,

						CreateDropdown = function(arg6, arg7)
							arg6 = arg6 or {}
							local cb = arg7 or function() end
							local fnObj, ddFrame = buildDropdown(secCard, arg6, cb)
							trackItem(ddFrame, tostring(arg6.Title or ""))
							arg6.FunctionCreate = fnObj
							arg6.Page_Name = pName
							arg6.Section_Name = secTitle
							UILib:RegisterOption(arg6, cb)
							return fnObj
						end,

						CreateBind = function(arg6, arg7)
							arg6 = arg6 or {}
							local bTitle = tostring(arg6.Title or "Keybind")
							local curKey = arg6.Default or arg6.Key or Enum.KeyCode.LeftControl
							local cb = arg7 or function() end

							-- Nếu là "Toggle GUI" mặc định, đồng bộ trực tiếp với nút Toggle chính của thư viện để KHÔNG bị bấm 1 lần chạy 2 lần!
							local isMainToggleBind = (bTitle == "Toggle GUI")

							local row = create("Frame", {
								Name = bTitle .. "_Bind",
								Size = UDim2.new(1, 0, 0, 34),
								BackgroundColor3 = Config.ElementColor,
								BackgroundTransparency = 0.45,
								ZIndex = 20,
							}, secCard)
							create("UICorner", { CornerRadius = UDim.new(0, 9) }, row)
							create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, row)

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
								Size = UDim2.new(0, 110, 0, 24),
								BackgroundColor3 = Config.SidebarColor,
								Text = tostring(curKey):gsub("Enum%.KeyCode%.", ""):gsub("Enum%.UserInputType%.", ""),
								Font = Enum.Font.GothamBold,
								TextSize = 11,
								TextColor3 = Config.TextMain,
								AutoButtonColor = false,
								ZIndex = 21,
							}, row)
							create("UICorner", { CornerRadius = UDim.new(0, 7) }, keyBtn)
							addStroke(keyBtn, Config.StrokeColor, 1, 0.25)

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
												KeyHintLbl.Text = "[" .. keyBtn.Text .. "] Toggle UI"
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
												KeyHintLbl.Text = "[" .. kName .. "] Toggle UI"
											end
										end)
										conn:Disconnect()
									end
								end)
							end)

							if not isMainToggleBind then
								UserInputService.InputBegan:Connect(function(inp, gp)
									if gp then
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
								Size = UDim2.new(1, 0, 0, 58),
								BackgroundColor3 = Config.ElementColor,
								BackgroundTransparency = 0.45,
								ZIndex = 20,
							}, secCard)
							create("UICorner", { CornerRadius = UDim.new(0, 9) }, holder)
							create("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, holder)

							create("TextLabel", {
								Name = "TextColor",
								Size = UDim2.new(1, 0, 0, 16),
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
								Position = UDim2.new(0, 0, 0, 20),
								Size = UDim2.new(1, 0, 0, 26),
								BackgroundColor3 = Config.SidebarColor,
								ZIndex = 21,
							}, holder)
							create("UICorner", { CornerRadius = UDim.new(0, 7) }, boxBg)
							local boxSt = addStroke(boxBg, Config.StrokeColor, 1, 0.25)

							local tb = create("TextBox", {
								Position = UDim2.new(0, 8, 0, 0),
								Size = UDim2.new(1, -16, 1, 0),
								BackgroundTransparency = 1,
								PlaceholderText = placeholder,
								PlaceholderColor3 = Config.TextMuted,
								Text = (arg6.Default and type(arg6.Default) == "string") and arg6.Default or "",
								Font = Enum.Font.Gotham,
								TextSize = 11,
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
								tween(boxSt, 0.15, { Color = Config.StrokeColor, Transparency = 0.25 })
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
								Page_Name = pName,
								Section_Name = secTitle,
								FunctionCreate = fnObj,
							}, cb)
							return fnObj
						end,

						CreateSlider = function(arg6, arg7)
							arg6 = arg6 or {}
							local cb = arg7 or function() end
							local fnObj, slFrame = buildSlider(secCard, arg6, cb)
							trackItem(slFrame, tostring(arg6.Title or ""))
							UILib:RegisterOption({
								Title = arg6.Title,
								Default = tonumber(arg6.Default) or tonumber(arg6.Min) or 0,
								Slider = true,
								Min = tonumber(arg6.Min) or 0,
								Max = tonumber(arg6.Max) or 100,
								Precise = arg6.Precise or false,
								Page_Name = pName,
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

UILib.CreateNoti({
	Title = "QHuy Hub",
	Desc = "UI loaded successfully. Press LeftControl or click QH icon to toggle.",
	ShowTime = 5,
}, true)

return UILib
