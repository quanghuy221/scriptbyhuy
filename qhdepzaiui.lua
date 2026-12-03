local t1 = {
	listfunction = {},
	listtab = {}
}
local TouchGui = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TouchGui")
local u3
local t2 = {}

t1.UIColor = {
	["Border Color"] = Color3.fromRGB(168, 128, 255),
	["Click Effect Color"] = Color3.fromRGB(230, 230, 230),
	["Setting Icon Color"] = Color3.fromRGB(230, 230, 230),
	["Logo Image"] = "rbxassetid://139680899478857",
	["Search Icon Color"] = Color3.fromRGB(255, 255, 255),
	["Search Icon Highlight Color"] = Color3.fromRGB(229, 204, 255),
	["GUI Text Color"] = Color3.fromRGB(230, 230, 230),
	["Text Color"] = Color3.fromRGB(230, 230, 230),
	["Placeholder Text Color"] = Color3.fromRGB(178, 178, 178),
	["Title Text Color"] = Color3.fromRGB(170, 85, 255),
	["Background Main Color"] = Color3.fromRGB(15, 15, 15),
	["Background 1 Color"] = Color3.fromRGB(28, 28, 34),
	["Background 1 Transparency"] = 0.25,
	["Background 2 Color"] = Color3.fromRGB(90, 90, 90),
	["Background 3 Color"] = Color3.fromRGB(20, 20, 20),
	["Background Image"] = "",
	["Page Selected Color"] = Color3.fromRGB(200, 0, 255),
	["Section Text Color"] = Color3.fromRGB(200, 0, 255),
	["Section Underline Color"] = Color3.fromRGB(200, 0, 255),
	["Toggle Border Color"] = Color3.fromRGB(200, 0, 255),
	["Toggle Checked Color"] = Color3.fromRGB(230, 230, 230),
	["Toggle Desc Color"] = Color3.fromRGB(185, 185, 185),
	["Button Color"] = Color3.fromRGB(35, 35, 35),
	["Label Color"] = Color3.fromRGB(35, 35, 35),
	["Dropdown Icon Color"] = Color3.fromRGB(230, 230, 230),
	["Dropdown Selected Color"] = Color3.fromRGB(170, 170, 255),
	["Dropdown Selected Check Color"] = Color3.fromRGB(160, 143, 255),
	["Textbox Highlight Color"] = Color3.fromRGB(170, 85, 255),
	["Box Highlight Color"] = Color3.fromRGB(170, 85, 255),
	["Slider Line Color"] = Color3.fromRGB(45, 22, 67),
	["Slider Highlight Color"] = Color3.fromRGB(179, 116, 255),
	["Tween Animation 1 Speed"] = TouchGui and 0 or 0.25,
	["Tween Animation 2 Speed"] = TouchGui and 0 or 0.5,
	["Tween Animation 3 Speed"] = TouchGui and 0 or 0.1,
	["Text Stroke Transparency"] = 0.5
}
t1.UIToggled = true

local t3 = {
	Options = {}
}

getgenv().Options = t3.Options

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local function v10(p1, p2)
	local u11
	local u12
	local Position
	local Position2

	p1.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u11 = true
			Position = input.Position
			Position2 = p2.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					u11 = false
				end
			end)

			return
		elseif input.UserInputType == Enum.UserInputType.Touch then
			u11 = true
			Position = input.Position
			Position2 = p2.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					u11 = false
				end
			end)
		end
	end)
	p1.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			u12 = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == u12 and u11 then
			local v15 = input.Position - Position

			if not djtmemay and cac then
				TweenService:Create(p2, TweenInfo.new(TouchGui and 0 or 0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
					Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v15.X, Position2.Y.Scale, Position2.Y.Offset + v15.Y)
				}):Play()
			elseif not djtmemay and not cac then
				p2.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v15.X, Position2.Y.Scale, Position2.Y.Offset + v15.Y)
			end
		end
	end)
end

local t4 = {
	Gui = Instance.new("ScreenGui")
}

t4.Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
t4.Gui.Name = "Nousigi Hub GUI"
t4.Gui.DisplayOrder = 9999
t4.Gui.ResetOnSpawn = false
t4.Gui.Enabled = false
t1.ReadyForGuiLoaded = false
spawn(function()
	repeat
		task.wait()
	until t1.ReadyForGuiLoaded

	if t1.UIToggled then
		t4.Gui.Enabled = true
	end
end)
t4.NotiGui = Instance.new("ScreenGui")
t4.NotiGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
t4.NotiGui.Name = "Nousigi Hub Notification"
t4.NotiGui.DisplayOrder = 2147483647
t4.NotiGui.ResetOnSpawn = false
t4.NotiGui.IgnoreGuiInset = true
t4.HideGui = Instance.new("ScreenGui")
t4.HideGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
t4.HideGui.Name = "Nousigi Hub Btn"
t4.HideGui.DisplayOrder = 99999
t4.HideGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
local UIListLayout = Instance.new("UIListLayout")

Frame.Name = "NotiContainer"
Frame.Parent = t4.NotiGui
Frame.AnchorPoint = Vector2.new(1, 1)
Frame.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
Frame[nil --[[ constant not decoded ]]] = 1
Frame.Position = UDim2.new(1, -5, 1, -5)
Frame.Size = UDim2.new(0, 350, 1, -10)
Frame.ZIndex = 999999
UIListLayout.Name = "NotiList"
UIListLayout.Parent = Frame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
UIListLayout.Padding = UDim.new(0, 5)

local hui

pcall(function()
	if gethui then
		hui = gethui()
	elseif game:GetService("CoreGui") then
		hui = game:GetService("CoreGui")
	end
end)
hui = hui or game.Players.LocalPlayer:WaitForChild("PlayerGui")
t4.Gui.Parent = hui
t4.NotiGui.Parent = hui
t4.HideGui.Parent = hui

local ImageButton = Instance.new("ImageButton", t4.HideGui)

ImageButton.BorderSizePixel = 0
ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ImageButton.AnchorPoint = Vector2.new(0, 1)
ImageButton.Image = "rbxassetid://136103435617044"
ImageButton.Size = UDim2.new(0, 50, 0, 50)
ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
ImageButton.Position = UDim2.new(0.01, 0, 0.99, 0)
v10(ImageButton, ImageButton)
t3.ToggleKey = Enum.KeyCode.LeftControl
t3.ToggleUI = function()
	t4.Gui.Enabled = not t4.Gui.Enabled
	t1.UIToggled = t4.Gui.Enabled

	return t4.Gui.Enabled
end
ImageButton.MouseButton1Down:Connect(function()
	t3.ToggleUI()
end)
UserInputService.InputBegan:Connect(function(input)
	if (input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.RightControl or t3.ToggleKey and input.KeyCode == t3.ToggleKey) and not UserInputService:GetFocusedTextBox() then
		t3.ToggleUI()
	end
end)
Instance.new("UICorner", ImageButton).CornerRadius = UDim.new(1, 8)

local UIStroke = Instance.new("UIStroke", ImageButton)

UIStroke.Thickness = 0.6
UIStroke.Color = Color3.fromRGB(171, 0, 255)
t4.Getcolor = function(p3)
	return {
		math.floor(p3.r * 255),
		math.floor(p3.g * 255),
		math.floor(p3.b * 255)
	}
end

local function v21(p4)
	local v22 = p4 or {}

	t1.TitleNameNoti = v22.Title or v22.Name or ""

	local Desc = v22.Desc or v22.Description or v22.Content or v22.Text or ""
	local ShowTime = v22.ShowTime or v22.Duration or v22.Time or v22.Delay or 10
	local Frame2 = Instance.new("Frame")
	local Frame3 = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local Frame4 = Instance.new("Frame")
	local ImageLabel = Instance.new("ImageLabel")
	local UICorner2 = Instance.new("UICorner")
	local TextLabel = Instance.new("TextLabel")
	local Frame5 = Instance.new("Frame")
	local ImageLabel2 = Instance.new("ImageLabel")
	local TextButton = Instance.new("TextButton")
	local TextLabel2 = Instance.new("TextLabel")

	Frame2.Name = "NotiFrame"
	Frame2.Parent = Frame
	Frame2.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	Frame2[nil --[[ constant not decoded ]]] = 1
	Frame2.ClipsDescendants = true
	Frame2.Position = UDim2.new(0, 0, 0, 0)
	Frame2.Size = UDim2.new(1, 0, 0, 0)
	Frame2.AutomaticSize = Enum.AutomaticSize.Y
	Frame2.ZIndex = 999999
	Frame3.Name = "Noticontainer"
	Frame3.Parent = Frame2
	Frame3.Position = UDim2.new(1, 0, 0, 0)
	Frame3.Size = UDim2.new(1, 0, 1, 6)
	Frame3.AutomaticSize = Enum.AutomaticSize.Y
	Frame3.BackgroundColor3 = Color3.fromRGB(48, 47, 55)
	Frame3.ZIndex = 999999
	UICorner.CornerRadius = UDim.new(0, 4)
	UICorner.Parent = Frame3

	local UIStroke2 = Instance.new("UIStroke", Frame3)

	UIStroke2.Thickness = 1
	UIStroke2.Color = Color3.fromRGB(90, 90, 70)
	Frame4.Name = "Topnoti"
	Frame4.Parent = Frame3
	Frame4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	Frame4[nil --[[ constant not decoded ]]] = 1
	Frame4.Position = UDim2.new(0, 0, 0, 5)
	Frame4.Size = UDim2.new(1, 0, 0, 25)
	Frame4.ZIndex = 999999
	ImageLabel.Name = "Ruafimg"
	ImageLabel.Parent = Frame4
	ImageLabel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	ImageLabel[nil --[[ constant not decoded ]]] = 1

	local UDim2_

	if t1.T1 then
		ImageLabel.Position = UDim2.new(0, 5, 0, 5)
		UDim2_ = UDim2
	else
		ImageLabel.Position = UDim2.new(0, 5, 0, 0)
		UDim2_ = UDim2
	end

	local new = UDim2_.new
	local v39

	if not t1.T1 then
		if t1.T1 then
			v39 = new(0, 25, 0, 15)
		else
			v39 = new(0, 25, 0, 25)
		end
	elseif t1.T1 then
		v39 = new(0, 30, 0, 15)
	else
		v39 = new(0, 30, 0, 25)
	end

	ImageLabel.Size = v39
	ImageLabel.Image = t1.UIColor["Logo Image"]
	ImageLabel.ZIndex = 999999
	UICorner2.CornerRadius = UDim.new(1, 0)
	UICorner2.Name = "RuafimgCorner"
	UICorner2.Parent = ImageLabel
	TextLabel.Text = "<font color=\"rgb(" .. (tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[1]) .. "," .. tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[2]) .. "," .. tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[3])) .. ")\">Teddy Hub</font> " .. t1.TitleNameNoti
	TextLabel.Name = "TextLabelNoti"
	TextLabel.Parent = Frame4
	TextLabel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	TextLabel[nil --[[ constant not decoded ]]] = 1

	local uDim2New

	if t1.T1 then
		TextLabel.Position = UDim2.new(0, 40, 0, 0)
		uDim2New = UDim2.new
	else
		TextLabel.Position = UDim2.new(0, 35, 0, 0)
		uDim2New = UDim2.new
	end

	if t1.T1 then
		TextLabel.Size = uDim2New(1, -40, 1, 0)
		TextLabel.Font = Enum.Font.GothamBold
	else
		TextLabel.Size = uDim2New(1, -35, 1, 0)
		TextLabel.Font = Enum.Font.GothamBold
	end

	TextLabel.TextSize = 14
	TextLabel.TextWrapped = true
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.RichText = true
	TextLabel.TextColor3 = t1.UIColor["GUI Text Color"]
	TextLabel.ZIndex = 999999
	Frame5.Name = "CloseContainer"
	Frame5.Parent = Frame4
	Frame5.AnchorPoint = Vector2.new(1, 0.5)
	Frame5.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	Frame5[nil --[[ constant not decoded ]]] = 1
	Frame5.Position = UDim2.new(1, -4, 0.5, 0)
	Frame5.Size = UDim2.new(0, 22, 0, 22)
	Frame5.ZIndex = 999999
	ImageLabel2.Name = "CloseImage"
	ImageLabel2.Parent = Frame5
	ImageLabel2.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	ImageLabel2[nil --[[ constant not decoded ]]] = 1
	ImageLabel2.Size = UDim2.new(1, 0, 1, 0)
	ImageLabel2.Image = "rbxassetid://129781592728096"
	ImageLabel2.ImageRectOffset = Vector2.new(284, 4)
	ImageLabel2.ImageRectSize = Vector2.new(24, 24)
	ImageLabel2.ImageColor3 = t1.UIColor["Search Icon Color"]
	ImageLabel2.ZIndex = 999999
	TextButton.Parent = Frame5
	TextButton.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	TextButton[nil --[[ constant not decoded ]]] = 1
	TextButton.Size = UDim2.new(1, 0, 1, 0)
	TextButton.Font = Enum.Font.FredokaOne
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
	TextButton.TextSize = 14
	TextButton.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.ZIndex = 1000000

	if Desc ~= "" then
		TextLabel2.Name = "TextColor"
		TextLabel2.Parent = Frame3
		TextLabel2.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
		TextLabel2[nil --[[ constant not decoded ]]] = 1
		TextLabel2.Position = UDim2.new(0, 10, 0, 35)
		TextLabel2.Size = UDim2.new(1, -15, 0, 0)
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.Text = Desc
		TextLabel2.TextSize = 14
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.RichText = true
		TextLabel2.TextColor3 = t1.UIColor["Text Color"]
		TextLabel2.AutomaticSize = Enum.AutomaticSize.Y
		TextLabel2.TextWrapped = true
		TextLabel2.ZIndex = 999999
	end

	local function v41()
		TweenService:Create(Frame3, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
			Position = UDim2.new(1, 0, 0, 0)
		}):Play()
		wait(0.25)
		Frame2:Destroy()
	end

	TweenService:Create(Frame3, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
		Position = UDim2.new(0, 0, 0, 0)
	}):Play()
	TextButton.MouseEnter:Connect(function()
		TweenService:Create(ImageLabel2, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
			ImageColor3 = t1.UIColor["Search Icon Highlight Color"]
		}):Play()
	end)
	TextButton.MouseLeave:Connect(function()
		TweenService:Create(ImageLabel2, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
			ImageColor3 = t1.UIColor["Search Icon Color"]
		}):Play()
	end)
	TextButton.MouseButton1Click:Connect(function()
		wait(0.25)
		v41()
	end)
	spawn(function()
		wait(ShowTime)
		v41()
	end)
end

t3.Notify = function(...)
	local t5 = { ... }
	local v43, v44

	if t5[1] == t3 or type(t5[1]) == "table" and (t5[1].Notify or t5[1].CreateMain or t5[1].CreateSection or t5[1].Options) then
		v43 = t5[2] or {}
		v44 = t5[3]
	else
		v43 = t5[1] or {}
		v44 = t5[2]
	end

	if not t1.Config or v44 then
		local _, result = pcall(function()
			v21(v43)
		end)

		if result then
			warn("[Notify Error]:", result)
		end
	end
