--// NIGHT HUB - NIGHT Z SERIES UI LIBRARY (100% VIDEO REPLICA + FULL API COMPATIBLE)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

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
		local canRead = pcall(function()
			local _ = core:GetChildren()
		end)
		if canRead then
			return core
		end
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

-- Dọn UI cũ nếu chạy lại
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
-- THEME & CẤU HÌNH LIVE (ĐỒNG BỘ VỚI CÀI ĐẶT UI)
------------------------------------------------------------------------
local Config = {
	DeviceMode = "Strong", -- "Strong" (Siêu Xe 3D) | "Weak" (Banner)
	AccentColor = Color3.fromRGB(225, 29, 72), -- Đỏ Night Hub (#E11D48)
	BgColor = Color3.fromRGB(9, 9, 12),
	CardColor = Color3.fromRGB(18, 18, 24),
	CardHover = Color3.fromRGB(26, 24, 34),
	StrokeColor = Color3.fromRGB(38, 38, 46),
	TextMain = Color3.fromRGB(245, 245, 248),
	TextMuted = Color3.fromRGB(148, 152, 165),

	CornerRadius = 22,
	CardRadius = 14,
	BgTransparency = 0.03,
	CardTransparency = 0.06,
	UIScale = 1.0,

	AnimSpeed = 1.0,
	AnimStyle = Enum.EasingStyle.Quint,
	EnableIntro = true,
	EnableIsland = true,
	ToggleKey = Enum.KeyCode.LeftControl,
}

-- Giữ bảng UIColor cho các hàm ngoài đọc (ví dụ Getcolor / TopiTranslator)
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
	["Background 2 Color"] = Color3.fromRGB(24, 24, 32),
	["Background 3 Color"] = Color3.fromRGB(30, 30, 40),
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
	["Slider Line Color"] = Color3.fromRGB(50, 50, 62),
	["Slider Highlight Color"] = Config.AccentColor,
	["Tween Animation 1 Speed"] = 0.22,
	["Tween Animation 2 Speed"] = 0.24,
	["Tween Animation 3 Speed"] = 0.18,
	["Text Stroke Transparency"] = 0.85,
}

local LiveTheme = {
	Accents = {},       -- { {obj = Instance, prop = "BackgroundColor3"} }
	AccentStrokes = {}, -- { UIStroke }
	MainCorners = {},   -- { UICorner }
	CardCorners = {},   -- { UICorner }
	CardFrames = {},    -- { Frame }
	MainBg = nil,
	UIScaleObj = nil,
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
-- KHỞI TẠO LIBRARY TABLE (API TƯƠNG THÍCH 100%)
------------------------------------------------------------------------
local UILib = {}
UILib.Options = UILib.Options or {}
UILib._TitleMap = UILib._TitleMap or {}

function UILib.RegisterOption(selfOrArg, arg2, arg3)
	-- Hỗ trợ cả tbl3:RegisterOption(opt, cb) lẫn tbl3.RegisterOption(tbl3, opt, cb)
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
-- SCREENGUI CHUẨN TÊN ("Nousigi Hub GUI", "Nousigi Hub Notification", "Nousigi Hub Btn")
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
-- DYNAMIC ISLAND (MÉP TRÊN MÀN HÌNH GIỐNG 100% VIDEO)
------------------------------------------------------------------------
local IslandBtn = create("TextButton", {
	Name = "DynamicIsland",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 10),
	Size = UDim2.new(0, 134, 0, 32),
	BackgroundColor3 = Color3.fromRGB(4, 4, 6),
	Text = "",
	AutoButtonColor = false,
	ClipsDescendants = true,
	ZIndex = 100,
}, NotiGui)
create("UICorner", { CornerRadius = UDim.new(0, 22) }, IslandBtn)
addStroke(IslandBtn, Color3.fromRGB(36, 36, 44), 1, 0.2)

local IslandDot = create("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 40, 0, 5),
	BackgroundColor3 = Color3.fromRGB(34, 34, 42),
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
	BackgroundColor3 = Color3.fromRGB(22, 22, 28),
	ZIndex = 103,
}, IslandContent)
create("UICorner", { CornerRadius = UDim.new(0, 12) }, IslandIconBox)
local IslandIconText = create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "✦",
	Font = Enum.Font.GothamBold,
	TextSize = 20,
	TextColor3 = Color3.fromRGB(168, 85, 247),
	ZIndex = 104,
}, IslandIconBox)

local IslandTitle = create("TextLabel", {
	Position = UDim2.new(0, 68, 0, 14),
	Size = UDim2.new(1, -155, 0, 20),
	BackgroundTransparency = 1,
	Text = "Trạng Thái • 0",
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

local function showIsland(title, desc, compactMode, iconChar, iconColor, duration)
	if not Config.EnableIsland then
		return
	end
	islandToken += 1
	local myToken = islandToken

	local count = countActiveToggles()
	IslandTitle.Text = title or ("Trạng Thái • " .. count)
	IslandDesc.Text = desc or (count == 0 and "Chưa bật chức năng nào. Mở hub để bật." or ("Đang chạy " .. count .. " chức năng"))
	IslandBadge.Text = count .. " đang bật"
	IslandIconText.Text = iconChar or "✦"
	IslandIconText.TextColor3 = iconColor or Config.AccentColor

	IslandDot.Visible = false
	IslandContent.Visible = true

	if compactMode then
		IslandDesc.Visible = false
		IslandBadge.Visible = false
		IslandIconBox.Size = UDim2.new(0, 24, 0, 24)
		IslandIconBox.Position = UDim2.new(0, 10, 0.5, 0)
		IslandIconText.TextSize = 14
		IslandTitle.Position = UDim2.new(0, 42, 0.5, -10)
		IslandTitle.Size = UDim2.new(1, -52, 0, 20)
		tween(IslandBtn, 0.34, { Size = UDim2.new(0, 210, 0, 38) }, Enum.EasingStyle.Back)
	else
		IslandDesc.Visible = true
		IslandBadge.Visible = true
		IslandIconBox.Size = UDim2.new(0, 42, 0, 42)
		IslandIconBox.Position = UDim2.new(0, 14, 0.5, 0)
		IslandIconText.TextSize = 20
		IslandTitle.Position = UDim2.new(0, 68, 0, 14)
		IslandTitle.Size = UDim2.new(1, -155, 0, 20)
		tween(IslandBtn, 0.38, { Size = UDim2.new(0, 430, 0, 74) }, Enum.EasingStyle.Back)
	end

	task.delay(duration or 2.8, function()
		if islandToken == myToken then
			IslandContent.Visible = false
			IslandDot.Visible = true
			tween(IslandBtn, 0.34, { Size = UDim2.new(0, 134, 0, 32) }, Enum.EasingStyle.Quint)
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
	showIsland("Trạng Thái • " .. count, txt, false, "✦", Color3.fromRGB(190, 195, 210), 3.0)
end)

------------------------------------------------------------------------
-- HÀM THÔNG BÁO (A.CreateNoti)
------------------------------------------------------------------------
function UILib.CreateNoti(arg, _force)
	if type(arg) ~= "table" then
		return
	end
	local title = tostring(arg.Title or "QHuy Hub")
	local desc = tostring(arg.Desc or arg.Description or "")
	local showTime = tonumber(arg.ShowTime) or 3.5
	showIsland(title, desc, false, "✦", Config.AccentColor, math.min(showTime, 6))
end

------------------------------------------------------------------------
-- NÚT ICON NỔI ĐỂ BẬT / TẮT UI (KÉO THẢ + BẤM MỞ/ĐÓNG)
------------------------------------------------------------------------
local ToggleIconFrame = create("Frame", {
	Name = "ToggleIconButton",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 56),
	Size = UDim2.new(0, 52, 0, 52),
	BackgroundColor3 = Color3.fromRGB(14, 14, 18),
	Visible = false,
	ZIndex = 90,
}, BtnGui)
create("UICorner", { CornerRadius = UDim.new(0, 14) }, ToggleIconFrame)
addStroke(ToggleIconFrame, Color3.fromRGB(55, 55, 66), 1.5, 0.1)

local ToggleIconInner = create("TextButton", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "",
	ZIndex = 91,
}, ToggleIconFrame)

create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "N",
	Font = Enum.Font.GothamBlack,
	TextSize = 26,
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
-- HÀM DỰNG SIÊU XE 3D TRONG VIEWPORTFRAME (CHẾ ĐỘ MÁY MẠNH)
------------------------------------------------------------------------
local function build3DCarViewport(parent, zIndex)
	local vp = create("ViewportFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Ambient = Color3.fromRGB(45, 45, 55),
		LightColor = Color3.fromRGB(255, 220, 225),
		LightDirection = Vector3.new(-1, -1, 0.5),
		ZIndex = zIndex or 12,
	}, parent)

	local world = create("WorldModel", {}, vp)
	local carModel = create("Model", { Name = "NightZ_Supercar" }, world)

	local function part(size, cframe, color, mat, shape)
		local p = Instance.new(shape == "Wedge" and "WedgePart" or "Part")
		p.Size = size
		p.CFrame = cframe
		p.Color = color
		p.Material = mat or Enum.Material.SmoothPlastic
		p.Reflectance = (mat == Enum.Material.Metal or mat == Enum.Material.SmoothPlastic) and 0.25 or 0
		p.Anchored = true
		p.Parent = carModel
		return p
	end

	local bodyRed = Color3.fromRGB(62, 6, 16)
	local darkTrim = Color3.fromRGB(12, 12, 16)
	local glass = Color3.fromRGB(10, 10, 15)
	local ledWhite = Color3.fromRGB(255, 248, 248)

	-- Thân chính, mui, mũi xe và cánh gió
	part(Vector3.new(4.4, 0.75, 9.6), CFrame.new(0, 0.75, 0), bodyRed, Enum.Material.SmoothPlastic)
	part(Vector3.new(4.6, 0.22, 9.8), CFrame.new(0, 0.35, 0), darkTrim, Enum.Material.Metal)
	part(Vector3.new(3.5, 0.7, 4.2), CFrame.new(0, 1.45, 0.3), glass, Enum.Material.Glass)
	part(Vector3.new(4.2, 0.55, 3.0), CFrame.new(0, 1.05, -2.7), bodyRed, Enum.Material.SmoothPlastic, "Wedge")
	part(Vector3.new(4.1, 0.65, 2.4), CFrame.new(0, 1.25, 3.0) * CFrame.Angles(0, math.pi, 0), bodyRed, Enum.Material.SmoothPlastic, "Wedge")
	part(Vector3.new(4.5, 0.1, 0.7), CFrame.new(0, 1.75, 4.5), darkTrim, Enum.Material.Metal)

	-- Đèn LED chữ L phát sáng phía trước
	part(Vector3.new(1.1, 0.08, 0.15), CFrame.new(-1.45, 0.85, -4.82) * CFrame.Angles(0, 0, math.rad(-12)), ledWhite, Enum.Material.Neon)
	part(Vector3.new(0.08, 0.52, 0.15), CFrame.new(-1.98, 0.65, -4.82), ledWhite, Enum.Material.Neon)
	part(Vector3.new(1.1, 0.08, 0.15), CFrame.new(1.45, 0.85, -4.82) * CFrame.Angles(0, 0, math.rad(12)), ledWhite, Enum.Material.Neon)
	part(Vector3.new(0.08, 0.52, 0.15), CFrame.new(1.98, 0.65, -4.82), ledWhite, Enum.Material.Neon)

	local wheelOffsets = {
		Vector3.new(-2.2, 0.65, -3.0),
		Vector3.new(2.2, 0.65, -3.0),
		Vector3.new(-2.2, 0.65, 3.1),
		Vector3.new(2.2, 0.65, 3.1),
	}
	for _, off in ipairs(wheelOffsets) do
		local w = part(Vector3.new(1.3, 1.3, 0.7), CFrame.new(off) * CFrame.Angles(0, math.rad(90), 0), darkTrim, Enum.Material.SmoothPlastic)
		w.Shape = Enum.PartType.Cylinder
		local rim = part(Vector3.new(0.82, 0.82, 0.74), CFrame.new(off) * CFrame.Angles(0, math.rad(90), 0), Color3.fromRGB(190, 20, 45), Enum.Material.Neon)
		rim.Shape = Enum.PartType.Cylinder
	end

	local cam = create("Camera", { FieldOfView = 36 }, vp)
	vp.CurrentCamera = cam
	cam.CFrame = CFrame.lookAt(Vector3.new(-5.8, 2.2, -9.2), Vector3.new(0, 0.85, 0.2))

	return vp, cam, carModel
end

------------------------------------------------------------------------
-- CREATE MAIN (KHỞI TẠO CỬA SỔ CHÍNH + FULL TRANG & CHỨC NĂNG)
------------------------------------------------------------------------
local currentToggleFn = nil