end
t3.CreateNoti = t3.Notify
t3.CreateMain = function(p5)
	t1.MainDesc = p5.Desc or ""
	cac = false

	local Frame2 = Instance.new("Frame")
	local ImageLabel = Instance.new("ImageLabel")
	local UICorner = Instance.new("UICorner")
	local Frame3 = Instance.new("Frame")
	local ImageLabel2 = Instance.new("ImageLabel")
	local TextLabel = Instance.new("TextLabel")
	local Frame4 = Instance.new("Frame")
	local UICorner2 = Instance.new("UICorner")
	local ScrollingFrame = Instance.new("ScrollingFrame")
	local UIListLayout2 = Instance.new("UIListLayout")
	local TextLabel2 = Instance.new("TextLabel")
	local Frame5 = Instance.new("Frame")
	local UIPageLayout = Instance.new("UIPageLayout")
	local Frame6 = Instance.new("Frame")
	local Frame7 = Instance.new("Frame")

	Frame2.Name = "Main"
	Frame2.Parent = t4.Gui
	Frame2.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
	Frame2[nil --[[ constant not decoded ]]] = 1
	Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
	Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame2.Size = UDim2.new(0, 629, 0, 359)
	v10(Frame2, Frame2)
	ImageLabel.Name = "maingui"
	ImageLabel.Parent = Frame2
	ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	ImageLabel[nil --[[ constant not decoded ]]] = 1
	ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel.Selectable = true
	ImageLabel.Size = UDim2.new(1, 30, 1, 30)
	ImageLabel.Image = "rbxassetid://129781592728096"
	ImageLabel.ScaleType = Enum.ScaleType.Slice
	ImageLabel.SliceCenter = Rect.new(15, 15, 175, 175)
	ImageLabel.SliceScale = 1.3
	ImageLabel.ImageColor3 = t1.UIColor["Border Color"]
	ImageLabel.ImageTransparency = 1
	ImageLabel.ImageColor3 = t1.UIColor["Title Text Color"]
	TextLabel.Text = "<font color=\"rgb(" .. (tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[1]) .. "," .. tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[2]) .. "," .. tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[3])) .. ")\">" .. (p5.Title or "Teddy Hub") .. " </font> " .. (p5.Desc or ": Blox Fruits")

	local ImageLabel3 = Instance.new("ImageLabel")

	ImageLabel3.Name = "MainContainer"
	ImageLabel3.Parent = Frame2
	ImageLabel3.BackgroundColor3 = t1.UIColor["Background Main Color"]
	ImageLabel3.Size = UDim2.new(1, 0, 1, 0)

	local UIStroke2 = Instance.new("UIStroke", ImageLabel3)

	UIStroke2.Thickness = 1
	UIStroke2.Color = Color3.fromRGB(90, 90, 70)

	local UIGradient = Instance.new("UIGradient", ImageLabel3)

	UIGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200))
	})
	UIGradient.Rotation = 90
	UIGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.92),
		NumberSequenceKeypoint.new(1, 0.92)
	})
	t1.ReadyForGuiLoaded = true
	UICorner.CornerRadius = UDim.new(0, 4)
	UICorner.Name = "MainCorner"
	UICorner.Parent = ImageLabel3
	Frame6.Name = "Concacontainer"
	Frame6.Parent = ImageLabel3
	Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame6[nil --[[ constant not decoded ]]] = 1
	Frame6.ClipsDescendants = true
	Frame6.Position = UDim2.new(0, 0, 0, 30)
	Frame6.Size = UDim2.new(1, 0, 1, -30)
	Frame7.Name = "Concacmain"
	Frame7.Parent = Frame6
	Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame7[nil --[[ constant not decoded ]]] = 1
	Frame7.Selectable = true
	Frame7.Size = UDim2.new(1, 0, 1, 0)
	Frame3.Name = "TopMain"
	Frame3.Parent = ImageLabel3
	Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame3[nil --[[ constant not decoded ]]] = 1
	Frame3.Size = UDim2.new(1, 0, 0, 25)

	local Frame8 = Instance.new("Frame", Frame3)

	Frame8.Name = "TopStroke"
	Frame8.BackgroundColor3 = Color3.fromRGB(90, 90, 70)
	Frame8[nil --[[ constant not decoded ]]] = 0.6
	Frame8.BorderSizePixel = 0
	Frame8.Position = UDim2.new(0, 0, 1, -1)
	Frame8.Size = UDim2.new(1, 0, 0, 1)
	ImageLabel2.Name = "Ruafimg"
	ImageLabel2.Parent = Frame3
	ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel2[nil --[[ constant not decoded ]]] = 1

	local n1 = 0
	local n2 = 5
	local n3 = 0

	ImageLabel2.Position = UDim2.new(n1, n2, n3, t1.T1 and 5 or 0)
	ImageLabel2.Size = UDim2.new(n1, t1.T1 and 30 or 25, n3, t1.T1 and 15 or 25)
	ImageLabel2.Image = "rbxassetid://139680899478857"
	TextLabel.Name = "TextLabelMain"
	TextLabel.Parent = Frame3
	TextLabel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	TextLabel[nil --[[ constant not decoded ]]] = 1
	TextLabel.Position = UDim2.new(n1, t1.T1 and 40 or 35, 0, 0)
	TextLabel.Size = UDim2.new(1, t1.T1 and -40 or -35, 1, 0)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.RichText = true
	TextLabel.TextSize = 16
	TextLabel.TextWrapped = true
	TextLabel.TextXAlignment = Enum.TextXAlignment.Center
	TextLabel.TextColor3 = t1.UIColor["GUI Text Color"]
	TextLabel.Text = "<font color=\"rgb(" .. (tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[1]) .. "," .. tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[2]) .. "," .. tostring(t4.Getcolor(t1.UIColor["Title Text Color"])[3])) .. ")\">Teddy Hub </font> : Blox Fruits"
	Frame4.Name = "Background1"
	Frame4.Parent = Frame7
	Frame4.Position = UDim2.new(0, 5, 0, 0)
	Frame4.Size = UDim2.new(0, 160, 0, 325)
	Frame4[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
	Frame4.BackgroundColor3 = t1.UIColor["Background 1 Color"]

	local UIGradient2 = Instance.new("UIGradient", Frame4)

	UIGradient2.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.1),
		NumberSequenceKeypoint.new(1, 0.1)
	})
	UIGradient2.Name = "thua"
	UIGradient2.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 22)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 44, 44))
	})

	local UIStroke3 = Instance.new("UIStroke", Frame4)

	UIStroke3.Color = Color3.fromRGB(90, 90, 70)
	UIStroke3.Thickness = 1
	UICorner2.CornerRadius = UDim.new(0, 4)
	UICorner2.Parent = Frame4
	ScrollingFrame.Name = "ControlList"
	ScrollingFrame.Parent = Frame4
	ScrollingFrame.Active = true
	ScrollingFrame.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	ScrollingFrame[nil --[[ constant not decoded ]]] = 1
	ScrollingFrame.BorderColor3 = Color3.fromRGB(27, 42, 53)
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.Position = UDim2.new(0, 0, 0, 30)
	ScrollingFrame.Size = UDim2.new(1, -5, 1, -30)
	ScrollingFrame.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	ScrollingFrame.ScrollBarThickness = 5
	ScrollingFrame.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
	UIListLayout2.Parent = ScrollingFrame
	UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout2.Padding = UDim.new(0, 5)
	TextLabel2.Name = "GUITextColor"
	TextLabel2.Parent = Frame4
	TextLabel2.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	TextLabel2[nil --[[ constant not decoded ]]] = 1
	TextLabel2.Position = UDim2.new(0, 5, 0, 0)
	TextLabel2.Size = UDim2.new(1, 0, 0, 25)
	TextLabel2.Font = Enum.Font.GothamBold
	TextLabel2.Text = "by vhai"
	TextLabel2.TextSize = 14
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
	TextLabel2.TextColor3 = t1.UIColor["GUI Text Color"]
	Frame5.Name = "MainPage"
	Frame5.Parent = Frame7
	Frame5.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
	Frame5[nil --[[ constant not decoded ]]] = 1
	Frame5.ClipsDescendants = true
	Frame5.Position = UDim2.new(0, 170, 0, 0)
	Frame5.Size = UDim2.new(0, 453, 0, 325)
	UIPageLayout.Name = "UIPage"
	UIPageLayout.Parent = Frame5
	UIPageLayout.FillDirection = Enum.FillDirection.Vertical
	UIPageLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIPageLayout.EasingDirection = Enum.EasingDirection.InOut
	UIPageLayout.EasingStyle = Enum.EasingStyle.Quart
	UIPageLayout.Padding = UDim.new(0, 10)
	UIPageLayout.TweenTime = t1.UIColor["Tween Animation 1 Speed"]
	UIListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout2.AbsoluteContentSize.Y + 5)
	end)

	local ImageLabel4 = Instance.new("ImageLabel", Frame2)

	ImageLabel4.Name = "Shadow"
	ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel4.BackgroundColor3 = Color3.fromRGB(163, 162, 165)
	ImageLabel4[nil --[[ constant not decoded ]]] = 1
	ImageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel4.Size = UDim2.new(1, 40, 1, 40)
	ImageLabel4.ZIndex = 0
	ImageLabel4.Image = "rbxassetid://5028857084"
	ImageLabel4.ImageTransparency = 0.35
	ImageLabel4.ScaleType = Enum.ScaleType.Slice
	ImageLabel4.SliceCenter = Rect.new(24, 24, 276, 276)

	local Frame9 = Instance.new("Frame")
	local UICorner3 = Instance.new("UICorner")
	local Frame10 = Instance.new("Frame")
	local ImageLabel5 = Instance.new("ImageLabel")
	local TextButton = Instance.new("TextButton")
	local TextBox = Instance.new("TextBox")

	Frame9.Name = "Page Search"
	Frame9.Parent = Frame4
	Frame9.AnchorPoint = Vector2.new(1, 0)
	Frame9.BackgroundColor3 = Color3.fromRGB(37, 36, 44)
	Frame9.Position = UDim2.new(1, -5, 0, 5)
	Frame9.Size = UDim2.new(0, 20, 0, 20)
	Frame9.ClipsDescendants = true
	UICorner3.CornerRadius = UDim.new(0, 2)
	UICorner3.Name = "PageSearchCorner"
	UICorner3.Parent = Frame9
	Frame10.Name = "SearchFrame"
	Frame10.Parent = Frame9
	Frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame10[nil --[[ constant not decoded ]]] = 1
	Frame10.Size = UDim2.new(0, 20, 0, 20)
	ImageLabel5.Name = "SearchIcon"
	ImageLabel5.Parent = Frame10
	ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
	ImageLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel5[nil --[[ constant not decoded ]]] = 1
	ImageLabel5.Position = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel5.Size = UDim2.new(0, 16, 0, 16)
	ImageLabel5.Image = "rbxassetid://8154282545"
	ImageLabel5.ImageColor3 = t1.UIColor["Search Icon Color"]
	TextButton.Name = "Search Button"
	TextButton.Parent = Frame10
	TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextButton[nil --[[ constant not decoded ]]] = 1
	TextButton.Size = UDim2.new(1, 0, 1, 0)
	TextButton.Font = Enum.Font.SourceSans
	TextButton.Text = ""
	TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
	TextButton.TextSize = 14
	TextBox.Name = "Search Box"
	TextBox.Parent = Frame9
	TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TextBox[nil --[[ constant not decoded ]]] = 1
	TextBox.Position = UDim2.new(0, 30, 0, 0)
	TextBox.Size = UDim2.new(1, -30, 1, 0)
	TextBox.Font = Enum.Font.GothamBold
	TextBox.Text = ""
	TextBox.TextSize = 14
	TextBox.TextXAlignment = Enum.TextXAlignment.Left
	TextBox.PlaceholderText = "Search section or function"
	TextBox.PlaceholderColor3 = t1.UIColor["Placeholder Text Color"]
	TextBox.TextColor3 = t1.UIColor["Text Color"]

	local u78 = true

	TextButton.MouseEnter:Connect(function()
		TweenService:Create(ImageLabel5, TweenInfo.new(t1.UIColor["Tween Animation 3 Speed"]), {
			ImageColor3 = t1.UIColor["Search Icon Highlight Color"]
		}):Play()
	end)
	TextButton.MouseLeave:Connect(function()
		TweenService:Create(ImageLabel5, TweenInfo.new(t1.UIColor["Tween Animation 3 Speed"]), {
			ImageColor3 = t1.UIColor["Search Icon Color"]
		}):Play()
	end)
	TextButton.MouseButton1Click:Connect(function()
		u78 = not u78

		local uDim2 = u78 and UDim2.new(0, 150, 0, 20) or UDim2.new(0, 20, 0, 20)

		game.TweenService:Create(Frame9, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
			Size = uDim2
		}):Play()
	end)

	local uDim2 = u78 and UDim2.new(0, 150, 0, 20) or UDim2.new(0, 20, 0, 20)

	game.TweenService:Create(Frame9, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
		Size = uDim2
	}):Play()

	local layoutOrder = -1
	local layoutOrder2 = -1
	local n4 = 1

	u3 = function()
		for _, child in pairs(ScrollingFrame:GetChildren()) do
			if not child:IsA("UIListLayout") then
				child.Visible = true
			end
		end

		for _, child in pairs(Frame5:GetChildren()) do
			if not child:IsA("UIPageLayout") and not child:IsA("UICorner") then
				child.Visible = true
			end
		end

		for k, v in pairs(t2) do
			k.Visible = true

			for _, v2 in pairs(v) do
				v2.Visible = true
			end
		end
	end
	TextBox:GetPropertyChangedSignal("Text"):Connect(function()
		local Text = TextBox.Text

		if Text == "" then
			u3()
		else
			for k, v in pairs(t2) do
				k.Visible = false

				for _, v2 in pairs(v) do
					v2.Visible = false
				end
			end

			for _, child in pairs(ScrollingFrame:GetChildren()) do
				if not child:IsA("UIListLayout") then
					child.Visible = false
				end
			end

			for _, child in pairs(Frame5:GetChildren()) do
				if not child:IsA("UIPageLayout") and not child:IsA("UICorner") then
					child.Visible = false
				end
			end

			for k, v in pairs(t1.listfunction) do
				for _, v2 in pairs(v) do
					if string.find(v2.Name:lower(), Text:lower()) then
						if v2.Call then
							v2.Call()
						end

						local v105 = t1.listtab[k]

						if v105 then
							v105[1].Visible = true
							v105[2].Visible = true
							v105[3].Visible = true

							local tweenAnimation1Speed = t1.UIColor["Tween Animation 1 Speed"]

							UIPageLayout.TweenTime = 0
							UIPageLayout:JumpTo(v105[2])
							task.wait()
							UIPageLayout.TweenTime = tweenAnimation1Speed
						end
					end
				end
			end
		end
	end)

	return {
		CreatePage = function(p6)
			local text = tostring(p6.Page_Name)
			local text2 = tostring(p6.Page_Title)

			layoutOrder2 += 1
			layoutOrder += 1

			local Frame11 = Instance.new("Frame")
			local Frame12 = Instance.new("Frame")
			local UICorner4 = Instance.new("UICorner")
			local Frame13 = Instance.new("Frame")
			local Frame14 = Instance.new("Frame")
			local UICorner5 = Instance.new("UICorner")
			local Frame15 = Instance.new("Frame")
			local TextLabel3 = Instance.new("TextLabel")
			local TextButton2 = Instance.new("TextButton")

			Frame11.Name = text .. "_Control"
			Frame11.Parent = ScrollingFrame
			Frame11.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			Frame11[nil --[[ constant not decoded ]]] = 1
			Frame11.Size = UDim2.new(1, -10, 0, 25)
			Frame11.LayoutOrder = layoutOrder
			Frame12.Parent = Frame11
			Frame12.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			Frame12[nil --[[ constant not decoded ]]] = 1
			Frame12.Position = UDim2.new(0, 5, 0, 0)
			Frame12.Size = UDim2.new(1, -5, 1, 0)
			UICorner4.CornerRadius = UDim.new(0, 4)
			UICorner4.Name = "TabNameCorner"
			UICorner4.Parent = Frame12
			Frame13.Name = "Line"
			Frame13.Parent = Frame12
			Frame13.AnchorPoint = Vector2.new(0, 0.5)
			Frame13.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			Frame13[nil --[[ constant not decoded ]]] = 1
			Frame13.Position = UDim2.new(0, 0, 0.5, 0)
			Frame13.Size = UDim2.new(0, 14, 1, 0)
			Frame14.Name = "PageInLine"
			Frame14.Parent = Frame13
			Frame14.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame14.BorderSizePixel = 0
			Frame14.Position = UDim2.new(0.5, 0, 0.5, 0)
			Frame14.Size = UDim2.new(1, -10, 1, -10)
			Frame14.BackgroundColor3 = t1.UIColor["Page Selected Color"]
			Frame14[nil --[[ constant not decoded ]]] = 1
			UICorner5.Name = "LineCorner"
			UICorner5.Parent = Frame14
			Frame15.Name = "TabTitleContainer"
			Frame15.Parent = Frame12
			Frame15.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			Frame15[nil --[[ constant not decoded ]]] = 1
			Frame15.Position = UDim2.new(0, 15, 0, 0)
			Frame15.Size = UDim2.new(1, -15, 1, 0)
			TextLabel3.Name = "GUITextColor"
			TextLabel3.Parent = Frame15
			TextLabel3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			TextLabel3[nil --[[ constant not decoded ]]] = 1
			TextLabel3.Size = UDim2.new(1, 0, 1, 0)
			TextLabel3.Font = Enum.Font.GothamBold
			TextLabel3.Text = text
			TextLabel3.TextColor3 = Color3.fromRGB(230, 230, 230)
			TextLabel3.TextSize = 14
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.TextColor3 = t1.UIColor["GUI Text Color"]
			TextButton2.Name = "PageButton"
			TextButton2.Parent = Frame11
			TextButton2.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			TextButton2[nil --[[ constant not decoded ]]] = 1
			TextButton2.Size = UDim2.new(1, 0, 1, 0)
			TextButton2.Font = Enum.Font.SourceSans
			TextButton2.Text = ""
			TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
			TextButton2.TextSize = 14

			local Frame16 = Instance.new("Frame")
			local UICorner6 = Instance.new("UICorner")
			local TextLabel4 = Instance.new("TextLabel")
			local ScrollingFrame2 = Instance.new("ScrollingFrame")
			local UIListLayout3 = Instance.new("UIListLayout")
			local v123 = n4

			n4 += 1
			Frame16.Name = "Page" .. v123
			Frame16.Parent = Frame5
			Frame16.BackgroundColor3 = t1.UIColor["Background 1 Color"]
			Frame16.Position = UDim2.new(0, 190, 0, 30)
			Frame16.Size = UDim2.new(0, 453, 0, 325)
			Frame16.LayoutOrder = layoutOrder2
			Frame16[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
			UICorner6.CornerRadius = UDim.new(0, 4)
			UICorner6.Parent = Frame16
			TextLabel4.Name = "GUITextColor"
			TextLabel4.Parent = Frame16
			TextLabel4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			TextLabel4[nil --[[ constant not decoded ]]] = 1
			TextLabel4.Position = UDim2.new(0, 5, 0, 0)
			TextLabel4.Size = UDim2.new(1, 0, 0, 25)
			TextLabel4.Font = Enum.Font.GothamBold
			TextLabel4.Text = text2
			TextLabel4.TextSize = 16
			TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel4.TextColor3 = t1.UIColor["GUI Text Color"]
			ScrollingFrame2.Name = "PageList"
			ScrollingFrame2.Parent = Frame16
			ScrollingFrame2.Active = true
			ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
			ScrollingFrame2[nil --[[ constant not decoded ]]] = 1
			ScrollingFrame2.BorderColor3 = Color3.fromRGB(27, 42, 53)
			ScrollingFrame2.BorderSizePixel = 0
			ScrollingFrame2.Position = UDim2.new(0, 5, 0, 30)
			ScrollingFrame2.Size = UDim2.new(1, -10, 1, -30)
			ScrollingFrame2.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
			ScrollingFrame2.ScrollBarThickness = 5
			ScrollingFrame2.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
			ScrollingFrame2.ScrollingEnabled = true
			ScrollingFrame2.VerticalScrollBarInset = Enum.ScrollBarInset.Always
			UIListLayout3.Name = "Pagelistlayout"
			UIListLayout3.Parent = ScrollingFrame2
			UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout3.Padding = UDim.new(0, 5)
			UIListLayout3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, UIListLayout3.AbsoluteContentSize.Y)
			end)

			local Frame17 = Instance.new("Frame")
			local UICorner7 = Instance.new("UICorner")
			local Frame18 = Instance.new("Frame")
			local ImageLabel6 = Instance.new("ImageLabel")
			local TextButton3 = Instance.new("TextButton")
			local TextBox2 = Instance.new("TextBox")

			Frame17.Name = "Page Search"
			Frame17.Parent = Frame16
			Frame17.AnchorPoint = Vector2.new(1, 0)
			Frame17.BackgroundColor3 = Color3.fromRGB(37, 36, 44)
			Frame17.Position = UDim2.new(1, -5, 0, 5)
			Frame17.Size = UDim2.new(0, 20, 0, 20)
			Frame17.ClipsDescendants = true
			UICorner7.CornerRadius = UDim.new(0, 2)
			UICorner7.Name = "PageSearchCorner"
			UICorner7.Parent = Frame17
			Frame18.Name = "SearchFrame"
			Frame18.Parent = Frame17
			Frame18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Frame18[nil --[[ constant not decoded ]]] = 1
			Frame18.Size = UDim2.new(0, 20, 0, 20)
			ImageLabel6.Name = "SearchIcon"
			ImageLabel6.Parent = Frame18
			ImageLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
			ImageLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ImageLabel6[nil --[[ constant not decoded ]]] = 1
			ImageLabel6.Position = UDim2.new(0.5, 0, 0.5, 0)
			ImageLabel6.Size = UDim2.new(0, 16, 0, 16)
			ImageLabel6.Image = "rbxassetid://8154282545"
			ImageLabel6.ImageColor3 = t1.UIColor["Search Icon Color"]
			TextButton3.Name = "Search Button"
			TextButton3.Parent = Frame18
			TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextButton3[nil --[[ constant not decoded ]]] = 1
			TextButton3.Size = UDim2.new(1, 0, 1, 0)
			TextButton3.Font = Enum.Font.SourceSans
			TextButton3.Text = ""
			TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
			TextButton3.TextSize = 14
			TextBox2.Name = "Search Box"
			TextBox2.Parent = Frame17
			TextBox2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextBox2[nil --[[ constant not decoded ]]] = 1
			TextBox2.Position = UDim2.new(0, 30, 0, 0)
			TextBox2.Size = UDim2.new(1, -30, 1, 0)
			TextBox2.Font = Enum.Font.GothamBold
			TextBox2.Text = ""
			TextBox2.TextSize = 14
			TextBox2.TextXAlignment = Enum.TextXAlignment.Left
			TextBox2.PlaceholderText = "Search section or function"
			TextBox2.PlaceholderColor3 = t1.UIColor["Placeholder Text Color"]
			TextBox2.TextColor3 = t1.UIColor["Text Color"]

			local u130 = false

			TextButton3.MouseEnter:Connect(function()
				TweenService:Create(ImageLabel6, TweenInfo.new(t1.UIColor["Tween Animation 3 Speed"]), {
					ImageColor3 = t1.UIColor["Search Icon Highlight Color"]
				}):Play()
			end)
			TextButton3.MouseLeave:Connect(function()
				TweenService:Create(ImageLabel6, TweenInfo.new(t1.UIColor["Tween Animation 3 Speed"]), {
					ImageColor3 = t1.UIColor["Search Icon Color"]
				}):Play()
			end)
			TextButton3.MouseButton1Click:Connect(function()
				u130 = not u130

				local uDim22 = u130 and UDim2.new(0, 150, 0, 20) or UDim2.new(0, 20, 0, 20)

				game.TweenService:Create(Frame17, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
					Size = uDim22
				}):Play()
			end)
			TextBox2:GetPropertyChangedSignal("Text"):Connect(function()
				local Text = TextBox2.Text

				if Text == "" then
					for _, child in pairs(ScrollingFrame:GetChildren()) do
						if not child:IsA("UIListLayout") then
							child.Visible = true
						end
					end

					for _, child in pairs(Frame5:GetChildren()) do
						if not child:IsA("UIPageLayout") and not child:IsA("UICorner") then
							child.Visible = true
						end
					end

					for k, v in pairs(t2) do
						k.Visible = true

						for _, v2 in pairs(v) do
							v2.Visible = true
						end
					end
				else
					for k, v in pairs(t2) do
						k.Visible = false

						for _, v2 in pairs(v) do
							v2.Visible = false
						end
					end

					for _, child in pairs(ScrollingFrame:GetChildren()) do
						if not child:IsA("UIListLayout") then
							child.Visible = false
						end
					end

					for _, child in pairs(Frame5:GetChildren()) do
						if not child:IsA("UIPageLayout") and not child:IsA("UICorner") then
							child.Visible = false
						end
					end

					for k, v in pairs(t1.listfunction) do
						for _, v2 in pairs(v) do
							if string.find(v2.Name:lower(), Text:lower()) then
								if v2.Call then
									v2.Call()
								end

								local v153 = t1.listtab[k]

								if v153 then
									v153[1].Visible = true
									v153[2].Visible = true
									v153[3].Visible = true

									local tweenAnimation1Speed = t1.UIColor["Tween Animation 1 Speed"]

									UIPageLayout.TweenTime = 0
									UIPageLayout:JumpTo(v153[2])
									task.wait()
									UIPageLayout.TweenTime = tweenAnimation1Speed
								end
							end
						end
					end
				end
			end)
			visiblealloff = function()
				for _, child in pairs(ScrollingFrame:GetChildren()) do
					if not child:IsA("UIListLayout") then
						child.Visible = false
					end
				end

				for _, child in pairs(Frame5:GetChildren()) do
					if not child:IsA("UIPageLayout") and not child:IsA("UICorner") then
						child.Visible = false
					end
				end
			end
			UIGradient2 = visiblealloff

			for k, child in pairs(ScrollingFrame:GetChildren()) do
				if not child:IsA("UIListLayout") and k == 2 then
					child.Frame.Line.PageInLine[nil --[[ constant not decoded ]]] = 0
				end
			end

			TextButton2.MouseButton1Click:Connect(function()
				if tostring(UIPageLayout.CurrentPage) == Frame16.Name then
					return
				end

				for _, child in pairs(Frame5:GetChildren()) do
					if not child:IsA("UIPageLayout") and not child:IsA("UICorner") then
						child.Visible = false
					end
				end

				Frame16.Visible = true
				UIPageLayout:JumpTo(Frame16)

				local children, v164 = ScrollingFrame:GetChildren()

				for _, v in next, children, v164 do
					if not v:IsA("UIListLayout") then
						if v.Name == text .. "_Control" then
							TweenService:Create(v.Frame.Line.PageInLine, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
								[nil --[[ constant not decoded ]]] = 0
							}):Play()
						else
							TweenService:Create(v.Frame.Line.PageInLine, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
								[nil --[[ constant not decoded ]]] = 1
							}):Play()
						end
					end
				end
			end)

			local t6

			t6 = {
				CreateSection = function(...)
					local t7 = { ... }
					local Section_Name = t7[1]
					local v170 = t7[2]
					local v171 = t7[3]
					local v172 = t7[4]

					if t7[1] == t6 or type(t7[1]) == "table" and (t7[1].CreateSection or t7[1].AddSection) then
						Section_Name = t7[2]
						v170 = t7[3]
						v171 = t7[4]
						v172 = t7[5]
					end

					if type(Section_Name) == "table" then
						Section_Name = Section_Name.Section_Name or Section_Name.Name or Section_Name.Title or tostring(Section_Name)
					end

					local text3 = tostring(Section_Name or "Section")
					local v174 = text3:lower():find("status") ~= nil
					local v175 = v170 or false
					local Frame19 = Instance.new("Frame")
					local UICorner8 = Instance.new("UICorner")
					local Frame20 = Instance.new("Frame")
					local TextLabel5 = Instance.new("TextLabel")
					local Frame21 = Instance.new("Frame")
					local UIGradient3 = Instance.new("UIGradient")
					local UIListLayout4 = Instance.new("UIListLayout")

					t1.listtab[Frame19] = {
						Frame11,
						Frame16,
						Frame19
					}
					t1.listfunction[Frame19] = {}
					Frame19.Name = text3 .. "_Dot"
					Frame19.Parent = ScrollingFrame2
					Frame19.Size = UDim2.new(1, -5, 0, 30)
					Frame19.BackgroundColor3 = t1.UIColor["Background 3 Color"]
					Frame19[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
					Frame19.ClipsDescendants = true
					t2[Frame19] = {}

					local UIStroke4 = Instance.new("UIStroke", Frame19)

					UIStroke4.Color = Color3.fromRGB(90, 90, 70)
					UIStroke4.Thickness = 1
					UICorner8.CornerRadius = UDim.new(0, 4)
					UICorner8.Parent = Frame19

					local UIGradient4 = Instance.new("UIGradient", Frame19)

					UIGradient4.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(38, 38, 46)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 48, 56))
					})
					UIGradient4.Rotation = 90
					UIGradient4.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.05),
						NumberSequenceKeypoint.new(1, 0.15)
					})
					Frame20.Name = "Topsec"
					Frame20.Parent = Frame19
					Frame20.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
					Frame20[nil --[[ constant not decoded ]]] = 1
					Frame20.Size = UDim2.new(0, 415, 0, 30)
					TextLabel5.Name = "Sectiontitle"
					TextLabel5.Parent = Frame20
					TextLabel5.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
					TextLabel5[nil --[[ constant not decoded ]]] = 1
					TextLabel5.Size = UDim2.new(1, 0, 1, 0)
					TextLabel5.Font = Enum.Font.GothamBold
					TextLabel5.Text = text3
					TextLabel5.TextSize = 14
					TextLabel5.TextColor3 = v172 and v172 or t1.UIColor["Section Text Color"]
					Frame21.Name = "Linesec"
					Frame21.Parent = Frame20
					Frame21.AnchorPoint = Vector2.new(0.5, 1)
					Frame21.BorderSizePixel = 0
					Frame21.Position = UDim2.new(0.5, 0, 1, -2)
					Frame21.Size = UDim2.new(1, -10, 0, 2)
					Frame21.BackgroundColor3 = v172 and v172 or t1.UIColor["Section Underline Color"]

					local ImageLabel7 = Instance.new("ImageLabel", Frame21)

					ImageLabel7.Name = "LineShadow"
					ImageLabel7.AnchorPoint = Vector2.new(0.5, 0.5)
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(163, 162, 165)
					ImageLabel7[nil --[[ constant not decoded ]]] = 1
					ImageLabel7.Position = UDim2.new(0.5, 0, 0.5, 0)
					ImageLabel7.Size = UDim2.new(1, 8, 1, 8)
					ImageLabel7.ZIndex = 0
					ImageLabel7.Image = "rbxassetid://5028857084"
					ImageLabel7.ImageTransparency = 0.6
					ImageLabel7.ScaleType = Enum.ScaleType.Slice
					ImageLabel7.SliceCenter = Rect.new(24, 24, 276, 276)
					UIGradient3.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.5, 0),
						NumberSequenceKeypoint.new(0.51, 0.02),
						NumberSequenceKeypoint.new(1, 1)
					})
					UIGradient3.Parent = Frame21

					local u186
					local u187 = false
					local UDim_

					if v175 then
						local Frame22 = Instance.new("Frame")
						local UICorner9 = Instance.new("UICorner")
						local ImageButton2 = Instance.new("ImageButton")
						local ImageButton3 = Instance.new("ImageButton")
						local TextButton4 = Instance.new("TextButton")

						TextButton4.Name = "VisibilityButton"
						TextButton4.Parent = Frame20
						TextButton4.AnchorPoint = Vector2.new(1, 0.5)
						TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextButton4[nil --[[ constant not decoded ]]] = 1
						TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextButton4.BorderSizePixel = 0
						TextButton4.Font = Enum.Font.SourceSans
						TextButton4.Text = ""
						TextButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
						TextButton4.TextSize = 14
						TextButton4.ZIndex = 2
						TextButton4.Position = UDim2.new(1, -5, 0.5, 0)
						TextButton4.Size = UDim2.new(0, 20, 0, 20)
						Frame22.Name = "VisibilitySectionFrame"
						Frame22.Parent = Frame20
						Frame22.AnchorPoint = Vector2.new(1, 0.5)
						Frame22.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
						Frame22.BorderColor3 = Color3.fromRGB(0, 0, 0)
						Frame22.BorderSizePixel = 0
						Frame22.Position = UDim2.new(1, -5, 0.5, 0)
						Frame22.Size = UDim2.new(0, 20, 0, 20)
						UICorner9.CornerRadius = UDim.new(0, 4)
						UICorner9.Name = "VisibilitySectionFrameCorner"
						UICorner9.Parent = Frame22
						ImageButton2.Name = "visibility"
						ImageButton2.Parent = Frame22
						ImageButton2.AnchorPoint = Vector2.new(0.5, 0.5)
						ImageButton2[nil --[[ constant not decoded ]]] = 1
						ImageButton2.LayoutOrder = 4
						ImageButton2.Position = UDim2.new(0.5, 0, 0.5, 0)
						ImageButton2.Size = UDim2.new(1, -4, 1, -4)
						ImageButton2.ZIndex = 2
						ImageButton2.Image = "rbxassetid://3926307971"
						ImageButton2.ImageRectOffset = Vector2.new(84, 44)
						ImageButton2.ImageRectSize = Vector2.new(36, 36)
						ImageButton2.ImageTransparency = 1
						ImageButton3.Name = "visibility_off"
						ImageButton3.Parent = Frame22
						ImageButton3.AnchorPoint = Vector2.new(0.5, 0.5)
						ImageButton3[nil --[[ constant not decoded ]]] = 1
						ImageButton3.LayoutOrder = 4
						ImageButton3.Position = UDim2.new(0.5, 0, 0.5, 0)
						ImageButton3.Size = UDim2.new(1, -4, 1, -4)
						ImageButton3.ZIndex = 2
						ImageButton3.Image = "rbxassetid://3926307971"
						ImageButton3.ImageRectOffset = Vector2.new(564, 44)
						ImageButton3.ImageRectSize = Vector2.new(36, 36)
						ImageButton3.ImageTransparency = 0
						TextButton4.MouseButton1Down:Connect(function()
							u187 = not u187
							TweenService:Create(ImageButton2, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"] / 2), {
								ImageTransparency = u187 and 0 or 1
							}):Play()
							wait(t1.UIColor["Tween Animation 1 Speed"] / 4)
							TweenService:Create(ImageButton3, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"] / 2), {
								ImageTransparency = u187 and 1 or 0
							}):Play()
							TweenService:Create(Frame19, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
								Size = UDim2.new(1, -5, 0, u187 and u186 or 30)
							}):Play()
						end)

						if v171 then
							local Frame23 = Instance.new("Frame")

							Frame23.Name = "SectionGap"
							Frame23.Parent = ScrollingFrame2
							Frame23.Size = UDim2.new(1, -5, 0, 30)
							Frame23.ClipsDescendants = true
							Frame23.Transparency = 1
						end

						UIGradient3.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.5, 0),
							NumberSequenceKeypoint.new(0.51, 0.02),
							NumberSequenceKeypoint.new(1, 1)
						})
						UIGradient3.Parent = Frame21
						UIListLayout4.Name = "SectionList"
						UIListLayout4.Parent = Frame19
						UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
						UDim_ = UDim
					else
						if v171 then
							local Frame22 = Instance.new("Frame")

							Frame22.Name = "SectionGap"
							Frame22.Parent = ScrollingFrame2
							Frame22.Size = UDim2.new(1, -5, 0, 30)
							Frame22.ClipsDescendants = true
							Frame22.Transparency = 1
						end

						UIGradient3.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.5, 0),
							NumberSequenceKeypoint.new(0.51, 0.02),
							NumberSequenceKeypoint.new(1, 1)
						})
						UIGradient3.Parent = Frame21
						UIListLayout4.Name = "SectionList"
						UIListLayout4.Parent = Frame19
						UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
						UDim_ = UDim
					end

					UIListLayout4.Padding = UDim_.new(0, 5)

					local n5 = -1

					UIListLayout4:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
						local v197 = UIListLayout4.AbsoluteContentSize.Y + 5

						if v197 == n5 then
							return
						end

						n5 = v197

						if not v175 then
							Frame19.Size = UDim2.new(1, -5, 0, v197)
						end

						u186 = v197

						if u187 then
							TweenService:Create(Frame19, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
								Size = UDim2.new(1, -5, 0, u186)
							}):Play()
						end
					end)

					local t8

					t8 = {
						IsStatusSection = v174,
						CreateToggle = function(p7, p8)
							local text4 = tostring(p7.Title or "")
							local Desc = p7.Desc
							local Default = p7.Default

							if Default == nil then
								Default = false
							end

							local v202 = p8 or function()
							end
							local Frame22 = Instance.new("Frame")
							local Frame23 = Instance.new("Frame")
							local ImageLabel8 = Instance.new("ImageLabel")
							local ImageLabel9 = Instance.new("ImageLabel")
							local TextLabel6 = Instance.new("TextLabel")
							local TextLabel7 = Instance.new("TextLabel")
							local Frame24 = Instance.new("Frame")
							local UICorner9 = Instance.new("UICorner")
							local TextButton4 = Instance.new("TextButton")
							local UIListLayout5 = Instance.new("UIListLayout")

							Frame22.Name = "ToggleFrame"
							Frame22.Parent = Frame19
							Frame22.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							Frame22[nil --[[ constant not decoded ]]] = 1
							Frame22.Position = UDim2.new(0, 0, 0.300000012, 0)
							Frame22.Size = UDim2.new(1, 0, 0, 0)
							Frame22.AutomaticSize = Enum.AutomaticSize.Y
							Frame23.Name = "TogFrame1"
							Frame23.Parent = Frame22
							Frame23.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame23.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							Frame23[nil --[[ constant not decoded ]]] = 1
							Frame23.Position = UDim2.new(0.5, 0, 0.5, 0)
							Frame23.Size = UDim2.new(1, -10, 0, 0)
							Frame23.AutomaticSize = Enum.AutomaticSize.Y
							ImageLabel8.Name = "checkbox"
							ImageLabel8.Parent = Frame23
							ImageLabel8.AnchorPoint = Vector2.new(1, 0.5)
							ImageLabel8.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							ImageLabel8[nil --[[ constant not decoded ]]] = 1
							ImageLabel8.Position = UDim2.new(1, -5, 0.5, 3)
							ImageLabel8.Size = UDim2.new(0, 25, 0, 25)
							ImageLabel8.Image = "rbxassetid://4552505888"
							ImageLabel8.ImageColor3 = t1.UIColor["Toggle Border Color"]
							ImageLabel9.Name = "check"
							ImageLabel9.Parent = ImageLabel8
							ImageLabel9.AnchorPoint = Vector2.new(0.5, 0.5)
							ImageLabel9.BackgroundColor3 = Color3.fromRGB(200, 0, 255)
							ImageLabel9[nil --[[ constant not decoded ]]] = 0
							ImageLabel9.Position = UDim2.new(0.5, 0, 0.5, 0)
							ImageLabel9.Size = UDim2.new(0, 0, 0, 0)
							ImageLabel9.Image = ""
							ImageLabel9.ImageColor3 = t1.UIColor["Toggle Checked Color"]

							local n6 = 5

							if Desc then
								n6 = 0
								TextLabel6.Name = "ToggleDesc"
								TextLabel6.Parent = Frame23
								TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
								TextLabel6[nil --[[ constant not decoded ]]] = 1
								TextLabel6.Position = UDim2.new(0, 15, 0, 20)
								TextLabel6.Size = UDim2.new(1, -50, 0, 0)
								TextLabel6.Font = Enum.Font.GothamBlack
								TextLabel6.Text = Desc
								TextLabel6.TextSize = 13
								TextLabel6.TextWrapped = true
								TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
								TextLabel6.RichText = true
								TextLabel6.AutomaticSize = Enum.AutomaticSize.Y
								TextLabel6.TextColor3 = t1.UIColor["Toggle Desc Color"]
							else
								TextLabel6.Text = ""
							end

							TextLabel7.Name = "TextColor"
							TextLabel7.Parent = Frame23
							TextLabel7.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							TextLabel7[nil --[[ constant not decoded ]]] = 1
							TextLabel7.Position = UDim2.new(0, 10, 0, n6)
							TextLabel7.Size = UDim2.new(1, -10, 0, 20)
							TextLabel7.Font = v174 and Enum.Font.GothamMedium or Enum.Font.GothamBlack
							TextLabel7.Text = text4
							TextLabel7.TextSize = v174 and 13 or 14
							TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel7.TextYAlignment = Enum.TextYAlignment.Center
							TextLabel7.RichText = true
							TextLabel7.AutomaticSize = Enum.AutomaticSize.Y
							TextLabel7.TextColor3 = t1.UIColor["Text Color"]
							Frame24.Name = "Background1"
							Frame24.Parent = Frame23
							Frame24.Size = UDim2.new(1, 0, 1, 6)
							Frame24.ZIndex = 0
							Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
							Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
							UICorner9.CornerRadius = UDim.new(0, 4)
							UICorner9.Name = "ToggleCorner"
							UICorner9.Parent = Frame24
							TextButton4.Name = "ToggleButton"
							TextButton4.Parent = Frame23
							TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							TextButton4[nil --[[ constant not decoded ]]] = 1
							TextButton4.AnchorPoint = Vector2.new(1, 0.5)
							TextButton4.Size = UDim2.new(0, 25, 0, 25)
							TextButton4.Position = UDim2.new(1, -5, 0.5, 3)
							TextButton4.Font = Enum.Font.SourceSans
							TextButton4.Text = ""
							TextButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
							TextButton4.TextSize = 14
							UIListLayout5.Name = "ToggleList"
							UIListLayout5.Parent = Frame22
							UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center
							UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
							UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center
							UIListLayout5.Padding = UDim.new(0, 5)
							Instance.new("UICorner", ImageLabel9).CornerRadius = UDim.new(0, 2)

							local function v214(p9)
								local uDim22 = p9 and UDim2.new(1, -12, 1, -12) or UDim2.new(0, 0, 0, 0)
								local uDim23 = UDim2.new(0.5, 0, 0.5, 0)
								local vector2 = Vector2.new(0.5, 0.5)

								game.TweenService:Create(ImageLabel9, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
									Size = uDim22,
									Position = uDim23,
									AnchorPoint = vector2
								}):Play()
								v202(p9)
							end

							v214(Default)

							local t9 = {
								SetStage = function(p10)
									if p10 ~= Default then
										ButtonClick()
									end
								end
							}

							t9.SetValue = t9.SetStage
							t9.GetValue = function()
								return Default
							end

							local t10 = {
								name = text4,
								type = "toggle",
								value = Default,
								Page_Name = text,
								Section_Name = text3,
								FunctionCreate = t9
							}

							t3.Options[text4] = t10

							if type(getgenv().Options) == "table" then
								getgenv().Options[text4] = t10
							end

							local function v220()
								Default = not Default

								if t10 then
									t10.value = Default
								end

								v214(Default)
							end

							TextButton4.MouseButton1Down:Connect(function()
								v220()
							end)
							visibleon = function()
								Frame22.Visible = true
							end
							table.insert(t1.listfunction[Frame19], {
								Type = "Toggle",
								Name = text4,
								Call = visibleon
							})
							table.insert(t2[Frame19], Frame22)

							return t9
						end,
						CreateButton = function(p11, p12)
							local Title = p11.Title
							local v222 = p12 or function()
							end
							local Frame22 = Instance.new("Frame", Frame19)

							Frame22.LayoutOrder = 0
							Frame22.BorderMode = Enum.BorderMode.Outline
							Frame22.Selectable = false
							Frame22.AnchorPoint = Vector2.new(0, 0)
							Frame22.AutomaticSize = Enum.AutomaticSize.None
							Frame22.Size = UDim2.new(1, 0, 0, 40)
							Frame22.Draggable = false
							Frame22.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.20784313976764679)
							Frame22.Style = Enum.FrameStyle.Custom
							Frame22.Transparency = 1
							Frame22[nil --[[ constant not decoded ]]] = 1
							Frame22.SelectionOrder = 0
							Frame22.SizeConstraint = Enum.SizeConstraint.RelativeXY
							Frame22.BackgroundColor3 = Color3.new(0.63921570777893066, 0.63529413938522339, 0.64705884456634521)

							local Frame23 = Instance.new("Frame", Frame22)

							Frame23.LayoutOrder = 0
							Frame23.BorderMode = Enum.BorderMode.Outline
							Frame23.Selectable = false
							Frame23.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame23.AutomaticSize = Enum.AutomaticSize.None
							Frame23.Size = UDim2.new(1, -10, 1, 0)
							Frame23.Draggable = false
							Frame23.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.20784313976764679)
							Frame23.Style = Enum.FrameStyle.Custom
							Frame23.SizeConstraint = Enum.SizeConstraint.RelativeXY
							Frame23.Transparency = t1.UIColor["Background 1 Transparency"]
							Frame23[nil --[[ constant not decoded ]]] = 0.25
							Frame23.Position = UDim2.new(0.5, 0, 0.5, 0)
							Frame23.SelectionOrder = 0
							Frame23.BackgroundColor3 = t1.UIColor["Background 1 Color"]
							Instance.new("UICorner", Frame23).CornerRadius = UDim.new(0, 10)

							local Frame24 = Instance.new("Frame", Frame23)

							Frame24.LayoutOrder = 0
							Frame24.BorderMode = Enum.BorderMode.Outline
							Frame24.Selectable = false
							Frame24.AnchorPoint = Vector2.new(0, 0)
							Frame24.ZIndex = 2
							Frame24.AutomaticSize = Enum.AutomaticSize.None
							Frame24.Draggable = false
							Frame24.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.20784313976764679)
							Frame24.Style = Enum.FrameStyle.Custom
							Frame24.Transparency = 1
							Frame24[nil --[[ constant not decoded ]]] = 1
							Frame24.SelectionOrder = 0
							Frame24.SizeConstraint = Enum.SizeConstraint.RelativeXY
							Frame24.BackgroundColor3 = Color3.new(0.18823529779911041, 0.18823529779911041, 0.21960784494876862)
							Instance.new("UICorner", Frame24).CornerRadius = UDim.new(0, 10)

							local TextLabel6 = Instance.new("TextLabel", Frame23)

							TextLabel6.LineHeight = 1
							TextLabel6.Active = false
							TextLabel6.TextStrokeTransparency = 0.85000002384185791
							TextLabel6.TextTruncate = Enum.TextTruncate.None
							TextLabel6.SizeConstraint = Enum.SizeConstraint.RelativeXY
							TextLabel6.ZIndex = 1
							TextLabel6.BorderSizePixel = 1
							TextLabel6.Draggable = false
							TextLabel6.RichText = false
							TextLabel6.SelectionOrder = 0
							TextLabel6.BackgroundColor3 = Color3.new(0.63921570777893066, 0.63529413938522339, 0.64705884456634521)
							TextLabel6.BorderMode = Enum.BorderMode.Outline
							TextLabel6.TextStrokeColor3 = Color3.new(0, 0, 0)
							TextLabel6.AnchorPoint = Vector2.new(0, 0)
							TextLabel6.AutomaticSize = Enum.AutomaticSize.None
							TextLabel6.Size = UDim2.new(1, -110, 1, 0)
							TextLabel6.TextColor3 = Color3.new(0.92156863212585449, 0.92156863212585449, 0.90196079015731812)
							TextLabel6.ClipsDescendants = false
							TextLabel6.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.20784313976764679)
							TextLabel6.Text = Title
							TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel6.LayoutOrder = 0
							TextLabel6.Rotation = 0
							TextLabel6.Font = v174 and Enum.Font.GothamMedium or Enum.Font.GothamBold
							TextLabel6[nil --[[ constant not decoded ]]] = 1
							TextLabel6.Position = UDim2.new(0, 12, 0, 0)
							TextLabel6.Selectable = false
							TextLabel6.MaxVisibleGraphemes = -1
							TextLabel6.Visible = true

							if v174 then
								TextLabel6.TextSize = 13
							else
								TextLabel6.TextSize = 14
							end

							local Frame25 = Instance.new("Frame", Frame23)

							Frame25.LayoutOrder = 0
							Frame25.BorderMode = Enum.BorderMode.Outline
							Frame25.Selectable = false
							Frame25.AnchorPoint = Vector2.new(1, 0.5)
							Frame25.AutomaticSize = Enum.AutomaticSize.None
							Frame25.Size = UDim2.new(0, 94, 0, 30)
							Frame25.Draggable = false
							Frame25.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.20784313976764679)
							Frame25.SizeConstraint = Enum.SizeConstraint.RelativeXY
							Frame25.Transparency = 0
							Frame25.Style = Enum.FrameStyle.Custom
							Frame25.Position = UDim2.new(1, -8, 0.5, 0)
							Frame25.SelectionOrder = 0
							Frame25.BackgroundColor3 = Color3.fromRGB(195, 195, 195)
							Frame25.ClipsDescendants = true

							local UICorner9 = Instance.new("UICorner", Frame25)

							UICorner9.CornerRadius = UDim.new(0, 12)

							local UIGradient5 = Instance.new("UIGradient", Frame25)

							UIGradient5.Enabled = true
							UIGradient5.Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.fromRGB(225, 60, 255)),
								ColorSequenceKeypoint.new(0.4, Color3.fromRGB(201, 0, 255)),
								ColorSequenceKeypoint.new(0.6, Color3.fromRGB(175, 0, 235)),
								ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 0, 210))
							})
							UIGradient5.Offset = Vector2.new(0, 0)
							UIGradient5.Rotation = 90

							local UIScale = Instance.new("UIScale", Frame25)

							UIScale.Scale = 1

							local tween = TweenService:Create(UIScale, TweenInfo.new(0.12, Enum.EasingStyle.Sine), {
								Scale = 1.05
							})
							local tween2 = TweenService:Create(UIScale, TweenInfo.new(0.12, Enum.EasingStyle.Sine), {
								Scale = 1
							})
							local TextButton4 = Instance.new("TextButton", Frame25)

							TextButton4.Visible = true
							TextButton4.TextWrapped = false
							TextButton4.LineHeight = 1
							TextButton4.Active = true
							TextButton4.TextStrokeTransparency = 0.85
							TextButton4.TextTruncate = Enum.TextTruncate.None
							TextButton4.SizeConstraint = Enum.SizeConstraint.RelativeXY
							TextButton4.ZIndex = 1
							TextButton4.BorderSizePixel = 0
							TextButton4.Draggable = false
							TextButton4.RichText = false
							TextButton4.AutoButtonColor = false
							TextButton4.Transparency = 1
							TextButton4.SelectionOrder = 0
							TextButton4.TextYAlignment = Enum.TextYAlignment.Center
							TextButton4.TextScaled = false
							TextButton4.BackgroundColor3 = Color3.fromRGB(163, 162, 165)
							TextButton4[nil --[[ constant not decoded ]]] = 1
							TextButton4.Selectable = true
							TextButton4.AnchorPoint = Vector2.new(0, 0)
							TextButton4.Style = Enum.ButtonStyle.Custom
							TextButton4.Modal = false
							TextButton4.Selected = false
							TextButton4.AutomaticSize = Enum.AutomaticSize.None
							TextButton4.Size = UDim2.new(1, 0, 1, 0)
							TextButton4.TextXAlignment = Enum.TextXAlignment.Center
							TextButton4.TextTransparency = 0
							TextButton4.ClipsDescendants = false
							TextButton4.BorderColor3 = Color3.new(0, 0, 0)
							TextButton4.Text = "Click"
							TextButton4.LayoutOrder = 0
							TextButton4.TextStrokeColor3 = Color3.new(0, 0, 0)
							TextButton4.Rotation = 0
							TextButton4.Font = Enum.Font.GothamBold
							TextButton4.Position = UDim2.new(0, 0, 0, 0)
							TextButton4.TextSize = 13
							TextButton4.MaxVisibleGraphemes = -1
							TextButton4.TextColor3 = Color3.fromRGB(240, 240, 240)

							local Frame26 = Instance.new("Frame", Frame25)

							Frame26.LayoutOrder = 0
							Frame26.BorderMode = Enum.BorderMode.Outline
							Frame26.Selectable = false
							Frame26.AnchorPoint = Vector2.new(0.5, 0)
							Frame26.ZIndex = 2
							Frame26.AutomaticSize = Enum.AutomaticSize.None
							Frame26.Size = UDim2.new(1, -6, 0, 10)
							Frame26.Draggable = false
							Frame26.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.20784313976764679)
							Frame26.Style = Enum.FrameStyle.Custom
							Frame26.SizeConstraint = Enum.SizeConstraint.RelativeXY
							Frame26.Transparency = 0.8
							Frame26[nil --[[ constant not decoded ]]] = 0.8
							Frame26.Position = UDim2.new(0.5, 0, 0, 2)
							Frame26.SelectionOrder = 0
							Frame26.BackgroundColor3 = Color3.new(1, 1, 1)
							Instance.new("UICorner", Frame26).CornerRadius = UDim.new(0, 10)

							local ImageLabel8 = Instance.new("ImageLabel", Frame25)

							ImageLabel8.LayoutOrder = 0
							ImageLabel8.BorderMode = Enum.BorderMode.Outline
							ImageLabel8.SliceCenter = Rect.new(24, 24, 276, 276)
							ImageLabel8.Active = false
							ImageLabel8.Selectable = false
							ImageLabel8.Visible = true
							ImageLabel8.ImageTransparency = 0.65
							ImageLabel8.ImageColor3 = Color3.fromRGB(180, 0, 255)
							ImageLabel8.AnchorPoint = Vector2.new(0.5, 0.5)
							ImageLabel8.Image = "rbxassetid://5028857084"
							ImageLabel8.ImageRectOffset = Vector2.new(0, 0)
							ImageLabel8.ImageRectSize = Vector2.new(0, 0)
							ImageLabel8.ZIndex = 0
							ImageLabel8.AutomaticSize = Enum.AutomaticSize.None
							ImageLabel8.Size = UDim2.new(1, 14, 1, 14)
							ImageLabel8.Draggable = false
							ImageLabel8.ScaleType = Enum.ScaleType.Slice
							ImageLabel8.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.20784313976764679)
							ImageLabel8.SizeConstraint = Enum.SizeConstraint.RelativeXY
							ImageLabel8.SelectionOrder = 0
							ImageLabel8.ClipsDescendants = false
							ImageLabel8.Rotation = 0
							ImageLabel8.Transparency = 1
							ImageLabel8[nil --[[ constant not decoded ]]] = 1
							ImageLabel8.Position = UDim2.new(0.5, 0, 0.5, 0)
							ImageLabel8.SliceScale = 1
							ImageLabel8.BorderSizePixel = 0
							ImageLabel8.BackgroundColor3 = Color3.new(0.63921570777893066, 0.63529413938522339, 0.64705884456634521)
							TextButton4.MouseEnter:Connect(function()
								tween:Play()
							end)
							TextButton4.MouseLeave:Connect(function()
								tween2:Play()
							end)
							TextButton4.MouseButton1Down:Connect(function()
								local Frame27 = Instance.new("Frame")

								Frame27.AnchorPoint = Vector2.new(0.5, 0.5)
								Frame27.Position = UDim2.new(0.5, 0, 0.5, 0)
								Frame27.Size = UDim2.new(0, 0, 0, 0)
								Frame27.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
								Frame27[nil --[[ constant not decoded ]]] = 0.6
								Frame27.ZIndex = 20
								Frame27.Parent = Frame25

								local UICorner10 = Instance.new("UICorner")

								UICorner10.CornerRadius = UICorner9.CornerRadius
								UICorner10.Parent = Frame27

								local tween3 = TweenService:Create(Frame27, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
									Size = UDim2.new(1, 0, 1, 0),
									[nil --[[ constant not decoded ]]] = 1,
									Position = UDim2.new(0.5, 0, 0.5, 0)
								})

								tween3:Play()
								tween3.Completed:Connect(function()
									Frame27:Destroy()
								end)
								v222()
							end)

							local t11 = {
								name = Title,
								type = "button",
								value = Title,
								text = Title,
								Page_Name = text,
								Section_Name = text3,
								FunctionCreate = Frame22
							}

							t3.Options[Title] = t11

							if type(getgenv().Options) == "table" then
								getgenv().Options[Title] = t11
							end

							visibleon = function()
								Frame22.Visible = true
							end
							table.insert(t1.listfunction[Frame19], {
								Type = "Toggle",
								Name = Title,
								Call = visibleon
							})
							table.insert(t2[Frame19], Frame22)

							return Frame22
						end,
						CreateLabel = function(p13, p14)
							local v240 = p13

							if type(p13) == "table" and (p13 == t8 or p13.CreateLabel or p13.CreateToggle) and p14 ~= nil then
								v240 = p14
							end

							local Title = type(v240) == "table" and (v240.Title or v240.Text or v240.Name or "")

							if not Title then
								Title = tostring(v240 or "")
							end

							local IsStatus = v174 or type(v240) == "table" and (v240.IsStatus or v240.SmallFont)
							local Font_ = type(v240) == "table" and v240.Font
							local TextSize = type(v240) == "table" and v240.TextSize
							local Frame22 = Instance.new("Frame")
							local Frame23 = Instance.new("Frame")
							local UICorner9 = Instance.new("UICorner")
							local TextLabel6 = Instance.new("TextLabel")

							Frame22.Name = "LabelFrame"
							Frame22.Parent = Frame19
							Frame22.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							Frame22[nil --[[ constant not decoded ]]] = 1
							Frame22.Position = UDim2.new(0, 0, 0, 0)
							Frame22.Size = UDim2.new(1, 0, 0, 0)
							Frame22.AutomaticSize = Enum.AutomaticSize.Y
							Frame23.Name = "LabelBG"
							Frame23.Parent = Frame22
							Frame23.AnchorPoint = Vector2.new(0.5, 0)
							Frame23.Position = UDim2.new(0.5, 0, 0, 0)
							Frame23.Size = UDim2.new(1, -10, 0, -10)
							Frame23.BackgroundColor3 = t1.UIColor["Background 1 Color"]
							Frame23.AutomaticSize = Enum.AutomaticSize.Y
							Frame23[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
							UICorner9.CornerRadius = UDim.new(0, 4)
							UICorner9.Name = "LabelCorner"
							UICorner9.Parent = Frame23
							TextLabel6.Name = "TextColor"
							TextLabel6.Parent = Frame23
							TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							TextLabel6[nil --[[ constant not decoded ]]] = 1
							TextLabel6.Position = UDim2.new(0, 10, 0, IsStatus and 4 or 3)
							TextLabel6.Size = UDim2.new(1, -20, 1, IsStatus and 4 or 10)
							TextLabel6.Font = Font_ or IsStatus and Enum.Font.GothamMedium or Enum.Font.GothamBlack
							TextLabel6.Text = Title
							TextLabel6.TextSize = TextSize or IsStatus and 13 or 14
							TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel6.AutomaticSize = Enum.AutomaticSize.Y
							TextLabel6.TextWrapped = true
							TextLabel6.TextColor3 = t1.UIColor["Text Color"]
							TextLabel6.TextStrokeTransparency = IsStatus and 0.85000002384185791 or t1.UIColor["Text Stroke Transparency"]
							TextLabel6.RichText = true

							local t12 = {
								SetText = function(p15, p16)
									TextLabel6.Text = tostring(p16 ~= nil and p16 or p15 or "")
								end
							}

							t12.Set = t12.SetText
							t12.SetValue = t12.SetText
							t12.GetText = function()
								return TextLabel6.Text
							end
							t12.SetColor = function(p17, p18)
								local textColor3 = typeof(p18) == "Color3" and p18 or p17

								if typeof(textColor3) == "Color3" then
									TextLabel6.TextColor3 = textColor3
								end
							end

							local t13 = {
								name = Title,
								type = "textlabel",
								text = Title,
								value = Title,
								Page_Name = text,
								Section_Name = text3,
								FunctionCreate = t12
							}

							t3.Options[Title] = t13

							if type(getgenv().Options) == "table" then
								getgenv().Options[Title] = t13
							end

							visibleon = function()
								Frame22.Visible = true
							end
							table.insert(t1.listfunction[Frame19], {
								Type = "Label",
								Name = Title,
								Call = visibleon
							})
							table.insert(t2[Frame19], Frame22)

							return t12
						end
					}
					t8.AddLabel = t8.CreateLabel
					t8.CreateDropdown = function(p19, p20)
						local v252 = tostring(p19.Title)
						local List = p19.List
						local Search = p19.Search or false
						local Selected = p19.Selected or false
						local Slider = p19.Slider or false
						local SliderRelease = p19.SliderRelease or false
						local Default = p19.Default
						local v259 = p20 or function()
						end
						local SortPairs = p19.SortPairs or pairs
						local Frame22 = Instance.new("Frame")
						local Frame23 = Instance.new("Frame")
						local UICorner9 = Instance.new("UICorner")
						local Frame24 = Instance.new("Frame")
						local UICorner10 = Instance.new("UICorner")
						local ImageLabel8 = Instance.new("ImageLabel")
						local TextButton4 = Instance.new("TextButton")
						local Frame25 = Instance.new("Frame")
						local ScrollingFrame3 = Instance.new("ScrollingFrame")
						local Frame26 = Instance.new("Frame")
						local UIListLayout5 = Instance.new("UIListLayout")
						local TextBox3

						if Search then
							TextBox3 = Instance.new("TextBox")
						else
							TextBox3 = Instance.new("TextLabel")
						end

						Frame22.Name = v252 .. "DropdownFrame"
						Frame22.Parent = Frame19
						Frame22.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						Frame22[nil --[[ constant not decoded ]]] = 1
						Frame22.Position = UDim2.new(0, 0, 0.473684222, 0)
						Frame22.Size = UDim2.new(1, 0, 0, 25)
						Frame23.Name = "Background1"
						Frame23.Parent = Frame22
						Frame23.AnchorPoint = Vector2.new(0.5, 0.5)
						Frame23.Position = UDim2.new(0.5, 0, 0.5, 0)
						Frame23.Size = UDim2.new(1, -10, 1, 0)
						Frame23.ClipsDescendants = true
						Frame23.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
						Frame23[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
						Frame23[nil --[[ constant not decoded ]]] = 0.25
						UICorner9.CornerRadius = UDim.new(0, 4)
						UICorner9.Name = "Dropdowncorner"
						UICorner9.Parent = Frame23
						Frame24.Name = "Background2"
						Frame24.Parent = Frame23
						Frame24.Size = UDim2.new(1, 0, 0, 25)
						Frame24.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
						Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
						Frame24[nil --[[ constant not decoded ]]] = 0.25
						UICorner10.CornerRadius = UDim.new(0, 4)
						UICorner10.Parent = Frame24
						TextBox3.Name = "TextColorPlaceholder"
						TextBox3.Parent = Frame24
						TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextBox3[nil --[[ constant not decoded ]]] = 1
						TextBox3.Position = UDim2.new(0, 10, 0, 0)
						TextBox3.Size = UDim2.new(1, -40, 1, 0)
						TextBox3.Font = v174 and Enum.Font.GothamMedium or Enum.Font.GothamBlack
						TextBox3.Text = ""
						TextBox3.TextSize = v174 and 13 or 14
						TextBox3.TextXAlignment = Enum.TextXAlignment.Left
						TextBox3.ClipsDescendants = true

						local StringValue = Instance.new("StringValue", TextBox3)

						StringValue.Value = ""

						if Default and table.find(List, Default) then
							StringValue.Value = Default
						end

						if not Selected then
							if Search then
								TextBox3.PlaceholderColor3 = t1.UIColor["Placeholder Text Color"]
								TextBox3.PlaceholderText = v252 .. ": " .. tostring(Default or "")
							else
								TextBox3.Text = v252 .. ": " .. tostring(Default or "")
							end
						elseif Search then
							TextBox3.PlaceholderColor3 = t1.UIColor["Placeholder Text Color"]
							TextBox3.PlaceholderText = v252 .. ": " .. tostring(Default or "")
						else
							TextBox3.Text = v252 .. ": " .. tostring(Default or "")
						end

						TextBox3.TextColor3 = t1.UIColor["Text Color"]
						ImageLabel8.Name = "ImgDrop"
						ImageLabel8.Parent = Frame24
						ImageLabel8.AnchorPoint = Vector2.new(1, 0.5)
						ImageLabel8[nil --[[ constant not decoded ]]] = 1
						ImageLabel8.BorderColor3 = Color3.fromRGB(27, 42, 53)
						ImageLabel8.Position = UDim2.new(1, -6, 0.5, 0)
						ImageLabel8.Size = UDim2.new(0, 15, 0, 15)
						ImageLabel8.Image = "rbxassetid://6954383209"
						ImageLabel8.ImageColor3 = t1.UIColor["Dropdown Icon Color"]
						TextButton4.Name = "DropdownButton"
						TextButton4.Parent = Frame24
						TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextButton4[nil --[[ constant not decoded ]]] = 1
						TextButton4.Size = Search and UDim2.new(0, 30, 0, 30) or UDim2.new(1, 0, 1, 0)
						TextButton4.Position = Search and UDim2.new(1, -35, 0, 0) or UDim2.new(0, 0, 0, 0)
						TextButton4.Font = Enum.Font.GothamBold
						TextButton4.Text = ""
						TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
						TextButton4.TextSize = 14
						Frame25.Name = "Dropdownlisttt"
						Frame25.Parent = Frame23
						Frame25[nil --[[ constant not decoded ]]] = 1
						Frame25.BorderSizePixel = 0
						Frame25.Position = UDim2.new(0, 0, 0, 25)
						Frame25.Size = UDim2.new(1, 0, 0, 25)
						Frame25.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						ScrollingFrame3.Name = "DropdownScroll"
						ScrollingFrame3.Parent = Frame25
						ScrollingFrame3.Active = true
						ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						ScrollingFrame3[nil --[[ constant not decoded ]]] = 1
						ScrollingFrame3.BorderSizePixel = 0
						ScrollingFrame3.Size = UDim2.new(1, 0, 1, 0)
						ScrollingFrame3.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
						ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
						ScrollingFrame3.ScrollBarThickness = 5
						ScrollingFrame3.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
						ScrollingFrame3.ScrollingEnabled = true
						ScrollingFrame3.VerticalScrollBarInset = Enum.ScrollBarInset.Always
						Frame26.Name = "ScrollContainer"
						Frame26.Parent = ScrollingFrame3
						Frame26.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						Frame26[nil --[[ constant not decoded ]]] = 1
						Frame26.Position = UDim2.new(0, 5, 0, 5)
						Frame26.Size = UDim2.new(1, -15, 1, -5)
						UIListLayout5.Name = "ScrollContainerList"
						UIListLayout5.Parent = Frame26
						UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
						UIListLayout5.Padding = UDim.new(0, 5)
						UIListLayout5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 10 + UIListLayout5.AbsoluteContentSize.Y + 5)
						end)

						local u274 = false
						local t14 = {}
						local t15 = {}

						local function v277()
							for k in SortPairs(t14) do
								t14[k] = nil
							end

							for _, child in SortPairs(Frame26:GetChildren()) do
								if not child:IsA("UIListLayout") and not child:IsA("UIPadding") and not child:IsA("UIGridLayout") then
									child.Visible = false
								end
							end

							TextBox3.Text = string.lower(TextBox3.Text)
						end
						local function v281()
							for _, v in SortPairs(t15) do
								if string.find(v, TextBox3.Text) then
									table.insert(t14, v)
								end
							end

							for _, child in SortPairs(Frame26:GetChildren()) do
								for _, v in SortPairs(t14) do
									if v == child.Name then
										child.Visible = true
									end
								end
							end
						end
						local function v288()
							local children, v290 = Frame26:GetChildren()

							for _, v in next, children, v290 do
								if v:IsA("Frame") then
									v:Destroy()
								end
							end
						end

						local u293 = List

						local function v294(p21)
							SortPairs = p21 or SortPairs
							v288()
							t15 = {}

							for k, v in SortPairs(u293) do
								if Selected then
									table.insert(t15, string.lower(k))
								elseif Slider then
									table.insert(t15, string.lower(v.Title))
								else
									table.insert(t15, string.lower(v))
								end
							end

							if Selected then
								for k, v in SortPairs(u293) do
									local Frame27 = Instance.new("Frame")
									local UICorner11 = Instance.new("UICorner")
									local Frame28 = Instance.new("Frame")
									local UICorner12 = Instance.new("UICorner")
									local TextLabel6 = Instance.new("TextLabel")
									local ImageButton2 = Instance.new("ImageButton")
									local TextButton5 = Instance.new("TextButton")

									Frame27.Name = string.lower(k)
									Frame27.Parent = Frame26
									Frame27.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
									Frame27[nil --[[ constant not decoded ]]] = 1
									Frame27.BorderColor3 = Color3.fromRGB(27, 42, 53)
									Frame27.LayoutOrder = 1
									Frame27.Position = UDim2.new(0, 0, 0.208333328, 0)
									Frame27.Size = UDim2.new(1, 0, 0, 25)
									UICorner11.CornerRadius = UDim.new(0, 4)
									UICorner11.Name = "SampleItemCorner"
									UICorner11.Parent = Frame27
									Frame28.Name = "SampleItemBG"
									Frame28.Parent = Frame27
									Frame28.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame28.BackgroundColor3 = v and t1.UIColor["Dropdown Selected Check Color"] or Color3.fromRGB(255, 255, 255)
									Frame28[nil --[[ constant not decoded ]]] = v and 0.5 or 1
									Frame28.BorderColor3 = Color3.fromRGB(27, 42, 53)
									Frame28.Position = UDim2.new(0.5, 0, 0.5, 0)
									Frame28.Size = UDim2.new(1, 0, 1, 0)
									UICorner12.CornerRadius = UDim.new(0, 4)
									UICorner12.Name = "SampleItemBGCorner"
									UICorner12.Parent = Frame28
									TextLabel6.Name = "SampleItemTitle"
									TextLabel6.Parent = Frame28
									TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
									TextLabel6[nil --[[ constant not decoded ]]] = 1
									TextLabel6.BorderColor3 = Color3.fromRGB(27, 42, 53)
									TextLabel6.Position = UDim2.new(0, 10, 0, 0)
									TextLabel6.Size = UDim2.new(1, -40, 0, 25)
									TextLabel6.Font = Enum.Font.GothamBlack
									TextLabel6.Text = k
									TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
									TextLabel6.TextSize = 14
									TextLabel6.TextStrokeTransparency = 0.5
									TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
									ImageButton2.Name = "SampleItemCheck"
									ImageButton2.Parent = Frame28
									ImageButton2.AnchorPoint = Vector2.new(1, 0.5)
									ImageButton2[nil --[[ constant not decoded ]]] = 1
									ImageButton2.Position = UDim2.new(1, 0, 0.5, 0)
									ImageButton2.Size = UDim2.new(0, 25, 0, 25)
									ImageButton2.ZIndex = 2
									ImageButton2.Image = "rbxassetid://3926305904"
									ImageButton2.ImageColor3 = t1.UIColor["Dropdown Selected Check Color"]
									ImageButton2.ImageRectOffset = Vector2.new(312, 4)
									ImageButton2.ImageRectSize = Vector2.new(24, 24)
									ImageButton2.ImageTransparency = v and 0 or 1
									TextButton5.Name = "SampleItemButton"
									TextButton5.Parent = Frame27
									TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
									TextButton5[nil --[[ constant not decoded ]]] = 1
									TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
									TextButton5.BorderSizePixel = 0
									TextButton5.Size = UDim2.new(1, 0, 1, 0)
									TextButton5.Font = Enum.Font.SourceSans
									TextButton5.TextColor3 = t1.UIColor["Text Color"]
									TextButton5.TextSize = 14
									TextButton5.TextTransparency = 1
									TextButton5.MouseEnter:Connect(function()
										if v then
											return
										end

										TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
											BackgroundColor3 = Color3.fromRGB(255, 255, 255)
										}):Play()
										TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
											[nil --[[ constant not decoded ]]] = 0.7
										}):Play()
									end)
									TextButton5.MouseLeave:Connect(function()
										if v then
											return
										end

										TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
											BackgroundColor3 = Color3.fromRGB(255, 255, 255)
										}):Play()
										TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
											[nil --[[ constant not decoded ]]] = 1
										}):Play()
									end)
									TextButton5.MouseButton1Click:Connect(function()
										v = not v
										TweenService:Create(ImageButton2, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
											ImageTransparency = v and 0 or 1
										}):Play()
										TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
											BackgroundColor3 = v and t1.UIColor["Dropdown Selected Check Color"] or Color3.fromRGB(255, 255, 255)
										}):Play()

										local v306 = TweenService
										local Create = TweenService.Create
										local v308 = Frame28
										local tweenInfo = TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"])
										local t16 = {}

										t16[nil --[[ constant not decoded ]]] = v and 0.5 or 1
										Create(v306, v308, tweenInfo, t16):Play()

										if v259 then
											v259(k, v)
											u293[k] = v
										end

										if Search then
											TextBox3.PlaceholderText = v252 .. ": "
										else
											TextBox3.Text = v252 .. ": "
										end
									end)
								end
							elseif Slider then
								for k, v in SortPairs(u293) do
									local text4 = tostring(v.Title) or ""
									local v314 = tonumber(v.Min) or 0
									local v315 = tonumber(v.Max)

									v315 = v315 or 100

									local Precise = v.Precise or false
									local v317 = tonumber(v.Default) or v314
									local Frame27 = Instance.new("Frame")
									local UICorner11 = Instance.new("UICorner")
									local Frame28 = Instance.new("Frame")
									local UICorner12 = Instance.new("UICorner")
									local TextLabel6 = Instance.new("TextLabel")
									local Frame29 = Instance.new("Frame")
									local TextButton5 = Instance.new("TextButton")
									local UICorner13 = Instance.new("UICorner")
									local Frame30 = Instance.new("Frame")
									local UICorner14 = Instance.new("UICorner")
									local Frame31 = Instance.new("Frame")
									local UICorner15 = Instance.new("UICorner")
									local TextBox4 = Instance.new("TextBox")

									Frame27.Name = string.lower(v.Title)
									Frame27.Parent = Frame26
									Frame27.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
									Frame27[nil --[[ constant not decoded ]]] = 1
									Frame27.Position = UDim2.new(0, 0, 0.208333328, 0)
									Frame27.Size = UDim2.new(1, 0, 0, 50)
									UICorner11.CornerRadius = UDim.new(0, 4)
									UICorner11.Name = "SliderCorner"
									UICorner11.Parent = Frame27
									Frame28.Name = "Background1"
									Frame28.Parent = Frame27
									Frame28.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame28.Position = UDim2.new(0.5, 0, 0.5, 0)
									Frame28.Size = UDim2.new(1, -10, 1, 0)
									Frame28.BackgroundColor3 = t1.UIColor["Background 1 Color"]
									Frame28[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
									UICorner12.CornerRadius = UDim.new(0, 4)
									UICorner12.Name = "SliderBGCorner"
									UICorner12.Parent = Frame28
									TextLabel6.Name = "TextColor"
									TextLabel6.Parent = Frame28
									TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextLabel6[nil --[[ constant not decoded ]]] = 1
									TextLabel6.Position = UDim2.new(0, 10, 0, 0)
									TextLabel6.Size = UDim2.new(1, -10, 0, 25)
									TextLabel6.Font = v174 and Enum.Font.GothamMedium or Enum.Font.GothamBlack
									TextLabel6.Text = text4
									TextLabel6.TextSize = v174 and 13 or 14
									TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
									TextLabel6.TextColor3 = t1.UIColor["Text Color"]
									Frame29.Name = "SliderBar"
									Frame29.Parent = Frame27
									Frame29.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame29.Position = UDim2.new(0.5, 0, 0.5, 14)
									Frame29.Size = UDim2.new(1, -20, 0, 6)
									Frame29.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									TextButton5.Name = "SliderButton "
									TextButton5.Parent = Frame29
									TextButton5.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextButton5[nil --[[ constant not decoded ]]] = 1
									TextButton5.Size = UDim2.new(1, 0, 1, 0)
									TextButton5.Font = Enum.Font.GothamBold
									TextButton5.Text = ""
									TextButton5.TextColor3 = Color3.fromRGB(230, 230, 230)
									TextButton5.TextSize = 14
									UICorner13.CornerRadius = UDim.new(1, 0)
									UICorner13.Name = "SliderBarCorner"
									UICorner13.Parent = Frame29
									Frame30.Name = "Bar"
									Frame30.BorderSizePixel = 0
									Frame30.Parent = Frame29
									Frame30.Size = UDim2.new(0, 0, 1, 0)
									Frame30.BackgroundColor3 = t1.UIColor["Slider Line Color"]
									UICorner14.CornerRadius = UDim.new(1, 0)
									UICorner14.Name = "BarCorner"
									UICorner14.Parent = Frame30
									Frame31.Name = "Background2"
									Frame31.Parent = Frame27
									Frame31.AnchorPoint = Vector2.new(1, 0)
									Frame31.Position = UDim2.new(1, -10, 0, 5)
									Frame31.Size = UDim2.new(0, 150, 0, 25)
									Frame31.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									UICorner15.CornerRadius = UDim.new(0, 4)
									UICorner15.Name = "Sliderbox"
									UICorner15.Parent = Frame31
									TextBox4.Name = "TextColor"
									TextBox4.Parent = Frame31
									TextBox4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextBox4[nil --[[ constant not decoded ]]] = 1
									TextBox4.Size = UDim2.new(1, 0, 1, 0)
									TextBox4.Font = Enum.Font.GothamBold
									TextBox4.Text = ""
									TextBox4.TextSize = 14
									TextBox4.TextColor3 = t1.UIColor["Text Color"]
									TextButton5.MouseEnter:Connect(function()
										TweenService:Create(Frame30, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
										}):Play()
									end)
									TextButton5.MouseLeave:Connect(function()
										TweenService:Create(Frame30, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Line Color"]
										}):Play()
									end)

									local function v331(p22)
										TextBox4.Text = p22
										u293[k].Default = p22
										v259(k, v)
									end

									if v317 <= v314 then
										v317 = v314
									elseif v315 <= v317 then
										v317 = v315
									end

									Frame30.Size = UDim2.new(1 - (v315 - v317) / (v315 - v314), 0, 0, 6)
									v331(v317)

									if SliderRelease then
										local u332 = false
										local u333
										local n7 = 0

										local function v335(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n7 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u332 = false
														n7 = 0
													end
												end)
											end
										end
										local function v336(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u332 = false
												n7 = 0
											end
										end
										local function v337(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement then
												u333 = input

												return
											elseif input.UserInputType == Enum.UserInputType.Touch then
												u333 = input
											end
										end

										TextButton5.InputBegan:Connect(v335)
										TextButton5.InputEnded:Connect(v336)
										TextButton5.InputChanged:Connect(v337)
										RunService.RenderStepped:Connect(function()
											if n7 > 0 then
												if tick() - n7 >= 0 and not u332 then
													u332 = true
												end
											end

											if u332 and u333 then
												local v338 = Precise and tonumber(string.format("%.1f", (tonumber(v315) - tonumber(v314)) / 365 * Frame30.AbsoluteSize.X + tonumber(v314))) or math.floor((tonumber(v315) - tonumber(v314)) / 365 * Frame30.AbsoluteSize.X + tonumber(v314))

												pcall(function()
													v331(v338)
												end)
												Frame30.Size = UDim2.new(0, math.clamp(u333.Position.X - Frame30.AbsolutePosition.X, 0, 365), 0, 6)
											end
										end)
									else
										local u339 = false
										local u340
										local n8 = 0

										local function v342(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n8 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u339 = false
														n8 = 0
													end
												end)
											end
										end
										local function v343(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u339 = false
												n8 = 0
											end
										end
										local function v344(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u340 = input
											end
										end

										TextButton5.InputBegan:Connect(v342)
										TextButton5.InputEnded:Connect(v343)
										TextButton5.InputChanged:Connect(v344)
										RunService.RenderStepped:Connect(function()
											if n8 > 0 then
												if tick() - n8 >= 0 and not u339 then
													u339 = true
												end
											end

											if u339 and u340 then
												local v345 = Precise and tonumber(string.format("%.1f", (tonumber(v315) - tonumber(v314)) / 365 * Frame30.AbsoluteSize.X + tonumber(v314)))

												v345 = v345 or math.floor((tonumber(v315) - tonumber(v314)) / 365 * Frame30.AbsoluteSize.X + tonumber(v314))
												pcall(function()
													v331(v345)
												end)
												Frame30.Size = UDim2.new(0, math.clamp(u340.Position.X - Frame30.AbsolutePosition.X, 0, 365), 0, 6)
											end
										end)
									end

									local function v346(p23)
										if tonumber(p23) <= v314 then
											Frame30.Size = UDim2.new(0, 0, 0, 6)
											v331(v314)
										elseif v315 <= tonumber(p23) then
											Frame30.Size = UDim2.new(0, v315 / v315 * 365, 0, 6)
											v331(v315)
										else
											Frame30.Size = UDim2.new(1 - (v315 - p23) / (v315 - v314), 0, 0, 6)
											v331(p23)
										end
									end

									TextBox4.FocusLost:Connect(function()
										v346(TextBox4.Text)
									end)
								end
							else
								for _, v in SortPairs(u293) do
									if typeof(v) == "string" then
										local Frame27 = Instance.new("Frame")
										local UICorner11 = Instance.new("UICorner")
										local Frame28 = Instance.new("Frame")
										local UICorner12 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local ImageButton2 = Instance.new("ImageButton")
										local TextButton5 = Instance.new("TextButton")

										Frame27.Name = string.lower(v)
										Frame27.Parent = Frame26
										Frame27.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame27[nil --[[ constant not decoded ]]] = 1
										Frame27.BorderColor3 = Color3.fromRGB(27, 42, 53)
										Frame27.LayoutOrder = 1
										Frame27.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame27.Size = UDim2.new(1, 0, 0, 25)
										UICorner11.CornerRadius = UDim.new(0, 4)
										UICorner11.Name = "SampleItemCorner"
										UICorner11.Parent = Frame27
										Frame28.Name = "SampleItemBG"
										Frame28.Parent = Frame27
										Frame28.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame28.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
										Frame28[nil --[[ constant not decoded ]]] = 1
										Frame28.BorderColor3 = Color3.fromRGB(27, 42, 53)
										Frame28.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame28.Size = UDim2.new(1, 0, 1, 0)
										UICorner12.CornerRadius = UDim.new(0, 4)
										UICorner12.Name = "SampleItemBGCorner"
										UICorner12.Parent = Frame28
										TextLabel6.Name = "SampleItemTitle"
										TextLabel6.Parent = Frame28
										TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.BorderColor3 = Color3.fromRGB(27, 42, 53)
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -40, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = v
										TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
										TextLabel6.TextSize = 14
										TextLabel6.TextStrokeTransparency = 0.5
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										ImageButton2.Name = "SampleItemCheck"
										ImageButton2.Parent = Frame28
										ImageButton2.AnchorPoint = Vector2.new(1, 0.5)
										ImageButton2[nil --[[ constant not decoded ]]] = 1
										ImageButton2.Position = UDim2.new(1, 0, 0.5, 0)
										ImageButton2.Size = UDim2.new(0, 25, 0, 25)
										ImageButton2.ZIndex = 2
										ImageButton2.Image = "rbxassetid://3926305904"
										ImageButton2.ImageColor3 = t1.UIColor["Dropdown Selected Check Color"]
										ImageButton2.ImageRectOffset = Vector2.new(312, 4)
										ImageButton2.ImageRectSize = Vector2.new(24, 24)
										ImageButton2.ImageTransparency = 1
										TextButton5.Name = "SampleItemButton"
										TextButton5.Parent = Frame27
										TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
										TextButton5[nil --[[ constant not decoded ]]] = 1
										TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
										TextButton5.BorderSizePixel = 0
										TextButton5.Size = UDim2.new(1, 0, 1, 0)
										TextButton5.Font = Enum.Font.SourceSans
										TextButton5.TextColor3 = t1.UIColor["Text Color"]
										TextButton5.TextSize = 14
										TextButton5.TextTransparency = 1
										TextButton5.MouseEnter:Connect(function()
											if StringValue.Value == v then
												return
											end

											TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
												BackgroundColor3 = Color3.fromRGB(255, 255, 255)
											}):Play()
											TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
												[nil --[[ constant not decoded ]]] = 0.7
											}):Play()
										end)
										TextButton5.MouseLeave:Connect(function()
											if StringValue.Value == v then
												return
											end

											TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
												BackgroundColor3 = Color3.fromRGB(255, 255, 255)
											}):Play()
											TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
												[nil --[[ constant not decoded ]]] = 1
											}):Play()
										end)
										TextButton5.MouseButton1Click:Connect(function()
											if Search then
												TextBox3.PlaceholderText = v252 .. ": " .. v or ""
												StringValue.Value = v
											else
												TextBox3.Text = v252 .. ": " .. v or ""
												StringValue.Value = v
											end

											TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
												BackgroundColor3 = t1.UIColor["Dropdown Selected Check Color"]
											}):Play()
											TweenService:Create(Frame28, TweenInfo.new(t1.UIColor["Tween Animation 1 Speed"]), {
												[nil --[[ constant not decoded ]]] = 0.5
											}):Play()

											if v259 then
												v259(v)
											end

											if Search then
												TextBox3.Text = ""
											end

											v294()
										end)

										if StringValue.Value == v then
											Frame28[nil --[[ constant not decoded ]]] = 0.5
											Frame28.BackgroundColor3 = t1.UIColor["Dropdown Selected Check Color"]
											Frame27.LayoutOrder = 0
										end
									end
								end
							end
						end

						if Search then
							TextBox3.Changed:Connect(function()
								v277()
								v281()
							end)
						end

						if typeof(Default) ~= "table" then
							v259(Default)

							if Search then
								TextBox3.PlaceholderText = v252 .. ": " .. tostring(Default or "")
							else
								TextBox3.Text = v252 .. ": " .. tostring(Default or "")
							end
						elseif Slider then
							TextBox3.Text = ""
							TextBox3.PlaceholderText = v252 .. ": "
						elseif Selected then
							if Search then
								TextBox3.PlaceholderText = v252 .. ": "
							else
								TextBox3.Text = v252 .. ": "
							end
						end

						TextButton4.MouseButton1Click:Connect(function()
							v294()
							u274 = not u274

							local uDim22 = u274 and UDim2.new(1, 0, 0, 170) or UDim2.new(1, 0, 0, 0)
							local uDim23 = u274 and UDim2.new(1, 0, 0, 200) or UDim2.new(1, 0, 0, 25)
							local v358 = u274 and 90 or 0

							TweenService:Create(Frame25, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
								Size = uDim22
							}):Play()
							TweenService:Create(Frame22, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
								Size = uDim23
							}):Play()
							TweenService:Create(ImageLabel8, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
								Rotation = v358
							}):Play()
						end)

						local t17 = {
							rf = v294,
							ClearText = function(p24, p25)
								if Selected then
									TextBox3.Text = v252 .. ": " .. (p25 or "")
								elseif Search then
									TextBox3.PlaceholderText = v252 .. ": " .. (p25 or "")
								else
									TextBox3.Text = v252 .. ": " .. (p25 or "")
								end
							end,
							GetNewList = function(p26, p27)
								StringValue.Value = ""
								u274 = false

								local uDim22 = UDim2.new(1, 0, 0, 0)
								local uDim23 = u274 and UDim2.new(1, 0, 0, 200) or UDim2.new(1, 0, 0, 25)
								local v362 = u274 and 90

								v362 = v362 or 0
								TweenService:Create(Frame25, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
									Size = uDim22
								}):Play()
								TweenService:Create(Frame22, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
									Size = uDim23
								}):Play()
								TweenService:Create(ImageLabel8, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
									Rotation = v362
								}):Play()
								u293 = {}
								u293 = p27
								v294()

								if Search then
									TextBox3.PlaceholderText = v252 .. ": "
								else
									TextBox3.Text = v252 .. ": "
								end
							end,
							GetValue = function()
								if not Selected then
									return StringValue.Value
								end

								local t18 = {}

								if type(u293) == "table" then
									for k, v in SortPairs(u293) do
										if v == true then
											table.insert(t18, k)
										end
									end
								end

								return t18
							end
						}

						t17.GetValue = t17.GetValue
						t17.SetValue = function(p28)
							if not Selected then
								StringValue.Value = tostring(p28)

								if Search then
									TextBox3.PlaceholderText = v252 .. ": " .. tostring(p28)
								else
									TextBox3.Text = v252 .. ": " .. tostring(p28)
								end

								v259(p28)
							end
						end

						local t19 = {
							name = v252,
							type = Selected and "priority_dropdown" or "dropdown",
							value = Default or List and List[1] or "",
							list = List,
							Page_Name = text,
							Section_Name = text3,
							FunctionCreate = t17
						}

						t3.Options[v252] = t19

						if type(getgenv().Options) == "table" then
							getgenv().Options[v252] = t19
						end

						table.insert(t1.listfunction[Frame19], {
							Type = "Dropdown",
							Name = v252,
							Call = function()
								Frame22.Visible = true
							end
						})
						table.insert(t2[Frame19], Frame22)

						return t17
					end
					t8.CreateBind = function(p29, p30)
						local text4 = tostring(p29.Title) or ""

						table.insert(t1.listfunction[Frame19], {
							Type = "Bind",
							Name = text4
						})

						local Key = p29.Key
						local Default = p29.Default or p29.Key
						local u370 = tostring(Default):match("UserInputType") and "UserInputType" or "KeyCode"
						local v371 = p30 or function()
						end
						local v372 = tostring(Key):gsub("Enum.UserInputType.", "")

						tostring(v372):gsub("Enum.KeyCode.", "")

						local Frame22 = Instance.new("Frame")
						local UICorner9 = Instance.new("UICorner")
						local Frame23 = Instance.new("Frame")
						local UICorner10 = Instance.new("UICorner")
						local TextLabel6 = Instance.new("TextLabel")

						Instance.new("TextButton")

						local Frame24 = Instance.new("Frame")
						local UICorner11 = Instance.new("UICorner")
						local TextButton4 = Instance.new("TextButton")

						Frame22.Name = text4 .. "bguvl"
						Frame22.Parent = Frame19
						Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
						Frame22[nil --[[ constant not decoded ]]] = 1
						Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
						Frame22.Size = UDim2.new(1, 0, 0, 35)
						UICorner9.CornerRadius = UDim.new(0, 4)
						UICorner9.Name = "BindCorner"
						UICorner9.Parent = Frame22
						Frame23.Name = "Background1"
						Frame23.Parent = Frame22
						Frame23.AnchorPoint = Vector2.new(0.5, 0.5)
						Frame23.Position = UDim2.new(0.5, 0, 0.5, 0)
						Frame23.Size = UDim2.new(1, -10, 1, 0)
						Frame23.BackgroundColor3 = t1.UIColor["Background 1 Color"]
						Frame23[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
						UICorner10.CornerRadius = UDim.new(0, 4)
						UICorner10.Name = "ButtonCorner"
						UICorner10.Parent = Frame23
						TextLabel6.Name = "TextColor"
						TextLabel6.Parent = Frame23
						TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextLabel6[nil --[[ constant not decoded ]]] = 1
						TextLabel6.Position = UDim2.new(0, 10, 0, 0)
						TextLabel6.Size = UDim2.new(1, -10, 1, 0)
						TextLabel6.Font = v174 and Enum.Font.GothamMedium or Enum.Font.GothamBlack
						TextLabel6.Text = text4
						TextLabel6.TextSize = v174 and 13 or 14
						TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel6.TextColor3 = t1.UIColor["Text Color"]
						Frame24.Name = "Background2"
						Frame24.Parent = Frame23
						Frame24.AnchorPoint = Vector2.new(1, 0.5)
						Frame24.Position = UDim2.new(1, -5, 0.5, 0)
						Frame24.Size = UDim2.new(0, 150, 0, 25)
						Frame24.BackgroundColor3 = t1.UIColor["Background 2 Color"]
						UICorner11.CornerRadius = UDim.new(0, 4)
						UICorner11.Name = "ButtonCorner"
						UICorner11.Parent = Frame24
						TextButton4.Name = "Bindkey"
						TextButton4.Parent = Frame24
						TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextButton4[nil --[[ constant not decoded ]]] = 1
						TextButton4.Size = UDim2.new(1, 0, 1, 0)
						TextButton4.Font = Enum.Font.GothamBold
						TextButton4.Text = tostring(Default):gsub("Enum.KeyCode.", "")
						TextButton4.TextSize = 14
						TextButton4.TextColor3 = t1.UIColor["Text Color"]

						local t20 = {
							[Enum.UserInputType.MouseButton1] = "Mouse1",
							[Enum.UserInputType.MouseButton2] = "Mouse2",
							[Enum.UserInputType.MouseButton3] = "Mouse3"
						}

						TextButton4.MouseButton1Click:Connect(function()
							local connection

							TextButton4.Text = "..."
							connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
								if t20[input.UserInputType] then
									TextButton4.Text = t20[input.UserInputType]
									spawn(function()
										wait(0.1)
										Default = input.UserInputType
										u370 = "UserInputType"
									end)
								elseif input.KeyCode ~= Enum.KeyCode.Unknown then
									TextButton4.Text = tostring(input.KeyCode):gsub("Enum.KeyCode.", "")
									spawn(function()
										wait(0.1)
										Default = input.KeyCode
										u370 = "KeyCode"
									end)
								end

								connection:Disconnect()
							end)
						end)
						game:GetService("UserInputService").InputBegan:Connect(function(input)
							if Default == input.UserInputType or Default == input.KeyCode then
								v371(Default)
							end
						end)

						local t21 = {
							name = text4,
							type = "keybind",
							value = Default,
							Page_Name = text,
							Section_Name = text3,
							FunctionCreate = Frame22
						}

						t3.Options[text4] = t21

						if type(getgenv().Options) == "table" then
							getgenv().Options[text4] = t21
						end
					end
					t8.CreateBox = function(p31, p32)
						local text4 = tostring(p31.Title) or ""
						local placeholderText = tostring(p31.Placeholder) or ""
						local Default = p31.Default or false
						local Number = p31.Number or false
						local v388 = p32 or function()
						end
						local Frame22 = Instance.new("Frame")
						local UICorner9 = Instance.new("UICorner")
						local Frame23 = Instance.new("Frame")
						local UICorner10 = Instance.new("UICorner")
						local TextLabel6 = Instance.new("TextLabel")
						local Frame24 = Instance.new("Frame")
						local UICorner11 = Instance.new("UICorner")
						local TextBox3 = Instance.new("TextBox")
						local Frame25 = Instance.new("Frame")
						local UICorner12 = Instance.new("UICorner")

						Frame22.Name = "BoxFrame"
						Frame22.Parent = Frame19
						Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
						Frame22[nil --[[ constant not decoded ]]] = 1
						Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
						Frame22.Size = UDim2.new(1, 0, 0, 60)
						UICorner9.CornerRadius = UDim.new(0, 4)
						UICorner9.Name = "BoxCorner"
						UICorner9.Parent = Frame22
						Frame23.Name = "Background1"
						Frame23.Parent = Frame22
						Frame23.AnchorPoint = Vector2.new(0.5, 0.5)
						Frame23.Position = UDim2.new(0.5, 0, 0.5, 0)
						Frame23.Size = UDim2.new(1, -10, 1, 0)
						Frame23.BackgroundColor3 = t1.UIColor["Background 1 Color"]
						Frame23[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
						UICorner10.CornerRadius = UDim.new(0, 4)
						UICorner10.Name = "ButtonCorner"
						UICorner10.Parent = Frame23
						TextLabel6.Name = "TextColor"
						TextLabel6.Parent = Frame23
						TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextLabel6[nil --[[ constant not decoded ]]] = 1
						TextLabel6.Position = UDim2.new(0, 10, 0, 0)
						TextLabel6.Size = UDim2.new(1, -10, 0.5, 0)
						TextLabel6.Font = v174 and Enum.Font.GothamMedium or Enum.Font.GothamBlack
						TextLabel6.Text = text4
						TextLabel6.TextSize = v174 and 13 or 14
						TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel6.TextColor3 = t1.UIColor["Text Color"]
						Frame24.Name = "Background2"
						Frame24.Parent = Frame23
						Frame24.AnchorPoint = Vector2.new(1, 0.5)
						Frame24.ClipsDescendants = true
						Frame24.Position = UDim2.new(1, -5, 0, 40)
						Frame24.Size = UDim2.new(1, -10, 0, 25)
						Frame24.BackgroundColor3 = t1.UIColor["Background 2 Color"]
						UICorner11.CornerRadius = UDim.new(0, 4)
						UICorner11.Name = "ButtonCorner"
						UICorner11.Parent = Frame24
						TextBox3.Name = "TextColorPlaceholder"
						TextBox3.Parent = Frame24
						TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextBox3[nil --[[ constant not decoded ]]] = 1
						TextBox3.Position = UDim2.new(0, 5, 0, 0)
						TextBox3.Size = UDim2.new(1, -5, 1, 0)
						TextBox3.Font = Enum.Font.GothamBold
						TextBox3.PlaceholderText = placeholderText
						TextBox3.Text = ""
						TextBox3.TextSize = 14
						TextBox3.TextXAlignment = Enum.TextXAlignment.Left
						TextBox3.PlaceholderColor3 = t1.UIColor["Placeholder Text Color"]
						TextBox3.TextColor3 = t1.UIColor["Text Color"]
						Frame25.Name = "TextNSBoxLineeeee"
						Frame25.Parent = Frame24
						Frame25[nil --[[ constant not decoded ]]] = 1
						Frame25.Position = UDim2.new(0, 0, 1, -2)
						Frame25.Size = UDim2.new(1, 0, 0, 6)
						Frame25.BackgroundColor3 = t1.UIColor["Box Highlight Color"]
						UICorner12.CornerRadius = UDim.new(1, 0)
						UICorner12.Parent = Frame25
						TextBox3.Focused:Connect(function()
							TweenService:Create(Frame25, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
								[nil --[[ constant not decoded ]]] = 0
							}):Play()
						end)

						if Number then
							TextBox3:GetPropertyChangedSignal("Text"):Connect(function()
								if not tonumber(TextBox3.Text) then
									TextBox3.PlaceholderText = placeholderText
									TextBox3.Text = ""
								end
							end)
						end

						TextBox3.FocusLost:Connect(function()
							TweenService:Create(Frame25, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
								[nil --[[ constant not decoded ]]] = 1
							}):Play()

							if TextBox3.Text ~= "" then
								v388(TextBox3.Text)
							end
						end)

						if Default then
							TextBox3.Text = Default
							v388(Default)
						end

						local t22 = {
							SetValue = function(p33)
								TextBox3.Text = p33
								v388(p33)
							end,
							GetValue = function()
								return TextBox3.Text
							end
						}
						local t23 = {
							name = text4,
							type = "box",
							value = Default or "",
							Page_Name = text,
							Section_Name = text3,
							FunctionCreate = t22
						}

						t3.Options[text4] = t23

						if type(getgenv().Options) == "table" then
							getgenv().Options[text4] = t23
						end

						table.insert(t1.listfunction[Frame19], {
							Type = "Box",
							Name = text4,
							Call = function()
								Frame22.Visible = true
							end
						})
						table.insert(t2[Frame19], Frame22)

						return t22
					end
					t8.CreateSlider = function(p34, p35)
						local text4 = tostring(p34.Title)
						local Frame22, functionCreate, insert, v405, t24

						if text4 then
							local v407 = tonumber(p34.Min)
							local v408, value, t25

							if v407 then
								v408 = tonumber(p34.Max)

								if v408 then
									local Precise = p34.Precise
									local Frame23, TextBox3, v414, v415, Connect, v417

									if Precise then
										value = tonumber(p34.Default) or 0

										local v418 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v414 = function(p36)
											TextBox3.Text = p36
											v418(tonumber(p36))
										end

										if value then
											if value <= v407 then
												value = v407
											elseif v408 <= value then
												value = v408
											end

											Frame23.Size = UDim2.new(1 - (v408 - value) / (v408 - v407), 0, 0, 6)
											v414(value)
										end

										local u429 = false
										local u430
										local n9 = 0

										local function v432(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n9 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u429 = false
														n9 = 0
													end
												end)
											end
										end
										local function v433(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u429 = false
												n9 = 0
											end
										end
										local function v434(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u430 = input
											end
										end

										TextButton4.InputBegan:Connect(v432)
										TextButton4.InputEnded:Connect(v433)
										TextButton4.InputChanged:Connect(v434)

										local RenderStepped = RunService.RenderStepped

										v415 = RenderStepped
										Connect = RenderStepped.Connect
										v417 = function()
											if n9 > 0 and tick() - n9 >= 0 and not u429 then
												u429 = true
											end

											if u429 and u430 then
												local v436 = Precise and tonumber(string.format("%.1f", (tonumber(v408) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))) or math.floor((tonumber(v408) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))

												pcall(function()
													v414(v436)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u430.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									else
										value = tonumber(p34.Default) or 0

										local v437 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v414 = function(p37)
											TextBox3.Text = p37
											v437(tonumber(p37))
										end

										if value then
											if value <= v407 then
												value = v407
											elseif v408 <= value then
												value = v408
											end

											Frame23.Size = UDim2.new(1 - (v408 - value) / (v408 - v407), 0, 0, 6)
											v414(value)
										end

										local u448 = false
										local u449
										local n10 = 0

										local function v451(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n10 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u448 = false
														n10 = 0
													end
												end)
											end
										end
										local function v452(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u448 = false
												n10 = 0
											end
										end
										local function v453(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u449 = input
											end
										end

										TextButton4.InputBegan:Connect(v451)
										TextButton4.InputEnded:Connect(v452)
										TextButton4.InputChanged:Connect(v453)

										local RenderStepped = RunService.RenderStepped

										v415 = RenderStepped
										Connect = RenderStepped.Connect
										v417 = function()
											if n10 > 0 and tick() - n10 >= 0 and not u448 then
												u448 = true
											end

											if u448 and u449 then
												local v455 = nil and tonumber(string.format("%.1f", (tonumber(v408) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))) or math.floor((tonumber(v408) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))

												pcall(function()
													v414(v455)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u449.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									end

									Connect(v415, v417)

									local function v456(p38)
										if tonumber(p38) <= v407 then
											Frame23.Size = UDim2.new(0, 0, 0, 6)
											v414(v407)
										elseif v408 <= tonumber(p38) then
											Frame23.Size = UDim2.new(0, v408 / v408 * 400, 0, 6)
											v414(v408)
										else
											Frame23.Size = UDim2.new(1 - (v408 - p38) / (v408 - v407), 0, 0, 6)
											v414(p38)
										end
									end

									TextBox3.FocusLost:Connect(function()
										v456(TextBox3.Text)
									end)
									functionCreate = {
										SetValue = function(p39)
											v456(p39)
										end,
										GetValue = function()
											return tonumber(TextBox3.Text) or value
										end
									}
									t25 = {
										name = text4,
										type = "slider",
										min = v407,
										max = v408
									}
								else
									local Precise = p34.Precise
									local Frame23, TextBox3, v460, v461, Connect, v463

									if Precise then
										value = tonumber(p34.Default) or 0

										local v464 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v460 = function(p40)
											TextBox3.Text = p40
											v464(tonumber(p40))
										end

										if value then
											if value <= v407 then
												value = v407
											elseif value >= 100 then
												value = 100
											end

											Frame23.Size = UDim2.new(1 - (100 - value) / (100 - v407), 0, 0, 6)
											v460(value)
										end

										local u475 = false
										local u476
										local n11 = 0

										local function v478(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n11 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u475 = false
														n11 = 0
													end
												end)
											end
										end
										local function v479(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u475 = false
												n11 = 0
											end
										end
										local function v480(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u476 = input
											end
										end

										TextButton4.InputBegan:Connect(v478)
										TextButton4.InputEnded:Connect(v479)
										TextButton4.InputChanged:Connect(v480)

										local RenderStepped = RunService.RenderStepped

										v461 = RenderStepped
										Connect = RenderStepped.Connect
										v463 = function()
											if n11 > 0 and tick() - n11 >= 0 and not u475 then
												u475 = true
											end

											if u475 and u476 then
												local v482 = Precise and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))) or math.floor((tonumber(nil) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))

												pcall(function()
													v460(v482)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u476.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									else
										value = tonumber(p34.Default) or 0

										local v483 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v460 = function(p41)
											TextBox3.Text = p41
											v483(tonumber(p41))
										end

										if value then
											if value <= v407 then
												value = v407
											elseif value >= 100 then
												value = 100
											end

											Frame23.Size = UDim2.new(1 - (100 - value) / (100 - v407), 0, 0, 6)
											v460(value)
										end

										local u494 = false
										local u495
										local n12 = 0

										local function v497(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n12 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u494 = false
														n12 = 0
													end
												end)
											end
										end
										local function v498(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u494 = false
												n12 = 0
											end
										end
										local function v499(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u495 = input
											end
										end

										TextButton4.InputBegan:Connect(v497)
										TextButton4.InputEnded:Connect(v498)
										TextButton4.InputChanged:Connect(v499)

										local RenderStepped = RunService.RenderStepped

										v461 = RenderStepped
										Connect = RenderStepped.Connect
										v463 = function()
											if n12 > 0 and tick() - n12 >= 0 and not u494 then
												u494 = true
											end

											if u494 and u495 then
												local v501 = nil and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))) or math.floor((tonumber(nil) - tonumber(v407)) / 400 * Frame23.AbsoluteSize.X + tonumber(v407))

												pcall(function()
													v460(v501)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u495.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									end

									Connect(v461, v463)

									local function v502(p42)
										if tonumber(p42) <= v407 then
											Frame23.Size = UDim2.new(0, 0, 0, 6)
											v460(v407)
										elseif nil <= tonumber(p42) then
											Frame23.Size = UDim2.new(0, nil / nil * 400, 0, 6)
											v460(nil)
										else
											Frame23.Size = UDim2.new(1 - (nil - p42) / (nil - v407), 0, 0, 6)
											v460(p42)
										end
									end

									TextBox3.FocusLost:Connect(function()
										v502(TextBox3.Text)
									end)
									functionCreate = {
										SetValue = function(p43)
											v502(p43)
										end,
										GetValue = function()
											return tonumber(TextBox3.Text) or value
										end
									}
									t25 = {
										name = text4,
										type = "slider",
										min = v407,
										max = 100
									}
								end
							else
								v408 = tonumber(p34.Max)

								if v408 then
									local Precise = p34.Precise
									local Frame23, TextBox3, v506, v507, Connect, v509

									if Precise then
										value = tonumber(p34.Default) or 0

										local v510 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v506 = function(p44)
											TextBox3.Text = p44
											v510(tonumber(p44))
										end

										if value then
											if value <= 0 then
												value = 0
											elseif v408 <= value then
												value = v408
											end

											Frame23.Size = UDim2.new(1 - (v408 - value) / (v408 - 0), 0, 0, 6)
											v506(value)
										end

										local u521 = false
										local u522
										local n13 = 0

										local function v524(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n13 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u521 = false
														n13 = 0
													end
												end)
											end
										end
										local function v525(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u521 = false
												n13 = 0
											end
										end
										local function v526(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u522 = input
											end
										end

										TextButton4.InputBegan:Connect(v524)
										TextButton4.InputEnded:Connect(v525)
										TextButton4.InputChanged:Connect(v526)

										local RenderStepped = RunService.RenderStepped

										v507 = RenderStepped
										Connect = RenderStepped.Connect
										v509 = function()
											if n13 > 0 and tick() - n13 >= 0 and not u521 then
												u521 = true
											end

											if u521 and u522 then
												local v528 = Precise and tonumber(string.format("%.1f", (tonumber(v408) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(v408) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

												pcall(function()
													v506(v528)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u522.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									else
										value = tonumber(p34.Default) or 0

										local v529 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v506 = function(p45)
											TextBox3.Text = p45
											v529(tonumber(p45))
										end

										if value then
											if value <= 0 then
												value = 0
											elseif v408 <= value then
												value = v408
											end

											Frame23.Size = UDim2.new(1 - (v408 - value) / (v408 - 0), 0, 0, 6)
											v506(value)
										end

										local u540 = false
										local u541
										local n14 = 0

										local function v543(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n14 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u540 = false
														n14 = 0
													end
												end)
											end
										end
										local function v544(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u540 = false
												n14 = 0
											end
										end
										local function v545(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u541 = input
											end
										end

										TextButton4.InputBegan:Connect(v543)
										TextButton4.InputEnded:Connect(v544)
										TextButton4.InputChanged:Connect(v545)

										local RenderStepped = RunService.RenderStepped

										v507 = RenderStepped
										Connect = RenderStepped.Connect
										v509 = function()
											if n14 > 0 and tick() - n14 >= 0 and not u540 then
												u540 = true
											end

											if u540 and u541 then
												local v547 = nil and tonumber(string.format("%.1f", (tonumber(v408) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(v408) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

												pcall(function()
													v506(v547)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u541.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									end

									Connect(v507, v509)

									local function v548(p46)
										if tonumber(p46) <= nil then
											Frame23.Size = UDim2.new(0, 0, 0, 6)
											v506(nil)
										elseif v408 <= tonumber(p46) then
											Frame23.Size = UDim2.new(0, v408 / v408 * 400, 0, 6)
											v506(v408)
										else
											Frame23.Size = UDim2.new(1 - (v408 - p46) / (v408 - nil), 0, 0, 6)
											v506(p46)
										end
									end

									TextBox3.FocusLost:Connect(function()
										v548(TextBox3.Text)
									end)
									functionCreate = {
										SetValue = function(p47)
											v548(p47)
										end,
										GetValue = function()
											return tonumber(TextBox3.Text) or value
										end
									}
									t25 = {
										name = text4,
										type = "slider",
										min = 0,
										max = v408
									}
								else
									local Precise = p34.Precise
									local Frame23, TextBox3, v552, v553, Connect, v555

									if Precise then
										value = tonumber(p34.Default) or 0

										local v556 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v552 = function(p48)
											TextBox3.Text = p48
											v556(tonumber(p48))
										end

										if value then
											if value <= 0 then
												value = 0
											elseif value >= 100 then
												value = 100
											end

											Frame23.Size = UDim2.new(1 - (100 - value) / 100, 0, 0, 6)
											v552(value)
										end

										local u567 = false
										local u568
										local n15 = 0

										local function v570(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n15 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u567 = false
														n15 = 0
													end
												end)
											end
										end
										local function v571(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u567 = false
												n15 = 0
											end
										end
										local function v572(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u568 = input
											end
										end

										TextButton4.InputBegan:Connect(v570)
										TextButton4.InputEnded:Connect(v571)
										TextButton4.InputChanged:Connect(v572)

										local RenderStepped = RunService.RenderStepped

										v553 = RenderStepped
										Connect = RenderStepped.Connect
										v555 = function()
											if n15 > 0 and tick() - n15 >= 0 and not u567 then
												u567 = true
											end

											if u567 and u568 then
												local v574 = Precise and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

												pcall(function()
													v552(v574)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u568.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									else
										value = tonumber(p34.Default) or 0

										local v575 = p35 or function()
										end

										Frame22 = Instance.new("Frame")

										local UICorner9 = Instance.new("UICorner")
										local Frame24 = Instance.new("Frame")
										local UICorner10 = Instance.new("UICorner")
										local TextLabel6 = Instance.new("TextLabel")
										local Frame25 = Instance.new("Frame")
										local TextButton4 = Instance.new("TextButton")
										local UICorner11 = Instance.new("UICorner")

										Frame23 = Instance.new("Frame")

										local UICorner12 = Instance.new("UICorner")
										local Frame26 = Instance.new("Frame")
										local UICorner13 = Instance.new("UICorner")

										TextBox3 = Instance.new("TextBox")
										Frame22.Name = text4 .. "buda"
										Frame22.Parent = Frame19
										Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
										Frame22[nil --[[ constant not decoded ]]] = 1
										Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
										Frame22.Size = UDim2.new(1, 0, 0, 50)
										UICorner9.CornerRadius = UDim.new(0, 4)
										UICorner9.Name = "SliderCorner"
										UICorner9.Parent = Frame22
										Frame24.Name = "Background1"
										Frame24.Parent = Frame22
										Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
										Frame24.Size = UDim2.new(1, -10, 1, 0)
										Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
										Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
										UICorner10.CornerRadius = UDim.new(0, 4)
										UICorner10.Name = "SliderBGCorner"
										UICorner10.Parent = Frame24
										TextLabel6.Name = "TextColor"
										TextLabel6.Parent = Frame24
										TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextLabel6[nil --[[ constant not decoded ]]] = 1
										TextLabel6.Position = UDim2.new(0, 10, 0, 0)
										TextLabel6.Size = UDim2.new(1, -10, 0, 25)
										TextLabel6.Font = Enum.Font.GothamBlack
										TextLabel6.Text = text4
										TextLabel6.TextSize = 14
										TextLabel6.RichText = true
										TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
										TextLabel6.TextColor3 = t1.UIColor["Text Color"]
										Frame25.Name = "SliderBar"
										Frame25.Parent = Frame22
										Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
										Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
										Frame25.Size = UDim2.new(0, 400, 0, 6)
										Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										TextButton4.Name = "SliderButton "
										TextButton4.Parent = Frame25
										TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4[nil --[[ constant not decoded ]]] = 1
										TextButton4.Size = UDim2.new(1, 0, 1, 0)
										TextButton4.Font = Enum.Font.GothamBold
										TextButton4.Text = ""
										TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
										TextButton4.TextSize = 14
										UICorner11.CornerRadius = UDim.new(1, 0)
										UICorner11.Name = "SliderBarCorner"
										UICorner11.Parent = Frame25
										Frame23.Name = "Bar"
										Frame23.BorderSizePixel = 0
										Frame23.Parent = Frame25
										Frame23.Size = UDim2.new(0, 0, 1, 0)
										Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
										UICorner12.CornerRadius = UDim.new(1, 0)
										UICorner12.Name = "BarCorner"
										UICorner12.Parent = Frame23
										Frame26.Name = "Background2"
										Frame26.Parent = Frame22
										Frame26.AnchorPoint = Vector2.new(1, 0)
										Frame26.Position = UDim2.new(1, -10, 0, 5)
										Frame26.Size = UDim2.new(0, 150, 0, 25)
										Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
										UICorner13.CornerRadius = UDim.new(0, 4)
										UICorner13.Name = "Sliderbox"
										UICorner13.Parent = Frame26
										TextBox3.Name = "TextColor"
										TextBox3.Parent = Frame26
										TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
										TextBox3[nil --[[ constant not decoded ]]] = 1
										TextBox3.Size = UDim2.new(1, 0, 1, 0)
										TextBox3.Font = Enum.Font.GothamBold
										TextBox3.Text = ""
										TextBox3.TextSize = 14
										TextBox3.TextColor3 = t1.UIColor["Text Color"]
										TextButton4.MouseEnter:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
											}):Play()
										end)
										TextButton4.MouseLeave:Connect(function()
											TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
												BackgroundColor3 = t1.UIColor["Slider Line Color"]
											}):Play()
										end)
										v552 = function(p49)
											TextBox3.Text = p49
											v575(tonumber(p49))
										end

										if value then
											if value <= 0 then
												value = 0
											elseif value >= 100 then
												value = 100
											end

											Frame23.Size = UDim2.new(1 - (100 - value) / 100, 0, 0, 6)
											v552(value)
										end

										local u586 = false
										local u587
										local n16 = 0

										local function v589(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												n16 = tick()
												input.Changed:Connect(function()
													if input.UserInputState == Enum.UserInputState.End then
														u586 = false
														n16 = 0
													end
												end)
											end
										end
										local function v590(input)
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												u586 = false
												n16 = 0
											end
										end
										local function v591(input)
											if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
												u587 = input
											end
										end

										TextButton4.InputBegan:Connect(v589)
										TextButton4.InputEnded:Connect(v590)
										TextButton4.InputChanged:Connect(v591)

										local RenderStepped = RunService.RenderStepped

										v553 = RenderStepped
										Connect = RenderStepped.Connect
										v555 = function()
											if n16 > 0 and tick() - n16 >= 0 and not u586 then
												u586 = true
											end

											if u586 and u587 then
												local v593 = nil and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

												pcall(function()
													v552(v593)
												end)
												Frame23.Size = UDim2.new(0, math.clamp(u587.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
											end
										end
									end

									Connect(v553, v555)

									local function v594(p50)
										if tonumber(p50) <= nil then
											Frame23.Size = UDim2.new(0, 0, 0, 6)
											v552(nil)
										elseif nil <= tonumber(p50) then
											Frame23.Size = UDim2.new(0, nil / nil * 400, 0, 6)
											v552(nil)
										else
											Frame23.Size = UDim2.new(1 - (nil - p50) / (nil - nil), 0, 0, 6)
											v552(p50)
										end
									end

									TextBox3.FocusLost:Connect(function()
										v594(TextBox3.Text)
									end)
									functionCreate = {
										SetValue = function(p51)
											v594(p51)
										end,
										GetValue = function()
											return tonumber(TextBox3.Text) or value
										end
									}
									t25 = {
										name = text4,
										type = "slider",
										min = 0,
										max = 100
									}
								end
							end

							t25.step = p34.Step or 1
							t25.value = value
							t25.Page_Name = text
							t25.Section_Name = text3
							t25.FunctionCreate = functionCreate
							t3.Options[text4] = t25

							if type(getgenv().Options) == "table" then
								getgenv().Options[text4] = t25
							end

							insert = table.insert
							v405 = t1.listfunction[Frame19]
							t24 = {
								Type = "Slider",
								Name = text4,
								Call = function()
									Frame22.Visible = true
								end
							}
							insert(v405, t24)
							table.insert(t2[Frame19], Frame22)

							return functionCreate
						end

						local v595 = tonumber(p34.Min)
						local v596, value, t26, Step

						if v595 then
							v596 = tonumber(p34.Max)

							if v596 then
								local Precise = p34.Precise
								local Frame23, TextBox3, v603, v604, Connect, v606

								if Precise then
									value = tonumber(p34.Default) or 0

									local v607 = p35 or function()
									end

									Frame22 = Instance.new("Frame")

									local UICorner9 = Instance.new("UICorner")
									local Frame24 = Instance.new("Frame")
									local UICorner10 = Instance.new("UICorner")
									local TextLabel6 = Instance.new("TextLabel")
									local Frame25 = Instance.new("Frame")
									local TextButton4 = Instance.new("TextButton")
									local UICorner11 = Instance.new("UICorner")

									Frame23 = Instance.new("Frame")

									local UICorner12 = Instance.new("UICorner")
									local Frame26 = Instance.new("Frame")
									local UICorner13 = Instance.new("UICorner")

									TextBox3 = Instance.new("TextBox")
									Frame22.Name = "buda"
									Frame22.Parent = Frame19
									Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
									Frame22[nil --[[ constant not decoded ]]] = 1
									Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
									Frame22.Size = UDim2.new(1, 0, 0, 50)
									UICorner9.CornerRadius = UDim.new(0, 4)
									UICorner9.Name = "SliderCorner"
									UICorner9.Parent = Frame22
									Frame24.Name = "Background1"
									Frame24.Parent = Frame22
									Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
									Frame24.Size = UDim2.new(1, -10, 1, 0)
									Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
									Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
									UICorner10.CornerRadius = UDim.new(0, 4)
									UICorner10.Name = "SliderBGCorner"
									UICorner10.Parent = Frame24
									TextLabel6.Name = "TextColor"
									TextLabel6.Parent = Frame24
									TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextLabel6[nil --[[ constant not decoded ]]] = 1
									TextLabel6.Position = UDim2.new(0, 10, 0, 0)
									TextLabel6.Size = UDim2.new(1, -10, 0, 25)
									TextLabel6.Font = Enum.Font.GothamBlack
									TextLabel6.Text = ""
									TextLabel6.TextSize = 14
									TextLabel6.RichText = true
									TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
									TextLabel6.TextColor3 = t1.UIColor["Text Color"]
									Frame25.Name = "SliderBar"
									Frame25.Parent = Frame22
									Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
									Frame25.Size = UDim2.new(0, 400, 0, 6)
									Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									TextButton4.Name = "SliderButton "
									TextButton4.Parent = Frame25
									TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4[nil --[[ constant not decoded ]]] = 1
									TextButton4.Size = UDim2.new(1, 0, 1, 0)
									TextButton4.Font = Enum.Font.GothamBold
									TextButton4.Text = ""
									TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4.TextSize = 14
									UICorner11.CornerRadius = UDim.new(1, 0)
									UICorner11.Name = "SliderBarCorner"
									UICorner11.Parent = Frame25
									Frame23.Name = "Bar"
									Frame23.BorderSizePixel = 0
									Frame23.Parent = Frame25
									Frame23.Size = UDim2.new(0, 0, 1, 0)
									Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
									UICorner12.CornerRadius = UDim.new(1, 0)
									UICorner12.Name = "BarCorner"
									UICorner12.Parent = Frame23
									Frame26.Name = "Background2"
									Frame26.Parent = Frame22
									Frame26.AnchorPoint = Vector2.new(1, 0)
									Frame26.Position = UDim2.new(1, -10, 0, 5)
									Frame26.Size = UDim2.new(0, 150, 0, 25)
									Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									UICorner13.CornerRadius = UDim.new(0, 4)
									UICorner13.Name = "Sliderbox"
									UICorner13.Parent = Frame26
									TextBox3.Name = "TextColor"
									TextBox3.Parent = Frame26
									TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextBox3[nil --[[ constant not decoded ]]] = 1
									TextBox3.Size = UDim2.new(1, 0, 1, 0)
									TextBox3.Font = Enum.Font.GothamBold
									TextBox3.Text = ""
									TextBox3.TextSize = 14
									TextBox3.TextColor3 = t1.UIColor["Text Color"]
									TextButton4.MouseEnter:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
										}):Play()
									end)
									TextButton4.MouseLeave:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Line Color"]
										}):Play()
									end)
									v603 = function(p52)
										TextBox3.Text = p52
										v607(tonumber(p52))
									end

									if value then
										if value <= v595 then
											value = v595
										elseif v596 <= value then
											value = v596
										end

										Frame23.Size = UDim2.new(1 - (v596 - value) / (v596 - v595), 0, 0, 6)
										v603(value)
									end

									local u618 = false
									local u619
									local n17 = 0

									local function v621(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											n17 = tick()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													u618 = false
													n17 = 0
												end
											end)
										end
									end
									local function v622(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											u618 = false
											n17 = 0
										end
									end
									local function v623(input)
										if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
											u619 = input
										end
									end

									TextButton4.InputBegan:Connect(v621)
									TextButton4.InputEnded:Connect(v622)
									TextButton4.InputChanged:Connect(v623)

									local RenderStepped = RunService.RenderStepped

									v604 = RenderStepped
									Connect = RenderStepped.Connect
									v606 = function()
										if n17 > 0 and tick() - n17 >= 0 and not u618 then
											u618 = true
										end

										if u618 and u619 then
											local v625 = Precise and tonumber(string.format("%.1f", (tonumber(v596) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))) or math.floor((tonumber(v596) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))

											pcall(function()
												v603(v625)
											end)
											Frame23.Size = UDim2.new(0, math.clamp(u619.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
										end
									end
								else
									value = tonumber(p34.Default) or 0

									local v626 = p35 or function()
									end

									Frame22 = Instance.new("Frame")

									local UICorner9 = Instance.new("UICorner")
									local Frame24 = Instance.new("Frame")
									local UICorner10 = Instance.new("UICorner")
									local TextLabel6 = Instance.new("TextLabel")
									local Frame25 = Instance.new("Frame")
									local TextButton4 = Instance.new("TextButton")
									local UICorner11 = Instance.new("UICorner")

									Frame23 = Instance.new("Frame")

									local UICorner12 = Instance.new("UICorner")
									local Frame26 = Instance.new("Frame")
									local UICorner13 = Instance.new("UICorner")

									TextBox3 = Instance.new("TextBox")
									Frame22.Name = "buda"
									Frame22.Parent = Frame19
									Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
									Frame22[nil --[[ constant not decoded ]]] = 1
									Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
									Frame22.Size = UDim2.new(1, 0, 0, 50)
									UICorner9.CornerRadius = UDim.new(0, 4)
									UICorner9.Name = "SliderCorner"
									UICorner9.Parent = Frame22
									Frame24.Name = "Background1"
									Frame24.Parent = Frame22
									Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
									Frame24.Size = UDim2.new(1, -10, 1, 0)
									Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
									Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
									UICorner10.CornerRadius = UDim.new(0, 4)
									UICorner10.Name = "SliderBGCorner"
									UICorner10.Parent = Frame24
									TextLabel6.Name = "TextColor"
									TextLabel6.Parent = Frame24
									TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextLabel6[nil --[[ constant not decoded ]]] = 1
									TextLabel6.Position = UDim2.new(0, 10, 0, 0)
									TextLabel6.Size = UDim2.new(1, -10, 0, 25)
									TextLabel6.Font = Enum.Font.GothamBlack
									TextLabel6.Text = ""
									TextLabel6.TextSize = 14
									TextLabel6.RichText = true
									TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
									TextLabel6.TextColor3 = t1.UIColor["Text Color"]
									Frame25.Name = "SliderBar"
									Frame25.Parent = Frame22
									Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
									Frame25.Size = UDim2.new(0, 400, 0, 6)
									Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									TextButton4.Name = "SliderButton "
									TextButton4.Parent = Frame25
									TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4[nil --[[ constant not decoded ]]] = 1
									TextButton4.Size = UDim2.new(1, 0, 1, 0)
									TextButton4.Font = Enum.Font.GothamBold
									TextButton4.Text = ""
									TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4.TextSize = 14
									UICorner11.CornerRadius = UDim.new(1, 0)
									UICorner11.Name = "SliderBarCorner"
									UICorner11.Parent = Frame25
									Frame23.Name = "Bar"
									Frame23.BorderSizePixel = 0
									Frame23.Parent = Frame25
									Frame23.Size = UDim2.new(0, 0, 1, 0)
									Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
									UICorner12.CornerRadius = UDim.new(1, 0)
									UICorner12.Name = "BarCorner"
									UICorner12.Parent = Frame23
									Frame26.Name = "Background2"
									Frame26.Parent = Frame22
									Frame26.AnchorPoint = Vector2.new(1, 0)
									Frame26.Position = UDim2.new(1, -10, 0, 5)
									Frame26.Size = UDim2.new(0, 150, 0, 25)
									Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									UICorner13.CornerRadius = UDim.new(0, 4)
									UICorner13.Name = "Sliderbox"
									UICorner13.Parent = Frame26
									TextBox3.Name = "TextColor"
									TextBox3.Parent = Frame26
									TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextBox3[nil --[[ constant not decoded ]]] = 1
									TextBox3.Size = UDim2.new(1, 0, 1, 0)
									TextBox3.Font = Enum.Font.GothamBold
									TextBox3.Text = ""
									TextBox3.TextSize = 14
									TextBox3.TextColor3 = t1.UIColor["Text Color"]
									TextButton4.MouseEnter:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
										}):Play()
									end)
									TextButton4.MouseLeave:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Line Color"]
										}):Play()
									end)
									v603 = function(p53)
										TextBox3.Text = p53
										v626(tonumber(p53))
									end

									if value then
										if value <= v595 then
											value = v595
										elseif v596 <= value then
											value = v596
										end

										Frame23.Size = UDim2.new(1 - (v596 - value) / (v596 - v595), 0, 0, 6)
										v603(value)
									end

									local u637 = false
									local u638
									local n18 = 0

									local function v640(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											n18 = tick()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													u637 = false
													n18 = 0
												end
											end)
										end
									end
									local function v641(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											u637 = false
											n18 = 0
										end
									end
									local function v642(input)
										if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
											u638 = input
										end
									end

									TextButton4.InputBegan:Connect(v640)
									TextButton4.InputEnded:Connect(v641)
									TextButton4.InputChanged:Connect(v642)

									local RenderStepped = RunService.RenderStepped

									v604 = RenderStepped
									Connect = RenderStepped.Connect
									v606 = function()
										if n18 > 0 and tick() - n18 >= 0 and not u637 then
											u637 = true
										end

										if u637 and u638 then
											local v644 = nil and tonumber(string.format("%.1f", (tonumber(v596) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))) or math.floor((tonumber(v596) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))

											pcall(function()
												v603(v644)
											end)
											Frame23.Size = UDim2.new(0, math.clamp(u638.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
										end
									end
								end

								Connect(v604, v606)

								local function v645(p54)
									if tonumber(p54) <= v595 then
										Frame23.Size = UDim2.new(0, 0, 0, 6)
										v603(v595)
									elseif v596 <= tonumber(p54) then
										Frame23.Size = UDim2.new(0, v596 / v596 * 400, 0, 6)
										v603(v596)
									else
										Frame23.Size = UDim2.new(1 - (v596 - p54) / (v596 - v595), 0, 0, 6)
										v603(p54)
									end
								end

								TextBox3.FocusLost:Connect(function()
									v645(TextBox3.Text)
								end)
								functionCreate = {
									SetValue = function(p55)
										v645(p55)
									end,
									GetValue = function()
										return tonumber(TextBox3.Text) or value
									end
								}
								t26 = {
									name = "",
									type = "slider",
									min = v595,
									max = v596
								}
								Step = p34.Step or 1
								t26.step = Step
								t26.value = value
								t26.Page_Name = text
								t26.Section_Name = text3
								t26.FunctionCreate = functionCreate
								t3.Options[""] = t26

								if type(getgenv().Options) == "table" then
									getgenv().Options[""] = t26
								end

								insert = table.insert
								v405 = t1.listfunction[Frame19]
								t24 = {
									Type = "Slider",
									Name = ""
								}
							else
								local Precise = p34.Precise
								local Frame23, TextBox3, v649, v650, Connect, v652

								if Precise then
									value = tonumber(p34.Default) or 0

									local v653 = p35 or function()
									end

									Frame22 = Instance.new("Frame")

									local UICorner9 = Instance.new("UICorner")
									local Frame24 = Instance.new("Frame")
									local UICorner10 = Instance.new("UICorner")
									local TextLabel6 = Instance.new("TextLabel")
									local Frame25 = Instance.new("Frame")
									local TextButton4 = Instance.new("TextButton")
									local UICorner11 = Instance.new("UICorner")

									Frame23 = Instance.new("Frame")

									local UICorner12 = Instance.new("UICorner")
									local Frame26 = Instance.new("Frame")
									local UICorner13 = Instance.new("UICorner")

									TextBox3 = Instance.new("TextBox")
									Frame22.Name = "buda"
									Frame22.Parent = Frame19
									Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
									Frame22[nil --[[ constant not decoded ]]] = 1
									Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
									Frame22.Size = UDim2.new(1, 0, 0, 50)
									UICorner9.CornerRadius = UDim.new(0, 4)
									UICorner9.Name = "SliderCorner"
									UICorner9.Parent = Frame22
									Frame24.Name = "Background1"
									Frame24.Parent = Frame22
									Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
									Frame24.Size = UDim2.new(1, -10, 1, 0)
									Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
									Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
									UICorner10.CornerRadius = UDim.new(0, 4)
									UICorner10.Name = "SliderBGCorner"
									UICorner10.Parent = Frame24
									TextLabel6.Name = "TextColor"
									TextLabel6.Parent = Frame24
									TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextLabel6[nil --[[ constant not decoded ]]] = 1
									TextLabel6.Position = UDim2.new(0, 10, 0, 0)
									TextLabel6.Size = UDim2.new(1, -10, 0, 25)
									TextLabel6.Font = Enum.Font.GothamBlack
									TextLabel6.Text = ""
									TextLabel6.TextSize = 14
									TextLabel6.RichText = true
									TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
									TextLabel6.TextColor3 = t1.UIColor["Text Color"]
									Frame25.Name = "SliderBar"
									Frame25.Parent = Frame22
									Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
									Frame25.Size = UDim2.new(0, 400, 0, 6)
									Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									TextButton4.Name = "SliderButton "
									TextButton4.Parent = Frame25
									TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4[nil --[[ constant not decoded ]]] = 1
									TextButton4.Size = UDim2.new(1, 0, 1, 0)
									TextButton4.Font = Enum.Font.GothamBold
									TextButton4.Text = ""
									TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4.TextSize = 14
									UICorner11.CornerRadius = UDim.new(1, 0)
									UICorner11.Name = "SliderBarCorner"
									UICorner11.Parent = Frame25
									Frame23.Name = "Bar"
									Frame23.BorderSizePixel = 0
									Frame23.Parent = Frame25
									Frame23.Size = UDim2.new(0, 0, 1, 0)
									Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
									UICorner12.CornerRadius = UDim.new(1, 0)
									UICorner12.Name = "BarCorner"
									UICorner12.Parent = Frame23
									Frame26.Name = "Background2"
									Frame26.Parent = Frame22
									Frame26.AnchorPoint = Vector2.new(1, 0)
									Frame26.Position = UDim2.new(1, -10, 0, 5)
									Frame26.Size = UDim2.new(0, 150, 0, 25)
									Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									UICorner13.CornerRadius = UDim.new(0, 4)
									UICorner13.Name = "Sliderbox"
									UICorner13.Parent = Frame26
									TextBox3.Name = "TextColor"
									TextBox3.Parent = Frame26
									TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextBox3[nil --[[ constant not decoded ]]] = 1
									TextBox3.Size = UDim2.new(1, 0, 1, 0)
									TextBox3.Font = Enum.Font.GothamBold
									TextBox3.Text = ""
									TextBox3.TextSize = 14
									TextBox3.TextColor3 = t1.UIColor["Text Color"]
									TextButton4.MouseEnter:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
										}):Play()
									end)
									TextButton4.MouseLeave:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Line Color"]
										}):Play()
									end)
									v649 = function(p56)
										TextBox3.Text = p56
										v653(tonumber(p56))
									end

									if value then
										if value <= v595 then
											value = v595
										elseif value >= 100 then
											value = 100
										end

										Frame23.Size = UDim2.new(1 - (100 - value) / (100 - v595), 0, 0, 6)
										v649(value)
									end

									local u664 = false
									local u665
									local n19 = 0

									local function v667(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											n19 = tick()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													u664 = false
													n19 = 0
												end
											end)
										end
									end
									local function v668(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											u664 = false
											n19 = 0
										end
									end
									local function v669(input)
										if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
											u665 = input
										end
									end

									TextButton4.InputBegan:Connect(v667)
									TextButton4.InputEnded:Connect(v668)
									TextButton4.InputChanged:Connect(v669)

									local RenderStepped = RunService.RenderStepped

									v650 = RenderStepped
									Connect = RenderStepped.Connect
									v652 = function()
										if n19 > 0 and tick() - n19 >= 0 and not u664 then
											u664 = true
										end

										if u664 and u665 then
											local v671 = Precise and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))) or math.floor((tonumber(nil) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))

											pcall(function()
												v649(v671)
											end)
											Frame23.Size = UDim2.new(0, math.clamp(u665.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
										end
									end
								else
									value = tonumber(p34.Default) or 0

									local v672 = p35 or function()
									end

									Frame22 = Instance.new("Frame")

									local UICorner9 = Instance.new("UICorner")
									local Frame24 = Instance.new("Frame")
									local UICorner10 = Instance.new("UICorner")
									local TextLabel6 = Instance.new("TextLabel")
									local Frame25 = Instance.new("Frame")
									local TextButton4 = Instance.new("TextButton")
									local UICorner11 = Instance.new("UICorner")

									Frame23 = Instance.new("Frame")

									local UICorner12 = Instance.new("UICorner")
									local Frame26 = Instance.new("Frame")
									local UICorner13 = Instance.new("UICorner")

									TextBox3 = Instance.new("TextBox")
									Frame22.Name = "buda"
									Frame22.Parent = Frame19
									Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
									Frame22[nil --[[ constant not decoded ]]] = 1
									Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
									Frame22.Size = UDim2.new(1, 0, 0, 50)
									UICorner9.CornerRadius = UDim.new(0, 4)
									UICorner9.Name = "SliderCorner"
									UICorner9.Parent = Frame22
									Frame24.Name = "Background1"
									Frame24.Parent = Frame22
									Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
									Frame24.Size = UDim2.new(1, -10, 1, 0)
									Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
									Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
									UICorner10.CornerRadius = UDim.new(0, 4)
									UICorner10.Name = "SliderBGCorner"
									UICorner10.Parent = Frame24
									TextLabel6.Name = "TextColor"
									TextLabel6.Parent = Frame24
									TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextLabel6[nil --[[ constant not decoded ]]] = 1
									TextLabel6.Position = UDim2.new(0, 10, 0, 0)
									TextLabel6.Size = UDim2.new(1, -10, 0, 25)
									TextLabel6.Font = Enum.Font.GothamBlack
									TextLabel6.Text = ""
									TextLabel6.TextSize = 14
									TextLabel6.RichText = true
									TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
									TextLabel6.TextColor3 = t1.UIColor["Text Color"]
									Frame25.Name = "SliderBar"
									Frame25.Parent = Frame22
									Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
									Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
									Frame25.Size = UDim2.new(0, 400, 0, 6)
									Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									TextButton4.Name = "SliderButton "
									TextButton4.Parent = Frame25
									TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4[nil --[[ constant not decoded ]]] = 1
									TextButton4.Size = UDim2.new(1, 0, 1, 0)
									TextButton4.Font = Enum.Font.GothamBold
									TextButton4.Text = ""
									TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
									TextButton4.TextSize = 14
									UICorner11.CornerRadius = UDim.new(1, 0)
									UICorner11.Name = "SliderBarCorner"
									UICorner11.Parent = Frame25
									Frame23.Name = "Bar"
									Frame23.BorderSizePixel = 0
									Frame23.Parent = Frame25
									Frame23.Size = UDim2.new(0, 0, 1, 0)
									Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
									UICorner12.CornerRadius = UDim.new(1, 0)
									UICorner12.Name = "BarCorner"
									UICorner12.Parent = Frame23
									Frame26.Name = "Background2"
									Frame26.Parent = Frame22
									Frame26.AnchorPoint = Vector2.new(1, 0)
									Frame26.Position = UDim2.new(1, -10, 0, 5)
									Frame26.Size = UDim2.new(0, 150, 0, 25)
									Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
									UICorner13.CornerRadius = UDim.new(0, 4)
									UICorner13.Name = "Sliderbox"
									UICorner13.Parent = Frame26
									TextBox3.Name = "TextColor"
									TextBox3.Parent = Frame26
									TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
									TextBox3[nil --[[ constant not decoded ]]] = 1
									TextBox3.Size = UDim2.new(1, 0, 1, 0)
									TextBox3.Font = Enum.Font.GothamBold
									TextBox3.Text = ""
									TextBox3.TextSize = 14
									TextBox3.TextColor3 = t1.UIColor["Text Color"]
									TextButton4.MouseEnter:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
										}):Play()
									end)
									TextButton4.MouseLeave:Connect(function()
										TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
											BackgroundColor3 = t1.UIColor["Slider Line Color"]
										}):Play()
									end)
									v649 = function(p57)
										TextBox3.Text = p57
										v672(tonumber(p57))
									end

									if value then
										if value <= v595 then
											value = v595
										elseif value >= 100 then
											value = 100
										end

										Frame23.Size = UDim2.new(1 - (100 - value) / (100 - v595), 0, 0, 6)
										v649(value)
									end

									local u683 = false
									local u684
									local n20 = 0

									local function v686(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											n20 = tick()
											input.Changed:Connect(function()
												if input.UserInputState == Enum.UserInputState.End then
													u683 = false
													n20 = 0
												end
											end)
										end
									end
									local function v687(input)
										if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
											u683 = false
											n20 = 0
										end
									end
									local function v688(input)
										if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
											u684 = input
										end
									end

									TextButton4.InputBegan:Connect(v686)
									TextButton4.InputEnded:Connect(v687)
									TextButton4.InputChanged:Connect(v688)

									local RenderStepped = RunService.RenderStepped

									v650 = RenderStepped
									Connect = RenderStepped.Connect
									v652 = function()
										if n20 > 0 and tick() - n20 >= 0 and not u683 then
											u683 = true
										end

										if u683 and u684 then
											local v690 = nil and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))) or math.floor((tonumber(nil) - tonumber(v595)) / 400 * Frame23.AbsoluteSize.X + tonumber(v595))

											pcall(function()
												v649(v690)
											end)
											Frame23.Size = UDim2.new(0, math.clamp(u684.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
										end
									end
								end

								Connect(v650, v652)

								local function v691(p58)
									if tonumber(p58) <= v595 then
										Frame23.Size = UDim2.new(0, 0, 0, 6)
										v649(v595)
									elseif nil <= tonumber(p58) then
										Frame23.Size = UDim2.new(0, nil / nil * 400, 0, 6)
										v649(nil)
									else
										Frame23.Size = UDim2.new(1 - (nil - p58) / (nil - v595), 0, 0, 6)
										v649(p58)
									end
								end

								TextBox3.FocusLost:Connect(function()
									v691(TextBox3.Text)
								end)
								functionCreate = {
									SetValue = function(p59)
										v691(p59)
									end,
									GetValue = function()
										return tonumber(TextBox3.Text) or value
									end
								}
								t26 = {
									name = "",
									type = "slider",
									min = v595,
									max = 100
								}
								Step = p34.Step or 1
								t26.step = Step
								t26.value = value
								t26.Page_Name = text
								t26.Section_Name = text3
								t26.FunctionCreate = functionCreate
								t3.Options[""] = t26

								if type(getgenv().Options) == "table" then
									getgenv().Options[""] = t26
								end

								insert = table.insert
								v405 = t1.listfunction[Frame19]
								t24 = {
									Type = "Slider",
									Name = ""
								}
							end

							t24.Call = function()
								Frame22.Visible = true
							end
							insert(v405, t24)
							table.insert(t2[Frame19], Frame22)

							return functionCreate
						end

						v596 = tonumber(p34.Max)

						if v596 then
							local Precise = p34.Precise
							local Frame23, TextBox3, v695, v696, Connect, v698

							if Precise then
								value = tonumber(p34.Default) or 0

								local v699 = p35 or function()
								end

								Frame22 = Instance.new("Frame")

								local UICorner9 = Instance.new("UICorner")
								local Frame24 = Instance.new("Frame")
								local UICorner10 = Instance.new("UICorner")
								local TextLabel6 = Instance.new("TextLabel")
								local Frame25 = Instance.new("Frame")
								local TextButton4 = Instance.new("TextButton")
								local UICorner11 = Instance.new("UICorner")

								Frame23 = Instance.new("Frame")

								local UICorner12 = Instance.new("UICorner")
								local Frame26 = Instance.new("Frame")
								local UICorner13 = Instance.new("UICorner")

								TextBox3 = Instance.new("TextBox")
								Frame22.Name = "buda"
								Frame22.Parent = Frame19
								Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
								Frame22[nil --[[ constant not decoded ]]] = 1
								Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
								Frame22.Size = UDim2.new(1, 0, 0, 50)
								UICorner9.CornerRadius = UDim.new(0, 4)
								UICorner9.Name = "SliderCorner"
								UICorner9.Parent = Frame22
								Frame24.Name = "Background1"
								Frame24.Parent = Frame22
								Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
								Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
								Frame24.Size = UDim2.new(1, -10, 1, 0)
								Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
								Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
								UICorner10.CornerRadius = UDim.new(0, 4)
								UICorner10.Name = "SliderBGCorner"
								UICorner10.Parent = Frame24
								TextLabel6.Name = "TextColor"
								TextLabel6.Parent = Frame24
								TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
								TextLabel6[nil --[[ constant not decoded ]]] = 1
								TextLabel6.Position = UDim2.new(0, 10, 0, 0)
								TextLabel6.Size = UDim2.new(1, -10, 0, 25)
								TextLabel6.Font = Enum.Font.GothamBlack
								TextLabel6.Text = ""
								TextLabel6.TextSize = 14
								TextLabel6.RichText = true
								TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
								TextLabel6.TextColor3 = t1.UIColor["Text Color"]
								Frame25.Name = "SliderBar"
								Frame25.Parent = Frame22
								Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
								Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
								Frame25.Size = UDim2.new(0, 400, 0, 6)
								Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
								TextButton4.Name = "SliderButton "
								TextButton4.Parent = Frame25
								TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
								TextButton4[nil --[[ constant not decoded ]]] = 1
								TextButton4.Size = UDim2.new(1, 0, 1, 0)
								TextButton4.Font = Enum.Font.GothamBold
								TextButton4.Text = ""
								TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
								TextButton4.TextSize = 14
								UICorner11.CornerRadius = UDim.new(1, 0)
								UICorner11.Name = "SliderBarCorner"
								UICorner11.Parent = Frame25
								Frame23.Name = "Bar"
								Frame23.BorderSizePixel = 0
								Frame23.Parent = Frame25
								Frame23.Size = UDim2.new(0, 0, 1, 0)
								Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
								UICorner12.CornerRadius = UDim.new(1, 0)
								UICorner12.Name = "BarCorner"
								UICorner12.Parent = Frame23
								Frame26.Name = "Background2"
								Frame26.Parent = Frame22
								Frame26.AnchorPoint = Vector2.new(1, 0)
								Frame26.Position = UDim2.new(1, -10, 0, 5)
								Frame26.Size = UDim2.new(0, 150, 0, 25)
								Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
								UICorner13.CornerRadius = UDim.new(0, 4)
								UICorner13.Name = "Sliderbox"
								UICorner13.Parent = Frame26
								TextBox3.Name = "TextColor"
								TextBox3.Parent = Frame26
								TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
								TextBox3[nil --[[ constant not decoded ]]] = 1
								TextBox3.Size = UDim2.new(1, 0, 1, 0)
								TextBox3.Font = Enum.Font.GothamBold
								TextBox3.Text = ""
								TextBox3.TextSize = 14
								TextBox3.TextColor3 = t1.UIColor["Text Color"]
								TextButton4.MouseEnter:Connect(function()
									TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
										BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
									}):Play()
								end)
								TextButton4.MouseLeave:Connect(function()
									TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
										BackgroundColor3 = t1.UIColor["Slider Line Color"]
									}):Play()
								end)
								v695 = function(p60)
									TextBox3.Text = p60
									v699(tonumber(p60))
								end

								if value then
									if value <= 0 then
										value = 0
									elseif v596 <= value then
										value = v596
									end

									Frame23.Size = UDim2.new(1 - (v596 - value) / (v596 - 0), 0, 0, 6)
									v695(value)
								end

								local u710 = false
								local u711
								local n21 = 0

								local function v713(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										n21 = tick()
										input.Changed:Connect(function()
											if input.UserInputState == Enum.UserInputState.End then
												u710 = false
												n21 = 0
											end
										end)
									end
								end
								local function v714(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										u710 = false
										n21 = 0
									end
								end
								local function v715(input)
									if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
										u711 = input
									end
								end

								TextButton4.InputBegan:Connect(v713)
								TextButton4.InputEnded:Connect(v714)
								TextButton4.InputChanged:Connect(v715)

								local RenderStepped = RunService.RenderStepped

								v696 = RenderStepped
								Connect = RenderStepped.Connect
								v698 = function()
									if n21 > 0 and tick() - n21 >= 0 and not u710 then
										u710 = true
									end

									if u710 and u711 then
										local v717 = Precise and tonumber(string.format("%.1f", (tonumber(v596) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(v596) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

										pcall(function()
											v695(v717)
										end)
										Frame23.Size = UDim2.new(0, math.clamp(u711.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
									end
								end
							else
								value = tonumber(p34.Default) or 0

								local v718 = p35 or function()
								end

								Frame22 = Instance.new("Frame")

								local UICorner9 = Instance.new("UICorner")
								local Frame24 = Instance.new("Frame")
								local UICorner10 = Instance.new("UICorner")
								local TextLabel6 = Instance.new("TextLabel")
								local Frame25 = Instance.new("Frame")
								local TextButton4 = Instance.new("TextButton")
								local UICorner11 = Instance.new("UICorner")

								Frame23 = Instance.new("Frame")

								local UICorner12 = Instance.new("UICorner")
								local Frame26 = Instance.new("Frame")
								local UICorner13 = Instance.new("UICorner")

								TextBox3 = Instance.new("TextBox")
								Frame22.Name = "buda"
								Frame22.Parent = Frame19
								Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
								Frame22[nil --[[ constant not decoded ]]] = 1
								Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
								Frame22.Size = UDim2.new(1, 0, 0, 50)
								UICorner9.CornerRadius = UDim.new(0, 4)
								UICorner9.Name = "SliderCorner"
								UICorner9.Parent = Frame22
								Frame24.Name = "Background1"
								Frame24.Parent = Frame22
								Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
								Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
								Frame24.Size = UDim2.new(1, -10, 1, 0)
								Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
								Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
								UICorner10.CornerRadius = UDim.new(0, 4)
								UICorner10.Name = "SliderBGCorner"
								UICorner10.Parent = Frame24
								TextLabel6.Name = "TextColor"
								TextLabel6.Parent = Frame24
								TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
								TextLabel6[nil --[[ constant not decoded ]]] = 1
								TextLabel6.Position = UDim2.new(0, 10, 0, 0)
								TextLabel6.Size = UDim2.new(1, -10, 0, 25)
								TextLabel6.Font = Enum.Font.GothamBlack
								TextLabel6.Text = ""
								TextLabel6.TextSize = 14
								TextLabel6.RichText = true
								TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
								TextLabel6.TextColor3 = t1.UIColor["Text Color"]
								Frame25.Name = "SliderBar"
								Frame25.Parent = Frame22
								Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
								Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
								Frame25.Size = UDim2.new(0, 400, 0, 6)
								Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
								TextButton4.Name = "SliderButton "
								TextButton4.Parent = Frame25
								TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
								TextButton4[nil --[[ constant not decoded ]]] = 1
								TextButton4.Size = UDim2.new(1, 0, 1, 0)
								TextButton4.Font = Enum.Font.GothamBold
								TextButton4.Text = ""
								TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
								TextButton4.TextSize = 14
								UICorner11.CornerRadius = UDim.new(1, 0)
								UICorner11.Name = "SliderBarCorner"
								UICorner11.Parent = Frame25
								Frame23.Name = "Bar"
								Frame23.BorderSizePixel = 0
								Frame23.Parent = Frame25
								Frame23.Size = UDim2.new(0, 0, 1, 0)
								Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
								UICorner12.CornerRadius = UDim.new(1, 0)
								UICorner12.Name = "BarCorner"
								UICorner12.Parent = Frame23
								Frame26.Name = "Background2"
								Frame26.Parent = Frame22
								Frame26.AnchorPoint = Vector2.new(1, 0)
								Frame26.Position = UDim2.new(1, -10, 0, 5)
								Frame26.Size = UDim2.new(0, 150, 0, 25)
								Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
								UICorner13.CornerRadius = UDim.new(0, 4)
								UICorner13.Name = "Sliderbox"
								UICorner13.Parent = Frame26
								TextBox3.Name = "TextColor"
								TextBox3.Parent = Frame26
								TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
								TextBox3[nil --[[ constant not decoded ]]] = 1
								TextBox3.Size = UDim2.new(1, 0, 1, 0)
								TextBox3.Font = Enum.Font.GothamBold
								TextBox3.Text = ""
								TextBox3.TextSize = 14
								TextBox3.TextColor3 = t1.UIColor["Text Color"]
								TextButton4.MouseEnter:Connect(function()
									TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
										BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
									}):Play()
								end)
								TextButton4.MouseLeave:Connect(function()
									TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
										BackgroundColor3 = t1.UIColor["Slider Line Color"]
									}):Play()
								end)
								v695 = function(p61)
									TextBox3.Text = p61
									v718(tonumber(p61))
								end

								if value then
									if value <= 0 then
										value = 0
									elseif v596 <= value then
										value = v596
									end

									Frame23.Size = UDim2.new(1 - (v596 - value) / (v596 - 0), 0, 0, 6)
									v695(value)
								end

								local u729 = false
								local u730
								local n22 = 0

								local function v732(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										n22 = tick()
										input.Changed:Connect(function()
											if input.UserInputState == Enum.UserInputState.End then
												u729 = false
												n22 = 0
											end
										end)
									end
								end
								local function v733(input)
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										u729 = false
										n22 = 0
									end
								end
								local function v734(input)
									if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
										u730 = input
									end
								end

								TextButton4.InputBegan:Connect(v732)
								TextButton4.InputEnded:Connect(v733)
								TextButton4.InputChanged:Connect(v734)

								local RenderStepped = RunService.RenderStepped

								v696 = RenderStepped
								Connect = RenderStepped.Connect
								v698 = function()
									if n22 > 0 and tick() - n22 >= 0 and not u729 then
										u729 = true
									end

									if u729 and u730 then
										local v736 = nil and tonumber(string.format("%.1f", (tonumber(v596) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(v596) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

										pcall(function()
											v695(v736)
										end)
										Frame23.Size = UDim2.new(0, math.clamp(u730.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
									end
								end
							end

							Connect(v696, v698)

							local function v737(p62)
								if tonumber(p62) <= nil then
									Frame23.Size = UDim2.new(0, 0, 0, 6)
									v695(nil)
								elseif v596 <= tonumber(p62) then
									Frame23.Size = UDim2.new(0, v596 / v596 * 400, 0, 6)
									v695(v596)
								else
									Frame23.Size = UDim2.new(1 - (v596 - p62) / (v596 - nil), 0, 0, 6)
									v695(p62)
								end
							end

							TextBox3.FocusLost:Connect(function()
								v737(TextBox3.Text)
							end)
							functionCreate = {
								SetValue = function(p63)
									v737(p63)
								end,
								GetValue = function()
									return tonumber(TextBox3.Text) or value
								end
							}
							t26 = {
								name = "",
								type = "slider",
								min = 0,
								max = v596
							}
							Step = p34.Step or 1
							t26.step = Step
							t26.value = value
							t26.Page_Name = text
							t26.Section_Name = text3
							t26.FunctionCreate = functionCreate
							t3.Options[""] = t26

							if type(getgenv().Options) == "table" then
								getgenv().Options[""] = t26
							end

							insert = table.insert
							v405 = t1.listfunction[Frame19]
							t24 = {
								Type = "Slider",
								Name = "",
								Call = function()
									Frame22.Visible = true
								end
							}
							insert(v405, t24)
							table.insert(t2[Frame19], Frame22)

							return functionCreate
						end

						local Precise = p34.Precise
						local Frame23, TextBox3, v741, v742, Connect, v744, v745

						if Precise then
							value = tonumber(p34.Default) or 0

							local v746 = p35 or function()
							end

							Frame22 = Instance.new("Frame")

							local UICorner9 = Instance.new("UICorner")
							local Frame24 = Instance.new("Frame")
							local UICorner10 = Instance.new("UICorner")
							local TextLabel6 = Instance.new("TextLabel")
							local Frame25 = Instance.new("Frame")
							local TextButton4 = Instance.new("TextButton")
							local UICorner11 = Instance.new("UICorner")

							Frame23 = Instance.new("Frame")

							local UICorner12 = Instance.new("UICorner")
							local Frame26 = Instance.new("Frame")
							local UICorner13 = Instance.new("UICorner")

							TextBox3 = Instance.new("TextBox")
							Frame22.Name = "buda"
							Frame22.Parent = Frame19
							Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
							Frame22[nil --[[ constant not decoded ]]] = 1
							Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
							Frame22.Size = UDim2.new(1, 0, 0, 50)
							UICorner9.CornerRadius = UDim.new(0, 4)
							UICorner9.Name = "SliderCorner"
							UICorner9.Parent = Frame22
							Frame24.Name = "Background1"
							Frame24.Parent = Frame22
							Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
							Frame24.Size = UDim2.new(1, -10, 1, 0)
							Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
							Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
							UICorner10.CornerRadius = UDim.new(0, 4)
							UICorner10.Name = "SliderBGCorner"
							UICorner10.Parent = Frame24
							TextLabel6.Name = "TextColor"
							TextLabel6.Parent = Frame24
							TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							TextLabel6[nil --[[ constant not decoded ]]] = 1
							TextLabel6.Position = UDim2.new(0, 10, 0, 0)
							TextLabel6.Size = UDim2.new(1, -10, 0, 25)
							TextLabel6.Font = Enum.Font.GothamBlack
							TextLabel6.Text = ""
							TextLabel6.TextSize = 14
							TextLabel6.RichText = true
							TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
							TextLabel6.TextColor3 = t1.UIColor["Text Color"]
							Frame25.Name = "SliderBar"
							Frame25.Parent = Frame22
							Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
							Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
							Frame25.Size = UDim2.new(0, 400, 0, 6)
							Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
							TextButton4.Name = "SliderButton "
							TextButton4.Parent = Frame25
							TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							TextButton4[nil --[[ constant not decoded ]]] = 1
							TextButton4.Size = UDim2.new(1, 0, 1, 0)
							TextButton4.Font = Enum.Font.GothamBold
							TextButton4.Text = ""
							TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
							TextButton4.TextSize = 14
							UICorner11.CornerRadius = UDim.new(1, 0)
							UICorner11.Name = "SliderBarCorner"
							UICorner11.Parent = Frame25
							Frame23.Name = "Bar"
							Frame23.BorderSizePixel = 0
							Frame23.Parent = Frame25
							Frame23.Size = UDim2.new(0, 0, 1, 0)
							Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
							UICorner12.CornerRadius = UDim.new(1, 0)
							UICorner12.Name = "BarCorner"
							UICorner12.Parent = Frame23
							Frame26.Name = "Background2"
							Frame26.Parent = Frame22
							Frame26.AnchorPoint = Vector2.new(1, 0)
							Frame26.Position = UDim2.new(1, -10, 0, 5)
							Frame26.Size = UDim2.new(0, 150, 0, 25)
							Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
							UICorner13.CornerRadius = UDim.new(0, 4)
							UICorner13.Name = "Sliderbox"
							UICorner13.Parent = Frame26
							TextBox3.Name = "TextColor"
							TextBox3.Parent = Frame26
							TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
							TextBox3[nil --[[ constant not decoded ]]] = 1
							TextBox3.Size = UDim2.new(1, 0, 1, 0)
							TextBox3.Font = Enum.Font.GothamBold
							TextBox3.Text = ""
							TextBox3.TextSize = 14
							TextBox3.TextColor3 = t1.UIColor["Text Color"]
							TextButton4.MouseEnter:Connect(function()
								TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
									BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
								}):Play()
							end)
							TextButton4.MouseLeave:Connect(function()
								TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
									BackgroundColor3 = t1.UIColor["Slider Line Color"]
								}):Play()
							end)
							v741 = function(p64)
								TextBox3.Text = p64
								v746(tonumber(p64))
							end

							if value then
								if value <= 0 then
									value = 0
								elseif value >= 100 then
									value = 100
								end

								Frame23.Size = UDim2.new(1 - (100 - value) / 100, 0, 0, 6)
								v741(value)
							end

							local u757 = false
							local u758
							local n23 = 0

							local function v760(input)
								if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
									n23 = tick()
									input.Changed:Connect(function()
										if input.UserInputState == Enum.UserInputState.End then
											u757 = false
											n23 = 0
										end
									end)
								end
							end
							local function v761(input)
								if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
									u757 = false
									n23 = 0
								end
							end
							local function v762(input)
								if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
									u758 = input
								end
							end

							TextButton4.InputBegan:Connect(v760)
							TextButton4.InputEnded:Connect(v761)
							TextButton4.InputChanged:Connect(v762)

							local RenderStepped = RunService.RenderStepped

							v742 = RenderStepped
							Connect = RenderStepped.Connect
							v744 = function()
								if n23 > 0 and tick() - n23 >= 0 and not u757 then
									u757 = true
								end

								if u757 and u758 then
									local v764 = Precise and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

									pcall(function()
										v741(v764)
									end)
									Frame23.Size = UDim2.new(0, math.clamp(u758.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
								end
							end
							Connect(v742, v744)
							v745 = function(p65)
								if tonumber(p65) <= nil then
									Frame23.Size = UDim2.new(0, 0, 0, 6)
									v741(nil)
								elseif nil <= tonumber(p65) then
									Frame23.Size = UDim2.new(0, nil / nil * 400, 0, 6)
									v741(nil)
								else
									Frame23.Size = UDim2.new(1 - (nil - p65) / (nil - nil), 0, 0, 6)
									v741(p65)
								end
							end
							TextBox3.FocusLost:Connect(function()
								v745(TextBox3.Text)
							end)
							functionCreate = {
								SetValue = function(p66)
									v745(p66)
								end,
								GetValue = function()
									return tonumber(TextBox3.Text) or value
								end
							}
							t26 = {
								name = "",
								type = "slider",
								min = 0,
								max = 100
							}
							Step = p34.Step or 1
							t26.step = Step
							t26.value = value
							t26.Page_Name = text
							t26.Section_Name = text3
							t26.FunctionCreate = functionCreate
							t3.Options[""] = t26

							if type(getgenv().Options) == "table" then
								getgenv().Options[""] = t26
							end

							insert = table.insert
							v405 = t1.listfunction[Frame19]
							t24 = {
								Type = "Slider",
								Name = "",
								Call = function()
									Frame22.Visible = true
								end
							}
							insert(v405, t24)
							table.insert(t2[Frame19], Frame22)

							return functionCreate
						end

						value = tonumber(p34.Default) or 0

						local v765 = p35 or function()
						end

						Frame22 = Instance.new("Frame")

						local UICorner9 = Instance.new("UICorner")
						local Frame24 = Instance.new("Frame")
						local UICorner10 = Instance.new("UICorner")
						local TextLabel6 = Instance.new("TextLabel")
						local Frame25 = Instance.new("Frame")
						local TextButton4 = Instance.new("TextButton")
						local UICorner11 = Instance.new("UICorner")

						Frame23 = Instance.new("Frame")

						local UICorner12 = Instance.new("UICorner")
						local Frame26 = Instance.new("Frame")
						local UICorner13 = Instance.new("UICorner")

						TextBox3 = Instance.new("TextBox")
						Frame22.Name = "buda"
						Frame22.Parent = Frame19
						Frame22.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
						Frame22[nil --[[ constant not decoded ]]] = 1
						Frame22.Position = UDim2.new(0, 0, 0.208333328, 0)
						Frame22.Size = UDim2.new(1, 0, 0, 50)
						UICorner9.CornerRadius = UDim.new(0, 4)
						UICorner9.Name = "SliderCorner"
						UICorner9.Parent = Frame22
						Frame24.Name = "Background1"
						Frame24.Parent = Frame22
						Frame24.AnchorPoint = Vector2.new(0.5, 0.5)
						Frame24.Position = UDim2.new(0.5, 0, 0.5, 0)
						Frame24.Size = UDim2.new(1, -10, 1, 0)
						Frame24.BackgroundColor3 = t1.UIColor["Background 1 Color"]
						Frame24[nil --[[ constant not decoded ]]] = t1.UIColor["Background 1 Transparency"]
						UICorner10.CornerRadius = UDim.new(0, 4)
						UICorner10.Name = "SliderBGCorner"
						UICorner10.Parent = Frame24
						TextLabel6.Name = "TextColor"
						TextLabel6.Parent = Frame24
						TextLabel6.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextLabel6[nil --[[ constant not decoded ]]] = 1
						TextLabel6.Position = UDim2.new(0, 10, 0, 0)
						TextLabel6.Size = UDim2.new(1, -10, 0, 25)
						TextLabel6.Font = Enum.Font.GothamBlack
						TextLabel6.Text = ""
						TextLabel6.TextSize = 14
						TextLabel6.RichText = true
						TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel6.TextColor3 = t1.UIColor["Text Color"]
						Frame25.Name = "SliderBar"
						Frame25.Parent = Frame22
						Frame25.AnchorPoint = Vector2.new(0.5, 0.5)
						Frame25.Position = UDim2.new(0.5, 0, 0.5, 14)
						Frame25.Size = UDim2.new(0, 400, 0, 6)
						Frame25.BackgroundColor3 = t1.UIColor["Background 2 Color"]
						TextButton4.Name = "SliderButton "
						TextButton4.Parent = Frame25
						TextButton4.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextButton4[nil --[[ constant not decoded ]]] = 1
						TextButton4.Size = UDim2.new(1, 0, 1, 0)
						TextButton4.Font = Enum.Font.GothamBold
						TextButton4.Text = ""
						TextButton4.TextColor3 = Color3.fromRGB(230, 230, 230)
						TextButton4.TextSize = 14
						UICorner11.CornerRadius = UDim.new(1, 0)
						UICorner11.Name = "SliderBarCorner"
						UICorner11.Parent = Frame25
						Frame23.Name = "Bar"
						Frame23.BorderSizePixel = 0
						Frame23.Parent = Frame25
						Frame23.Size = UDim2.new(0, 0, 1, 0)
						Frame23.BackgroundColor3 = t1.UIColor["Slider Line Color"]
						UICorner12.CornerRadius = UDim.new(1, 0)
						UICorner12.Name = "BarCorner"
						UICorner12.Parent = Frame23
						Frame26.Name = "Background2"
						Frame26.Parent = Frame22
						Frame26.AnchorPoint = Vector2.new(1, 0)
						Frame26.Position = UDim2.new(1, -10, 0, 5)
						Frame26.Size = UDim2.new(0, 150, 0, 25)
						Frame26.BackgroundColor3 = t1.UIColor["Background 2 Color"]
						UICorner13.CornerRadius = UDim.new(0, 4)
						UICorner13.Name = "Sliderbox"
						UICorner13.Parent = Frame26
						TextBox3.Name = "TextColor"
						TextBox3.Parent = Frame26
						TextBox3.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
						TextBox3[nil --[[ constant not decoded ]]] = 1
						TextBox3.Size = UDim2.new(1, 0, 1, 0)
						TextBox3.Font = Enum.Font.GothamBold
						TextBox3.Text = ""
						TextBox3.TextSize = 14
						TextBox3.TextColor3 = t1.UIColor["Text Color"]
						TextButton4.MouseEnter:Connect(function()
							TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
								BackgroundColor3 = t1.UIColor["Slider Highlight Color"]
							}):Play()
						end)
						TextButton4.MouseLeave:Connect(function()
							TweenService:Create(Frame23, TweenInfo.new(t1.UIColor["Tween Animation 2 Speed"]), {
								BackgroundColor3 = t1.UIColor["Slider Line Color"]
							}):Play()
						end)
						v741 = function(p67)
							TextBox3.Text = p67
							v765(tonumber(p67))
						end

						if value then
							if value <= 0 then
								value = 0
							elseif value >= 100 then
								value = 100
							end

							Frame23.Size = UDim2.new(1 - (100 - value) / 100, 0, 0, 6)
							v741(value)

							local u776 = false
							local u777
							local n24 = 0

							local function v779(input)
								if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
									n24 = tick()
									input.Changed:Connect(function()
										if input.UserInputState == Enum.UserInputState.End then
											u776 = false
											n24 = 0
										end
									end)
								end
							end
							local function v780(input)
								if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
									u776 = false
									n24 = 0
								end
							end
							local function v781(input)
								if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
									u777 = input
								end
							end

							TextButton4.InputBegan:Connect(v779)
							TextButton4.InputEnded:Connect(v780)
							TextButton4.InputChanged:Connect(v781)

							local RenderStepped = RunService.RenderStepped

							v742 = RenderStepped
							Connect = RenderStepped.Connect
							v744 = function()
								if n24 > 0 and tick() - n24 >= 0 and not u776 then
									u776 = true
								end

								if u776 and u777 then
									local v783 = nil and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

									pcall(function()
										v741(v783)
									end)
									Frame23.Size = UDim2.new(0, math.clamp(u777.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
								end
							end
							Connect(v742, v744)
							v745 = function(p68)
								if tonumber(p68) <= nil then
									Frame23.Size = UDim2.new(0, 0, 0, 6)
									v741(nil)
								elseif nil <= tonumber(p68) then
									Frame23.Size = UDim2.new(0, nil / nil * 400, 0, 6)
									v741(nil)
								else
									Frame23.Size = UDim2.new(1 - (nil - p68) / (nil - nil), 0, 0, 6)
									v741(p68)
								end
							end
							TextBox3.FocusLost:Connect(function()
								v745(TextBox3.Text)
							end)
							functionCreate = {
								SetValue = function(p69)
									v745(p69)
								end,
								GetValue = function()
									return tonumber(TextBox3.Text) or value
								end
							}
							t26 = {
								name = "",
								type = "slider",
								min = 0,
								max = 100,
								step = p34.Step or 1,
								value = value,
								Page_Name = text,
								Section_Name = text3,
								FunctionCreate = functionCreate
							}
							t3.Options[""] = t26

							if type(getgenv().Options) == "table" then
								getgenv().Options[""] = t26
							end

							insert = table.insert
							v405 = t1.listfunction[Frame19]
							t24 = {
								Type = "Slider",
								Name = "",
								Call = function()
									Frame22.Visible = true
								end
							}
						else
							local u784 = false
							local u785
							local n25 = 0

							local function v787(input)
								if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
									n25 = tick()
									input.Changed:Connect(function()
										if input.UserInputState == Enum.UserInputState.End then
											u784 = false
											n25 = 0
										end
									end)
								end
							end
							local function v788(input)
								if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
									u784 = false
									n25 = 0
								end
							end
							local function v789(input)
								if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
									u785 = input
								end
							end

							TextButton4.InputBegan:Connect(v787)
							TextButton4.InputEnded:Connect(v788)
							TextButton4.InputChanged:Connect(v789)
							RunService.RenderStepped:Connect(function()
								if n25 > 0 and tick() - n25 >= 0 and not u784 then
									u784 = true
								end

								if u784 and u785 then
									local v790 = nil and tonumber(string.format("%.1f", (tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))) or math.floor((tonumber(nil) - tonumber(nil)) / 400 * Frame23.AbsoluteSize.X + tonumber(nil))

									pcall(function()
										v741(v790)
									end)
									Frame23.Size = UDim2.new(0, math.clamp(u785.Position.X - Frame23.AbsolutePosition.X, 0, 400), 0, 6)
								end
							end)

							local function v791(p70)
								if tonumber(p70) <= nil then
									Frame23.Size = UDim2.new(0, 0, 0, 6)
									v741(nil)
								elseif nil <= tonumber(p70) then
									Frame23.Size = UDim2.new(0, nil / nil * 400, 0, 6)
									v741(nil)
								else
									Frame23.Size = UDim2.new(1 - (nil - p70) / (nil - nil), 0, 0, 6)
									v741(p70)
								end
							end

							TextBox3.FocusLost:Connect(function()
								v791(TextBox3.Text)
							end)
							functionCreate = {
								SetValue = function(p71)
									v791(p71)
								end,
								GetValue = function()
									return tonumber(TextBox3.Text) or value
								end
							}

							local t27 = {
								name = "",
								type = "slider",
								min = 0,
								max = 100,
								step = p34.Step or 1,
								value = value,
								Page_Name = text,
								Section_Name = text3,
								FunctionCreate = functionCreate
							}

							t3.Options[""] = t27

							if type(getgenv().Options) == "table" then
								getgenv().Options[""] = t27
							end

							insert = table.insert
							v405 = t1.listfunction[Frame19]
							t24 = {
								Type = "Slider",
								Name = "",
								Call = function()
									Frame22.Visible = true
								end
							}
						end

						insert(v405, t24)
						table.insert(t2[Frame19], Frame22)

						return functionCreate
					end

					return t8
				end
			}

			return t6
		end
	}
end
t3.CreateNoti({
	Title = "Notification",
	Desc = "The UI automatically hides once executed.\nPress the button at the bottom-left of the screen to show the GUI.",
	ShowTime = 10
}, true)

return t3