function UILib.ToggleUI()
	if currentToggleFn then
		currentToggleFn()
	else
		env.UIToggled = not env.UIToggled
		MainGui.Enabled = env.UIToggled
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

function UILib.CreateMain(mainArgs)
	mainArgs = mainArgs or {}
	local hubTitle = tostring(mainArgs.Title or "NIGHT HUB")
	local hubDesc = tostring(mainArgs.Desc or "BLOX FRUITS"):gsub("^%s*%-?%s*", "")
	if hubDesc == "" then
		hubDesc = "BLOX FRUITS"
	end

	-- Khung chính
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
	LiveTheme.MainBg = MainWindow
	addCorner(MainWindow, Config.CornerRadius, true)
	addStroke(MainWindow, Color3.fromRGB(36, 36, 44), 1.5, 0)

	local MainUIScale = create("UIScale", { Scale = Config.UIScale }, MainWindow)
	LiveTheme.UIScaleObj = MainUIScale

	local function updateResponsiveScale()
		local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local maxFit = math.min((vp.X - 30) / 820, (vp.Y - 60) / 510, 1)
		MainUIScale.Scale = math.clamp(maxFit * Config.UIScale, 0.5, 1.25)
	end
	if workspace.CurrentCamera then
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
	end
	updateResponsiveScale()

	-- Nền Topographic Contour Lines giống video
	local TopoLayer = create("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 11,
	}, MainWindow)

	for i = 1, 9 do
		local ring = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.15 + (i % 3) * 0.35, 0, 0.2 + (i % 4) * 0.2, 0),
			Size = UDim2.new(0, 220 + i * 75, 0, 160 + i * 52),
			Rotation = (i * 19) % 180,
			BackgroundTransparency = 1,
			ZIndex = 11,
		}, TopoLayer)
		create("UICorner", { CornerRadius = UDim.new(0.42, 0) }, ring)
		local st = addStroke(ring, Config.AccentColor, 1, 0.88)
		table.insert(LiveTheme.AccentStrokes, st)
	end

	local TopGlow = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, -0.25, 0),
		Size = UDim2.new(0.9, 0, 0.55, 0),
		BackgroundTransparency = 0.9,
		BorderSizePixel = 0,
		ZIndex = 11,
	}, MainWindow)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, TopGlow)
	registerAccent(TopGlow, "BackgroundColor3")

	-- Intro Overlay (Đèn LED chữ L -> Xe 3D -> Hub)
	local IntroOverlay = create("Frame", {
		Name = "IntroOverlay",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		Visible = false,
		ZIndex = 80,
	}, MainWindow)

	local IntroWatermark = create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.52, 0),
		Size = UDim2.new(1, 0, 0, 140),
		BackgroundTransparency = 1,
		Text = "NIGHTZ",
		Font = Enum.Font.GothamBlack,
		TextSize = 135,
		TextColor3 = Color3.fromRGB(165, 16, 42),
		TextTransparency = 1,
		ZIndex = 81,
	}, IntroOverlay)

	local HeadlightPreview = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.52, 0),
		Size = UDim2.new(0, 320, 0, 150),
		BackgroundTransparency = 1,
		ZIndex = 83,
	}, IntroOverlay)

	local function makeHeadlightSide(isRight)
		local mult = isRight and 1 or -1
		local anchorX = isRight and 1 or 0
		local posX = isRight and 1 or 0

		local hBar = create("Frame", {
			AnchorPoint = Vector2.new(anchorX, 0.5),
			Position = UDim2.new(posX, mult * -12, 0.56, 0),
			Size = UDim2.new(0, 82, 0, 5),
			Rotation = mult * -11,
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 84,
		}, HeadlightPreview)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, hBar)

		local vBar = create("Frame", {
			AnchorPoint = Vector2.new(anchorX, 0),
			Position = UDim2.new(posX, mult * -8, 0.62, 0),
			Size = UDim2.new(0, 5, 0, 44),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 84,
		}, HeadlightPreview)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, vBar)
		return hBar, vBar
	end

	local l1, l2 = makeHeadlightSide(false)
	local r1, r2 = makeHeadlightSide(true)
	local IntroCarVP = build3DCarViewport(IntroOverlay, 82)
	IntroCarVP.ImageTransparency = 1

	-- Header Bar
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
		BackgroundColor3 = Color3.fromRGB(22, 22, 28),
		ZIndex = 22,
	}, BrandBox)
	create("UICorner", { CornerRadius = UDim.new(0, 10) }, BrandIcon)
	addStroke(BrandIcon, Color3.fromRGB(50, 50, 60), 1, 0)
	create("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "N",
		Font = Enum.Font.GothamBlack,
		TextSize = 20,
		TextColor3 = Color3.new(1, 1, 1),
		ZIndex = 23,
	}, BrandIcon)

	create("TextLabel", {
		Position = UDim2.new(0, 46, 0, 2),
		Size = UDim2.new(0, 175, 0, 20),
		BackgroundTransparency = 1,
		Text = "NIGHT HUB",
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
		Text = string.upper(hubDesc),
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
		BackgroundColor3 = Color3.fromRGB(22, 22, 28),
		Text = "✕",
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextColor3 = Config.TextMuted,
		AutoButtonColor = false,
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, CloseBtn)
	addStroke(CloseBtn, Config.StrokeColor, 1, 0.2)

	local NavPill = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -62, 0.5, 2),
		Size = UDim2.new(0, 354, 0, 38),
		BackgroundColor3 = Color3.fromRGB(16, 16, 21),
		ZIndex = 22,
	}, Header)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, NavPill)
	addStroke(NavPill, Color3.fromRGB(36, 36, 44), 1, 0)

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
		Text = "v20.1.5 Sec2 • " .. hubTitle,
		Font = Enum.Font.Code,
		TextSize = 11,
		TextColor3 = Color3.fromRGB(100, 102, 114),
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
		TextColor3 = Color3.fromRGB(115, 118, 130),
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 20,
	}, MainWindow)

	------------------------------------------------------------------------
	-- HỆ THỐNG CHUYỂN TAB (TrangChu | Trang | GioiThieu | CaiDat | DetailPage)
	------------------------------------------------------------------------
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
				f.Position = UDim2.new(0, 0, 0, 14)
				tween(f, 0.26, { Position = UDim2.new(0, 0, 0, 0) })
			else
				f.Visible = false
			end
		end
		local activeTab = navHighlight or viewName
		for tabKey, btn in pairs(NavButtons) do
			local isActive = (tabKey == activeTab)
			if isActive then
				tween(btn, 0.22, { BackgroundColor3 = Config.AccentColor, BackgroundTransparency = 0 })
				btn.TextColor3 = Color3.new(1, 1, 1)
			else
				tween(btn, 0.22, { BackgroundColor3 = Color3.fromRGB(28, 28, 35), BackgroundTransparency = 1 })
				btn.TextColor3 = Config.TextMuted
			end
		end
	end

	for _, item in ipairs({
		{ key = "TrangChu", label = "Trang Chủ", width = 88 },
		{ key = "Trang", label = "Trang", width = 70 },
		{ key = "GioiThieu", label = "Giới Thiệu", width = 90 },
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

	------------------------------------------------------------------------
	-- VIEW 1: TRANG CHỦ (SIÊU XE 3D / BANNER + 4 THẺ TẠO NHANH)
	------------------------------------------------------------------------
	local HomePage = createView("TrangChu")

	create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.42),
		Position = UDim2.new(0.54, 0, 0.38, 0),
		Size = UDim2.new(0.95, 0, 0, 120),
		BackgroundTransparency = 1,
		Text = "NIGHTZ",
		Font = Enum.Font.GothamBlack,
		TextSize = 128,
		TextColor3 = Color3.fromRGB(160, 18, 42),
		TextTransparency = 0.82,
		ZIndex = 16,
	}, HomePage)

	local HomeCarContainer = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.56, 0, 0.4, 0),
		Size = UDim2.new(0, 620, 0, 260),
		BackgroundTransparency = 1,
		ZIndex = 17,
	}, HomePage)
	local _, HomeCarCam = build3DCarViewport(HomeCarContainer, 17)

	local HomeBannerContainer = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -24, 0.38, 0),
		Size = UDim2.new(0, 390, 0, 185),
		BackgroundColor3 = Color3.fromRGB(18, 12, 16),
		Visible = false,
		ZIndex = 17,
	}, HomePage)
	addCorner(HomeBannerContainer, 18)
	local BannerStroke = addStroke(HomeBannerContainer, Config.AccentColor, 1.5, 0.35)
	table.insert(LiveTheme.AccentStrokes, BannerStroke)

	create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.44, 0),
		Size = UDim2.new(0.9, 0, 0, 42),
		BackgroundTransparency = 1,
		Text = "NIGHT Z",
		Font = Enum.Font.GothamBlack,
		TextSize = 38,
		TextColor3 = Color3.new(1, 1, 1),
		ZIndex = 18,
	}, HomeBannerContainer)
	create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.68, 0),
		Size = UDim2.new(0.9, 0, 0, 22),
		BackgroundTransparency = 1,
		Text = "CHẾ ĐỘ NHẸ • HIỆU NĂNG TỐI ĐA",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = Config.TextMuted,
		ZIndex = 18,
	}, HomeBannerContainer)

	local function refreshDeviceModeVisual()
		local isStrong = (Config.DeviceMode == "Strong")
		HomeCarContainer.Visible = isStrong
		HomeBannerContainer.Visible = not isStrong
	end

	create("TextLabel", {
		Position = UDim2.new(0, 26, 0, 12),
		Size = UDim2.new(0, 300, 0, 18),
		BackgroundTransparency = 1,
		Text = "CHÀO MỪNG ĐẾN",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 19,
	}, HomePage)

	create("TextLabel", {
		Position = UDim2.new(0, 26, 0, 30),
		Size = UDim2.new(0, 340, 0, 40),
		BackgroundTransparency = 1,
		RichText = true,
		Text = 'NIGHT <font color="#E11D48">Z SERIES</font>',
		Font = Enum.Font.GothamBlack,
		TextSize = 34,
		TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 19,
	}, HomePage)

	local HeroLine = create("Frame", {
		Position = UDim2.new(0, 26, 0, 78),
		Size = UDim2.new(0, 32, 0, 2),
		BorderSizePixel = 0,
		ZIndex = 19,
	}, HomePage)
	registerAccent(HeroLine, "BackgroundColor3")

	create("TextLabel", {
		Position = UDim2.new(0, 66, 0, 70),
		Size = UDim2.new(0, 260, 0, 18),
		BackgroundTransparency = 1,
		RichText = true,
		Text = '<font color="#E11D48">SCRIPT ROBLOX</font> TỐT NHẤT 2026',
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Config.TextMain,
		ZIndex = 19,
	}, HomePage)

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

	------------------------------------------------------------------------
	-- VIEW 2: TRANG (TẤT CẢ TAB - DYNAMIC GRID THEO CreatePage + SEARCH)
	------------------------------------------------------------------------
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
		BackgroundColor3 = Color3.fromRGB(16, 16, 22),
		ZIndex = 19,
	}, AllTabsPage)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, SearchBoxFrame)
	addStroke(SearchBoxFrame, Config.StrokeColor, 1, 0.1)

	create("TextLabel", {
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(0, 20, 1, 0),
		BackgroundTransparency = 1,
		Text = "🔍",
		TextSize = 13,
		TextColor3 = Config.TextMuted,
		ZIndex = 20,
	}, SearchBoxFrame)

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

	------------------------------------------------------------------------
	-- VIEW 3: CHI TIẾT TRANG (TRANG / <TÊN PAGE>)
	------------------------------------------------------------------------
	local DetailView = createView("DetailPage")

	local BackBtn = create("TextButton", {
		Position = UDim2.new(0, 26, 0, 10),
		Size = UDim2.new(0, 34, 0, 34),
		BackgroundColor3 = Color3.fromRGB(22, 22, 28),
		Text = "←",
		Font = Enum.Font.GothamBold,
		TextSize = 16,
		TextColor3 = Config.TextMain,
		AutoButtonColor = false,
		ZIndex = 19,
	}, DetailView)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, BackBtn)
	addStroke(BackBtn, Config.StrokeColor, 1, 0.1)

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

	-- Ô tìm kiếm nhanh trong trang chi tiết
	local PageSearchBoxFrame = create("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -26, 0, 10),
		Size = UDim2.new(0, 220, 0, 32),
		BackgroundColor3 = Color3.fromRGB(16, 16, 22),
		ZIndex = 19,
	}, DetailView)
	create("UICorner", { CornerRadius = UDim.new(1, 0) }, PageSearchBoxFrame)
	addStroke(PageSearchBoxFrame, Config.StrokeColor, 1, 0.1)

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

	-- Thanh SubTab lọc theo Section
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

	------------------------------------------------------------------------
	-- VIEW 4: GIỚI THIỆU
	------------------------------------------------------------------------
	local InfoPage = createView("GioiThieu")
	local InfoCard = registerCard(create("Frame", {
		Position = UDim2.new(0, 26, 0, 12),
		Size = UDim2.new(1, -52, 1, -24),
		ZIndex = 18,
	}, InfoPage))
	addCorner(InfoCard, Config.CardRadius)
	addStroke(InfoCard, Config.StrokeColor, 1, 0.15)
	create("UIPadding", { PaddingTop = UDim.new(0, 22), PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24) }, InfoCard)

	create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 1,
		RichText = true,
		Text = 'NIGHT HUB • <font color="#E11D48">Z SERIES</font>',
		Font = Enum.Font.GothamBlack,
		TextSize = 22,
		TextColor3 = Config.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 19,
	}, InfoCard)

	create("TextLabel", {
		Position = UDim2.new(0, 0, 0, 38),
		Size = UDim2.new(1, 0, 0, 150),
		BackgroundTransparency = 1,
		Text = "Night Hub Z Series Interface\n\n• Hỗ trợ chế độ Siêu Xe 3D (Máy Mạnh) & Banner (Máy Yếu).\n• Dynamic Island thông minh theo dõi trạng thái bật/tắt & thông báo.\n• Tùy biến toàn bộ màu sắc, độ trong suốt nền/thẻ, bo góc, kích thước UI và Animation ngay trong mục Cài Đặt.\n• Phím tắt: LeftControl (có thể đổi) hoặc bấm vào Icon nổi để Tắt / Mở UI.",
		Font = Enum.Font.Gotham,
		TextSize = 13,
		TextColor3 = Config.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextWrapped = true,
		ZIndex = 19,
	}, InfoCard)

	------------------------------------------------------------------------
	-- VIEW 5: CÀI ĐẶT UI & ANIMATION (TRỰC TIẾP TRONG HEADER)
	------------------------------------------------------------------------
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
	addStroke(SetLeft, Config.StrokeColor, 1, 0.15)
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
	addStroke(SetRight, Config.StrokeColor, 1, 0.15)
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

	------------------------------------------------------------------------
	-- CÁC HÀM DỰNG WIDGET CHUẨN NIGHT HUB (DÙNG CHUNG CHO CẢ PAGE & CÀI ĐẶT)
	------------------------------------------------------------------------
	local function addCardHeader(parent, title, subtitle, iconChar)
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
			BackgroundColor3 = Color3.fromRGB(48, 13, 22),
			ZIndex = 21,
		}, h)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, iconF)
		local ic = create("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = iconChar or "✦",
			Font = Enum.Font.GothamBold,
			TextSize = 14,
			ZIndex = 22,
		}, iconF)
		registerAccent(ic, "TextColor3")
		create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Config.StrokeColor,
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
			BackgroundColor3 = state and Config.AccentColor or Color3.fromRGB(40, 40, 48),
			Text = "",
			AutoButtonColor = false,
			ZIndex = 21,
		}, inner)
		create("UICorner", { CornerRadius = UDim.new(1, 0) }, switch)
		if state then
			registerAccent(switch, "BackgroundColor3")
		end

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
			end
			tween(switch, 0.2, { BackgroundColor3 = state and Config.AccentColor or Color3.fromRGB(40, 40, 48) })
			tween(knob, 0.2, { Position = state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }, Enum.EasingStyle.Back)
			if notify and trackInIsland then
				showIsland(title, state and "Đã bật" or "Đã tắt", true, "✦", Config.AccentColor, 2.0)
			end
			task.spawn(fn, state)
		end

		if state and trackInIsland then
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
			BackgroundColor3 = Color3.fromRGB(22, 22, 29),
			BackgroundTransparency = 0.25,
			ClipsDescendants = true,
			ZIndex = 20,
		}, parent)
		create("UICorner", { CornerRadius = UDim.new(0, 10) }, wrapper)
		addStroke(wrapper, Config.StrokeColor, 1, 0.35)

		local headerBtn = create("TextButton", {
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 21,
		}, wrapper)

		local headerTitle = create("TextLabel", {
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
			Position = UDim2.new(1, -24, 0.5, 0),
			Size = UDim2.new(0.45, -18, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextColor3 = Config.TextMuted,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 21,
		}, headerBtn)

		local arrow = create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			Size = UDim2.new(0, 14, 1, 0),
			BackgroundTransparency = 1,
			Text = "›",
			Font = Enum.Font.GothamBold,
			TextSize = 16,
			TextColor3 = Config.TextMuted,
			ZIndex = 21,
		}, headerBtn)

		local listHolder = create("Frame", {
			Position = UDim2.new(0, 6, 0, 38),
			Size = UDim2.new(1, -12, 0, 165),
			BackgroundColor3 = Color3.fromRGB(13, 13, 18),
			ZIndex = 21,
		}, wrapper)
		create("UICorner", { CornerRadius = UDim.new(0, 8) }, listHolder)
		addStroke(listHolder, Config.StrokeColor, 1, 0.25)

		local ddSearchInput = nil
		local scrollTop = 4
		if useSearch and not isSliderDD then
			scrollTop = 34
			local sBar = create("TextBox", {
				Position = UDim2.new(0, 6, 0, 5),
				Size = UDim2.new(1, -12, 0, 24),
				BackgroundColor3 = Color3.fromRGB(22, 22, 29),
				PlaceholderText = "Tìm kiếm...",
				PlaceholderColor3 = Config.TextMuted,
				Text = "",
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextColor3 = Config.TextMain,
				ClearTextOnFocus = false,
				ZIndex = 22,
			}, listHolder)
			create("UICorner", { CornerRadius = UDim.new(0, 6) }, sBar)
			ddSearchInput = sBar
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
						BackgroundColor3 = on and Color3.fromRGB(48, 14, 24) or Color3.fromRGB(22, 22, 28),
						BackgroundTransparency = on and 0 or 0.4,
						Text = "",
						AutoButtonColor = false,
						ZIndex = 23,
					}, ddScroll)
					create("UICorner", { CornerRadius = UDim.new(0, 6) }, itemBtn)
					create("TextLabel", {
						Position = UDim.new(0, 8, 0, 0),
						Size = UDim2.new(1, -30, 1, 0),
						BackgroundTransparency = 1,
						Text = tostring(k),
						Font = Enum.Font.GothamMedium,
						TextSize = 11,
						TextColor3 = on and Color3.new(1, 1, 1) or Config.TextMuted,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 24,
					}, itemBtn)
					local chk = create("TextLabel", {
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -8, 0.5, 0),
						Size = UDim2.new(0, 16, 0, 16),
						BackgroundTransparency = 1,
						Text = on and "✓" or "",
						Font = Enum.Font.GothamBold,
						TextSize = 12,
						TextColor3 = Config.AccentColor,
						ZIndex = 24,
					}, itemBtn)

					itemBtn.MouseButton1Click:Connect(function()
						on = not on
						list[k] = on
						itemBtn.BackgroundColor3 = on and Color3.fromRGB(48, 14, 24) or Color3.fromRGB(22, 22, 28)
						itemBtn.BackgroundTransparency = on and 0 or 0.4
						chk.Text = on and "✓" or ""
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
						BackgroundColor3 = Color3.fromRGB(20, 20, 26),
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
						BackgroundColor3 = Color3.fromRGB(38, 38, 48),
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
						local isSelected = isPriority and (orderIdx ~= nil) or (selectedVal == opt)
						local itemBtn = create("TextButton", {
							Name = string.lower(opt),
							LayoutOrder = orderIdx or (isSelected and 0 or 999),
							Size = UDim2.new(1, -4, 0, 26),
							BackgroundColor3 = isSelected and Color3.fromRGB(48, 14, 24) or Color3.fromRGB(22, 22, 28),
							BackgroundTransparency = isSelected and 0 or 0.4,
							Text = "",
							AutoButtonColor = false,
							ZIndex = 23,
						}, ddScroll)
						create("UICorner", { CornerRadius = UDim.new(0, 6) }, itemBtn)
						create("TextLabel", {
							Position = UDim2.new(0, 8, 0, 0),
							Size = UDim2.new(1, -36, 1, 0),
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
								tween(arrow, 0.2, { Rotation = 0 })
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
			tween(arrow, 0.2, { Rotation = expanded and 90 or 0 })
		end)

		local function handleSelf(a, b)
			if type(a) == "table" then
				return b
			end
			return a
		end

		return {
			rf = function(a, b)
				rebuildItems(handleSelf(a, b))
			end,
			ClearText = function(a, b)
				local txt = handleSelf(a, b)
				if isPriority and typeof(txt) == "table" then
					updateHeaderDisplay(#txt > 0 and table.concat(txt, " > ") or "None")
				else
					updateHeaderDisplay(txt or "")
				end
			end,
			SetValue = function(a, b)
				local v = handleSelf(a, b)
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
				local newL = handleSelf(a, b)
				if type(newL) == "table" then
					list = newL
					selectedVal = ""
					updateHeaderDisplay("None")
					expanded = false
					tween(wrapper, 0.2, { Size = UDim2.new(1, 0, 0, 36) })
					tween(arrow, 0.2, { Rotation = 0 })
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
			BackgroundColor3 = Color3.fromRGB(36, 36, 46),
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
	-- NẠP NỘI DUNG TAB "CÀI ĐẶT" (CHỈNH UI, ĐỘ TRONG SUỐT, BO GÓC & ANIMATION)
	------------------------------------------------------------------------
	addCardHeader(SetLeft, "CÀI ĐẶT GIAO DIỆN", "Chỉnh thiết bị, màu sắc, độ trong suốt & bo góc", "🎨")
	createDropdownWidget(SetLeft, {
		Title = "Chế Độ Thiết Bị",
		List = { "Máy Mạnh (3D Xe)", "Máy Yếu (Banner)" },
		Default = "Máy Mạnh (3D Xe)",
	}, function(opt)
		Config.DeviceMode = (opt == "Máy Mạnh (3D Xe)") and "Strong" or "Weak"
		refreshDeviceModeVisual()
		showIsland("Cài Đặt", "Đã chuyển sang: " .. opt, false, "⚙", Config.AccentColor, 2.2)
	end)

	local accentPresets = {
		["Đỏ Night Hub"] = Color3.fromRGB(225, 29, 72),
		["Tím Cyber"] = Color3.fromRGB(168, 85, 247),
		["Xanh Biển"] = Color3.fromRGB(59, 130, 246),
		["Xanh Ngọc"] = Color3.fromRGB(16, 185, 129),
		["Vàng Gold"] = Color3.fromRGB(245, 158, 11),
	}
	createDropdownWidget(SetLeft, {
		Title = "Màu Chủ Đạo",
		List = { "Đỏ Night Hub", "Tím Cyber", "Xanh Biển", "Xanh Ngọc", "Vàng Gold" },
		Default = "Đỏ Night Hub",
	}, function(opt)
		if accentPresets[opt] then
			applyAccentLive(accentPresets[opt])
		end
	end)

	createSliderWidget(SetLeft, { Title = "Độ Trong Suốt Nền", Min = 0, Max = 0.75, Default = Config.BgTransparency, Precise = true }, function(v)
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

	createSliderWidget(SetLeft, { Title = "Độ Bo Góc Cửa Sổ", Min = 4, Max = 32, Default = Config.CornerRadius }, function(v)
		Config.CornerRadius = v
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

	addCardHeader(SetRight, "ANIMATION & PHÍM TẮT", "Tốc độ chuyển động, Dynamic Island & Keybind", "⚡")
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

	createToggleWidget(SetRight, { Title = "Bật Intro Siêu Xe Khi Mở", Default = true }, function(s)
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
	end)

	------------------------------------------------------------------------
	-- LOGIC TÌM KIẾM TRÊN TAB "TRANG" & TRONG TRANG CHI TIẾT
	------------------------------------------------------------------------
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
				tween(b, 0.18, { BackgroundColor3 = act and Config.AccentColor or Color3.fromRGB(22, 22, 28) })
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
				BackgroundColor3 = Color3.fromRGB(22, 22, 28),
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

	------------------------------------------------------------------------
	-- ĐÓNG / MỞ UI (ICON NỔI + LEFTCTRL + SYNC EXTERNALLY)
	------------------------------------------------------------------------
	local isToggling = false
	local introHasPlayed = false

	local function setHubOpen(open)
		if isToggling then
			return
		end
		isToggling = true
		env.UIToggled = open

		if open then
			MainGui.Enabled = true
			MainWindow.Visible = true
			MainWindow.BackgroundTransparency = 1
			updateResponsiveScale()
			local targetScale = MainUIScale.Scale
			MainUIScale.Scale = targetScale * 0.88
			tween(MainUIScale, 0.3, { Scale = targetScale }, Enum.EasingStyle.Back)
			tween(MainWindow, 0.24, { BackgroundTransparency = Config.BgTransparency })
			task.delay(0.3, function()
				isToggling = false
			end)
		else
			local prevScale = MainUIScale.Scale
			tween(MainUIScale, 0.22, { Scale = prevScale * 0.88 }, Enum.EasingStyle.Quint)
			local t = tween(MainWindow, 0.2, { BackgroundTransparency = 1 })
			if t then
				t.Completed:Connect(function()
					MainWindow.Visible = false
					MainUIScale.Scale = prevScale
					isToggling = false
				end)
			else
				MainWindow.Visible = false
				MainUIScale.Scale = prevScale
				isToggling = false
			end
		end
	end

	currentToggleFn = function()
		setHubOpen(not (env.UIToggled and MainWindow.Visible))
	end

	CloseBtn.MouseButton1Click:Connect(function()
		setHubOpen(false)
	end)

	makeDraggable(ToggleIconInner, ToggleIconFrame, function()
		setHubOpen(not (env.UIToggled and MainWindow.Visible))
	end)

	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end
		if input.KeyCode == Config.ToggleKey then
			setHubOpen(not (env.UIToggled and MainWindow.Visible))
		end
	end)

	MainGui:GetPropertyChangedSignal("Enabled"):Connect(function()
		if MainGui.Enabled and introHasPlayed and not MainWindow.Visible then
			setHubOpen(true)
		elseif not MainGui.Enabled and MainWindow.Visible then
			MainWindow.Visible = false
		end
	end)

	------------------------------------------------------------------------
	-- INTRO & BẢNG CHỌN THIẾT BỊ (00:00 - 00:08)
	------------------------------------------------------------------------
	local function runIntroAndOpenHub()
		ToggleIconFrame.Visible = true
		MainGui.Enabled = true
		MainWindow.Visible = true
		MainWindow.BackgroundTransparency = Config.BgTransparency
		introHasPlayed = true

		if Config.EnableIntro then
			IntroOverlay.Visible = true
			IntroOverlay.BackgroundTransparency = 0
			IntroWatermark.TextTransparency = 1
			IntroCarVP.ImageTransparency = 1
			for _, bar in ipairs({ l1, l2, r1, r2 }) do
				bar.BackgroundTransparency = 1
			end

			task.wait(0.2)
			for _, bar in ipairs({ l1, l2, r1, r2 }) do
				tween(bar, 0.42, { BackgroundTransparency = 0 })
			end
			task.wait(0.7)

			tween(IntroWatermark, 0.45, { TextTransparency = 0.72 })
			if Config.DeviceMode == "Strong" then
				tween(IntroCarVP, 0.5, { ImageTransparency = 0 })
			end
			task.wait(0.9)

			for _, bar in ipairs({ l1, l2, r1, r2 }) do
				tween(bar, 0.28, { BackgroundTransparency = 1 })
			end
			tween(IntroWatermark, 0.32, { TextTransparency = 1 })
			tween(IntroCarVP, 0.32, { ImageTransparency = 1 })
			local fadeOut = tween(IntroOverlay, 0.36, { BackgroundTransparency = 1 })
			if fadeOut then
				fadeOut.Completed:Wait()
			else
				task.wait(0.36)
			end
			IntroOverlay.Visible = false
		end

		env.UIToggled = true
		refreshDeviceModeVisual()
		switchView("TrangChu", "TrangChu")
	end

	-- Bảng chọn thiết bị ("THIẾT BỊ CỦA BẠN")
	task.spawn(function()
		local ModalDim = create("Frame", {
			Name = "DeviceModal",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0.35,
			ZIndex = 120,
		}, NotiGui)

		local ModalBox = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 380, 0, 188),
			BackgroundColor3 = Color3.fromRGB(14, 14, 18),
			ZIndex = 121,
		}, ModalDim)
		create("UICorner", { CornerRadius = UDim.new(0, 20) }, ModalBox)
		addStroke(ModalBox, Color3.fromRGB(45, 45, 54), 1, 0)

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
			Size = UDim2.new(1, -48, 0, 68),
			BackgroundTransparency = 1,
			Text = "Máy mạnh: có siêu xe 3D làm nền giao diện, rất đẹp nhưng nặng.\nMáy yếu / điện thoại: bỏ xe, thay bằng banner nhé.\nĐổi lại được trong Cài Đặt.",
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
			Position = UDim2.new(1, -134, 1, -20),
			Size = UDim2.new(0, 98, 0, 36),
			BackgroundColor3 = Color3.fromRGB(32, 32, 39),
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
			Size = UDim2.new(0, 100, 0, 36),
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
			tween(ModalBox, 0.22, { Size = UDim2.new(0, 350, 0, 165), BackgroundTransparency = 1 })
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

	-- Chuyển động camera Siêu Xe 3D mượt trên Trang Chủ
	local camAcc = 0
	RunService.RenderStepped:Connect(function(dt)
		if env.UIToggled and Config.DeviceMode == "Strong" and HomePage.Visible then
			camAcc += dt
			local sway = math.sin(camAcc * 0.7) * 0.45
			HomeCarCam.CFrame = CFrame.lookAt(
				Vector3.new(-5.8 + sway, 2.2 + math.cos(camAcc * 0.5) * 0.12, -9.2),
				Vector3.new(0, 0.85, 0.2)
			)
		end
	end)

	env.ReadyForGuiLoaded = true

	------------------------------------------------------------------------
	-- API: CreatePage -> CreateSection -> Controls
	------------------------------------------------------------------------
	local iconPool = { "⚔", "⚑", "⚙", "♛", "⚓", "⚡", "✦", "❖", "★", "◈", "◎", "✧" }

	return {
		CreatePage = function(pageArg)
			pageArg = pageArg or {}
			local pageName = tostring(pageArg.Page_Name or ("Page " .. (pageCount + 1)))
			local pageTitle = tostring(pageArg.Page_Title or pageName)
			pageCount += 1

			local numStr = string.format("%02d", pageCount)
			local iconChar = iconPool[((pageCount - 1) % #iconPool) + 1]

			-- Container cho Page trong DetailPagesHolder (2 cột Scrollable mượt mà)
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

			-- Tạo thẻ trong Grid "Trang"
			local gridCard = registerCard(create("TextButton", {
				Name = pageName,
				LayoutOrder = pageCount,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 19,
			}, CardsGridScroll))
			addCorner(gridCard, Config.CardRadius)
			local gStroke = addStroke(gridCard, Config.StrokeColor, 1, 0.15)

			local gIconBox = create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 14, 0.5, 0),
				Size = UDim2.new(0, 38, 0, 38),
				BackgroundColor3 = Color3.fromRGB(48, 13, 22),
				ZIndex = 20,
			}, gridCard)
			create("UICorner", { CornerRadius = UDim.new(0, 11) }, gIconBox)
			local gIconLbl = create("TextLabel", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Text = iconChar,
				Font = Enum.Font.GothamBold,
				TextSize = 17,
				ZIndex = 21,
			}, gIconBox)
			registerAccent(gIconLbl, "TextColor3")

			create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -12, 0, 10),
				Size = UDim2.new(0, 26, 0, 14),
				BackgroundTransparency = 1,
				Text = numStr,
				Font = Enum.Font.Code,
				TextSize = 10,
				TextColor3 = Color3.fromRGB(95, 98, 110),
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
				tween(gStroke, 0.16, { Color = Config.AccentColor, Transparency = 0 })
			end)
			gridCard.MouseLeave:Connect(function()
				tween(gridCard, 0.16, { BackgroundColor3 = Config.CardColor })
				tween(gStroke, 0.16, { Color = Config.StrokeColor, Transparency = 0.15 })
			end)
			gridCard.MouseButton1Click:Connect(function()
				openDetailPage(pageData)
			end)

			table.insert(gridCards, { card = gridCard, search = string.lower(pageName .. " " .. pageTitle) })

			-- Thêm tối đa 4 thẻ đầu vào "TẠO NHANH" trên Trang Chủ
			if quickCardCount < 4 then
				quickCardCount += 1
				local qCard = registerCard(create("TextButton", {
					Size = UDim2.new(0.25, -9, 1, 0),
					Text = "",
					AutoButtonColor = false,
					ZIndex = 20,
				}, QuickRow))
				addCorner(qCard, Config.CardRadius)
				local qSt = addStroke(qCard, Config.StrokeColor, 1, 0.15)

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
					BackgroundColor3 = Color3.fromRGB(45, 14, 22),
					ZIndex = 21,
				}, qCard)
				create("UICorner", { CornerRadius = UDim.new(0, 10) }, qBadge)
				local qIcon = create("TextLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = iconChar,
					Font = Enum.Font.GothamBold,
					TextSize = 16,
					ZIndex = 22,
				}, qBadge)
				registerAccent(qIcon, "TextColor3")

				qCard.MouseEnter:Connect(function()
					tween(qCard, 0.16, { BackgroundColor3 = Config.CardHover })
					tween(qSt, 0.16, { Color = Config.AccentColor, Transparency = 0 })
				end)
				qCard.MouseLeave:Connect(function()
					tween(qCard, 0.16, { BackgroundColor3 = Config.CardColor })
					tween(qSt, 0.16, { Color = Config.StrokeColor, Transparency = 0.15 })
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
					addStroke(secCard, Config.StrokeColor, 1, 0.15)
					create("UIPadding", { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, secCard)
					create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, secCard)

					local secHeader = addCardHeader(secCard, string.upper(secTitle), pageName, iconChar)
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
								BackgroundColor3 = Color3.fromRGB(24, 24, 32),
								BackgroundTransparency = 0.2,
								Text = "",
								AutoButtonColor = false,
								ZIndex = 20,
							}, secCard)
							create("UICorner", { CornerRadius = UDim.new(0, 10) }, btnRow)
							local bSt = addStroke(btnRow, Config.StrokeColor, 1, 0.3)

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

							local bArrow = create("TextLabel", {
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 16, 0, 16),
								BackgroundTransparency = 1,
								Text = "›",
								Font = Enum.Font.GothamBold,
								TextSize = 16,
								ZIndex = 21,
							}, btnRow)
							registerAccent(bArrow, "TextColor3")

							btnRow.MouseEnter:Connect(function()
								tween(btnRow, 0.14, { BackgroundColor3 = Color3.fromRGB(34, 28, 38) })
								tween(bSt, 0.14, { Color = Config.AccentColor, Transparency = 0 })
							end)
							btnRow.MouseLeave:Connect(function()
								tween(btnRow, 0.14, { BackgroundColor3 = Color3.fromRGB(24, 24, 32) })
								tween(bSt, 0.14, { Color = Config.StrokeColor, Transparency = 0.3 })
							end)
							btnRow.MouseButton1Click:Connect(function()
								tween(btnRow, 0.08, { BackgroundColor3 = Color3.fromRGB(52, 20, 32) })
								task.delay(0.12, function()
									tween(btnRow, 0.14, { BackgroundColor3 = Color3.fromRGB(24, 24, 32) })
								end)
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
								BackgroundColor3 = arg6.Color or Color3.fromRGB(20, 20, 26),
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
								BackgroundColor3 = Color3.fromRGB(26, 26, 34),
								Text = tostring(curKey):gsub("Enum%.KeyCode%.", ""):gsub("Enum%.UserInputType%.", ""),
								Font = Enum.Font.GothamBold,
								TextSize = 11,
								TextColor3 = Config.TextMain,
								AutoButtonColor = false,
								ZIndex = 21,
							}, row)
							create("UICorner", { CornerRadius = UDim.new(0, 8) }, keyBtn)
							addStroke(keyBtn, Config.StrokeColor, 1, 0.2)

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
										end)
										conn:Disconnect()
									elseif inp.KeyCode ~= Enum.KeyCode.Unknown then
										keyBtn.Text = tostring(inp.KeyCode):gsub("Enum%.KeyCode%.", "")
										task.delay(0.1, function()
											curKey = inp.KeyCode
										end)
										conn:Disconnect()
									end
								end)
							end)

							UserInputService.InputBegan:Connect(function(inp, gp)
								if gp then
									return
								end
								if curKey == inp.UserInputType or curKey == inp.KeyCode then
									task.spawn(cb, curKey)
								end
							end)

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
								BackgroundColor3 = Color3.fromRGB(22, 22, 29),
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

UILib.CreateNoti({
	Title = "Night Hub Z",
	Desc = "Chọn thiết bị để mở giao diện. Nhấn [LeftControl] hoặc Icon nổi để bật/tắt.",
	ShowTime = 5,
}, true)

return UILib
