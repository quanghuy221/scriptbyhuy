print("HoangLong Hop loaded!")

repeat task.wait() until game:IsLoaded()
if type(getgenv().HoangLongHubStop) == "function" then pcall(getgenv().HoangLongHubStop) end
if type(getgenv().NightHubHopStop) == "function" then pcall(getgenv().NightHubHopStop) end

local function LoadWindUI()
	for _, url in ipairs({ "https://raw.githubusercontent.com/quanghuy221/scriptbyhuy/refs/heads/main/hoanglonghopui.lua", "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua" }) do
		local ok, ui = pcall(function() return loadstring(game:HttpGet(url))() end)
		if ok and type(ui) == "table" then return ui end
	end
	error("[HoangLong Hub] Khong the nap WindUI.")
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do task.wait(0.2) LocalPlayer = Players.LocalPlayer end

local Config = {
	Running = true, Version = "v6.1", ConfigVersion = 53, Base = "https://nighthub.site",
	ReportEvery = 30, ProofTime = 35, Castle = Vector3.new(-5541, 314, -2961),
	ConfigFolder = "HoangeLongHopPremium", BlacklistFile = "HoangeLongHopPremium/BlacklistJobId.json",
	BlacklistLimit = 200, NotifyIcon = "rbxassetid://87767314029312", MenuIcon = "rbxassetid://123322394491422",
	AttackRange = 120, TweenSpeed = 200, UseEntrancePortal = true, MaxDisplayServers = 500,
	EntranceRange = 3000, InstantRange = 50, MasteryNeeded = 300,
	FullMoonId = "9709149431", NearMoonId = "9709149052",
	MoonPhases = {
		["9709149431"] = { Cycles = 0, Label = "Full Moon (5/5)" }, ["9709149052"] = { Cycles = 1, Label = "Gan Full Moon (4/5)" },
		["9709143733"] = { Cycles = 2, Label = "Ban Nguyet (3/5)" }, ["9709150401"] = { Cycles = 3, Label = "Trang Luoi Liem (2/5)" },
		["9709150086"] = { Cycles = 4, Label = "Trang Non (1/5)" }, ["9709149680"] = { Cycles = 5, Label = "Sau Trang Non" },
		["15493317929"] = { Cycles = 6, Label = "Trang Khuyet" }, ["9709149252"] = { Cycles = 7, Label = "Trang Tan" },
	},
	TempleCenter = Vector3.new(28609, 14896, 106), TempleEntrance = Vector3.new(28294, 14896, 103),
	TempleExit = CFrame.new(28610, 14897, 105), GhoulShop = CFrame.new(919, 125, 33457),
	TushitaGate = CFrame.new(5717.06592, 18.8161335, 252.124573), YamaFallbackCFrame = CFrame.new(5214.4, 6.2, 424.3),
	FarAbove = CFrame.new(0, 30, 0), FruitOffset = CFrame.new(0, 5, 4),
	SeaIndex = { Sea1 = 1, Sea2 = 2, Sea3 = 3 },
	SeaNames = { [0] = "Chua ro", [1] = "Sea 1", [2] = "Sea 2", [3] = "Sea 3" },
	SeaPlaceIds = { [1] = 2753915549, [2] = 4442272183, [3] = 7449423635 },
	PlaceIdToSea = { [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 },
	SeaTravelRemotes = { [1] = "TravelMain", [2] = "TravelDressrosa", [3] = "TravelZou" },
	ApiSea = { ["Dough King"] = 3, ["rip_indra"] = 3, ["Cake Prince"] = 3, ["Soul Reaper"] = 3, ["Tyrant"] = 3, ["Elite Hunter"] = 3, ["Pirate Raid"] = 3, ["Mirage Island"] = 3, ["Kitsune Island"] = 3, ["Prehistoric"] = 3, ["Darkbeard"] = 2, ["Cursed Captain"] = 2, ["Legendary Sword"] = 2, ["Legendary Haki"] = 0, ["Full Moon"] = 0, ["Near Full Moon"] = 0, ["Fruit"] = 0, ["Berry"] = 0 },
	BossSea = { ["rip_indra"] = 3, ["rip_indra True Form"] = 3, ["Dough King"] = 3, ["Cake Prince"] = 3, ["Tyrant of the Skies"] = 3, ["Soul Reaper"] = 3, ["Elite"] = 3, ["Deandre"] = 3, ["Urban"] = 3, ["Diablo"] = 3, ["Darkbeard"] = 2, ["Cursed Captain"] = 2 },
	BossApi = { ["rip_indra"] = "rip_indra", ["Cursed Captain"] = "Cursed Captain", ["Tyrant of the Skies"] = "Tyrant", ["Dough King"] = "Dough King", ["Soul Reaper"] = "Soul Reaper", ["Cake Prince"] = "Cake Prince", ["Darkbeard"] = "Darkbeard", ["Elite"] = "Elite Hunter", ["Sword"] = "Legendary Sword" },
	IslandApi = { MysticIsland = "Mirage Island", KitsuneIsland = "Kitsune Island", PrehistoricIsland = "Prehistoric" },
	FinderQuery = { Fruit = { "Fruit" }, Berry = { "Berr" }, ["Legendary Sword"] = { "Legendary Sword", "Shizu", "Saishi", "Oroshi" } },
	RealNames = { Shizu = "Shisui", Saishi = "Saddi", Oroshi = "Wando", Berries = "Berry" },
	ToolTypes = { "Melee", "Sword", "Blox Fruit", "Gun" },
	AttackModes = { "Normal Attack", "Fast Attack", "Super Fast Attack" },
	ToggleKeys = { "RightControl", "RightShift", "Insert", "End", "F4", "K", "M" },
	Themes = { "Dark", "Midnight", "Sky", "Indigo", "Violet", "Rose", "Crimson", "Emerald", "MonokaiPro", "Light" },
	FixLagLevels = { "Fix Lag Nhe", "Fix Lag Trung Binh", "Fix Lag Manh", "Fix Lag Cuc Manh" },
	LegendaryItems = { "God's Chalice", "Fist Of Darkness", "Hellfire Torch" },
	TripleKatana = { "Shizu", "Oroshi", "Saishi" },
	Bosses = { "Cake Prince", "rip_indra", "rip_indra True Form", "Dough King", "Cursed Captain", "Soul Reaper", "Darkbeard", "Tyrant of the Skies", "Deandre", "Urban", "Diablo" },
	SelectableBosses = { "rip_indra", "Dough King", "Tyrant of the Skies", "Darkbeard", "Cursed Captain", "Soul Reaper", "Cake Prince", "Elite" },
	BossGroups = { rip_indra = { "rip_indra", "rip_indra True Form" }, Elite = { "Urban", "Deandre", "Diablo" } },
	Travels = {
		{ Title = "Teleport To Sea 1", Desc = "TravelMain - Quay ve Sea 1", Remote = "TravelMain", Sea = 1 },
		{ Title = "Teleport To Sea 2", Desc = "TravelDressrosa - Sang Sea 2", Remote = "TravelDressrosa", Sea = 2 },
		{ Title = "Teleport To Sea 3", Desc = "TravelZou - Sang Sea 3", Remote = "TravelZou", Sea = 3 },
	},
	Entrances = {
		{ ["Sky Arena 1"] = Vector3.new(-4654, 872, -1759), ["Sky Arena 2"] = Vector3.new(-7894, 5547, -380), ["UnderWater City 1"] = Vector3.new(3876, 35, -1939), ["UnderWater City 2"] = Vector3.new(61163, 11, 1819) },
		{ ["Mansion"] = Vector3.new(-288, 305, 613), ["Swan Room"] = Vector3.new(2284, 15, 897), ["Out Ship"] = Vector3.new(-6518, 83, -145), ["In Ship"] = Vector3.new(923, 125, 32883) },
		{ ["Mansion"] = Vector3.new(-12550, 337, -7476), ["Castle On The Sea"] = Vector3.new(-5073, 314, -3152), ["Hydra Island"] = Vector3.new(5681, 1013, -313), ["Great Tree"] = Vector3.new(3028, 2280, -7324), ["Temple Of Time"] = Vector3.new(28294, 14896, 103) },
	},
	HopTabs = {
		{ Title = "Dough King", Api = "Dough King", Icon = "crown" }, { Title = "Rip Indra", Api = "rip_indra", Icon = "zap" },
		{ Title = "Cake Prince", Api = "Cake Prince", Icon = "cake" }, { Title = "Soul Reaper", Api = "Soul Reaper", Icon = "skull" },
		{ Title = "Tyrant of the Skies", Api = "Tyrant", Icon = "cloud-lightning" }, { Title = "Elite", Api = "Elite Hunter", Icon = "target" },
		{ Title = "Darkbeard", Api = "Darkbeard", Icon = "ghost" }, { Title = "Cursed Captain", Api = "Cursed Captain", Icon = "anchor" },
		{ Title = "Sword Legend", Api = "Legendary Sword", Icon = "sword" }, { Title = "Haki Legendary", Api = "Legendary Haki", Icon = "sparkles" },
		{ Title = "Pirate Raid", Api = "Pirate Raid", Icon = "castle" }, { Title = "Full Moon", Api = "Full Moon", Icon = "moon" },
		{ Title = "Near Moon", Api = "Near Full Moon", Icon = "moon-star" }, { Title = "Mirage Island", Api = "Mirage Island", Icon = "eye" },
		{ Title = "Kitsune Island", Api = "Kitsune Island", Icon = "flame" }, { Title = "Prehistoric Island", Api = "Prehistoric", Icon = "mountain" },
		{ Title = "Fruit", Api = "Fruit", Icon = "apple" }, { Title = "Berry", Api = "Berry", Icon = "cherry" },
	},
}

local DEFAULT_SETTINGS = {
	["_ConfigVersion"] = Config.ConfigVersion,
	["Select Tool"] = "Melee", ["Attack Mode"] = "Fast Attack", ["Select Boss"] = "rip_indra",
	["Exclude Full Servers"] = false, ["Warn Different Sea"] = true, ["Copy Mode"] = false,
	["Max Display Servers"] = 500, ["Mobile Toggle Button"] = true, ["Dynamic Island"] = true,
	["Island Liquid Blur"] = true, ["Island Blur Intensity"] = 1.0, ["Island Transparency"] = 0.50, ["Island Scale"] = 1.0,
	["Window Theme"] = "Dark", ["Window Liquid Glass"] = true, ["Window Transparent"] = true,
	["Window Glass Transparency"] = 0.58, ["Window Blur Intensity"] = 1.0, ["UI Scale"] = 1.0,
	["Toggle Key"] = "RightControl", ["Tween Speed"] = 200, ["Use Entrance Portal"] = true,
	["Walk On Water"] = true, ["Attack Range"] = 120, ["Fix Lag"] = false, ["Fix Lag Level"] = "Fix Lag Nhe",
	["Auto Bat Toc V3"] = false, ["Auto Bat Toc V4"] = false,
	["Auto Bat Haki Quan Sat"] = false, ["Auto Bat Haki Vu Trang"] = true, ["Anti AFK"] = true,
	["Auto Execute Script"] = false, ["Auto Collect Fruit"] = false, ["Auto Store Fruit"] = true, ["Auto Collect Fruit [HOP]"] = false,
}

local Settings, BlacklistJobIds, WindUI, MainWindow = {}, {}, nil, nil
local GlobalConnections, SeaConfirmedFeatures = {}, {}
local Storage, Utils = {}, { ActiveModal = nil }
local IslandGlass, DynamicIsland, MobileToggle, FixLag = {}, {}, {}, {}
local Inventory, Scanner = {}, { FruitBlacklist = {} }
local Crypto, ApiClient, Hopper = {}, {}, {}
local Movement, Combat, Automation = {}, {}, {}
local UIBuilder = { FinderPara = nil, EventStatusPara = nil, BossStatusPara = nil, SyncedControls = {} }

local function SafeReadJson(path)
	if type(isfile) == "function" and type(readfile) == "function" and isfile(path) then
		local ok, data = pcall(HttpService.JSONDecode, HttpService, readfile(path))
		if ok and type(data) == "table" then return data end
	end
	return nil
end
local function SafeWriteJson(path, tblData)
	if type(writefile) ~= "function" then return end
	if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(Config.ConfigFolder) then pcall(makefolder, Config.ConfigFolder) end
	pcall(writefile, path, HttpService:JSONEncode(tblData))
end
function Storage.Load()
	local configPath = Config.ConfigFolder .. "/" .. LocalPlayer.Name .. "-Settings.json"
	local saved = SafeReadJson(configPath)
	local needInitialSave = (saved == nil)
	Settings = type(saved) == "table" and saved or {}
	if tonumber(Settings["_ConfigVersion"]) ~= Config.ConfigVersion then
		Settings["_ConfigVersion"] = Config.ConfigVersion
		Settings["Max Display Servers"], Settings["Exclude Full Servers"], Settings["Tween Speed"] = 500, false, 200
		needInitialSave = true
	end
	for k, v in pairs(DEFAULT_SETTINGS) do if Settings[k] == nil then Settings[k] = v end end
	Settings["Tween Speed"] = math.clamp(tonumber(Settings["Tween Speed"]) or 200, 50, 500)
	Settings["Attack Range"] = math.clamp(tonumber(Settings["Attack Range"]) or 120, 50, 200)
	Settings["Max Display Servers"] = math.clamp(tonumber(Settings["Max Display Servers"]) or 500, 50, 500)
	Settings["Island Blur Intensity"] = math.clamp(tonumber(Settings["Island Blur Intensity"]) or 1.0, 0, 1)
	Settings["Island Transparency"] = math.clamp(tonumber(Settings["Island Transparency"]) or 0.5, 0.1, 0.9)
	Settings["Island Scale"] = math.clamp(tonumber(Settings["Island Scale"]) or 1.0, 0.75, 1.35)
	Settings["Window Glass Transparency"] = math.clamp(tonumber(Settings["Window Glass Transparency"]) or 0.58, 0.2, 0.88)
	Settings["Window Blur Intensity"] = math.clamp(tonumber(Settings["Window Blur Intensity"]) or 1.0, 0, 1)
	Settings["UI Scale"] = math.clamp(tonumber(Settings["UI Scale"]) or 1.0, 0.7, 1.3)
	Settings["Fix Lag"] = Settings["Fix Lag"] == true
	Settings["Walk On Water"] = Settings["Walk On Water"] ~= false
	Settings["Auto Bat Toc V3"] = Settings["Auto Bat Toc V3"] == true
	Settings["Auto Bat Toc V4"] = Settings["Auto Bat Toc V4"] == true
	Settings["Auto Bat Haki Quan Sat"] = Settings["Auto Bat Haki Quan Sat"] == true
	Settings["Auto Bat Haki Vu Trang"] = Settings["Auto Bat Haki Vu Trang"] == true
	Settings["Anti AFK"] = Settings["Anti AFK"] ~= false
	if not table.find(Config.FixLagLevels, Settings["Fix Lag Level"]) then Settings["Fix Lag Level"] = "Fix Lag Nhe" end
	if not table.find(Config.AttackModes, Settings["Attack Mode"]) then Settings["Attack Mode"] = "Fast Attack" end
	Config.TweenSpeed, Config.UseEntrancePortal, Config.AttackRange, Config.MaxDisplayServers = Settings["Tween Speed"], Settings["Use Entrance Portal"] ~= false, Settings["Attack Range"], Settings["Max Display Servers"]
	local rawBl = SafeReadJson(Config.BlacklistFile)
	BlacklistJobIds = {}
	if type(rawBl) == "table" then for _, id in ipairs(rawBl) do if type(id) == "string" and id ~= "" then table.insert(BlacklistJobIds, string.lower(id)) end end end
	if needInitialSave then SafeWriteJson(configPath, Settings) end
end
function Storage.Save(key, value)
	if key ~= nil then if Settings[key] == value then return end Settings[key] = value end
	SafeWriteJson(Config.ConfigFolder .. "/" .. LocalPlayer.Name .. "-Settings.json", Settings)
end
function Storage.IsBlacklisted(jobId) return type(jobId) == "string" and jobId ~= "" and table.find(BlacklistJobIds, string.lower(jobId)) ~= nil end
function Storage.AddBlacklist(jobId)
	if type(jobId) ~= "string" or jobId == "" then return end
	local low = string.lower(jobId)
	if table.find(BlacklistJobIds, low) then return end
	table.insert(BlacklistJobIds, low)
	while #BlacklistJobIds > Config.BlacklistLimit do table.remove(BlacklistJobIds, 1) end
	SafeWriteJson(Config.BlacklistFile, BlacklistJobIds)
end
function Storage.ClearBlacklist() table.clear(BlacklistJobIds) SafeWriteJson(Config.BlacklistFile, BlacklistJobIds) end

local function ClickButtonSafe(btn)
	if not btn then return end
	if type(firesignal) == "function" then pcall(firesignal, btn.MouseButton1Click) pcall(firesignal, btn.Activated) end
	if type(getconnections) == "function" then
		for _, sigName in ipairs({ "MouseButton1Click", "Activated" }) do
			local ok, conns = pcall(getconnections, btn[sigName])
			if ok and type(conns) == "table" then for _, c in ipairs(conns) do if c.Fire then pcall(c.Fire, c) elseif c.Function then pcall(c.Function) end end end
		end
	end
end
function Utils.DismissRobloxError()
	pcall(GuiService.ClearError, GuiService)
	pcall(RunService.SetRobloxGuiFocused, RunService, false)
	for _, eff in ipairs(Lighting:GetChildren()) do if eff:IsA("BlurEffect") then eff.Enabled, eff.Size = false, 0 end end
	pcall(function()
		local pg = CoreGui:FindFirstChild("RobloxPromptGui")
		local ov = pg and pg:FindFirstChild("promptOverlay")
		local ep = ov and ov:FindFirstChild("ErrorPrompt")
		if ep and ep.Visible then for _, d in ipairs(ep:GetDescendants()) do if d:IsA("GuiButton") then ClickButtonSafe(d) end end ep.Visible = false end
	end)
end
function Utils.GetRequestFunc()
	local r = request or http_request or (type(syn) == "table" and syn.request) or (type(http) == "table" and http.request)
	if type(r) == "function" then
		if type(isfunctionhooked) == "function" then
			local ok, h = pcall(isfunctionhooked, r)
			if ok and h == true then
				if type(restorefunction) == "function" then pcall(restorefunction, r) end
				if type(clonefunction) == "function" then return clonefunction(r) end
			end
		end
		return r
	end
	return nil
end
function Utils.HttpGetJson(url)
	local req = Utils.GetRequestFunc()
	if type(req) == "function" then
		local ok, res = pcall(req, { Url = url, Method = "GET", Headers = { ["Accept"] = "application/json" } })
		if ok and type(res) == "table" and type(res.Body or res.body) == "string" then
			local okD, dec = pcall(HttpService.JSONDecode, HttpService, res.Body or res.body)
			if okD and type(dec) == "table" then return dec, nil end
		end
	end
	if game.HttpGet then
		local ok, body = pcall(game.HttpGet, game, url, true)
		if ok and type(body) == "string" then
			local okD, dec = pcall(HttpService.JSONDecode, HttpService, body)
			if okD and type(dec) == "table" then return dec, nil end
		end
	end
	return nil, "Khong tai duoc JSON"
end
function Utils.Notify(title, content, duration)
	if not WindUI or not WindUI.Notify then return end
	pcall(WindUI.Notify, WindUI, { Title = tostring(title), Content = tostring(content), Icon = Config.NotifyIcon, IconThemed = true, Duration = duration or 5 })
end
function Utils.Remote(...)
	local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:WaitForChild("Remotes", 5)
	local commF = remotes and remotes:FindFirstChild("CommF_")
	return (commF and commF:IsA("RemoteFunction")) and commF:InvokeServer(...) or nil
end
function Utils.JoinTeam()
	task.spawn(function()
		local tries = 0
		while not LocalPlayer.Team and tries < 15 and Config.Running do tries += 1 pcall(Utils.Remote, "SetTeam", getgenv().Team or "Marines") task.wait(1) end
	end)
end
function Utils.GetSea()
	local n = tonumber(string.match(tostring(Workspace:GetAttribute("MAP") or ""), "%d"))
	if n and n >= 1 and n <= 3 then return n end
	return Config.PlaceIdToSea[game.PlaceId] or 0
end
function Utils.GetSeaName(sea) return Config.SeaNames[sea or 0] or "Chua ro" end
function Utils.TravelToSea(targetSea)
	local remoteName = Config.SeaTravelRemotes[targetSea]
	if not remoteName then Utils.Notify("Chuyen Sea", "Sea muc tieu khong hop le.", 3) return end
	if Utils.GetSea() == targetSea then Utils.Notify("Chuyen Sea", "Ban dang o " .. Utils.GetSeaName(targetSea) .. " roi.", 3) return end
	Utils.Notify("Chuyen Sea", "Dang di chuyen sang " .. Utils.GetSeaName(targetSea) .. "...", 4)
	task.spawn(pcall, Utils.Remote, remoteName)
end
function Utils.GetFeatureRequiredSea(settingKey)
	if settingKey == "Auto Kill Boss" or settingKey == "Auto Kill Boss [HOP]" then local b = Settings["Select Boss"] or "rip_indra" return Config.BossSea[b] or 0, b
	elseif settingKey == "Auto Tushita" or settingKey == "Auto Tushita [HOP]" or settingKey == "Auto Yama" or settingKey == "Auto Yama [HOP]" or settingKey == "Auto Elite Hunter" then return 3, settingKey
	elseif settingKey == "Auto Ghoul" or settingKey == "Auto Buy Legendary Sword" or settingKey == "Auto True Triple Katana" then return 2, settingKey end
	return 0, settingKey
end
function Utils.CloseConfirmModal() if Utils.ActiveModal and Utils.ActiveModal.Parent then pcall(Utils.ActiveModal.Destroy, Utils.ActiveModal) end Utils.ActiveModal = nil end
function Utils.ShowSeaWarning(targetSea, featureName, onContinue, onCancel)
	local currentSea = Utils.GetSea()
	if Settings["Warn Different Sea"] == false or not targetSea or targetSea == 0 or currentSea == 0 or currentSea == targetSea then if onContinue then onContinue() end return end
	Utils.CloseConfirmModal()
	local guiParent = (type(gethui) == "function" and gethui()) or CoreGui or LocalPlayer:WaitForChild("PlayerGui")
	local UI_FONT = "rbxasset://fonts/families/GothamSSm.json"
	local screenGui = Instance.new("ScreenGui") screenGui.Name, screenGui.IgnoreGuiInset, screenGui.ResetOnSpawn, screenGui.DisplayOrder = "HoangLongSeaWarningModal", true, false, 100020
	if type(protectgui) == "function" then pcall(protectgui, screenGui) elseif type(syn) == "table" and type(syn.protect_gui) == "function" then pcall(syn.protect_gui, screenGui) end
	screenGui.Parent, Utils.ActiveModal = guiParent, screenGui
	local backdrop = Instance.new("Frame") backdrop.Size, backdrop.BackgroundColor3, backdrop.BackgroundTransparency, backdrop.BorderSizePixel, backdrop.Parent = UDim2.fromScale(1, 1), Color3.fromRGB(8, 10, 16), 0.42, 0, screenGui
	local card = Instance.new("Frame") card.AnchorPoint, card.Position, card.Size, card.BackgroundColor3, card.BackgroundTransparency, card.Parent = Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 18), UDim2.fromOffset(390, 232), Color3.fromRGB(22, 26, 38), 0.08, backdrop
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)
	local stroke = Instance.new("UIStroke") stroke.Color, stroke.Thickness, stroke.Transparency, stroke.Parent = Color3.fromRGB(250, 204, 21), 1.4, 0.25, card
	local scale = Instance.new("UIScale") scale.Scale, scale.Parent = 0.9, card
	local title = Instance.new("TextLabel") title.BackgroundTransparency, title.Position, title.Size, title.FontFace, title.TextSize, title.TextColor3, title.TextXAlignment, title.Text, title.Parent = 1, UDim2.new(0, 18, 0, 14), UDim2.new(1, -36, 0, 26), Font.new(UI_FONT, Enum.FontWeight.Bold), 15, Color3.fromRGB(250, 204, 21), Enum.TextXAlignment.Left, string.format("Canh Bao Khac Sea (%s -> %s)", Utils.GetSeaName(currentSea), Utils.GetSeaName(targetSea)), card
	local body = Instance.new("TextLabel") body.BackgroundTransparency, body.Position, body.Size, body.FontFace, body.TextSize, body.TextWrapped, body.RichText, body.TextColor3, body.TextXAlignment, body.TextYAlignment, body.Parent = 1, UDim2.new(0, 18, 0, 46), UDim2.new(1, -36, 0, 114), Font.new(UI_FONT, Enum.FontWeight.Medium), 13, true, true, Color3.fromRGB(235, 240, 250), Enum.TextXAlignment.Left, Enum.TextYAlignment.Top, card
	body.Text = string.format("Ban dang o <font color='rgb(56,189,248)'><b>%s</b></font>, nhung <b>%s</b> chi co o <font color='rgb(250,204,21)'><b>%s</b></font>.\n\nBam Sang Sea de chuyen Sea truoc roi Hop/Refresh!", Utils.GetSeaName(currentSea), tostring(featureName or "Chuc nang nay"), Utils.GetSeaName(targetSea))
	local btnRow = Instance.new("Frame") btnRow.BackgroundTransparency, btnRow.Position, btnRow.Size, btnRow.Parent = 1, UDim2.new(0, 18, 1, -52), UDim2.new(1, -36, 0, 36), card
	local layout = Instance.new("UIListLayout") layout.FillDirection, layout.HorizontalAlignment, layout.Padding, layout.Parent = Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, UDim.new(0, 8), btnRow
	local function makeBtn(text, bgColor, textColor, width, cb)
		local b = Instance.new("TextButton") b.Size, b.BackgroundColor3, b.AutoButtonColor, b.FontFace, b.TextSize, b.TextColor3, b.Text, b.Parent = UDim2.fromOffset(width, 34), bgColor, true, Font.new(UI_FONT, Enum.FontWeight.Bold), 12, textColor, text, btnRow
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
		b.MouseButton1Click:Connect(function() Utils.CloseConfirmModal() if cb then cb() end end)
	end
	makeBtn("Huy", Color3.fromRGB(55, 62, 78), Color3.fromRGB(235, 240, 250), 76, onCancel)
	makeBtn("Sang " .. Utils.GetSeaName(targetSea), Color3.fromRGB(37, 99, 235), Color3.new(1, 1, 1), 116, function() if onCancel then onCancel() end Utils.TravelToSea(targetSea) end)
	makeBtn("Tiep Tuc", Color3.fromRGB(16, 185, 129), Color3.fromRGB(10, 20, 16), 104, onContinue)
	pcall(function() TweenService:Create(scale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play() TweenService:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromScale(0.5, 0.5) }):Play() end)
end
function Utils.FormatAge(seconds)
	seconds = math.max(0, math.floor(tonumber(seconds) or 0))
	local color = seconds <= 60 and "rgb(3, 252, 23)" or (seconds <= 150 and "rgb(163, 181, 24)" or "rgb(255, 0, 0)")
	local text = seconds < 60 and (seconds .. "s") or (seconds < 3600 and (math.floor(seconds / 60) .. " phut") or string.format("%dh%02d", seconds // 3600, seconds % 3600 // 60))
	return string.format("<font color='%s'>%s</font>", color, text)
end
function Utils.FormatDurationShort(seconds)
	seconds = math.max(0, math.floor(tonumber(seconds) or 0))
	if seconds < 60 then return seconds .. "s" elseif seconds < 3600 then return string.format("%dm %02ds", math.floor(seconds / 60), seconds % 60) end
	return string.format("%dh %02dm", math.floor(seconds / 3600), math.floor((seconds % 3600) / 60))
end
function Utils.FormatSeaBadge(sea)
	if sea == 1 then return "<font color='rgb(56,189,248)'>[Sea 1]</font>" elseif sea == 2 then return "<font color='rgb(52,211,153)'>[Sea 2]</font>" elseif sea == 3 then return "<font color='rgb(192,132,252)'>[Sea 3]</font>" end
	return "<font color='rgb(148,163,184)'>[Sea ?]</font>"
end
function Utils.CopyToClipboard(text)
	local fn = setclipboard or toclipboard or (type(Clipboard) == "table" and Clipboard.set)
	if type(fn) == "function" then pcall(fn, tostring(text)) return true end
	return false
end

IslandGlass = { Enabled = true, Paused = false, Intensity = 1.0, Pieces = {}, Dof = nil, Link = nil, LastCam = nil }
do
	local cell, thin, spin, hidden = 0.01, 0.001, CFrame.Angles(0, math.rad(90), 0), Vector3.zero
	local partsCache, framesCache = table.create(6), table.create(6)
	local function CleanupOldGlass()
		for _, c in ipairs(Lighting:GetChildren()) do if c.Name == "HoangLongIslandDoF" then pcall(c.Destroy, c) end end
		if Workspace.CurrentCamera then for _, c in ipairs(Workspace.CurrentCamera:GetChildren()) do if c.Name == "HoangLongIslandBlur" then pcall(c.Destroy, c) end end end
	end
	local function EnsureDoF(nearPlane)
		if IslandGlass.Dof and IslandGlass.Dof.Parent then IslandGlass.Dof.NearIntensity, IslandGlass.Dof.FocusDistance = IslandGlass.Intensity, 0.25 - (nearPlane or 0) return IslandGlass.Dof end
		local dof = Instance.new("DepthOfFieldEffect") dof.Name, dof.FarIntensity, dof.InFocusRadius, dof.NearIntensity, dof.FocusDistance, dof.Enabled, dof.Parent = "HoangLongIslandDoF", 0, 0, IslandGlass.Intensity, 0.25 - (nearPlane or 0), IslandGlass.Enabled and not IslandGlass.Paused, Lighting
		IslandGlass.Dof = dof return dof
	end
	local function CreateGlassPiece(isRound)
		local p = Instance.new("Part") p.Name, p.Size, p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery, p.CastShadow, p.Material, p.Transparency = "HoangLongIslandBlur", Vector3.one * cell, true, false, false, false, false, Enum.Material.Glass, 1 - 1e-7
		local m = Instance.new(isRound and "SpecialMesh" or "BlockMesh") if isRound then m.MeshType = Enum.MeshType.Cylinder end
		m.Scale, m.Parent = hidden, p return { part = p, mesh = m, round = isRound }
	end
	local function SetRect(bit, x, y, w, h, d, tx, ty, k) if w <= 0 or h <= 0 then bit.mesh.Scale = hidden return end bit.mesh.Offset, bit.mesh.Scale = Vector3.new((x + w / 2) * k - tx, ty - (y + h / 2) * k, -d), Vector3.new(w * k, h * k, thin) / cell end
	local function SetDisc(bit, x, y, r, d, tx, ty, k) if r <= 0 then bit.mesh.Scale = hidden return end bit.mesh.Offset, bit.mesh.Scale = Vector3.new(d, ty - y * k, x * k - tx), Vector3.new(thin, 2 * r * k, 2 * r * k) / cell end
	function IslandGlass.Attach(gui, screenGui, rimStroke, rimGrad)
		IslandGlass.Detach() CleanupOldGlass() IslandGlass.LastCam = nil
		for i = 1, 6 do local piece = CreateGlassPiece(i > 2) IslandGlass.Pieces[i] = piece partsCache[i] = piece.part end
		local corner, lightAngle = gui:FindFirstChildOfClass("UICorner"), 35
		IslandGlass.Link = RunService.RenderStepped:Connect(function(dt)
			if not Config.Running or not gui or not gui.Parent or not screenGui or not screenGui.Parent then IslandGlass.Detach() return end
			local cam = Workspace.CurrentCamera if not cam then return end
			if not (IslandGlass.Enabled and not IslandGlass.Paused and screenGui.Enabled and gui.Visible) then
				for i = 1, 6 do IslandGlass.Pieces[i].mesh.Scale = hidden end if IslandGlass.Dof and IslandGlass.Dof.Enabled then IslandGlass.Dof.Enabled = false end return
			end
			if cam ~= IslandGlass.LastCam then IslandGlass.LastCam = cam for i = 1, 6 do IslandGlass.Pieces[i].part.Parent = cam end end
			local vp = cam.ViewportSize if vp.Y < 1 then return end
			local near = cam.NearPlaneZ local dof = EnsureDoF(near) if not dof.Enabled then dof.Enabled = true end dof.NearIntensity = IslandGlass.Intensity
			local tan, d = math.tan(math.rad(cam.FieldOfView) / 2), 0.05 - near
			local ty = tan * d local tx, k = ty * vp.X / vp.Y, 2 * ty / vp.Y
			local inset = screenGui.IgnoreGuiInset and Vector2.zero or GuiService:GetGuiInset()
			local pos, size = gui.AbsolutePosition + inset, gui.AbsoluteSize
			local short = math.min(size.X, size.Y)
			local r = (corner and corner.Parent) and math.clamp(corner.CornerRadius.Scale * short + corner.CornerRadius.Offset, 0, short / 2) or 0
			local pad = 1.5 local x, y, w, h = pos.X + pad, pos.Y + pad, size.X - pad * 2, size.Y - pad * 2
			r = math.min(math.max(r - pad, 0), w / 2, h / 2)
			local b = IslandGlass.Pieces
			if w < 1 or h < 1 or y + h < 0 or y > vp.Y then for i = 1, 6 do b[i].mesh.Scale = hidden end
			elseif r < 0.5 then SetRect(b[1], x, y, w, h, d, tx, ty, k) SetRect(b[2], 0, 0, 0, 0, d, tx, ty, k) for i = 3, 6 do SetDisc(b[i], 0, 0, 0, d, tx, ty, k) end
			else SetRect(b[1], x, y + r, w, h - 2 * r, d, tx, ty, k) SetRect(b[2], x + r, y, w - 2 * r, h, d, tx, ty, k) SetDisc(b[3], x + r, y + r, r, d, tx, ty, k) SetDisc(b[4], x + w - r, y + r, r, d, tx, ty, k) SetDisc(b[5], x + r, y + h - r, r, d, tx, ty, k) SetDisc(b[6], x + w - r, y + h - r, r, d, tx, ty, k) end
			local cf = cam.CFrame local cfSpin = cf * spin
			framesCache[1], framesCache[2], framesCache[3], framesCache[4], framesCache[5], framesCache[6] = cf, cf, cfSpin, cfSpin, cfSpin, cfSpin
			Workspace:BulkMoveTo(partsCache, framesCache, Enum.BulkMoveMode.FireCFrameChanged)
			if rimGrad and rimStroke then
				local v = cf:VectorToObjectSpace(Lighting:GetSunDirection())
				if (v.X * v.X + v.Y * v.Y) > 0.0025 then local turn = (math.deg(math.atan2(v.Y, -v.X)) - lightAngle + 180) % 360 - 180 lightAngle = (lightAngle + turn * math.min(1, (dt or 0.016) * 6)) % 360 end
				rimGrad.Rotation = lightAngle
			end
		end)
	end
	function IslandGlass.SetPaused(paused)
		IslandGlass.Paused = paused == true
		if IslandGlass.Paused then if IslandGlass.Dof then IslandGlass.Dof.Enabled = false end for _, eff in ipairs(Lighting:GetChildren()) do if eff:IsA("DepthOfFieldEffect") and eff.Name ~= "HoangLongIslandDoF" then eff.Enabled = false end end
		else if IslandGlass.Dof then IslandGlass.Dof.Enabled = IslandGlass.Enabled end if Settings["Window Liquid Glass"] then for _, eff in ipairs(Lighting:GetChildren()) do if eff:IsA("DepthOfFieldEffect") and eff.Name ~= "HoangLongIslandDoF" then eff.Enabled = true end end end end
	end
	function IslandGlass.SetEnabled(enabled) IslandGlass.Enabled = enabled == true if IslandGlass.Dof then IslandGlass.Dof.Enabled = IslandGlass.Enabled and not IslandGlass.Paused end end
	function IslandGlass.SetIntensity(val) IslandGlass.Intensity = math.clamp(tonumber(val) or 1.0, 0, 1) if IslandGlass.Dof then IslandGlass.Dof.NearIntensity = IslandGlass.Intensity end end
	function IslandGlass.Detach()
		if IslandGlass.Link then pcall(IslandGlass.Link.Disconnect, IslandGlass.Link) IslandGlass.Link = nil end
		for i = 1, #IslandGlass.Pieces do if IslandGlass.Pieces[i] and IslandGlass.Pieces[i].part then pcall(IslandGlass.Pieces[i].part.Destroy, IslandGlass.Pieces[i].part) end end
		table.clear(IslandGlass.Pieces) table.clear(partsCache) table.clear(framesCache)
		if IslandGlass.Dof then pcall(IslandGlass.Dof.Destroy, IslandGlass.Dof) IslandGlass.Dof = nil end
		CleanupOldGlass()
	end
end

do
	local guiParent = (type(gethui) == "function" and gethui()) or CoreGui or LocalPlayer:WaitForChild("PlayerGui")
	local UI_FONT = "rbxasset://fonts/families/GothamSSm.json"
	local DI = { Gui = nil, Pill = nil, ScaleObj = nil, BaseScale = 1.0, Expanded = false, Status = "San sang", Detail = "Dang cho tac vu...", StateColor = Color3.fromRGB(52, 211, 153), Connections = {}, Running = true }
	local STATUS_COLORS = { idle = Color3.fromRGB(52, 211, 153), working = Color3.fromRGB(56, 189, 248), combat = Color3.fromRGB(251, 146, 60), hopping = Color3.fromRGB(168, 85, 247), warning = Color3.fromRGB(250, 204, 21), error = Color3.fromRGB(248, 113, 113) }

	function DynamicIsland.Create()
		local old = guiParent:FindFirstChild("HoangLongDynamicIsland") if old then pcall(old.Destroy, old) end
		local screenGui = Instance.new("ScreenGui") screenGui.Name, screenGui.IgnoreGuiInset, screenGui.ResetOnSpawn, screenGui.DisplayOrder = "HoangLongDynamicIsland", true, false, 100000
		if type(protectgui) == "function" then pcall(protectgui, screenGui) elseif type(syn) == "table" and type(syn.protect_gui) == "function" then pcall(syn.protect_gui, screenGui) end
		screenGui.Parent, DI.Gui = guiParent, screenGui
		DI.BaseScale = tonumber(Settings["Island Scale"]) or 1.0
		local pill = Instance.new("TextButton") pill.Name, pill.Text, pill.AutoButtonColor, pill.AnchorPoint, pill.Position, pill.Size, pill.BackgroundColor3, pill.BackgroundTransparency, pill.ClipsDescendants, pill.Parent = "IslandPill", "", false, Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, -90), UDim2.fromOffset(308, 38), Color3.fromRGB(22, 26, 38), tonumber(Settings["Island Transparency"]) or 0.50, true, screenGui
		DI.Pill = pill
		local corner = Instance.new("UICorner") corner.CornerRadius, corner.Parent = UDim.new(0, 19), pill
		local sheen = Instance.new("UIGradient") sheen.Name, sheen.Rotation, sheen.Color, sheen.Transparency, sheen.Parent = "GlassSheen", 90, ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(0.35, Color3.fromRGB(195, 212, 240)), ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 134, 168)) }), NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.06), NumberSequenceKeypoint.new(0.45, 0.34), NumberSequenceKeypoint.new(1, 0.14) }), pill
		local rim = Instance.new("UIStroke") rim.Name, rim.ApplyStrokeMode, rim.Color, rim.Thickness, rim.Transparency, rim.Parent = "GlassRim", Enum.ApplyStrokeMode.Border, Color3.new(1, 1, 1), 1.4, 0.10, pill
		local rimGrad = Instance.new("UIGradient") rimGrad.Rotation, rimGrad.Transparency, rimGrad.Parent = 35, NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.02), NumberSequenceKeypoint.new(0.25, 0.48), NumberSequenceKeypoint.new(0.55, 0.9), NumberSequenceKeypoint.new(0.85, 0.42), NumberSequenceKeypoint.new(1, 0.08) }), rim
		local pillScale = Instance.new("UIScale") pillScale.Scale, pillScale.Parent = DI.BaseScale * 0.85, pill DI.ScaleObj = pillScale
		local compact = Instance.new("Frame") compact.Name, compact.BackgroundTransparency, compact.Size, compact.Parent = "Compact", 1, UDim2.new(1, 0, 0, 38), pill
		local dotOuter = Instance.new("Frame") dotOuter.AnchorPoint, dotOuter.Position, dotOuter.Size, dotOuter.BackgroundColor3, dotOuter.BackgroundTransparency, dotOuter.Parent = Vector2.new(0, 0.5), UDim2.new(0, 13, 0.5, 0), UDim2.fromOffset(14, 14), DI.StateColor, 0.65, compact Instance.new("UICorner", dotOuter).CornerRadius = UDim.new(1, 0)
		local dotCore = Instance.new("Frame") dotCore.AnchorPoint, dotCore.Position, dotCore.Size, dotCore.BackgroundColor3, dotCore.Parent = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(8, 8), DI.StateColor, dotOuter Instance.new("UICorner", dotCore).CornerRadius = UDim.new(1, 0)
		local titleLabel = Instance.new("TextLabel") titleLabel.Name, titleLabel.BackgroundTransparency, titleLabel.Position, titleLabel.Size, titleLabel.FontFace, titleLabel.TextSize, titleLabel.TextColor3, titleLabel.TextStrokeTransparency, titleLabel.TextXAlignment, titleLabel.TextTruncate, titleLabel.Text, titleLabel.Parent = "StatusTitle", 1, UDim2.new(0, 34, 0, 0), UDim2.new(1, -126, 1, 0), Font.new(UI_FONT, Enum.FontWeight.Bold), 13, Color3.fromRGB(255, 255, 255), 0.78, Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd, "HoangLong Premium | San sang", compact
		local badge = Instance.new("Frame") badge.AnchorPoint, badge.Position, badge.Size, badge.BackgroundColor3, badge.BackgroundTransparency, badge.Parent = Vector2.new(1, 0.5), UDim2.new(1, -10, 0.5, 0), UDim2.fromOffset(76, 22), Color3.fromRGB(255, 255, 255), 0.86, compact Instance.new("UICorner", badge).CornerRadius = UDim.new(1, 0)
		local badgeStroke = Instance.new("UIStroke") badgeStroke.Color, badgeStroke.Transparency, badgeStroke.Thickness, badgeStroke.Parent = Color3.new(1, 1, 1), 0.70, 1, badge
		local badgeText = Instance.new("TextLabel") badgeText.BackgroundTransparency, badgeText.Size, badgeText.FontFace, badgeText.TextSize, badgeText.TextColor3, badgeText.Text, badgeText.Parent = 1, UDim2.fromScale(1, 1), Font.new(UI_FONT, Enum.FontWeight.SemiBold), 11, Color3.fromRGB(244, 248, 255), "S? | 0/12", badge
		local expandedFrame = Instance.new("Frame") expandedFrame.Name, expandedFrame.BackgroundTransparency, expandedFrame.Position, expandedFrame.Size, expandedFrame.Visible, expandedFrame.Parent = "Expanded", 1, UDim2.new(0, 14, 0, 40), UDim2.new(1, -28, 1, -48), false, pill
		local divider = Instance.new("Frame") divider.Size, divider.BackgroundColor3, divider.BackgroundTransparency, divider.BorderSizePixel, divider.Parent = UDim2.new(1, 0, 0, 1), Color3.fromRGB(255, 255, 255), 0.82, 0, expandedFrame
		local detailLabel = Instance.new("TextLabel") detailLabel.BackgroundTransparency, detailLabel.Position, detailLabel.Size, detailLabel.FontFace, detailLabel.TextSize, detailLabel.TextWrapped, detailLabel.TextColor3, detailLabel.TextXAlignment, detailLabel.TextYAlignment, detailLabel.RichText, detailLabel.Text, detailLabel.Parent = 1, UDim2.new(0, 0, 0, 7), UDim2.new(1, 0, 0, 34), Font.new(UI_FONT, Enum.FontWeight.Medium), 12, true, Color3.fromRGB(238, 242, 252), Enum.TextXAlignment.Left, Enum.TextYAlignment.Top, true, "Dang cho tac vu...", expandedFrame
		local metaLabel = Instance.new("TextLabel") metaLabel.BackgroundTransparency, metaLabel.Position, metaLabel.Size, metaLabel.Font, metaLabel.TextSize, metaLabel.TextColor3, metaLabel.TextXAlignment, metaLabel.TextTruncate, metaLabel.Text, metaLabel.Parent = 1, UDim2.new(0, 0, 0, 46), UDim2.new(1, -92, 0, 22), Enum.Font.Code, 11, Color3.fromRGB(210, 225, 248), Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd, "ID: ...", expandedFrame
		local copyBtn = Instance.new("TextButton") copyBtn.AnchorPoint, copyBtn.Position, copyBtn.Size, copyBtn.BackgroundColor3, copyBtn.BackgroundTransparency, copyBtn.FontFace, copyBtn.TextSize, copyBtn.TextColor3, copyBtn.Text, copyBtn.Parent = Vector2.new(1, 0), UDim2.new(1, 0, 0, 44), UDim2.fromOffset(86, 24), Color3.fromRGB(255, 255, 255), 0.82, Font.new(UI_FONT, Enum.FontWeight.Bold), 11, Color3.new(1, 1, 1), "Copy JobId", expandedFrame Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 10)
		local copyStroke = Instance.new("UIStroke") copyStroke.Color, copyStroke.Transparency, copyStroke.Thickness, copyStroke.Parent = Color3.new(1, 1, 1), 0.65, 1, copyBtn
		copyBtn.MouseButton1Click:Connect(function() if Utils.CopyToClipboard(game.JobId) then copyBtn.Text = "Da Copy" task.delay(1.2, function() if copyBtn and copyBtn.Parent then copyBtn.Text = "Copy JobId" end end) end end)

		local function updateLayout(expanded, animate)
			DI.Expanded = expanded
			local targetSize, targetRadius = expanded and UDim2.fromOffset(398, 122) or UDim2.fromOffset(308, 38), expanded and UDim.new(0, 25) or UDim.new(0, 19)
			if expanded then expandedFrame.Visible = true end
			if animate then
				pcall(function() TweenService:Create(pill, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = targetSize }):Play() TweenService:Create(corner, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { CornerRadius = targetRadius }):Play() end)
				if not expanded then task.delay(0.18, function() if not DI.Expanded and expandedFrame and expandedFrame.Parent then expandedFrame.Visible = false end end) end
			else pill.Size, corner.CornerRadius, expandedFrame.Visible = targetSize, targetRadius, expanded end
		end
		pill.MouseButton1Click:Connect(function()
			if pillScale and pillScale.Parent then TweenService:Create(pillScale, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = DI.BaseScale * 0.94 }):Play() task.delay(0.1, function() if pillScale and pillScale.Parent then TweenService:Create(pillScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = DI.BaseScale }):Play() end end) end
			updateLayout(not DI.Expanded, true)
		end)
		pill.MouseEnter:Connect(function() if pillScale and pillScale.Parent then TweenService:Create(pillScale, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = DI.BaseScale * 1.03 }):Play() end if rim and rim.Parent then TweenService:Create(rim, TweenInfo.new(0.25), { Transparency = 0.02 }):Play() end end)
		pill.MouseLeave:Connect(function() if pillScale and pillScale.Parent then TweenService:Create(pillScale, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = DI.BaseScale }):Play() end if rim and rim.Parent then TweenService:Create(rim, TweenInfo.new(0.25), { Transparency = 0.10 }):Play() end end)
		task.defer(function() if pill and pill.Parent then TweenService:Create(pill, TweenInfo.new(0.65, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0, 12) }):Play() end if pillScale and pillScale.Parent then TweenService:Create(pillScale, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = DI.BaseScale }):Play() end end)
		IslandGlass.SetEnabled(Settings["Island Liquid Blur"] ~= false) IslandGlass.SetIntensity(Settings["Island Blur Intensity"] or 1.0) IslandGlass.Attach(pill, screenGui, rim, rimGrad)
		task.spawn(function() local t = 0 while Config.Running and DI.Running and screenGui.Parent do if screenGui.Enabled and dotOuter.Parent then t += 0.1 local pulse = 0.5 + 0.5 * math.sin(t * 2.5) dotOuter.Size, dotOuter.BackgroundTransparency = UDim2.fromOffset(12 + pulse * 5, 12 + pulse * 5), 0.45 + pulse * 0.4 end task.wait(0.04) end end)
		task.spawn(function()
			local frames, lastFpsTime, currentFps = 0, os.clock(), 60
			table.insert(DI.Connections, RunService.RenderStepped:Connect(function() frames += 1 if os.clock() - lastFpsTime >= 1 then currentFps, frames, lastFpsTime = frames, 0, os.clock() end end))
			local shortJob, dataPingItem = game.JobId ~= "" and (game.JobId:sub(1, 14) .. "...") or "Local", nil
			pcall(function() dataPingItem = Stats.Network.ServerStatsItem["Data Ping"] end)
			while Config.Running and screenGui.Parent do
				if screenGui.Enabled then
					badgeText.Text = string.format("S%d | %d/%d", Utils.GetSea(), #Players:GetPlayers(), Players.MaxPlayers)
					if DI.Expanded then local ping = 0 if dataPingItem then local okP, valP = pcall(dataPingItem.GetValue, dataPingItem) if okP and type(valP) == "number" then ping = math.floor(valP) end end metaLabel.Text = string.format("ID: %s | %dms | %d FPS", shortJob, ping, currentFps) end
				end
				task.wait(0.5)
			end
		end)
		DI.TitleLabel, DI.DetailLabel, DI.DotOuter, DI.DotCore = titleLabel, detailLabel, dotOuter, dotCore
	end
	function DynamicIsland.SetScale(val) DI.BaseScale = math.clamp(tonumber(val) or 1.0, 0.7, 1.4) if DI.ScaleObj and DI.ScaleObj.Parent then pcall(function() TweenService:Create(DI.ScaleObj, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = DI.BaseScale }):Play() end) end end
	function DynamicIsland.SetTransparency(alpha) if DI.Pill and DI.Pill.Parent then DI.Pill.BackgroundTransparency = math.clamp(tonumber(alpha) or 0.50, 0.1, 0.92) end end
	function DynamicIsland.SetStatus(statusText, detailText, stateType)
		local newStatus, newDetail, color = statusText or DI.Status, detailText or DI.Detail, STATUS_COLORS[stateType or "idle"] or STATUS_COLORS.idle
		if DI.Status == newStatus and DI.Detail == newDetail and DI.StateColor == color then return end
		local colorChanged = (DI.StateColor ~= color) DI.Status, DI.Detail, DI.StateColor = newStatus, newDetail, color
		if DI.TitleLabel and DI.TitleLabel.Parent then DI.TitleLabel.Text = tostring(DI.Status) end
		if DI.DetailLabel and DI.DetailLabel.Parent then DI.DetailLabel.Text = tostring(DI.Detail) end
		if colorChanged and DI.DotCore and DI.DotCore.Parent and DI.DotOuter and DI.DotOuter.Parent then TweenService:Create(DI.DotCore, TweenInfo.new(0.25), { BackgroundColor3 = color }):Play() TweenService:Create(DI.DotOuter, TweenInfo.new(0.25), { BackgroundColor3 = color }):Play() end
	end
	function DynamicIsland.SetVisible(visible) if DI.Gui then DI.Gui.Enabled = visible == true end end
	function DynamicIsland.Destroy() DI.Running = false if IslandGlass and IslandGlass.Detach then IslandGlass.Detach() end for _, c in ipairs(DI.Connections) do pcall(c.Disconnect, c) end table.clear(DI.Connections) if DI.Gui then pcall(DI.Gui.Destroy, DI.Gui) DI.Gui = nil end end

	MobileToggle.Gui, MobileToggle.Btn, MobileToggle.Connections = nil, nil, {}
	local function FindWindGuiObjects()
		if MainWindow and type(MainWindow.UIElements) == "table" then
			local main = MainWindow.UIElements.Main or MainWindow.UIElements.Window or MainWindow.UIElements.Frame
			local sg = (main and main:FindFirstAncestorOfClass("ScreenGui")) or MainWindow.UIElements.ScreenGui
			if main or sg then return main, sg end
		end
		local searchRoots = {}
		if type(gethui) == "function" then local ok, h = pcall(gethui) if ok and h then table.insert(searchRoots, h) end end
		table.insert(searchRoots, CoreGui) local pg = LocalPlayer:FindFirstChild("PlayerGui") if pg then table.insert(searchRoots, pg) end
		for _, root in ipairs(searchRoots) do for _, sg in ipairs(root:GetChildren()) do if sg:IsA("ScreenGui") and string.find(string.lower(sg.Name), "wind", 1, true) then return sg:FindFirstChildWhichIsA("Frame") or sg:FindFirstChildWhichIsA("CanvasGroup"), sg end end end
		return nil, nil
	end
	function MobileToggle.ToggleMenu()
		if not MainWindow then return end
		local main, sg = FindWindGuiObjects()
		local wasOpen, tried = (sg and sg.Enabled) and (not main or main.Visible), false
		if type(MainWindow.Toggle) == "function" then pcall(MainWindow.Toggle, MainWindow) tried = true
		elseif type(MainWindow.Open) == "function" and type(MainWindow.Close) == "function" then if wasOpen then pcall(MainWindow.Close, MainWindow) else pcall(MainWindow.Open, MainWindow) end tried = true end
		local nowOpen = (sg and sg.Enabled) and (not main or main.Visible)
		if not tried or nowOpen == wasOpen then if main and main:IsA("GuiObject") then main.Visible = not wasOpen elseif sg and sg:IsA("ScreenGui") then sg.Enabled = not sg.Enabled end end
	end
	function MobileToggle.Create()
		local old = guiParent:FindFirstChild("HoangLongMobileToggle") if old then pcall(old.Destroy, old) end
		for _, c in ipairs(MobileToggle.Connections) do pcall(c.Disconnect, c) end table.clear(MobileToggle.Connections)
		local sg = Instance.new("ScreenGui") sg.Name, sg.IgnoreGuiInset, sg.ResetOnSpawn, sg.DisplayOrder, sg.Enabled = "HoangLongMobileToggle", true, false, 100010, Settings["Mobile Toggle Button"] ~= false
		if type(protectgui) == "function" then pcall(protectgui, sg) elseif type(syn) == "table" and type(syn.protect_gui) == "function" then pcall(syn.protect_gui, sg) end
		sg.Parent, MobileToggle.Gui = guiParent, sg
		local btn = Instance.new("TextButton") btn.Name, btn.Text, btn.AutoButtonColor, btn.Position, btn.Size, btn.BackgroundColor3, btn.BackgroundTransparency, btn.Parent = "ToggleMenuBtn", "", false, UDim2.new(0, 14, 0.42, 0), UDim2.fromOffset(56, 56), Color3.fromRGB(22, 26, 38), 0.18, sg
		MobileToggle.Btn = btn Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
		local stroke = Instance.new("UIStroke") stroke.Color, stroke.Thickness, stroke.Transparency, stroke.Parent = Color3.fromRGB(250, 204, 21), 1.6, 0.2, btn
		local icon = Instance.new("ImageLabel") icon.BackgroundTransparency, icon.AnchorPoint, icon.Position, icon.Size, icon.Image, icon.ScaleType, icon.Parent = 1, Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 6), UDim2.fromOffset(26, 26), Config.MenuIcon, Enum.ScaleType.Fit, btn Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)
		local lbl = Instance.new("TextLabel") lbl.BackgroundTransparency, lbl.Position, lbl.Size, lbl.FontFace, lbl.TextSize, lbl.TextColor3, lbl.Text, lbl.Parent = 1, UDim2.new(0, 0, 1, -20), UDim2.new(1, 0, 0, 16), Font.new(UI_FONT, Enum.FontWeight.Bold), 10, Color3.fromRGB(255, 255, 255), "MENU", btn
		local dragging, moved, dragInput, dragStart, startPos = false, false, nil, nil, nil
		table.insert(MobileToggle.Connections, btn.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then if dragging then return end dragging, moved, dragInput, dragStart, startPos = true, false, input, input.Position, btn.Position end end))
		table.insert(MobileToggle.Connections, UserInputService.InputChanged:Connect(function(input)
			if not dragging or not dragInput then return end
			if (dragInput.UserInputType == Enum.UserInputType.Touch and input == dragInput) or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement) then
				local delta = input.Position - dragStart
				if delta.Magnitude > 8 then moved = true local cam = Workspace.CurrentCamera local vp = cam and cam.ViewportSize or Vector2.new(1280, 720) btn.Position = UDim2.fromOffset(math.clamp((startPos.X.Scale * vp.X) + startPos.X.Offset + delta.X, 6, math.max(6, vp.X - 62)), math.clamp((startPos.Y.Scale * vp.Y) + startPos.Y.Offset + delta.Y, 6, math.max(6, vp.Y - 62))) end
			end
		end))
		table.insert(MobileToggle.Connections, UserInputService.InputEnded:Connect(function(input)
			if not dragging or not dragInput then return end
			if (dragInput.UserInputType == Enum.UserInputType.Touch and input == dragInput) or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1) then dragging, dragInput = false, nil if not moved then MobileToggle.ToggleMenu() end end
		end))
	end
	function MobileToggle.SetVisible(visible) if MobileToggle.Gui then MobileToggle.Gui.Enabled = visible == true end end
	function MobileToggle.Destroy() for _, c in ipairs(MobileToggle.Connections) do pcall(c.Disconnect, c) end table.clear(MobileToggle.Connections) if MobileToggle.Gui then pcall(MobileToggle.Gui.Destroy, MobileToggle.Gui) MobileToggle.Gui = nil end end
end

FixLag = { SessionId = 0, CurrentRank = 0, OriginalProps = {}, LightingBackup = nil, TerrainBackup = nil, QualityBackup = nil, DescConn = nil }
do
	local LEVEL_RANK = { ["Fix Lag Nhe"] = 1, ["Fix Lag Trung Binh"] = 2, ["Fix Lag Manh"] = 3, ["Fix Lag Cuc Manh"] = 4 }
	local function SaveAndSet(obj, prop, newVal)
		local okGet, curVal = pcall(function() return obj[prop] end) if not okGet then return end
		local rec = FixLag.OriginalProps[obj] if not rec then rec = {} FixLag.OriginalProps[obj] = rec end
		if rec[prop] == nil then rec[prop] = curVal end pcall(function() obj[prop] = newVal end)
	end
	local function IsProtectedObject(obj)
		if typeof(obj) ~= "Instance" or not obj.Parent then return true end
		local cam = Workspace.CurrentCamera if cam and (obj == cam or obj:IsDescendantOf(cam)) then return true end
		if obj.Name == "HoangLongIslandDoF" or obj.Name == "HoangLongIslandBlur" or obj.Name == "HoangLong_WaterFloor" or obj.Name == "WaterBase-Plane" then return true end
		local cur = obj while cur and cur ~= Workspace and cur ~= game do if string.find(cur.Name, "Fruit", 1, true) then return true end cur = cur.Parent end
		return false
	end
	local function ProcessInstance(obj, rank)
		if IsProtectedObject(obj) then return end
		if rank >= 2 then
			if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then SaveAndSet(obj, "Enabled", false) return
			elseif obj:IsA("Explosion") then SaveAndSet(obj, "Visible", false) return end
		end
		if rank >= 3 then
			if obj:IsA("Decal") or obj:IsA("Texture") then SaveAndSet(obj, "Transparency", 1) return
			elseif obj:IsA("BasePart") then
				SaveAndSet(obj, "Material", Enum.Material.SmoothPlastic) SaveAndSet(obj, "Reflectance", 0) SaveAndSet(obj, "CastShadow", false)
				if obj:IsA("MeshPart") then SaveAndSet(obj, "RenderFidelity", Enum.RenderFidelity.Performance) if rank >= 4 then SaveAndSet(obj, "TextureID", "") end end
				if rank >= 4 and obj.Parent and obj.Parent:IsA("Accessory") then
					local n = obj.Name if n ~= "HumanoidRootPart" and n ~= "UpperTorso" and n ~= "LowerTorso" and n ~= "Torso" and n ~= "Head" and obj.Parent.Parent ~= LocalPlayer.Character then SaveAndSet(obj, "Transparency", 1) end
				end
				return
			end
		end
		if rank >= 4 and (obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight")) then SaveAndSet(obj, "Enabled", false) end
	end
	local function ApplyEnvironment(rank)
		if not FixLag.LightingBackup then FixLag.LightingBackup = { GlobalShadows = Lighting.GlobalShadows, ShadowSoftness = Lighting.ShadowSoftness, FogEnd = Lighting.FogEnd, Brightness = Lighting.Brightness, EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale, EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale } end
		pcall(function()
			Lighting.GlobalShadows, Lighting.ShadowSoftness = false, 0 Lighting.FogEnd = rank >= 2 and 9e9 or FixLag.LightingBackup.FogEnd
			if rank >= 4 then Lighting.Brightness, Lighting.EnvironmentDiffuseScale, Lighting.EnvironmentSpecularScale = 1, 0, 0
			else Lighting.Brightness, Lighting.EnvironmentDiffuseScale, Lighting.EnvironmentSpecularScale = FixLag.LightingBackup.Brightness, FixLag.LightingBackup.EnvironmentDiffuseScale, FixLag.LightingBackup.EnvironmentSpecularScale end
		end)
		local terrain = Workspace:FindFirstChildOfClass("Terrain")
		if terrain then
			if not FixLag.TerrainBackup then FixLag.TerrainBackup = { WaterWaveSize = terrain.WaterWaveSize, WaterWaveSpeed = terrain.WaterWaveSpeed, WaterReflectance = terrain.WaterReflectance, WaterTransparency = terrain.WaterTransparency } end
			pcall(function() terrain.WaterWaveSize, terrain.WaterWaveSpeed, terrain.WaterReflectance, terrain.WaterTransparency = 0, 0, 0, 0 if type(sethiddenproperty) == "function" then pcall(sethiddenproperty, terrain, "Decoration", false) end end)
		end
		pcall(function() local rs = settings().Rendering if not FixLag.QualityBackup then FixLag.QualityBackup = rs.QualityLevel end rs.QualityLevel = rank >= 2 and Enum.QualityLevel.Level01 or FixLag.QualityBackup end)
		for _, child in ipairs(Lighting:GetChildren()) do
			if child.Name ~= "HoangLongIslandDoF" then
				if child:IsA("BloomEffect") or child:IsA("SunRaysEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("Clouds") then SaveAndSet(child, "Enabled", false)
				elseif rank >= 2 and child:IsA("Atmosphere") then SaveAndSet(child, "Density", 0) SaveAndSet(child, "Offset", 0) SaveAndSet(child, "Glare", 0) SaveAndSet(child, "Haze", 0)
				elseif rank >= 4 and child:IsA("Sky") then SaveAndSet(child, "CelestialBodiesShown", false) SaveAndSet(child, "StarCount", 0) end
			end
		end
	end
	function FixLag.Disconnect() if FixLag.DescConn then pcall(FixLag.DescConn.Disconnect, FixLag.DescConn) FixLag.DescConn = nil end end
	function FixLag.Apply(levelName)
		local rank = LEVEL_RANK[tostring(levelName or "")] or 1
		FixLag.SessionId += 1 local mySession = FixLag.SessionId FixLag.CurrentRank = rank
		FixLag.Disconnect() ApplyEnvironment(rank)
		if rank >= 2 then
			FixLag.DescConn = Workspace.DescendantAdded:Connect(function(desc) if Config.Running and Settings["Fix Lag"] and FixLag.SessionId == mySession then ProcessInstance(desc, rank) end end)
			local descendants = Workspace:GetDescendants()
			for i = 1, #descendants do if not Config.Running or not Settings["Fix Lag"] or FixLag.SessionId ~= mySession then return end ProcessInstance(descendants[i], rank) if i % 350 == 0 then task.wait() end end
		end
		if Settings["Fix Lag"] and FixLag.SessionId == mySession then Utils.Notify("Fix Lag", "Da bat: " .. tostring(levelName or "Fix Lag Nhe"), 3) end
	end
	function FixLag.Restore()
		FixLag.SessionId += 1 local mySession = FixLag.SessionId FixLag.CurrentRank = 0 FixLag.Disconnect()
		if FixLag.LightingBackup then local lb = FixLag.LightingBackup pcall(function() Lighting.GlobalShadows, Lighting.ShadowSoftness, Lighting.FogEnd, Lighting.Brightness, Lighting.EnvironmentDiffuseScale, Lighting.EnvironmentSpecularScale = lb.GlobalShadows, lb.ShadowSoftness, lb.FogEnd, lb.Brightness, lb.EnvironmentDiffuseScale, lb.EnvironmentSpecularScale end) FixLag.LightingBackup = nil end
		local terrain = Workspace:FindFirstChildOfClass("Terrain")
		if terrain and FixLag.TerrainBackup then local tb = FixLag.TerrainBackup pcall(function() terrain.WaterWaveSize, terrain.WaterWaveSpeed, terrain.WaterReflectance, terrain.WaterTransparency = tb.WaterWaveSize, tb.WaterWaveSpeed, tb.WaterReflectance, tb.WaterTransparency if type(sethiddenproperty) == "function" then pcall(sethiddenproperty, terrain, "Decoration", true) end end) FixLag.TerrainBackup = nil end
		if FixLag.QualityBackup then local qb = FixLag.QualityBackup pcall(function() settings().Rendering.QualityLevel = qb end) FixLag.QualityBackup = nil end
		local count = 0
		for obj, props in pairs(FixLag.OriginalProps) do if FixLag.SessionId ~= mySession then return end if obj and obj.Parent then for prop, oldVal in pairs(props) do pcall(function() obj[prop] = oldVal end) end end FixLag.OriginalProps[obj] = nil count += 1 if count % 350 == 0 then task.wait() end end
		table.clear(FixLag.OriginalProps) Utils.Notify("Fix Lag", "Da tat Fix Lag va khoi phuc do hoa.", 3)
	end
end

Inventory = { Items = {}, Updated = 0, Ready = false, Service = nil, ItemId = nil, Keys = nil, StoreCooldown = {}, LastStoreCheck = 0 }
function Inventory.Init()
	pcall(function()
		local c = ReplicatedStorage:WaitForChild("Controllers", 5) if c and c:FindFirstChild("UI") and c.UI:FindFirstChild("Inventory") then require(c.UI.Inventory) end
		local e = ReplicatedStorage:WaitForChild("Economy", 5) if e and e:FindFirstChild("ItemId") then Inventory.ItemId = require(e.ItemId) end
		local r = ReplicatedStorage:WaitForChild("ItemReplicationService", 5) if r then Inventory.Service = require(r) if r:FindFirstChild("KEYS") then Inventory.Keys = require(r.KEYS) end end
	end)
end
function Inventory.GetItems()
	if tick() - Inventory.Updated < 2 then return Inventory.Items end
	if not Inventory.Service or not Inventory.Service.IsInitialized or not Inventory.ItemId or not Inventory.Keys then return Inventory.Items end
	local result, masteries = {}, {}
	local okGet = pcall(function()
		for _, item in pairs(Inventory.Service:GetItems(Inventory.Keys.MASTERY)) do masteries[item.ItemId] = item.Value end
		for _, item in pairs(Inventory.Service:GetItems(Inventory.Keys.QUANTITY)) do
			local ok, info = pcall(function() return Inventory.ItemId.getDataFromId(item.ItemId):unwrap() end)
			if ok and info and info.StorageKey then result[info.StorageKey] = { Count = item.Value or 0, Type = info.Type, Mastery = masteries[item.ItemId] or 0 } end
		end
	end)
	if okGet then
		Inventory.Items, Inventory.Updated, Inventory.Ready = result, tick(), true
	end
	return Inventory.Items
end
function Inventory.GetItem(name) local item = Inventory.GetItems()[name] return (item and item.Count >= 1) and item or nil end
function Inventory.FindTool(partialName)
	for _, container in ipairs({ LocalPlayer:FindFirstChild("Backpack"), LocalPlayer.Character }) do
		if container then for _, child in ipairs(container:GetChildren()) do if child:IsA("Tool") and string.find(child.Name, partialName, 1, true) then return child end end end
	end
	return nil
end
function Inventory.HasLegendaryItem() for _, itemName in ipairs(Config.LegendaryItems) do if Inventory.FindTool(itemName) then return itemName end end return nil end
function Inventory.EquipTool(name) local char = LocalPlayer.Character local hum, bp = char and char:FindFirstChildOfClass("Humanoid"), LocalPlayer:FindFirstChild("Backpack") if hum and bp then local t = bp:FindFirstChild(name) if t then pcall(hum.EquipTool, hum, t) end end end
function Inventory.EquipWeapon(toolTip)
	local char = LocalPlayer.Character local hum, bp = char and char:FindFirstChildOfClass("Humanoid"), LocalPlayer:FindFirstChild("Backpack")
	if not hum or not bp then return end local eq = char:FindFirstChildOfClass("Tool") if eq and eq.ToolTip == toolTip then return end
	for _, tool in ipairs(bp:GetChildren()) do if tool:IsA("Tool") and tool.ToolTip == toolTip then pcall(hum.EquipTool, hum, tool) return end end
end
function Inventory.FirstMissing(list) for _, name in ipairs(list) do if not Inventory.GetItem(name) then return name end end return nil end
function Inventory.FirstUnmastered(list) for _, name in ipairs(list) do local item = Inventory.GetItem(name) if item and item.Mastery < Config.MasteryNeeded then return name end end return nil end
function Inventory.StoreFruits(force)
	local now = tick() if not force and (now - Inventory.LastStoreCheck) < 0.9 then return end Inventory.LastStoreCheck = now
	for toolObj in pairs(Inventory.StoreCooldown) do if not toolObj or not toolObj.Parent then Inventory.StoreCooldown[toolObj] = nil end end
	for _, container in ipairs({ LocalPlayer:FindFirstChild("Backpack"), LocalPlayer.Character }) do
		if container then for _, tool in ipairs(container:GetChildren()) do
			if tool and tool.Parent and tool:IsA("Tool") and string.find(tool.Name, "Fruit", 1, true) and string.match(tool.Name, "Fruit%s*$") then
				local lastTry = Inventory.StoreCooldown[tool]
				if not lastTry or now - lastTry >= 5 then
					Inventory.StoreCooldown[tool] = now local orig, clean = tool:GetAttribute("OriginalName"), string.gsub(tool.Name, "%s*Fruit%s*$", "")
					pcall(Utils.Remote, "StoreFruit", (type(orig) == "string" and orig ~= "" and orig) or (clean .. "-" .. clean), tool)
				end
			end
		end end
	end
end

Scanner = {
	FruitBlacklist = {},
	ClockRate = 24 / 1080,
	RateAnchorClock = nil,
	RateAnchorTick = nil,
	MoonTimer = { Key = nil, RemainSec = nil, LastTick = nil },
}
function Scanner.IsAlive(model) if typeof(model) ~= "Instance" or not model.Parent then return false end local hum = model:FindFirstChildOfClass("Humanoid") return hum ~= nil and hum.Health > 0 end
function Scanner.IsBoss(model) return typeof(model) == "Instance" and model.Parent ~= nil and not model:FindFirstChild("VehicleSeat") and model:FindFirstChild("HumanoidRootPart") ~= nil and Scanner.IsAlive(model) end
function Scanner.FindBoss(bossName)
	if not bossName then return nil end local names = Config.BossGroups[bossName] or { bossName }
	for _, folder in ipairs({ Workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do if folder then for _, obj in ipairs(folder:GetChildren()) do if obj and obj.Parent and obj:IsA("Model") and table.find(names, obj.Name) and Scanner.IsBoss(obj) then return obj end end end end
	return nil
end
function Scanner.CollectAliveBossMap()
	local aliveMap = {}
	for _, folder in ipairs({ Workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do if folder then for _, obj in ipairs(folder:GetChildren()) do if obj and obj.Parent and obj:IsA("Model") and not aliveMap[obj.Name] and Scanner.IsBoss(obj) then aliveMap[obj.Name] = obj end end end end
	return aliveMap
end
function Scanner.GetFruitHandle(obj)
	if typeof(obj) ~= "Instance" or not obj.Parent then return nil end
	local handle = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
	if not (handle and handle:IsA("BasePart")) then return nil end
	if handle.Transparency < 1 then return handle end
	for _, desc in ipairs(obj:GetDescendants()) do if desc:IsA("BasePart") and desc.Transparency < 1 then return handle end end
	return nil
end
function Scanner.FindSpawnedFruits()
	local fruits, now = {}, tick()
	for obj, exp in pairs(Scanner.FruitBlacklist) do if not obj or not obj.Parent or now > exp then Scanner.FruitBlacklist[obj] = nil end end
	for _, obj in ipairs(Workspace:GetChildren()) do
		if obj and obj.Parent and not Scanner.FruitBlacklist[obj] and (obj:IsA("Tool") or obj:IsA("Model")) and string.find(obj.Name, "Fruit", 1, true) and string.match(obj.Name, "Fruit%s*$")
			and not obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
			local handle = Scanner.GetFruitHandle(obj)
			if handle and handle.Position.Y > -500 and handle.Position.Y < 8000 then table.insert(fruits, { Object = obj, Handle = handle, Name = obj.Name }) end
		end
	end
	return fruits
end
function Scanner.GetMoonStatusLine()
	local clock, nowTick = Lighting.ClockTime, os.clock()
	if not Scanner.RateAnchorClock or not Scanner.RateAnchorTick then
		Scanner.RateAnchorClock, Scanner.RateAnchorTick = clock, nowTick
	else
		local dtTick = nowTick - Scanner.RateAnchorTick
		local dtClock = (clock - Scanner.RateAnchorClock) % 24
		if dtClock > 12 then
			Scanner.RateAnchorClock, Scanner.RateAnchorTick = clock, nowTick
		elseif dtTick >= 20 then
			local measured = dtClock / dtTick
			if measured >= 0.014 and measured <= 0.036 then
				Scanner.ClockRate = Scanner.ClockRate * 0.8 + math.clamp(measured, 0.018, 0.028) * 0.2
			end
			Scanner.RateAnchorClock, Scanner.RateAnchorTick = clock, nowTick
		end
	end

	local isNight = (clock >= 18 or clock < 5)
	local timeTag = string.format("%02d:%02d (%s)", math.floor(clock) % 24, math.floor((clock - math.floor(clock)) * 60), isNight and "Dem" or "Ngay")
	local sky = Lighting:FindFirstChildOfClass("Sky")
	local tex, phaseInfo = sky and tostring(sky.MoonTextureId) or "", nil
	for id, info in pairs(Config.MoonPhases) do if string.find(tex, id, 1, true) then phaseInfo = info break end end

	local rate = Scanner.ClockRate
	local hoursTo18 = (clock < 18) and (18 - clock) or ((24 - clock) + 18)
	local rawHours, stateKey
	if phaseInfo then
		if phaseInfo.Cycles == 0 then
			if isNight then
				rawHours = (clock >= 18) and ((24 - clock) + 5) or (5 - clock)
				stateKey = "FM_NOW"
			else
				rawHours = hoursTo18
				stateKey = "FM_TONIGHT"
			end
		else
			rawHours = hoursTo18 + (phaseInfo.Cycles - 1) * 24
			stateKey = "PHASE_" .. tostring(phaseInfo.Cycles)
		end
	else
		rawHours = hoursTo18
		stateKey = "UNKNOWN"
	end

	local rawRemainSec = math.max(0, rawHours / rate)
	local mt = Scanner.MoonTimer
	if mt.Key ~= stateKey or not mt.RemainSec or not mt.LastTick or math.abs(mt.RemainSec - rawRemainSec) > 30 then
		mt.Key, mt.RemainSec, mt.LastTick = stateKey, rawRemainSec, nowTick
	else
		local dt = math.max(0, nowTick - mt.LastTick)
		mt.LastTick = nowTick
		local ticked = math.max(0, mt.RemainSec - dt)
		local diff = rawRemainSec - ticked
		if diff < -3 then
			ticked = math.max(0, ticked + math.max(diff * 0.25, -2))
		elseif diff > 6 then
			ticked = ticked + math.min(diff * 0.1, 0.5)
		end
		mt.RemainSec = ticked
	end
	local smoothRemain = mt.RemainSec

	if phaseInfo then
		if phaseInfo.Cycles == 0 then
			if isNight then return string.format("Full Moon: <font color='rgb(52,211,153)'>DANG FULL MOON!</font> (Con ~%s)\nGio Game: %s  |  Pha: %s", Utils.FormatDurationShort(smoothRemain), timeTag, phaseInfo.Label) end
			return string.format("Full Moon: <font color='rgb(56,189,248)'>Toi nay Full Moon!</font> (Con ~%s)\nGio Game: %s  |  Pha: %s", Utils.FormatDurationShort(smoothRemain), timeTag, phaseInfo.Label)
		end
		return string.format("Full Moon: <font color='%s'>%s</font> (Con ~%s)\nGio Game: %s  |  Con %d chu ky", phaseInfo.Cycles == 1 and "rgb(250,204,21)" or "rgb(148,163,184)", phaseInfo.Label, Utils.FormatDurationShort(smoothRemain), timeTag, phaseInfo.Cycles)
	end
	return string.format("Full Moon: <font color='rgb(148,163,184)'>Dang theo doi</font> (Dem ke sau ~%s)\nGio Game: %s", Utils.FormatDurationShort(smoothRemain), timeTag)
end
function Scanner.EventStatusText(aliveMap)
	local sea, map = Utils.GetSea(), Workspace:FindFirstChild("Map")
	aliveMap = aliveMap or Scanner.CollectAliveBossMap()
	local eliteFound = nil for _, eName in ipairs(Config.BossGroups.Elite) do if aliveMap[eName] then eliteFound = eName break end end
	local eliteStr = eliteFound and ("<font color='rgb(52,211,153)'>[CO - " .. eliteFound .. "]</font>") or (sea ~= 3 and "<font color='rgb(148,163,184)'>[KHAC SEA]</font>" or "<font color='rgb(248,113,113)'>[KHONG]</font>")
	local function islandStr(objName) return (map and map:FindFirstChild(objName)) and "<font color='rgb(52,211,153)'>[CO]</font>" or (sea ~= 3 and "<font color='rgb(148,163,184)'>[KHAC SEA]</font>" or "<font color='rgb(248,113,113)'>[KHONG]</font>") end
	local raidStr = (sea == 3 and ApiClient and ApiClient.Raid and ApiClient.Raid()) and "<font color='rgb(52,211,153)'>[DANG DIEN RA]</font>" or (sea ~= 3 and "<font color='rgb(148,163,184)'>[KHAC SEA]</font>" or "<font color='rgb(248,113,113)'>[KHONG]</font>")
	local swordStr = sea == 2 and (ApiClient and ApiClient.SwordOffer and ("<font color='rgb(52,211,153)'>[" .. ApiClient.SwordOffer .. "]</font>") or "<font color='rgb(248,113,113)'>[KHONG]</font>") or "<font color='rgb(148,163,184)'>[KHAC SEA]</font>"
	local fruits = ApiClient and ApiClient.FruitNames and ApiClient.FruitNames() or {}
	local fruitStr = #fruits > 0 and string.format("<font color='rgb(52,211,153)'>[CO %d: %s]</font>", #fruits, table.concat(fruits, ", ")) or "<font color='rgb(248,113,113)'>[KHONG]</font>"
	return table.concat({ Scanner.GetMoonStatusLine(), "Mirage Island [S3]: " .. islandStr("MysticIsland") .. "  |  Kitsune [S3]: " .. islandStr("KitsuneIsland"), "Prehistoric [S3]: " .. islandStr("PrehistoricIsland") .. "  |  Pirate Raid [S3]: " .. raidStr, "Elite Hunter [S3]: " .. eliteStr .. "  |  Sword [S2]: " .. swordStr, "Fruit tren map: " .. fruitStr }, "\n")
end
function Scanner.BossStatusText(aliveMap)
	local lines, currentSea = {}, Utils.GetSea() aliveMap = aliveMap or Scanner.CollectAliveBossMap()
	for _, boss in ipairs(Config.Bosses) do
		local found = aliveMap[boss] if not found and Config.BossGroups[boss] then for _, gName in ipairs(Config.BossGroups[boss]) do if aliveMap[gName] then found = aliveMap[gName] break end end end
		local bSea = Config.BossSea[boss] or 0
		table.insert(lines, boss .. (bSea > 0 and (" [S" .. bSea .. "]") or "") .. (found and "  <font color='rgb(52,211,153)'>[CO]</font>" or ((bSea > 0 and currentSea > 0 and bSea ~= currentSea) and "  <font color='rgb(148,163,184)'>[KHAC SEA]</font>" or "  <font color='rgb(248,113,113)'>[KHONG]</font>")))
	end
	return table.concat(lines, "\n")
end

Crypto = { Since = 0, K = { 1116352408,1899447441,3049323471,3921009573,961987163,1508970993,2453635748,2870763221,3624381080,310598401,607225278,1426881987,1925078388,2162078206,2614888103,3248222580,3835390401,4022224774,264347078,604807628,770255983,1249150122,1555081692,1996064986,2554220882,2821834349,2952996808,3210313671,3336571891,3584528711,113926993,338241895,666307205,773529912,1294757372,1396182291,1695183700,1986661051,2177026350,2456956037,2730485921,2820302411,3259730800,3345764771,3516065817,3600352804,4094571909,275423344,430227734,506948616,659060556,883997877,958139571,1322822218,1537002063,1747873779,1955562222,2024104815,2227730452,2361852424,2428436474,2756734187,3204031479,3329325298 } }
function Crypto.Breathe() if os.clock() - Crypto.Since < 0.004 then return end task.wait() Crypto.Since = os.clock() end
function Crypto.Sha(msg)
	local lenBits, h, w = #msg * 8, { 1779033703,3144134277,1013904242,2773480762,1359893119,2600822924,528734635,1541459225 }, {}
	local str = msg .. "\128" .. string.rep("\0", (55 - #msg) % 64) .. string.pack(">I4I4", math.floor(lenBits / 4294967296), lenBits % 4294967296)
	for i = 1, #str, 64 do
		Crypto.Breathe() for j = 0, 15 do w[j] = string.unpack(">I4", str, i + j * 4) end
		for j = 16, 63 do local v15, v2 = w[j - 15], w[j - 2] w[j] = (w[j - 16] + bit32.bxor(bit32.rrotate(v15, 7), bit32.rrotate(v15, 18), bit32.rshift(v15, 3)) + w[j - 7] + bit32.bxor(bit32.rrotate(v2, 17), bit32.rrotate(v2, 19), bit32.rshift(v2, 10))) % 4294967296 end
		local a, b, c, d, e, f, g, hh = table.unpack(h)
		for j = 0, 63 do
			local temp1 = (hh + bit32.bxor(bit32.rrotate(e, 6), bit32.rrotate(e, 11), bit32.rrotate(e, 25)) + bit32.bxor(bit32.band(e, f), bit32.band(bit32.bnot(e), g)) + Crypto.K[j + 1] + w[j]) % 4294967296
			local temp2 = (bit32.bxor(bit32.rrotate(a, 2), bit32.rrotate(a, 13), bit32.rrotate(a, 22)) + bit32.bxor(bit32.band(a, b), bit32.band(a, c), bit32.band(b, c))) % 4294967296
			hh, g, f, e, d, c, b, a = g, f, e, (d + temp1) % 4294967296, c, b, a, (temp1 + temp2) % 4294967296
		end
		local vars = { a, b, c, d, e, f, g, hh } for j = 1, 8 do h[j] = (h[j] + vars[j]) % 4294967296 end
	end
	return string.pack(">I4I4I4I4I4I4I4I4", table.unpack(h))
end
function Crypto.Hex(s) return (string.gsub(s, ".", function(ch) return string.format("%02x", string.byte(ch)) end)) end
function Crypto.Xor(a, b) local out = table.create(#a) for i = 1, #a do if i % 4096 == 0 then Crypto.Breathe() end out[i] = string.char(bit32.bxor(string.byte(a, i), string.byte(b, i))) end return table.concat(out) end
function Crypto.Hmac(key, msg) local k = key .. string.rep("\0", 64 - #key) return Crypto.Hex(Crypto.Sha(Crypto.Xor(k, string.rep("\\", 64)) .. Crypto.Sha(Crypto.Xor(k, string.rep("6", 64)) .. msg))) end
function Crypto.Stream(key, iv, length) local chunks = {} for i = 0, math.ceil(length / 32) - 1 do table.insert(chunks, Crypto.Sha(key .. iv .. i)) end return string.sub(table.concat(chunks), 1, length) end
function Crypto.Random(byteLen) return string.sub(Crypto.Hex(Crypto.Sha(HttpService:GenerateGUID(false) .. Players.LocalPlayer.UserId .. game.JobId .. os.clock())), 1, byteLen * 2) end
function Crypto.Seal(key, plaintext) local iv = Crypto.Random(12) local enc = Crypto.Hex(Crypto.Xor(plaintext, Crypto.Stream(key, iv, #plaintext))) return iv .. string.sub(Crypto.Hmac(key, iv .. enc), 1, 32) .. enc end
function Crypto.Open(key, payload)
	if type(payload) ~= "string" or #payload < 56 then return nil end
	local iv, mac, hexData = string.sub(payload, 1, 24), string.sub(payload, 25, 56), string.sub(payload, 57)
	if string.sub(Crypto.Hmac(key, iv .. hexData), 1, 32) ~= mac then return nil end
	local raw = string.gsub(hexData, "%x%x", function(h) return string.char(tonumber(h, 16)) end)
	local ok, decoded = pcall(HttpService.JSONDecode, HttpService, Crypto.Xor(raw, Crypto.Stream(key, iv, #raw)))
	return ok and decoded or nil
end

ApiClient = {
	Offset = 0, Seq = 0, Token = nil, SessionKey = nil, Starting = false, PostedAt = nil, Signed = nil, Reported = nil,
	SwordAt = nil, SwordOffer = nil, Error = nil, Tried = {}, SaidAt = {}, Cache = {},
	Reasons = {
		http = "Executor khong ho tro http request", offline = "Khong ket noi duoc server finder, thu lai sau",
		key = "Ban Premium - By HoangLong", banned = "Acc bi finder chan 24h (bao server ao)", ip = "Mang co qua nhieu nguoi dung finder, doi vai phut",
		slow = "Thao tac qua nhanh, doi 30s", cool = "Thao tac qua nhanh, doi 30s", poison = "Finder chua nhan bao cao server nay, doi 1 phut",
		job = "Finder mat phien server nay, doi 1 phut", gone = "Server da het han, bam Refresh lai",
		same = "Ban dang o server nay roi", joined = "Server nay da vao truoc do", token = "Mang lag, thu lai",
		seq = "Mang lag, thu lai", hash = "Mang lag, thu lai", clock = "Dang dong bo gio, thu lai",
		sig = "Script cu, tai lai ban moi", premium = "Server moi, dang vao ngay (Premium)", full = "Server da day",
	},
}
function ApiClient.Why(code) return ApiClient.Reasons[tostring(code or "")] or ("Finder loi: " .. tostring(code)) end
function ApiClient.AppKey()
	local bytes = { 99,57,107,60,109,59,105,63,111,62,104,56,98,106,110,108,60,59,106,57,99,107,63,109,62,110,56,108,105,98,111,104,107,109,98,63,59,104,57,60,108,56,99,111,62,105,106,107,63,110,60,98,104,59,109,57,105,56,107,62,108,63,110,99 }
	local out = table.create(#bytes) for i = 1, #bytes do out[i] = string.char(bit32.bxor(bytes[i], 90)) end return table.concat(out)
end
function ApiClient.Send(url, headers, body)
	local req = Utils.GetRequestFunc() if not req then return nil, "http" end
	headers["X-NH-Client"], headers["Content-Type"] = "BF1", "text/plain"
	local ok, res = pcall(req, { Url = url, Method = "POST", Headers = headers, Body = body }) if not ok or type(res) ~= "table" then return nil, "offline" end
	local okDec, decoded = pcall(HttpService.JSONDecode, HttpService, res.Body or res.body or "") if not okDec or type(decoded) ~= "table" then return nil, "offline" end
	if decoded.code == "clock" and tonumber(decoded.t) then ApiClient.Offset = tonumber(decoded.t) - DateTime.now().UnixTimestamp end
	return decoded, nil
end
function ApiClient.Start()
	local appKey, res, err = ApiClient.AppKey(), nil, nil
	for attempt = 1, 2 do
		local ts = tostring(DateTime.now().UnixTimestamp + ApiClient.Offset)
		local payload = Crypto.Seal(appKey, HttpService:JSONEncode({ u = tostring(LocalPlayer.UserId), p = tostring(game.PlaceId), j = game.JobId, n = Crypto.Random(16), k = "", h = "" }))
		res, err = ApiClient.Send(Config.Base .. "/BF/Servers/Session", { ["X-NH-Ts"] = ts, ["X-NH-Sig"] = Crypto.Hmac(appKey, "S|" .. ts .. "|" .. payload) }, payload)
		if not res or res.code ~= "clock" then break end if attempt == 1 then task.wait() end
	end
	if not res then return nil, err or "offline" end
	if res.ok then local data = Crypto.Open(appKey, res.d) if data and data.token then ApiClient.Token, ApiClient.SessionKey, ApiClient.Seq, ApiClient.PostedAt = data.token, data.key, 0, nil return true, nil end return nil, "offline" end
	return nil, res.code or "offline"
end
function ApiClient.Call(path, payloadObj, serverRef, isRetry)
	while ApiClient.Starting do task.wait(0.1) end
	if not ApiClient.Token then ApiClient.Starting = true local ok, startOk, startErr = pcall(ApiClient.Start) ApiClient.Starting = false if not ok or not startOk then ApiClient.Error = (ok and startErr) or "offline" return nil, ApiClient.Error end end
	ApiClient.Seq += 1
	local token, sessionKey, seq = ApiClient.Token, ApiClient.SessionKey, ApiClient.Seq
	local sealed, ts = payloadObj and Crypto.Seal(sessionKey, HttpService:JSONEncode(payloadObj)) or "", tostring(DateTime.now().UnixTimestamp + ApiClient.Offset)
	local sig = Crypto.Hmac(sessionKey, table.concat({ "POST", path, ts, seq, serverRef or "", Crypto.Hex(Crypto.Sha(sealed)) }, "|"))
	local res, err = ApiClient.Send(Config.Base .. path .. "?token=" .. token .. "&hash=" .. sig .. (serverRef and ("&server=" .. serverRef) or ""), { ["X-NH-Ts"] = ts, ["X-NH-Seq"] = tostring(seq) }, sealed)
	if not res then ApiClient.Error = err return nil, err end
	local needReset = (res.code == "token" or res.code == "seq" or res.code == "hash")
	if needReset and ApiClient.Token == token then ApiClient.Token = nil end
	if not res.ok and not isRetry and (needReset or res.code == "clock") then return ApiClient.Call(path, payloadObj, serverRef, true) end
	if res.ok then ApiClient.Error = nil return Crypto.Open(sessionKey, res.d) or {}, nil end
	if res.code ~= "gone" and res.code ~= "premium" then ApiClient.Error = res.code end
	return nil, res.code
end
function ApiClient.IsFruit(obj)
	if typeof(obj) ~= "Instance" or not obj.Parent or not (obj:IsA("Tool") or obj:IsA("Model")) then return false end
	if not string.find(obj.Name, "Fruit", 1, true) or not string.match(obj.Name, "Fruit%s*$") then return false end
	if obj:FindFirstChildOfClass("Humanoid") or Players:GetPlayerFromCharacter(obj) then return false end
	return (Scanner and Scanner.GetFruitHandle) and (Scanner.GetFruitHandle(obj) ~= nil) or (obj:FindFirstChild("Handle") ~= nil)
end
function ApiClient.FruitNames()
	local names = {}
	for _, obj in ipairs(Workspace:GetChildren()) do
		if ApiClient.IsFruit(obj) then
			local orig, clean = obj:GetAttribute("OriginalName"), string.match(obj.Name, "^(.-)%s*Fruit%s*$") or ""
			if type(orig) == "string" and orig ~= "" then local half, colon = string.sub(orig, 1, math.floor(#orig / 2)), string.match(orig, ":%s*(.+)$") clean = colon or (orig == half .. "-" .. half and half) or (string.match(orig, "^(.-)%-") or orig) end
			table.insert(names, clean ~= "" and clean or "Fruit")
		end
	end
	return names
end
function ApiClient.Moon(moonId, requireNight) local sky = Lighting:FindFirstChildOfClass("Sky") return sky ~= nil and string.find(tostring(sky.MoonTextureId), moonId, 1, true) ~= nil and (not requireNight or Lighting.ClockTime < 5 or Lighting.ClockTime >= 18) end
function ApiClient.Raid()
	if not Scanner or type(Scanner.IsAlive) ~= "function" then return false end
	for _, folder in ipairs({ Workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do
		if folder then for _, obj in ipairs(folder:GetChildren()) do if obj and obj.Parent and obj:IsA("Model") then local root = obj:FindFirstChild("HumanoidRootPart") if root and root:IsA("BasePart") and Scanner.IsAlive(obj) and (root.Position - Config.Castle).Magnitude < 1000 then return true end end end end
	end
	return false
end
function ApiClient.Scan()
	local found, sea, map = {}, Utils.GetSea(), Workspace:FindFirstChild("Map")
	local function addEvent(name, state) table.insert(found, { n = name, s = state or "Alive", z = sea }) end
	if Scanner and type(Scanner.CollectAliveBossMap) == "function" then
		local aliveMap = Scanner.CollectAliveBossMap()
		for bossKey, apiName in pairs(Config.BossApi) do
			if bossKey ~= "Sword" then
				local hasBoss = aliveMap[bossKey] ~= nil
				if not hasBoss and Config.BossGroups[bossKey] then for _, gName in ipairs(Config.BossGroups[bossKey]) do if aliveMap[gName] then hasBoss = true break end end end
				if hasBoss then addEvent(apiName) end
			end
		end
	end
	if map then for objName, apiName in pairs(Config.IslandApi) do if map:FindFirstChild(objName) then addEvent(apiName) end end end
	if ApiClient.Moon(Config.FullMoonId, true) then addEvent("Full Moon") end
	if ApiClient.Moon(Config.NearMoonId, false) then addEvent("Near Full Moon") end
	if sea == 3 and ApiClient.Raid() then addEvent("Pirate Raid") end
	if sea == 2 then
		if not ApiClient.SwordAt or tick() - ApiClient.SwordAt > 60 then ApiClient.SwordAt = tick() local ok, offer = pcall(Utils.Remote, "LegendarySwordDealer", "1") ApiClient.SwordOffer = (ok and type(offer) == "string" and offer ~= "") and offer or nil end
		if ApiClient.SwordOffer then addEvent("Legendary Sword", ApiClient.SwordOffer) end
	end
	local fruits = ApiClient.FruitNames()
	if #fruits > 0 then addEvent("Fruit", string.sub(string.gsub(table.concat(fruits, ", "), "[^%w ',&%.%-]", ""), 1, 60) or "Alive") end
	return found
end
function ApiClient.Sign(list) local parts = {} for _, item in ipairs(list) do table.insert(parts, item.n .. "=" .. item.s) end table.sort(parts) return table.concat(parts, ",") end
function ApiClient.Post(reported)
	if game.JobId == "" then return false end
	reported = reported or ApiClient.Scan()
	if ApiClient.Call("/BF/Servers", { j = game.JobId, pl = #Players:GetPlayers(), mx = Players.MaxPlayers, b = reported }) then
		ApiClient.PostedAt, ApiClient.Signed, ApiClient.Reported = os.clock(), ApiClient.Sign(reported), reported return true
	end
	return false
end
function ApiClient.Report() local scanned = ApiClient.Scan() if ApiClient.Sign(scanned) == ApiClient.Signed and ApiClient.PostedAt and (os.clock() - ApiClient.PostedAt) < Config.ReportEvery then return end ApiClient.Post(scanned) end
function ApiClient.ReportText()
	local evList = {} for _, item in ipairs(ApiClient.Reported or {}) do table.insert(evList, item.s ~= "Alive" and (item.n .. " (" .. item.s .. ")") or item.n) end
	local statusHtml = ApiClient.Error and ("<font color='rgb(255,80,80)'>" .. ApiClient.Why(ApiClient.Error) .. "</font>") or (ApiClient.Token and "<font color='rgb(3,252,23)'>Hoat dong</font>" or "Dang ket noi...")
	return table.concat({
		"Finder: " .. statusHtml .. "  |  Goi: Premium",
		"Da bao server nay: " .. (ApiClient.PostedAt and (math.floor(os.clock() - ApiClient.PostedAt) .. "s truoc") or "chua bao") .. "  |  " .. Utils.GetSeaName(Utils.GetSea()),
		"Server nay dang co: " .. (#evList > 0 and table.concat(evList, ", ") or "khong co boss / su kien"),
	}, "\n")
end
function ApiClient.ReadServer(raw, apiName, expectedSea, serverAt)
	if type(raw) ~= "table" or type(raw.s) ~= "string" or type(raw.b) ~= "string" then return nil end
	local bLow = string.lower(raw.b)
	local matched = (bLow == string.lower(apiName))
	if not matched and Config.FinderQuery[apiName] then for _, q in ipairs(Config.FinderQuery[apiName]) do if string.find(bLow, string.lower(q), 1, true) then matched = true break end end end
	if not matched then return nil end
	local sea = tonumber(raw.z) or 0
	if expectedSea ~= 0 and sea ~= 0 and sea ~= expectedSea then return nil end
	local age = tonumber(raw.age) or 0
	local detail = (type(raw.st) == "string" and raw.st ~= "Alive" and raw.st ~= "") and raw.st or (bLow ~= string.lower(apiName) and raw.b or nil)
	if detail then detail = Config.RealNames[detail] or detail end
	return { Ref = raw.s, Api = apiName, Age = age, Seen = tonumber(raw.ls) or 0, Players = tonumber(raw.pl) or 0, Max = math.max(1, tonumber(raw.mx) or 12), Sea = sea, Detail = detail, First = (serverAt or 0) - age, ListedAt = tick() }
end
function ApiClient.Poisoned(res) if type(res) ~= "table" or type(res.list) ~= "table" then return false end for _, item in ipairs(res.list) do if type(item) == "table" and item.st == nil then return true end end return false end
function ApiClient.GetServers(apiName, allowCrossSea)
	if not ApiClient.Token or not ApiClient.PostedAt or (os.clock() - ApiClient.PostedAt > Config.ProofTime) then ApiClient.Post() end
	if DynamicIsland and DynamicIsland.SetStatus then DynamicIsland.SetStatus("Dang quet Finder...", "Muc tieu: " .. apiName, "working") end
	local query = { q = Config.FinderQuery[apiName] or { apiName } }
	local res, err = ApiClient.Call("/BF/Servers/List", query)
	if ApiClient.Poisoned(res) then
		ApiClient.Post() res, err = ApiClient.Call("/BF/Servers/List", query)
		if ApiClient.Poisoned(res) then return nil, "poison" end
	end
	if not res then if DynamicIsland and DynamicIsland.SetStatus then DynamicIsland.SetStatus("Loi ket noi API", ApiClient.Why(err), "error") end return nil, err end
	local targetSea = (allowCrossSea and Config.ApiSea[apiName]) or Utils.GetSea()
	local serverAt, list, seenRef = tonumber(res.at) or 0, {}, {}
	for _, raw in ipairs(res.list or {}) do
		local parsed = ApiClient.ReadServer(raw, apiName, targetSea, serverAt)
		if parsed and not seenRef[parsed.Ref] then seenRef[parsed.Ref] = true table.insert(list, parsed) end
	end
	table.sort(list, function(a, b)
		local aFull, bFull = a.Players >= a.Max, b.Players >= b.Max
		if aFull == bFull then return a.Age < b.Age end
		return bFull
	end)
	if DynamicIsland and DynamicIsland.SetStatus then DynamicIsland.SetStatus("API: " .. #list .. " server", "Muc tieu: " .. apiName, #list > 0 and "idle" or "warning") end
	return list, nil
end
function ApiClient.Refind(server) local list = ApiClient.GetServers(server.Api, true) if not list then return nil end for _, item in ipairs(list) do if math.abs(item.First - server.First) <= 3 then return item end end return nil end
function ApiClient.Resolve(server)
	local ref = server.Ref
	if tick() - (server.ListedAt or 0) > 100 then local updated = ApiClient.Refind(server) if not updated then return nil, "gone" end ref = updated.Ref end
	local body = { s = ref, u = tostring(LocalPlayer.UserId), pn = LocalPlayer.DisplayName }
	local res, err = ApiClient.Call("/BF/Servers/Join", body, ref)
	if err == "premium" then
		Utils.Notify("Server Joining", ApiClient.Why("premium"), 5)
		DynamicIsland.SetStatus("Dang lay JobId...", "Server moi, dang vao ngay (Premium)", "hopping")
		local tries = 0
		repeat task.wait(0.15) res, err = ApiClient.Call("/BF/Servers/Join", body, ref) tries += 1
		until (res and res.j) or err ~= "premium" or tries >= 70 or not Config.Running
	end
	return res and res.j or nil, err
end

Hopper = { Pool = {}, IsTeleporting = false, IsHopping = false, IsRejoining = false, RejoinStage = 0, TeleportStarted = false, ManualHop = nil, ManualSession = 0 }
function Hopper.StopAutoHop()
	Hopper.ManualSession += 1
	Hopper.ManualHop, Hopper.IsTeleporting, Hopper.IsHopping, Hopper.IsRejoining, Hopper.RejoinStage, Hopper.TeleportStarted = nil, false, false, false, 0, false
	Utils.DismissRobloxError()
	if IslandGlass and IslandGlass.SetPaused then IslandGlass.SetPaused(false) end
end
function Hopper.Teleport(jobId)
	if type(jobId) ~= "string" or jobId == "" then return end
	Hopper.IsTeleporting = true
	Hopper.IsRejoining = false
	Hopper.RejoinStage = 0
	Hopper.TeleportStarted = false
	Storage.AddBlacklist(jobId)
	IslandGlass.SetPaused(true)
	Utils.DismissRobloxError()
	pcall(TeleportService.TeleportCancel, TeleportService)
	task.spawn(function()
		local sb = ReplicatedStorage:FindFirstChild("__ServerBrowser")
		if sb then
			pcall(sb.InvokeServer, sb, "teleport", jobId)
			local t0 = os.clock()
			while os.clock() - t0 < 2.2 do
				if Hopper.TeleportStarted or not Hopper.IsTeleporting or not Config.Running then break end
				task.wait(0.1)
			end
			if Hopper.TeleportStarted then
				task.delay(8, function() if Config.Running then Hopper.IsTeleporting = false IslandGlass.SetPaused(false) end end)
				return
			end
		end
		if Hopper.IsTeleporting and Config.Running then
			pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, jobId, LocalPlayer)
		end
		task.delay(8, function() if Config.Running then Hopper.IsTeleporting = false IslandGlass.SetPaused(false) end end)
	end)
end
function Hopper.FallbackRejoin()
	if not Config.Running then return end
	Hopper.RejoinStage += 1
	local stage = Hopper.RejoinStage
	Hopper.TeleportStarted = false
	Utils.DismissRobloxError()
	pcall(TeleportService.TeleportCancel, TeleportService)
	if stage == 1 then
		task.spawn(function()
			local data = Utils.HttpGetJson(string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=50", game.PlaceId))
			if data and type(data.data) == "table" then
				for _, srv in ipairs(data.data) do
					local playing, maxP = tonumber(srv.playing) or 0, tonumber(srv.maxPlayers) or 12
					if type(srv.id) == "string" and string.lower(srv.id) ~= string.lower(game.JobId) and playing > 0 and playing <= maxP - 1 then
						local sb = ReplicatedStorage:FindFirstChild("__ServerBrowser")
						if sb then pcall(sb.InvokeServer, sb, "teleport", srv.id) end
						local t0 = os.clock()
						while os.clock() - t0 < 1.5 do
							if Hopper.TeleportStarted or not Hopper.IsRejoining or not Config.Running then return end
							task.wait(0.1)
						end
						pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, srv.id, LocalPlayer)
						return
					end
				end
			end
			Hopper.FallbackRejoin()
		end)
	elseif stage == 2 then
		local okT = pcall(TeleportService.Teleport, TeleportService, game.PlaceId, LocalPlayer)
		if not okT then Hopper.FallbackRejoin() end
	elseif stage == 3 then
		local rootPlace = Config.SeaPlaceIds[1] or game.PlaceId
		pcall(TeleportService.Teleport, TeleportService, rootPlace, LocalPlayer)
	else
		Hopper.IsRejoining = false
		Hopper.IsTeleporting = false
		Hopper.RejoinStage = 0
		IslandGlass.SetPaused(false)
	end
end
function Hopper.Rejoin()
	if Hopper.IsTeleporting then return end
	Hopper.StopAutoHop()
	Hopper.IsTeleporting = true
	Hopper.IsRejoining = true
	Hopper.RejoinStage = 0
	Hopper.TeleportStarted = false
	IslandGlass.SetPaused(true)
	Utils.DismissRobloxError()
	pcall(TeleportService.TeleportCancel, TeleportService)
	DynamicIsland.SetStatus("Dang Rejoin...", "Ket noi lai server", "hopping")
	Utils.Notify("Rejoin Server", "Dang ket noi lai server...", 3)
	task.spawn(function()
		task.wait(0.1)
		local playerCount = #Players:GetPlayers()
		local maxPlayers = Players.MaxPlayers or 12
		if game.JobId == "" or playerCount <= 1 or playerCount >= maxPlayers or game.PrivateServerId ~= "" then
			Hopper.FallbackRejoin()
		else
			local okTp = pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, game.JobId, LocalPlayer)
			if not okTp then
				Hopper.FallbackRejoin()
			end
		end
		task.delay(12, function()
			if Config.Running and Hopper.IsRejoining then
				Hopper.IsTeleporting = false
				Hopper.IsRejoining = false
				Hopper.RejoinStage = 0
				IslandGlass.SetPaused(false)
			end
		end)
	end)
end
function Hopper.Join(server, isManual)
	if not server then return false, "gone" end
	local jobId, errCode = ApiClient.Resolve(server)
	if jobId and string.lower(jobId) == string.lower(game.JobId) then errCode = "same" end
	if jobId and not isManual and Storage.IsBlacklisted(jobId) then errCode = "joined" end
	if not jobId or errCode == "same" or errCode == "joined" then
		local shouldNotify = isManual or (errCode ~= "gone" and errCode ~= "joined" and errCode ~= "same")
		if shouldNotify then Utils.Notify("Server Joining", ApiClient.Why(errCode or "gone"), 4) end
		return false, errCode
	end
	if isManual and Settings["Copy Mode"] then
		if Utils.CopyToClipboard(jobId) then Utils.Notify("Copy JobId", "Da sao chep: " .. jobId, 3) end
		return true
	end
	DynamicIsland.SetStatus("Dang Hop Server...", string.format("%s | %d/%d nguoi", server.Api, server.Players, server.Max), "hopping")
	Utils.Notify("Server Joining", string.format("Dang vao server %s | bao %s truoc | %d/%d nguoi", string.sub(jobId, 1, 8), Utils.FormatAge(server.Seen), server.Players, server.Max), 4)
	Hopper.Teleport(jobId)
	return true
end
function Hopper.Say(key, title, content, cooldown)
	local now = tick()
	if now - (ApiClient.SaidAt[key] or 0) < (cooldown or 30) then return end
	ApiClient.SaidAt[key] = now
	Utils.Notify(title, content, 5)
end
function Hopper.Usable(srv)
	if not srv or srv.Players >= srv.Max then return false end
	local now = tick()
	for _, t in ipairs(ApiClient.Tried) do if t.Api == srv.Api and math.abs(t.First - srv.First) <= 3 and now < t.Until then return false end end
	return true
end
function Hopper.Hop(apiName, forceHop, allowCrossSea, serverFilter)
	if not apiName or apiName == "" or Hopper.IsTeleporting or Hopper.IsHopping then return end
	if not forceHop and not Settings["Auto Kill Boss [HOP]"] then return end
	if not forceHop and Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then return end
	Hopper.IsHopping = true
	local didTeleport = false
	local okRun, errRun = pcall(function()
		Storage.AddBlacklist(game.JobId)
		local realApi = Config.BossApi[apiName] or apiName
		local servers, err = ApiClient.GetServers(realApi, allowCrossSea)
		if not servers then
			Hopper.Say("err", "Hop " .. apiName, ApiClient.Why(err))
			DynamicIsland.SetStatus("Loi API Hop", ApiClient.Why(err), "error")
			task.wait(8) return
		end
		local candidates = {}
		if type(serverFilter) == "function" then
			for _, srv in ipairs(servers) do
				if Hopper.Usable(srv) then
					local prio = serverFilter(srv)
					if prio and prio > 0 then table.insert(candidates, { srv = srv, prio = prio }) end
				end
			end
			table.sort(candidates, function(a, b)
				if a.prio ~= b.prio then return a.prio < b.prio end
				return a.srv.Age < b.srv.Age
			end)
		else
			for _, srv in ipairs(servers) do
				if Hopper.Usable(srv) then table.insert(candidates, { srv = srv, prio = 1 }) end
			end
		end
		local attempts = 0
		for _, item in ipairs(candidates) do
			if not Config.Running then return end
			local srv = item.srv
			attempts += 1
			local ok, errCode = Hopper.Join(srv, false)
			if ok or errCode == "gone" or errCode == "joined" or errCode == "same" or errCode == "banned" then
				table.insert(ApiClient.Tried, { Api = srv.Api, First = srv.First, Until = tick() + 300 })
			elseif errCode == "full" then
				table.insert(ApiClient.Tried, { Api = srv.Api, First = srv.First, Until = tick() + 60 })
			end
			if ok then didTeleport = true task.wait(10) return end
			if attempts >= 5 then break end
		end
		if #ApiClient.Tried > 200 then ApiClient.Tried = {} end
		Hopper.Say("none", "Hop " .. apiName, "Chua co server " .. apiName .. " phu hop, dang doi finder...")
		DynamicIsland.SetStatus("Cho server " .. apiName, "Chua co server phu hop, doi 8s...", "warning")
		task.wait(8)
	end)
	Hopper.IsHopping = false
	if not okRun then warn("[HoangLong Hub Hop]", errRun) end
	return didTeleport
end
function Hopper.StartManualHop(apiName, title, allowCrossSea)
	local realApi = Config.BossApi[apiName] or apiName
	Hopper.ManualSession += 1
	local mySession = Hopper.ManualSession
	Hopper.ManualHop = realApi
	Utils.Notify("Auto Hop", "Da bat Auto Hop: " .. tostring(title or realApi), 3)
	task.spawn(function()
		while Config.Running and Hopper.ManualHop == realApi and Hopper.ManualSession == mySession do
			if not Hopper.IsTeleporting and not Hopper.IsHopping then Hopper.Hop(realApi, true, allowCrossSea) end
			task.wait(0.8)
		end
	end)
end
function Hopper.RandomServerHop()
	if Hopper.IsTeleporting then return end
	DynamicIsland.SetStatus("Random Hop...", "Dang tim server cong khai (" .. Utils.GetSeaName(Utils.GetSea()) .. ")", "hopping")
	local data, err = Utils.HttpGetJson(string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId))
	if not data or type(data.data) ~= "table" then Utils.Notify("Random Hop", err or "Khong lay duoc danh sach server", 4) return end
	for _, srv in ipairs(data.data) do
		local playing, maxP = tonumber(srv.playing) or 0, tonumber(srv.maxPlayers) or 12
		if type(srv.id) == "string" and string.lower(srv.id) ~= string.lower(game.JobId) and playing > 0 and playing <= maxP - 2 and not Storage.IsBlacklisted(srv.id) then
			Hopper.Teleport(srv.id) return
		end
	end
	Utils.Notify("Random Hop", "Khong tim thay server trong phu hop", 4)
end

local lastFailHandleAt = 0
local function HandleTeleportFailure()
	local now = os.clock()
	if now - lastFailHandleAt < 0.3 then return end
	lastFailHandleAt = now
	Hopper.TeleportStarted = false
	Utils.DismissRobloxError()
	pcall(TeleportService.TeleportCancel, TeleportService)
	if Hopper.IsRejoining then
		task.delay(0.25, Hopper.FallbackRejoin)
		return
	end
	Hopper.IsTeleporting = false
	IslandGlass.SetPaused(false)
end

table.insert(GlobalConnections, TeleportService.TeleportInitFailed:Connect(function(player)
	if player and player ~= LocalPlayer then return end
	HandleTeleportFailure()
end))
table.insert(GlobalConnections, LocalPlayer.OnTeleport:Connect(function(state)
	if state == Enum.TeleportState.Started or state == Enum.TeleportState.InProgress then
		Hopper.TeleportStarted = true
		IslandGlass.SetPaused(true)
		if state == Enum.TeleportState.Started and Settings["Auto Execute Script"] and type(queue_on_teleport) == "function" and type(getgenv().HoangLongHopLoader) == "string" then pcall(queue_on_teleport, getgenv().HoangLongHopLoader) end
	elseif state == Enum.TeleportState.Failed then
		HandleTeleportFailure()
	end
end))
table.insert(GlobalConnections, LocalPlayer.Idled:Connect(function()
	if not Config.Running or Settings["Anti AFK"] == false then return end
	pcall(function()
		local vu = game:GetService("VirtualUser")
		vu:CaptureController()
		vu:ClickButton2(Vector2.new())
	end)
end))
task.spawn(function()
	local pg = CoreGui:FindFirstChild("RobloxPromptGui") or CoreGui:WaitForChild("RobloxPromptGui", 5)
	local ov = pg and (pg:FindFirstChild("promptOverlay") or pg:WaitForChild("promptOverlay", 5))
	if not ov then return end
	local function hookPrompt(p)
		if not p or p.Name ~= "ErrorPrompt" then return end
		table.insert(GlobalConnections, p:GetPropertyChangedSignal("Visible"):Connect(function() if p.Visible and (Hopper.ManualHop or Hopper.IsTeleporting or Hopper.IsRejoining or Settings["Auto Kill Boss [HOP]"] or Settings["Auto Collect Fruit [HOP]"] or Settings["Auto Yama [HOP]"] or Settings["Auto Tushita [HOP]"] or Settings["Auto Buy Legendary Sword"] or Settings["Auto True Triple Katana"] or Settings["Auto Ghoul"]) then task.defer(Utils.DismissRobloxError) end end))
	end
	for _, c in ipairs(ov:GetChildren()) do hookPrompt(c) end
	table.insert(GlobalConnections, ov.ChildAdded:Connect(hookPrompt))
end)

Movement = { LastMove = 0, Target = nil, CurrentPos = nil, ActiveChar = nil, PartsCache = {}, CharParts = {}, StatesCache = {}, LastCollideCheck = 0, SteppedConn = nil, PreSimConn = nil, HeartbeatConn = nil, DescConn = nil, EntranceFrom = nil, EntrancePendingAt = nil, EntranceOffUntil = 0, WaterConn = nil, WaterPlane = nil, WaterOrigSize = nil, WaterOrigCollide = nil, WaterPad = nil, WaterPadActive = false, WaterPadY = 0 }
local DISABLED_STATES = { Enum.HumanoidStateType.Freefall, Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.Swimming, Enum.HumanoidStateType.Seated, Enum.HumanoidStateType.Jumping, Enum.HumanoidStateType.Climbing }
local function ForceRunningState(hum) hum:ChangeState(Enum.HumanoidStateType.Running) end

function Movement.StartWaterWalk()
	if Settings["Walk On Water"] == false or Movement.WaterConn then return end
	Movement.WaterConn = RunService.Heartbeat:Connect(function()
		if not Config.Running or Settings["Walk On Water"] == false then return end
		local char = LocalPlayer.Character if not char or not char.Parent then return end
		local root, hum = char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
		if not root or not root.Parent or not hum or not hum.Parent or hum.Health <= 0 then return end
		local wp = Movement.WaterPlane
		if not wp or not wp.Parent then local map = Workspace:FindFirstChild("Map") local found = map and map:FindFirstChild("WaterBase-Plane") if found and found:IsA("BasePart") then Movement.WaterPlane, Movement.WaterOrigSize, Movement.WaterOrigCollide, wp = found, found.Size, found.CanCollide, found end end
		if wp and wp.Parent and Movement.WaterOrigSize then
			local orig = Movement.WaterOrigSize local targetX, targetZ, raisedY = orig.X > 1000 and orig.X or 1000, orig.Z > 1000 and orig.Z or 1000, orig.Y + 3.2
			if Movement.Target == nil and root.Position.Y >= (wp.Position.Y + raisedY * 0.5) - 3.5 then
				if wp.Size.Y ~= raisedY or wp.Size.X ~= targetX or wp.Size.Z ~= targetZ then wp.Size = Vector3.new(targetX, raisedY, targetZ) end
				if not wp.CanCollide then wp.CanCollide = true end
			elseif wp.CanCollide then wp.CanCollide = false end
		end
		if Movement.Target == nil then
			if hum:GetState() == Enum.HumanoidStateType.Swimming then
				local pad = Movement.WaterPad
				if not pad or not pad.Parent then pad = Instance.new("Part") pad.Name, pad.Anchored, pad.CanCollide, pad.CanTouch, pad.CanQuery, pad.Transparency, pad.Size, pad.Parent = "HoangLong_WaterFloor", true, true, false, false, 1, Vector3.new(60, 2, 60), Workspace Movement.WaterPad = pad end
				local surfaceY = root.Position.Y + 2.8 local padY = surfaceY - 4.0
				Movement.WaterPadY, Movement.WaterPadActive = padY, true
				pad.CFrame, pad.CanCollide = CFrame.new(root.Position.X, padY, root.Position.Z), true
				root.AssemblyLinearVelocity = Vector3.zero root.CFrame = CFrame.new(root.Position.X, surfaceY, root.Position.Z) * root.CFrame.Rotation pcall(ForceRunningState, hum)
			elseif Movement.WaterPadActive and Movement.WaterPad and Movement.WaterPad.Parent then
				if root.Position.Y > Movement.WaterPadY + 12 then Movement.WaterPad.CanCollide = false Movement.WaterPadActive = false else Movement.WaterPad.CFrame = CFrame.new(root.Position.X, Movement.WaterPadY, root.Position.Z) end
			end
		elseif Movement.WaterPadActive and Movement.WaterPad and Movement.WaterPad.Parent then Movement.WaterPad.CanCollide, Movement.WaterPadActive = false, false end
	end)
end
function Movement.StopWaterWalk()
	if Movement.WaterConn then pcall(Movement.WaterConn.Disconnect, Movement.WaterConn) Movement.WaterConn = nil end
	if Movement.WaterPad then pcall(Movement.WaterPad.Destroy, Movement.WaterPad) Movement.WaterPad = nil end
	Movement.WaterPadActive = false
	local wp = Movement.WaterPlane if wp and wp.Parent and Movement.WaterOrigSize then pcall(function() wp.Size, wp.CanCollide = Movement.WaterOrigSize, Movement.WaterOrigCollide == true end) end
	Movement.WaterPlane, Movement.WaterOrigSize, Movement.WaterOrigCollide = nil, nil, nil
end
function Movement.GetRoot() local char = LocalPlayer.Character return (char and char.Parent) and char:FindFirstChild("HumanoidRootPart") or nil end
function Movement.GetDistance(pos, flat) if typeof(pos) ~= "Vector3" then return math.huge end local root = Movement.GetRoot() if not root or not root.Parent then return math.huge end local diff = root.Position - pos if flat then diff = Vector3.new(diff.X, 0, diff.Z) end return diff.Magnitude end
function Movement.CancelTween()
	if Movement.PreSimConn then pcall(Movement.PreSimConn.Disconnect, Movement.PreSimConn) Movement.PreSimConn = nil end
	if Movement.SteppedConn then pcall(Movement.SteppedConn.Disconnect, Movement.SteppedConn) Movement.SteppedConn = nil end
	if Movement.HeartbeatConn then pcall(Movement.HeartbeatConn.Disconnect, Movement.HeartbeatConn) Movement.HeartbeatConn = nil end
	if Movement.DescConn then pcall(Movement.DescConn.Disconnect, Movement.DescConn) Movement.DescConn = nil end
	local root = Movement.GetRoot() if root then for _, n in ipairs({ "HoangLong_LV", "HoangLong_AO", "HoangLong_ATT" }) do local inst = root:FindFirstChild(n) if inst then pcall(inst.Destroy, inst) end end end
	for part, oldCollide in pairs(Movement.PartsCache) do if part and part.Parent then part.CanCollide = oldCollide end end
	table.clear(Movement.PartsCache) table.clear(Movement.CharParts)
	local char = Movement.ActiveChar or LocalPlayer.Character local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum and hum.Parent then hum.AutoRotate, hum.PlatformStand = true, false for st, val in pairs(Movement.StatesCache) do pcall(hum.SetStateEnabled, hum, st, val) end end
	table.clear(Movement.StatesCache) Movement.Target, Movement.CurrentPos, Movement.ActiveChar = nil, nil, nil
end
function Movement.EnsureFlight(char, hum, root)
	if not char or not char.Parent or not hum or not hum.Parent or not root or not root.Parent then return end
	if Movement.ActiveChar == char and root:FindFirstChild("HoangLong_ATT") and Movement.PreSimConn then return end
	local savedTarget = Movement.Target Movement.CancelTween()
	Movement.Target, Movement.ActiveChar, Movement.CurrentPos, Movement.LastCollideCheck = savedTarget, char, root.Position, 0
	for _, st in ipairs(DISABLED_STATES) do local okG, enabled = pcall(hum.GetStateEnabled, hum, st) if okG then Movement.StatesCache[st] = enabled end pcall(hum.SetStateEnabled, hum, st, false) end
	hum.AutoRotate, hum.PlatformStand = false, false pcall(ForceRunningState, hum)
	for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") then if Movement.PartsCache[p] == nil then Movement.PartsCache[p] = p.CanCollide table.insert(Movement.CharParts, p) end p.CanCollide = false end end
	Movement.DescConn = char.DescendantAdded:Connect(function(p) if p:IsA("BasePart") then if Movement.PartsCache[p] == nil then Movement.PartsCache[p] = p.CanCollide table.insert(Movement.CharParts, p) end p.CanCollide = false end end)
	local att = Instance.new("Attachment") att.Name, att.Parent = "HoangLong_ATT", root
	local lv = Instance.new("LinearVelocity") lv.Name, lv.Attachment0, lv.RelativeTo, lv.VelocityConstraintMode, lv.ForceLimitsEnabled, lv.VectorVelocity, lv.Parent = "HoangLong_LV", att, Enum.ActuatorRelativeTo.World, Enum.VelocityConstraintMode.Vector, false, Vector3.zero, root
	local flatLook = root.CFrame.LookVector * Vector3.new(1, 0, 1)
	local ao = Instance.new("AlignOrientation") ao.Name, ao.Attachment0, ao.Mode, ao.RigidityEnabled, ao.CFrame, ao.Parent = "HoangLong_AO", att, Enum.OrientationAlignmentMode.OneAttachment, true, CFrame.lookAt(Vector3.zero, flatLook.Magnitude > 0.01 and flatLook.Unit or Vector3.new(0, 0, -1), Vector3.yAxis), root
	Movement.SteppedConn = RunService.Stepped:Connect(function()
		if not Config.Running or not char or not char.Parent or Movement.ActiveChar ~= LocalPlayer.Character then return end
		local now = os.clock() if now - Movement.LastCollideCheck < 0.2 then return end Movement.LastCollideCheck = now
		for i = 1, #Movement.CharParts do local p = Movement.CharParts[i] if p and p.Parent and p.CanCollide then p.CanCollide = false end end
	end)
	Movement.PreSimConn = RunService.PreSimulation:Connect(function(dt)
		if not Config.Running or not Movement.Target or not root or not root.Parent or not hum or not hum.Parent or hum.Health <= 0 or not ao.Parent or not lv.Parent then Movement.CancelTween() return end
		if hum.SeatPart then hum.Sit = false end hum.AutoRotate = false
		if hum:GetState() ~= Enum.HumanoidStateType.Running then pcall(ForceRunningState, hum) end
		local target = Movement.Target if target.Y < -500 then return end
		local safeDt, speed = dt < 0.05 and dt or 0.05, math.clamp(tonumber(Config.TweenSpeed) or 200, 50, 500)
		if not Movement.CurrentPos or (root.Position - Movement.CurrentPos).Magnitude > 120 then Movement.CurrentPos = root.Position end
		local cur = Movement.CurrentPos local dx, dz = target.X - cur.X, target.Z - cur.Z
		local waypoint
		if (dx * dx + dz * dz) > 1225 then
			local cruiseY = target.Y + 35 if cruiseY < 75 then cruiseY = 75 end
			waypoint = (cur.Y < 45 and cur.Y < cruiseY) and Vector3.new(cur.X, cruiseY, cur.Z) or Vector3.new(target.X, cruiseY, target.Z)
		else waypoint = Vector3.new(target.X, (target.Y < 2.5 and target.Y > -50) and 2.5 or target.Y, target.Z) end
		local diff = waypoint - cur local dist, step = diff.Magnitude, safeDt * speed
		Movement.CurrentPos = dist <= (step > 1.5 and step or 1.5) and waypoint or (cur + diff.Unit * step)
		root.AssemblyLinearVelocity, root.AssemblyAngularVelocity, lv.VectorVelocity = Vector3.zero, Vector3.zero, Vector3.zero
		root.CFrame = CFrame.new(Movement.CurrentPos) * ao.CFrame.Rotation
	end)
	Movement.HeartbeatConn = RunService.Heartbeat:Connect(function()
		if not Config.Running or not Movement.Target or not Movement.CurrentPos or not root or not root.Parent or not hum or not hum.Parent or hum.Health <= 0 or not ao.Parent or not lv.Parent then return end
		root.AssemblyLinearVelocity, root.AssemblyAngularVelocity, lv.VectorVelocity = Vector3.zero, Vector3.zero, Vector3.zero
		root.CFrame = CFrame.new(Movement.CurrentPos) * ao.CFrame.Rotation
	end)
end
function Movement.Go(targetPos) if typeof(targetPos) ~= "Vector3" then return end local char = LocalPlayer.Character local hum, root = char and char:FindFirstChildOfClass("Humanoid"), char and char:FindFirstChild("HumanoidRootPart") if not char or not char.Parent or not hum or not root or hum.Health <= 0 then return end Movement.Target = targetPos Movement.EnsureFlight(char, hum, root) end
function Movement.NearestEntrance(targetPos)
	local sea = Utils.GetSea() if sea == 0 or not Config.Entrances[sea] or (sea == 3 and (not Inventory or not Inventory.GetItem or not Inventory.GetItem("Valkyrie Helm"))) then return nil end
	local bestPos, bestName, bestDist = nil, nil, math.huge
	for name, pos in pairs(Config.Entrances[sea]) do local d = (pos - targetPos).Magnitude if d < bestDist then bestDist, bestPos, bestName = d, pos, name end end
	return bestPos, bestName
end
function Movement.UseEntrance(targetPos, currentDist)
	if not Config.UseEntrancePortal or currentDist < Config.EntranceRange or os.clock() < Movement.EntranceOffUntil then return false end
	local root = Movement.GetRoot() if not root or not root.Parent then return false end
	if Movement.EntrancePendingAt then if os.clock() - Movement.EntrancePendingAt < 2.2 then return false end local moved = (root.Position - (Movement.EntranceFrom or root.Position)).Magnitude Movement.EntrancePendingAt = nil if moved < 150 then Movement.EntranceOffUntil = os.clock() + 60 return false end end
	local entPos, entName = Movement.NearestEntrance(targetPos) if not entPos or (entPos - targetPos).Magnitude + Config.InstantRange > currentDist then return false end
	Movement.EntrancePendingAt, Movement.EntranceFrom = os.clock(), root.Position task.spawn(pcall, Utils.Remote, "requestEntrance", entName == "Great Tree" and Config.TempleEntrance or entPos) return false
end
function Movement.LeaveTemple(targetCFrame)
	if Utils.GetSea() ~= 3 or (Config.TempleCenter - targetCFrame.Position).Magnitude <= 3000 or Movement.GetDistance(Config.TempleCenter) > 3000 then return false end
	if Movement.GetDistance(Config.TempleExit.Position) > 10 then Movement.Go(Config.TempleExit.Position) return true end
	pcall(Utils.Remote, "RaceV4Progress", "Check") pcall(Utils.Remote, "RaceV4Progress", "TeleportBack") task.wait(0.5) return true
end
function Movement.MoveTo(targetCFrame)
	if Hopper.IsTeleporting or typeof(targetCFrame) ~= "CFrame" then return end
	local char = LocalPlayer.Character local root, hum = char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChildOfClass("Humanoid")
	if not root or not root.Parent or not hum or hum.Health <= 0 then return end
	Movement.LastMove = tick() if Movement.LeaveTemple(targetCFrame) then return end
	Movement.UseEntrance(targetCFrame.Position, Movement.GetDistance(targetCFrame.Position)) Movement.Go(targetCFrame.Position)
end
function Movement.Release() if tick() - Movement.LastMove >= 1.2 then Movement.CancelTween() end end
table.insert(GlobalConnections, LocalPlayer.CharacterRemoving:Connect(function() Movement.CancelTween() end))

Combat = { RegisterHit = nil, RegisterAttack = nil, RemoteThread = false, SendHits = nil, FruitAt = 0, LastAttackAt = 0 }
function Combat.Setup()
	pcall(function()
		local m = ReplicatedStorage:WaitForChild("Modules", 5) local net = m and m:WaitForChild("Net", 5)
		if net then Combat.RegisterHit, Combat.RegisterAttack = net:WaitForChild("RE/RegisterHit", 5), net:WaitForChild("RE/RegisterAttack", 5) end
		local fm = m and m:WaitForChild("Flags", 5) if fm then local okF, fl = pcall(require, fm) if okF and type(fl) == "table" then Combat.RemoteThread = fl.COMBAT_REMOTE_THREAD or false end end
		if type(getsenv) == "function" then local ps = LocalPlayer:FindFirstChild("PlayerScripts") if ps then for _, sc in ipairs(ps:GetChildren()) do local ok, env = pcall(getsenv, sc) if ok and type(env) == "table" and type(env._G) == "table" and env._G.SendHitsToServer then Combat.SendHits = env._G.SendHitsToServer break end end end end
	end)
end
function Combat.GetTargets(root)
	local targets = {} if not root or not root.Parent or not Scanner or type(Scanner.IsAlive) ~= "function" then return targets end
	local enemies = Workspace:FindFirstChild("Enemies") if not enemies then return targets end
	local rootPos, maxRange = root.Position, Config.AttackRange
	for _, enemy in ipairs(enemies:GetChildren()) do
		if enemy and enemy.Parent and Scanner.IsAlive(enemy) and not enemy:FindFirstChild("VehicleSeat") then
			local eRoot = enemy:FindFirstChild("HumanoidRootPart")
			if eRoot and eRoot.Parent and (eRoot.Position - rootPos).Magnitude <= maxRange then table.insert(targets, { enemy, enemy:FindFirstChild("UpperTorso") or eRoot }) end
		end
	end
	return targets
end
local function FireNormalAttack(hitPart, targets, burstCount)
	local count = burstCount or 1
	for _ = 1, count do
		pcall(Combat.RegisterAttack.FireServer, Combat.RegisterAttack, 0)
		if Combat.RemoteThread and Combat.SendHits then
			pcall(Combat.SendHits, hitPart, targets)
		else
			pcall(Combat.RegisterHit.FireServer, Combat.RegisterHit, hitPart, targets)
		end
	end
end
function Combat.Attack()
	if not Movement or Hopper.IsTeleporting or tick() - Movement.LastMove > 1 then return end
	local char = LocalPlayer.Character local hum, root = char and char:FindFirstChildOfClass("Humanoid"), char and char:FindFirstChild("HumanoidRootPart")
	if not root or not root.Parent or not hum or hum.Health <= 0 then return end
	local mode, now, toolTip, tool = Settings["Attack Mode"] or "Fast Attack", os.clock(), Settings["Select Tool"] or "Melee", char:FindFirstChildOfClass("Tool")
	if toolTip == "Blox Fruit" and tool and tool.ToolTip == "Blox Fruit" then
		local fruitDelay = (mode == "Normal Attack" and 0.30) or (mode == "Super Fast Attack" and 0.03) or 0.12
		if now - Combat.FruitAt < fruitDelay then return end
		local firstPart = (Combat.GetTargets(root)[1] or {})[2] if not firstPart or not firstPart.Parent then return end
		Combat.FruitAt = now local leftClick = tool:FindFirstChild("LeftClickRemote")
		if leftClick and leftClick:IsA("RemoteEvent") then
			local dir = firstPart.Position - root.Position
			if dir.Magnitude >= 1 then
				local u = dir.Unit
				local bursts = (mode == "Super Fast Attack") and 3 or 1
				for _ = 1, bursts do pcall(leftClick.FireServer, leftClick, u, 1) end
			end
		end
		return
	end
	if not Combat.RegisterAttack or not Combat.RegisterHit then return end
	local delay = (mode == "Normal Attack" and 0.28) or (mode == "Super Fast Attack" and 0.022) or 0.05
	if now - Combat.LastAttackAt < delay then return end
	local targets = Combat.GetTargets(root) local firstPart = targets[1] and targets[1][2] if not firstPart or not firstPart.Parent then return end
	Combat.LastAttackAt = now
	FireNormalAttack(firstPart, (mode == "Normal Attack") and { targets[1] } or targets, (mode == "Super Fast Attack") and 4 or 1)
end

Automation = { CollectingFruit = false, CurrentFruit = nil, FruitStartTime = 0, FruitNearTime = nil, LastYamaCheck = 0, YamaCount = 0, LastTushitaCheck = 0, TushitaOpened = false, LastV3At = 0, LastV4At = 0, LastKenAt = 0, LastBusoAt = 0, CheckedSwordServers = {}, OwnedSwordCache = {}, LastSwordCheck = 0 }
function Automation.InCakeMirror(pos) return typeof(pos) == "Vector3" and (pos - Vector3.new(-2089.87, 4536.92, -14800.01)).Magnitude < 1100 end
function Automation.EnterCakeMirror(boss)
	if not boss or not boss.Parent or (boss.Name ~= "Cake Prince" and boss.Name ~= "Dough King") then return false end
	local bRoot, root = boss:FindFirstChild("HumanoidRootPart"), Movement and Movement.GetRoot and Movement.GetRoot()
	if not bRoot or not root or not root.Parent or Automation.InCakeMirror(root.Position) then return false end
	if not Automation.InCakeMirror(bRoot.Position) and Movement.GetDistance(bRoot.Position) < 1000 then return false end
	local cakeLoaf = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("CakeLoaf")
	local main = cakeLoaf and cakeLoaf:FindFirstChild("BigMirror") and cakeLoaf.BigMirror:FindFirstChild("Main")
	if main and main:FindFirstChildOfClass("TouchTransmitter") and type(firetouchinterest) == "function" then pcall(firetouchinterest, root, main, 0) task.wait() pcall(firetouchinterest, root, main, 1) task.wait(1) return true end
	return false
end
function Automation.KillBoss(boss, settingKey)
	if not Scanner or type(Scanner.IsAlive) ~= "function" or not Movement or type(Movement.MoveTo) ~= "function" then return end
	while Config.Running and not Hopper.IsTeleporting and Settings[settingKey] and not Automation.CollectingFruit and boss and boss.Parent and Scanner.IsAlive(boss) do
		local char = LocalPlayer.Character if not char or not Scanner.IsAlive(char) then task.wait(0.5) continue end
		local bRoot = boss:FindFirstChild("HumanoidRootPart")
		if not char:FindFirstChild("HasBuso") then pcall(Utils.Remote, "Buso") end
		if Inventory and Inventory.EquipWeapon then Inventory.EquipWeapon(Settings["Select Tool"] or "Melee") end
		DynamicIsland.SetStatus("Dang danh: " .. boss.Name, (Settings["Attack Mode"] or "Fast Attack") .. " | Speed: " .. Config.TweenSpeed, "combat")
		if not Automation.EnterCakeMirror(boss) and bRoot and bRoot.Parent then Movement.MoveTo(bRoot.CFrame * ((Settings["Select Tool"] == "Blox Fruit") and Config.FruitOffset or Config.FarAbove)) end
		task.wait()
	end
	Movement.CancelTween() if not Settings[settingKey] and not Hopper.IsTeleporting then DynamicIsland.SetStatus("San sang", "Da dung danh Boss", "idle") end
end
function Automation.StopFruitState(statusDetail)
	if Automation.CollectingFruit or Automation.CurrentFruit then
		Automation.CollectingFruit, Automation.CurrentFruit, Automation.FruitNearTime = false, nil, nil
		if Movement and Movement.CancelTween then Movement.CancelTween() end
		if not Hopper.IsTeleporting then DynamicIsland.SetStatus("San sang", statusDetail or "Da nhat xong tat ca Fruit", "idle") end
	end
end
function Automation.FruitStep()
	if Hopper.IsTeleporting then return end
	if Settings["Auto Store Fruit"] and Inventory and Inventory.StoreFruits then Inventory.StoreFruits(Automation.CollectingFruit) end
	local wantCollect, wantHopFruit = Settings["Auto Collect Fruit"], Settings["Auto Collect Fruit [HOP]"]
	if not wantCollect and not wantHopFruit then Automation.StopFruitState("Da tat Auto Collect Fruit") return end
	if not Scanner or type(Scanner.FindSpawnedFruits) ~= "function" or not Movement or type(Movement.MoveTo) ~= "function" then return end
	local fruits = Scanner.FindSpawnedFruits()
	if #fruits > 0 then
		local root = Movement.GetRoot() if not root or not root.Parent then DynamicIsland.SetStatus("Cho hoi sinh...", "Phat hien Fruit, dang cho nhan vat san sang", "warning") return end
		if #fruits > 1 then table.sort(fruits, function(a, b) return Movement.GetDistance(a.Handle.Position) < Movement.GetDistance(b.Handle.Position) end) end
		local target = fruits[1]
		if target and target.Handle and target.Handle.Parent and target.Object and target.Object.Parent == Workspace then
			if Automation.CurrentFruit ~= target.Object then Automation.CurrentFruit, Automation.FruitStartTime, Automation.FruitNearTime = target.Object, tick(), nil end
			local dist = Movement.GetDistance(target.Handle.Position)
			if dist <= 25 then if not Automation.FruitNearTime then Automation.FruitNearTime = tick() end if tick() - Automation.FruitNearTime > 4 then Scanner.FruitBlacklist[target.Object] = tick() + 60 Automation.StopFruitState("Bo qua Fruit bi ket") return end
			else Automation.FruitNearTime = nil if tick() - Automation.FruitStartTime > 25 then Scanner.FruitBlacklist[target.Object] = tick() + 60 Automation.StopFruitState("Qua thoi gian toi Fruit") return end end
			Automation.CollectingFruit = true
			DynamicIsland.SetStatus("Dang nhat Fruit", string.format("%s | Con %dm | Speed: %d", target.Name, math.floor(dist), Config.TweenSpeed), "working")
			Movement.MoveTo(target.Handle.CFrame)
			if dist <= 22 and type(firetouchinterest) == "function" then pcall(firetouchinterest, root, target.Handle, 0) task.wait() pcall(firetouchinterest, root, target.Handle, 1) end
			if Settings["Auto Store Fruit"] and Inventory and Inventory.StoreFruits then task.defer(Inventory.StoreFruits, true) end
			return
		end
	end
	Automation.StopFruitState("Khong con Fruit tren ban do")
	if wantHopFruit then
		if Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then DynamicIsland.SetStatus("Da dung Hop Fruit", "Dang co vat pham hiem trong tui", "warning") return end
		Hopper.Hop("Fruit", true)
	end
end
function Automation.BossStep()
	if Hopper.IsTeleporting or Automation.CollectingFruit or not Scanner or type(Scanner.FindBoss) ~= "function" then return end
	local wantKill, wantHop = Settings["Auto Kill Boss"], Settings["Auto Kill Boss [HOP]"] if not wantKill and not wantHop then return end
	local bossName = Settings["Select Boss"] or "rip_indra"
	local reqSea, currentSea, activeKey = Config.BossSea[bossName] or 0, Utils.GetSea(), wantKill and "Auto Kill Boss" or "Auto Kill Boss [HOP]"
	if Settings["Warn Different Sea"] ~= false and reqSea > 0 and currentSea > 0 and reqSea ~= currentSea and not SeaConfirmedFeatures[activeKey] then return end
	local boss = Scanner.FindBoss(bossName)
	if boss then if bossName == "Elite" then pcall(Utils.Remote, "EliteHunter") end Automation.KillBoss(boss, activeKey)
	elseif wantHop then Hopper.Hop(bossName, false, SeaConfirmedFeatures[activeKey] == true) end
end
function Automation.EliteStep()
	if Hopper.IsTeleporting or not Settings["Auto Elite Hunter"] or Automation.CollectingFruit or not Scanner or not Scanner.FindBoss or not Scanner.IsAlive(LocalPlayer.Character) then return end
	if Settings["Warn Different Sea"] ~= false and Utils.GetSea() ~= 3 and not SeaConfirmedFeatures["Auto Elite Hunter"] then return end
	local elite = Scanner.FindBoss("Elite") if elite then pcall(Utils.Remote, "EliteHunter") Automation.KillBoss(elite, "Auto Elite Hunter") end
end
function Automation.YamaStep()
	if Hopper.IsTeleporting or not Settings["Auto Yama"] or Automation.CollectingFruit or not Scanner or not Scanner.IsAlive or not Scanner.IsAlive(LocalPlayer.Character) then return end
	if Settings["Warn Different Sea"] ~= false and Utils.GetSea() ~= 3 and not SeaConfirmedFeatures["Auto Yama"] then return end
	if Inventory and Inventory.GetItem and Inventory.GetItem("Yama") then DynamicIsland.SetStatus("Auto Yama", "Da so huu Yama", "idle") return end
	local now = tick()
	if now - Automation.LastYamaCheck >= 4 then Automation.LastYamaCheck = now local okP, prog = pcall(Utils.Remote, "EliteHunter", "Progress") if okP and prog ~= nil then local num = tonumber(string.match(tostring(prog), "%d+")) if num then Automation.YamaCount = num end end end
	if Automation.YamaCount >= 30 then
		DynamicIsland.SetStatus("Auto Yama (30/30)", "Dang di toi thac Hydra de rut Yama...", "working")
		local map = Workspace:FindFirstChild("Map") local wf = map and map:FindFirstChild("Waterfall") local sealed = wf and wf:FindFirstChild("SealedKatana")
		local hitbox = sealed and (sealed:FindFirstChild("Hitbox") or sealed:FindFirstChildWhichIsA("BasePart"))
		local targetCF = (hitbox and hitbox.CFrame) or Config.YamaFallbackCFrame
		Movement.MoveTo(targetCF)
		if Movement.GetDistance(targetCF.Position) <= 15 and sealed then
			for _, d in ipairs(sealed:GetDescendants()) do if d:IsA("ClickDetector") and type(fireclickdetector) == "function" then pcall(fireclickdetector, d) elseif d:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, d) end end
			Inventory.Updated = 0
		end
		return
	end
	local elite = Scanner.FindBoss("Elite")
	if elite then pcall(Utils.Remote, "EliteHunter") Automation.KillBoss(elite, "Auto Yama") Automation.LastYamaCheck = 0
	elseif Settings["Auto Yama [HOP]"] then
		if Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then return end
		Hopper.Hop("Elite", true)
	else DynamicIsland.SetStatus("Auto Yama (" .. Automation.YamaCount .. "/30)", "Dang cho Elite Hunter spawn...", "warning") end
end
function Automation.OpenTushitaDoor()
	if not Scanner or type(Scanner.IsAlive) ~= "function" or not Scanner.IsAlive(LocalPlayer.Character) then return end
	if Inventory and Inventory.FindTool and Inventory.FindTool("Holy Torch") then
		DynamicIsland.SetStatus("Auto Tushita", "Dang thap 5 ngon duoc...", "working") Inventory.EquipTool("Holy Torch")
		for i = 1, 5 do pcall(Utils.Remote, "TushitaProgress", "Torch", i) task.wait(0.15) end return
	end
	if Scanner.FindBoss and Scanner.FindBoss("rip_indra") then DynamicIsland.SetStatus("Auto Tushita", "Dang di toi cong Tushita...", "working") if Movement and Movement.MoveTo then Movement.MoveTo(Config.TushitaGate) end return end
	if Settings["Auto Tushita [HOP]"] then
		if Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then return end
		Hopper.Hop("rip_indra", true)
	end
end
function Automation.TushitaStep()
	if Hopper.IsTeleporting or not Settings["Auto Tushita"] or Automation.CollectingFruit or not Scanner or not Scanner.IsAlive or not Scanner.IsAlive(LocalPlayer.Character) then return end
	if Settings["Warn Different Sea"] ~= false and Utils.GetSea() ~= 3 and not SeaConfirmedFeatures["Auto Tushita"] then return end
	if Inventory and Inventory.GetItem and Inventory.GetItem("Tushita") then DynamicIsland.SetStatus("Auto Tushita", "Da so huu Tushita", "idle") return end
	if not Automation.TushitaOpened and tick() - Automation.LastTushitaCheck >= 3 then Automation.LastTushitaCheck = tick() local ok, p = pcall(Utils.Remote, "TushitaProgress") if ok and type(p) == "table" and p.OpenedDoor then Automation.TushitaOpened = true end end
	if Automation.TushitaOpened then local longma = Scanner.FindBoss and Scanner.FindBoss("Longma") if longma then Automation.KillBoss(longma, "Auto Tushita") else DynamicIsland.SetStatus("Auto Tushita", "Cua da mo, dang cho Longma...", "warning") task.wait(3) end return end
	Automation.OpenTushitaDoor()
end
function Automation.GhoulStep()
	if Hopper.IsTeleporting or not Settings["Auto Ghoul"] or Automation.CollectingFruit or not Scanner or not Scanner.IsAlive or not Scanner.IsAlive(LocalPlayer.Character) then return end
	if Settings["Warn Different Sea"] ~= false and Utils.GetSea() ~= 2 and not SeaConfirmedFeatures["Auto Ghoul"] then return end
	local race = LocalPlayer:FindFirstChild("Data") and LocalPlayer.Data:FindFirstChild("Race") if race and race.Value == "Ghoul" then return end
	if Inventory and Inventory.FindTool and Inventory.FindTool("Hellfire Torch") then
		DynamicIsland.SetStatus("Auto Ghoul", "Dang toi doi toc Ghoul...", "working") Inventory.EquipTool("Hellfire Torch") task.wait(0.3)
		if Movement.GetDistance(Config.GhoulShop.Position) > 15 then Movement.MoveTo(Config.GhoulShop) else pcall(Utils.Remote, "Ectoplasm", "BuyCheck", 4) pcall(Utils.Remote, "Ectoplasm", "Buy", 4) end return
	end
	local boss = Scanner.FindBoss and Scanner.FindBoss("Cursed Captain")
	if boss then Automation.KillBoss(boss, "Auto Ghoul")
	else
		if Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then return end
		Hopper.Hop("Cursed Captain", true)
	end
end
function Automation.NormalizeSwordName(name)
	if type(name) ~= "string" then return nil end
	local low = string.lower(name)
	if string.find(low, "shizu", 1, true) or string.find(low, "shisui", 1, true) then return "Shizu"
	elseif string.find(low, "oroshi", 1, true) or string.find(low, "wando", 1, true) then return "Oroshi"
	elseif string.find(low, "saishi", 1, true) or string.find(low, "saddi", 1, true) then return "Saishi" end
	return nil
end
function Automation.HasSword(swordKey)
	if Automation.OwnedSwordCache[swordKey] then return true end
	local realName = Config.RealNames[swordKey]
	if Inventory.GetItem(swordKey) or (realName and Inventory.GetItem(realName)) or Inventory.FindTool(swordKey) or (realName and Inventory.FindTool(realName)) then
		Automation.OwnedSwordCache[swordKey] = true
		return true
	end
	return false
end
function Automation.GetSwordProgress()
	local missingList, missingMap, ownedCount = {}, {}, 0
	for _, swordKey in ipairs(Config.TripleKatana) do
		if Automation.HasSword(swordKey) then
			ownedCount += 1
		else
			table.insert(missingList, swordKey)
			missingMap[swordKey] = true
		end
	end
	return missingList, missingMap, ownedCount
end
function Automation.GetBeli()
	local data = LocalPlayer:FindFirstChild("Data")
	local beli = data and data:FindFirstChild("Beli")
	return (beli and tonumber(beli.Value)) or 0
end
function Automation.SmartSwordHop(missingMap, allowCrossSea)
	Hopper.Hop("Sword", true, allowCrossSea, function(srv)
		local detailKey = Automation.NormalizeSwordName(srv.Detail)
		if detailKey then
			return missingMap[detailKey] and 1 or 0
		end
		return 2
	end)
end
function Automation.RunSwordDealerStep(allowCrossSea)
	Inventory.GetItems()
	if not Inventory.Ready then return false end
	local missingList, missingMap, ownedCount = Automation.GetSwordProgress()
	if #missingList == 0 then return true end
	if Utils.GetSea() ~= 2 then
		if Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then
			DynamicIsland.SetStatus("Da dung Hop Kiem", "Dang co vat pham hiem trong tui", "warning")
			return false
		end
		DynamicIsland.SetStatus("Hop Kiem (" .. ownedCount .. "/3)", "Dang tim server Sea 2...", "hopping")
		Automation.SmartSwordHop(missingMap, true)
		return false
	end
	if Automation.GetBeli() < 2000000 then
		DynamicIsland.SetStatus("Kiem TTK (" .. ownedCount .. "/3)", "Khong du 2,000,000 Beli", "warning")
		Hopper.Say("sword_beli", "Legendary Sword", "Ban can it nhat 2,000,000 Beli de mua kiem huyen thoai!", 30)
		return false
	end
	if not Automation.CheckedSwordServers[game.JobId] and tick() - Automation.LastSwordCheck >= 0.8 then
		Automation.LastSwordCheck = tick()
		local ok, offer = pcall(Utils.Remote, "LegendarySwordDealer", "1")
		local swordKey = ok and type(offer) == "string" and Automation.NormalizeSwordName(offer) or nil
		if swordKey and missingMap[swordKey] then
			local realName = Config.RealNames[swordKey] or swordKey
			local beliBefore = Automation.GetBeli()
			DynamicIsland.SetStatus("Dang mua kiem...", realName .. " (" .. ownedCount .. "/3)", "working")
			pcall(Utils.Remote, "LegendarySwordDealer", "2")
			task.wait(0.45)
			Inventory.Updated = 0
			Inventory.GetItems()
			local bought = Automation.HasSword(swordKey) or (beliBefore - Automation.GetBeli() >= 1900000)
			Automation.CheckedSwordServers[game.JobId] = true
			if bought then
				Automation.OwnedSwordCache[swordKey] = true
				local newMissing, newMap, newOwned = Automation.GetSwordProgress()
				Utils.Notify("Legendary Sword", "Da mua: " .. realName .. " (" .. newOwned .. "/3)", 4)
				if #newMissing == 0 then
					DynamicIsland.SetStatus("Du 3/3 Kiem!", "Da mua xong: " .. realName, "idle")
					return true
				end
				DynamicIsland.SetStatus("Da mua " .. realName .. " (" .. newOwned .. "/3)", "Dang hop tim kiem tiep theo...", "hopping")
				if Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then
					DynamicIsland.SetStatus("Da dung Hop Kiem", "Dang co vat pham hiem trong tui", "warning")
					return false
				end
				Automation.SmartSwordHop(newMap, allowCrossSea)
				return false
			end
		else
			Automation.CheckedSwordServers[game.JobId] = true
		end
	end
	if Automation.CheckedSwordServers[game.JobId] then
		if Settings["Stop when have legendary items"] and Inventory and Inventory.HasLegendaryItem and Inventory.HasLegendaryItem() then
			DynamicIsland.SetStatus("Da dung Hop Kiem", "Dang co vat pham hiem trong tui", "warning")
			return false
		end
		local neededNames = {}
		for _, k in ipairs(missingList) do table.insert(neededNames, Config.RealNames[k] or k) end
		DynamicIsland.SetStatus("Hop Kiem (" .. ownedCount .. "/3)", "Dang tim: " .. table.concat(neededNames, ", "), "hopping")
		Automation.SmartSwordHop(missingMap, allowCrossSea)
	end
	return false
end
function Automation.TripleKatanaStep()
	if Hopper.IsTeleporting or Hopper.IsHopping or not Settings["Auto True Triple Katana"] or not Scanner or not Scanner.IsAlive or not Scanner.IsAlive(LocalPlayer.Character) then return end
	if Settings["Warn Different Sea"] ~= false and Utils.GetSea() ~= 2 and not SeaConfirmedFeatures["Auto True Triple Katana"] then return end
	if not Inventory or not Inventory.GetItems then return end
	Inventory.GetItems()
	if not Inventory.Ready then return end
	if Inventory.GetItem("True Triple Katana") or Inventory.FindTool("True Triple Katana") then
		DynamicIsland.SetStatus("Auto TTK", "Da so huu True Triple Katana", "idle")
		return
	end
	local hasAllThree = Automation.RunSwordDealerStep(SeaConfirmedFeatures["Auto True Triple Katana"] == true)
	if not hasAllThree then return end
	if Utils.GetSea() ~= 2 then
		DynamicIsland.SetStatus("Auto TTK (3/3)", "Can o Sea 2 de mua True Triple Katana", "warning")
		return
	end
	local okM, resM = pcall(Utils.Remote, "MysteriousMan", "1")
	if okM and resM == 0 then
		if Automation.GetBeli() < 2000000 then
			DynamicIsland.SetStatus("Auto TTK (3/3)", "Du 3 kiem! Can 2,000,000 Beli mua TTK", "warning")
			Hopper.Say("ttk_beli", "Auto TTK", "Da du 3 kiem nhung thieu 2,000,000 Beli de mua TTK!", 30)
			return
		end
		DynamicIsland.SetStatus("Auto TTK", "Dang mua True Triple Katana...", "working")
		pcall(Utils.Remote, "MysteriousMan", "2")
		task.wait(0.5)
		Inventory.Updated = 0
		Inventory.GetItems()
		if Inventory.GetItem("True Triple Katana") or Inventory.FindTool("True Triple Katana") then
			Utils.Notify("Auto TTK", "Da mua thanh cong True Triple Katana!", 5)
			DynamicIsland.SetStatus("Auto TTK", "Da mua xong True Triple Katana!", "idle")
		end
		return
	end
	local unmastered = Inventory.FirstUnmastered(Config.TripleKatana)
	if unmastered then
		local item = Inventory.GetItem(unmastered)
		pcall(Utils.Remote, "LoadItem", unmastered)
		DynamicIsland.SetStatus("Auto TTK (3/3)", "Can 300 Mastery: " .. (Config.RealNames[unmastered] or unmastered) .. " (" .. math.floor((item and item.Mastery) or 0) .. "/300)", "warning")
	else
		DynamicIsland.SetStatus("Auto TTK (3/3)", "Dang kiem tra MysteriousMan...", "working")
	end
end
function Automation.LegendarySwordStep()
	if Settings["Auto True Triple Katana"] then return end
	if Hopper.IsTeleporting or Hopper.IsHopping or not Settings["Auto Buy Legendary Sword"] or not Scanner or not Scanner.IsAlive or not Scanner.IsAlive(LocalPlayer.Character) then return end
	if Settings["Warn Different Sea"] ~= false and Utils.GetSea() ~= 2 and not SeaConfirmedFeatures["Auto Buy Legendary Sword"] then return end
	if not Inventory or not Inventory.GetItems then return end
	Inventory.GetItems()
	if not Inventory.Ready then return end
	local hasAllThree = Automation.RunSwordDealerStep(SeaConfirmedFeatures["Auto Buy Legendary Sword"] == true)
	if hasAllThree then
		DynamicIsland.SetStatus("Legendary Sword (3/3)", "Da so huu du 3 thanh kiem!", "idle")
	end
end
function Automation.RaceStep()
	if Hopper.IsTeleporting then return end

	local needV3 = Settings["Auto Bat Toc V3"] == true
	local needV4 = Settings["Auto Bat Toc V4"] == true
	local needBuso = Settings["Auto Bat Haki Vu Trang"] == true

	if not needV3 and not needV4 and not needBuso then return end

	local char = LocalPlayer.Character
	if not char or not Scanner or not Scanner.IsAlive or not Scanner.IsAlive(char) then return end

	local now = os.clock()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local commE = remotes and remotes:FindFirstChild("CommE")

	if needBuso and (now - Automation.LastBusoAt >= 1.5) then
		if not char:FindFirstChild("HasBuso") then
			Automation.LastBusoAt = now
			if commE and commE:IsA("RemoteEvent") then
				pcall(commE.FireServer, commE, "Buso")
			else
				pcall(Utils.Remote, "Buso")
			end
		end
	end

	if needV3 and (now - Automation.LastV3At >= 1.5) then
		Automation.LastV3At = now
		if commE and commE:IsA("RemoteEvent") then
			pcall(commE.FireServer, commE, "ActivateAbility")
		end
	end

	if needV4 and (now - Automation.LastV4At >= 1.0) then
		local energy = char:FindFirstChild("RaceEnergy")
		local transformed = char:FindFirstChild("RaceTransformed")
		if energy and energy.Value and energy.Value >= 1 and (not transformed or not transformed.Value) then
			Automation.LastV4At = now
			local backpack = LocalPlayer:FindFirstChild("Backpack")
			local awk = (char:FindFirstChild("Awakening"))
				or (backpack and backpack:FindFirstChild("Awakening"))
				or (Inventory and Inventory.FindTool and Inventory.FindTool("Awakening"))
			local rf = awk and awk:FindFirstChild("RemoteFunction")
			if rf and rf:IsA("RemoteFunction") then
				pcall(rf.InvokeServer, rf, true)
			else
				local okV, vim = pcall(game.GetService, game, "VirtualInputManager")
				if okV and vim then
					pcall(vim.SendKeyEvent, vim, true, Enum.KeyCode.Y, false, game)
					task.wait(0.05)
					pcall(vim.SendKeyEvent, vim, false, Enum.KeyCode.Y, false, game)
				end
			end
		end
	end
end

UIBuilder = { FinderPara = nil, EventStatusPara = nil, BossStatusPara = nil, SyncedControls = {} }
function UIBuilder.FindWindowRoot()
	local foundMain, foundSg = nil, nil
	pcall(function()
		if MainWindow and type(MainWindow.UIElements) == "table" then
			local main = MainWindow.UIElements.Main or MainWindow.UIElements.Window or MainWindow.UIElements.Frame
			local sg = (main and main:FindFirstAncestorOfClass("ScreenGui")) or MainWindow.UIElements.ScreenGui
			if main or sg then foundMain, foundSg = main, sg return end
		end
		local searchRoots = {}
		if type(gethui) == "function" then local ok, h = pcall(gethui) if ok and h then table.insert(searchRoots, h) end end
		table.insert(searchRoots, CoreGui) local pg = LocalPlayer:FindFirstChild("PlayerGui") if pg then table.insert(searchRoots, pg) end
		for _, root in ipairs(searchRoots) do for _, sg in ipairs(root:GetChildren()) do if sg:IsA("ScreenGui") and string.find(string.lower(sg.Name), "wind", 1, true) then foundMain, foundSg = sg:FindFirstChildWhichIsA("Frame") or sg:FindFirstChildWhichIsA("CanvasGroup"), sg return end end end
	end)
	return foundMain, foundSg
end
function UIBuilder.SetSettingAndSync(key, val)
	Storage.Save(key, val)
	if UIBuilder.SyncedControls[key] then for _, obj in ipairs(UIBuilder.SyncedControls[key]) do if obj and obj.Set then pcall(obj.Set, obj, val) end end end
end
function UIBuilder.ApplyWindowScale(val)
	local scaleVal = math.clamp(tonumber(val) or 1.0, 0.7, 1.3)
	if not MainWindow then return end if MainWindow.SetUIScale then pcall(MainWindow.SetUIScale, MainWindow, scaleVal) end
	pcall(function() local main, sg = UIBuilder.FindWindowRoot() local target = main or sg if target then local u = target:FindFirstChildOfClass("UIScale") or (sg and sg:FindFirstChildOfClass("UIScale")) if u then u.Scale = scaleVal elseif main then local s = Instance.new("UIScale") s.Name, s.Scale, s.Parent = "HoangLongWindowScale", scaleVal, main end end end)
end
function UIBuilder.ApplyWindowGlass(state)
	if not MainWindow then return end local enabled = state == true
	pcall(function() if MainWindow.SetLiquidGlass then MainWindow:SetLiquidGlass(enabled) end if enabled and MainWindow.SetLiquidGlassTransparency then MainWindow:SetLiquidGlassTransparency(tonumber(Settings["Window Glass Transparency"]) or 0.58) end end)
	local function syncBlur() for _, eff in ipairs(Lighting:GetChildren()) do if eff:IsA("DepthOfFieldEffect") and eff.Name ~= "HoangLongIslandDoF" then eff.Enabled, eff.NearIntensity = enabled and not IslandGlass.Paused, tonumber(Settings["Window Blur Intensity"]) or 1.0 end end end
	syncBlur() task.delay(0.1, syncBlur)
	if not MainWindow.SetLiquidGlass then pcall(function() local main = UIBuilder.FindWindowRoot() if main and (main:IsA("Frame") or main:IsA("CanvasGroup")) then main.BackgroundTransparency = enabled and (tonumber(Settings["Window Glass Transparency"]) or 0.58) or (Settings["Window Transparent"] and 0.25 or 0) end end) end
end
function UIBuilder.ApplyWindowGlassTransparency(val)
	local alpha = math.clamp(tonumber(val) or 0.58, 0.2, 0.88) if not MainWindow then return end
	if MainWindow.SetLiquidGlassTransparency then pcall(MainWindow.SetLiquidGlassTransparency, MainWindow, alpha) else pcall(function() local main = UIBuilder.FindWindowRoot() if main and (main:IsA("Frame") or main:IsA("CanvasGroup")) then main.BackgroundTransparency = alpha end end) end
end
function UIBuilder.SetWindowBlurIntensity(val)
	local intensity = math.clamp(tonumber(val) or 1.0, 0, 1)
	for _, eff in ipairs(Lighting:GetChildren()) do if eff:IsA("DepthOfFieldEffect") and eff.Name ~= "HoangLongIslandDoF" then eff.NearIntensity, eff.Enabled = intensity, (Settings["Window Liquid Glass"] == true) and not IslandGlass.Paused end end
end
function UIBuilder.ApplyWindowTransparent(state)
	if not MainWindow then return end
	if MainWindow.ToggleTransparency then pcall(MainWindow.ToggleTransparency, MainWindow, state == true) else pcall(function() local main = UIBuilder.FindWindowRoot() if main and (main:IsA("Frame") or main:IsA("CanvasGroup")) then main.BackgroundTransparency = state and 0.35 or 0 end end) end
end
local function ClearButtonPool(pool) for i = #pool, 1, -1 do if pool[i] and pool[i].Button and pool[i].Button.Destroy then pcall(pool[i].Button.Destroy, pool[i].Button) end pool[i] = nil end end

function UIBuilder.RefreshHopTab(tabEntry, allowCrossSea)
	if not tabEntry or tabEntry.Busy then return end
	if tabEntry.RefreshedAt and tick() - tabEntry.RefreshedAt < 4 then Utils.Notify("Refresh", "Doi vai giay roi bam lai", 3) return end
	tabEntry.Busy, tabEntry.RefreshedAt = true, tick()
	local ok, runErr = pcall(function()
		local t0 = tick()
		local servers, err = ApiClient.GetServers(tabEntry.Api, allowCrossSea)
		local pool = Hopper.Pool[tabEntry.Title] or {} Hopper.Pool[tabEntry.Title] = pool
		if not servers then
			ClearButtonPool(pool)
			if tabEntry.SummaryPara and type(tabEntry.SummaryPara.SetDesc) == "function" then pcall(tabEntry.SummaryPara.SetDesc, tabEntry.SummaryPara, "Loi API: " .. ApiClient.Why(err)) end
			Utils.Notify("Refresh " .. tabEntry.Title, ApiClient.Why(err), 7) return
		end
		local filtered = {}
		for _, srv in ipairs(servers) do if not (Settings["Exclude Full Servers"] == true and srv.Players >= srv.Max) then table.insert(filtered, srv) end end
		local showCount = math.min(#filtered, math.clamp(tonumber(Settings["Max Display Servers"]) or 500, 10, 500))
		if not ((#pool == 0) or (pool[1] and pool[1].Button and pool[1].Button.ElementFrame and pool[1].Button.SetTitle and pool[1].Button.SetDesc)) then ClearButtonPool(pool) end
		for i = 1, showCount do
			local srv = filtered[i]
			local isFull = srv.Players >= srv.Max
			local playerStr = isFull and string.format("<font color='rgb(255,80,80)'>%d/%d nguoi (day)</font>", srv.Players, srv.Max) or string.format("%d/%d nguoi", srv.Players, srv.Max)
			local seaTag = srv.Sea > 0 and ("  |  Sea " .. srv.Sea) or ""
			local titleStr = "#" .. i .. "  " .. (srv.Detail or tabEntry.Title) .. (isFull and "  [DAY]" or "")
			local descStr = "Co tu: " .. Utils.FormatAge(srv.Age) .. " truoc  |  Bao gan nhat: " .. Utils.FormatAge(srv.Seen) .. " truoc\n" .. playerStr .. seaTag
			local clickFn = function() Hopper.Join(srv, true) end
			local btnData = pool[i]
			if btnData and btnData.Button and btnData.Button.ElementFrame and btnData.Button.SetTitle and btnData.Button.SetDesc then
				btnData.OnClick = clickFn
				if btnData.LastTitle ~= titleStr then btnData.LastTitle = titleStr pcall(btnData.Button.SetTitle, btnData.Button, titleStr) end
				if btnData.LastDesc ~= descStr then btnData.LastDesc = descStr pcall(btnData.Button.SetDesc, btnData.Button, descStr) end
				if not btnData.Button.ElementFrame.Visible then btnData.Button.ElementFrame.Visible = true end
			else
				local newData = { OnClick = clickFn, LastTitle = titleStr, LastDesc = descStr }
				local okBtn, btnObj = pcall(function() return tabEntry.Tab:Button({ Title = titleStr, Desc = descStr, Callback = function() if newData.OnClick then newData.OnClick() end end }) end)
				if okBtn and btnObj then newData.Button = btnObj pool[i] = newData end
				if i % 15 == 0 then task.wait() end
			end
		end
		for i = showCount + 1, #pool do if pool[i] and pool[i].Button and pool[i].Button.ElementFrame and pool[i].Button.ElementFrame.Visible then pool[i].Button.ElementFrame.Visible = false end end
		if tabEntry.SummaryPara and type(tabEntry.SummaryPara.SetDesc) == "function" then
			pcall(tabEntry.SummaryPara.SetDesc, tabEntry.SummaryPara, #servers == 0 and "Chua co server nao." or string.format("%s | Hien thi: %d/%d server (%.1fs)", Utils.GetSeaName(Utils.GetSea()), showCount, #servers, tick() - t0))
		end
		if #servers == 0 then Utils.Notify("Refresh " .. tabEntry.Title, "Chua co server nao, thu lai sau 30s", 6)
		else Utils.Notify("Refresh " .. tabEntry.Title, string.format("%d server (%.1fs), bam vao server de vao", showCount, tick() - t0), 6) end
	end)
	tabEntry.Busy = false
	if not ok then Utils.Notify("Loi Refresh " .. tabEntry.Title, tostring(runErr), 4) end
end

function UIBuilder.Build()
	WindUI = LoadWindUI()
	if type(WindUI.Themes) == "table" then
		local validThemes = {} for k in pairs(WindUI.Themes) do if type(k) == "string" then table.insert(validThemes, k) end end
		if #validThemes > 0 then table.sort(validThemes) Config.Themes = validThemes if not table.find(validThemes, Settings["Window Theme"]) then Settings["Window Theme"] = table.find(validThemes, "Dark") and "Dark" or validThemes[1] end end
	end
	local okWin, winObj = pcall(function()
		return WindUI:CreateWindow({
			Title = "HoangeLong Hop <font color='rgb(250,204,21)'>PREMIUM</font>",
			Icon = Config.MenuIcon, IconThemed = true, IconSize = 34,
			Author = "Finder API  |  " .. Utils.GetSeaName(Utils.GetSea()) .. "  |  Liquid Glass",
			Folder = Config.ConfigFolder, Size = UDim2.fromOffset(590, 490),
			Transparent = Settings["Window Transparent"] ~= false, LiquidGlass = Settings["Window Liquid Glass"] ~= false,
			LiquidGlassTransparency = tonumber(Settings["Window Glass Transparency"]) or 0.58, LiquidGlassTint = Color3.fromRGB(22, 26, 38),
			Theme = Settings["Window Theme"] or "Dark", NewElements = true, Topbar = { Height = 52, ButtonsType = "Mac" },
			User = { Enabled = true, Anonymous = false }, SideBarWidth = 205, ScrollBarEnabled = true, Resizable = true,
			ToggleKey = Enum.KeyCode[Settings["Toggle Key"] or "RightControl"] or Enum.KeyCode.RightControl,
		})
	end)
	if not okWin or not winObj then error("[HoangLong Hub] Khong the tao cua so WindUI.") end
	MainWindow = winObj
	task.defer(function() UIBuilder.ApplyWindowScale(Settings["UI Scale"] or 1.0) UIBuilder.ApplyWindowGlass(Settings["Window Liquid Glass"] ~= false) UIBuilder.SetWindowBlurIntensity(Settings["Window Blur Intensity"] or 1.0) end)
	if MainWindow.Tag then pcall(MainWindow.Tag, MainWindow, { Title = Utils.GetSeaName(Utils.GetSea()) .. " | " .. Config.Version, Icon = "sparkles", Color = "Primary" }) end

	local syncing = false
	local function registerSynced(key, obj) if obj then UIBuilder.SyncedControls[key] = UIBuilder.SyncedControls[key] or {} table.insert(UIBuilder.SyncedControls[key], obj) end end
	local function syncValue(key, sourceObj, val)
		if syncing then return end syncing = true
		if UIBuilder.SyncedControls[key] then for _, obj in ipairs(UIBuilder.SyncedControls[key]) do if obj ~= sourceObj and obj.Set then pcall(obj.Set, obj, val) end end end
		syncing = false
	end
	local function addDropdown(tab, title, desc, values, onChanged)
		local dd
		pcall(function() dd = tab:Dropdown({ Title = title, Desc = desc, Values = values, Value = Settings[title] or values[1], Callback = function(val)
			if syncing then return end local real = type(val) == "table" and (val.Title or val.Value or val[1]) or val
			if Settings[title] ~= real then Storage.Save(title, real) end syncValue(title, dd, real) if onChanged then pcall(onChanged, real) end
		end }) end)
		registerSynced(title, dd) return dd
	end
	local function addToggle(tab, title, desc, onChanged, checkSeaFeature)
		local tg
		pcall(function() tg = tab:Toggle({ Title = title, Desc = desc, Value = Settings[title] == true, Callback = function(state)
			if syncing then return end local realState = state == true
			if realState and checkSeaFeature then
				local reqSea, featLabel = Utils.GetFeatureRequiredSea(title) local currentSea = Utils.GetSea()
				if reqSea > 0 and currentSea > 0 and reqSea ~= currentSea and Settings["Warn Different Sea"] ~= false then
					Utils.ShowSeaWarning(reqSea, featLabel, function() SeaConfirmedFeatures[title] = true Storage.Save(title, true) syncValue(title, tg, true) if onChanged then pcall(onChanged, true) end end,
					function() SeaConfirmedFeatures[title] = nil Storage.Save(title, false) syncing = true if tg and tg.Set then pcall(tg.Set, tg, false) end syncing = false syncValue(title, tg, false) end)
					return
				end
				SeaConfirmedFeatures[title] = true
			elseif not realState then SeaConfirmedFeatures[title] = nil end
			if Settings[title] ~= realState then Storage.Save(title, realState) end syncValue(title, tg, realState)
			if not realState and string.find(title, "[HOP]", 1, true) then Hopper.StopAutoHop() end
			if onChanged then pcall(onChanged, realState) end
		end }) end)
		registerSynced(title, tg) return tg
	end
	local function addSlider(tab, title, desc, minV, maxV, stepV, onChanged)
		local sl
		pcall(function() sl = tab:Slider({ Title = title, Desc = desc, Value = { Min = minV, Max = maxV, Default = tonumber(Settings[title]) or minV }, Step = stepV, Callback = function(val)
			if syncing then return end local raw = type(val) == "table" and (val.Value or val.Default or val[1]) or val
			local num = math.clamp(tonumber(raw) or minV, minV, maxV) if tonumber(Settings[title]) == num then return end
			Storage.Save(title, num) syncValue(title, sl, num) if onChanged then pcall(onChanged, num) end
		end }) end)
		registerSynced(title, sl) return sl
	end

	local genSec = MainWindow:Section({ Title = "General", Icon = "layout-grid", Opened = true })
	local infoTab = genSec:Tab({ Title = "Information", Icon = "info", ShowTabTitle = true })
	local tpTab = genSec:Tab({ Title = "Teleport & Joiner", Icon = "map-pin", ShowTabTitle = true })
	local farmTab = genSec:Tab({ Title = "Farming & Auto", Icon = "swords", ShowTabTitle = true })
	local settingsTab = genSec:Tab({ Title = "Settings", Icon = "sliders", ShowTabTitle = true })

	pcall(function()
		infoTab:Paragraph({ Title = "HoangeLong Hop Premium " .. Config.Version, Desc = "Sea hien tai: " .. Utils.GetSeaName(Utils.GetSea()) .. "  |  Finder Server Hop (moi nhat o tren, day o cuoi)" })
		infoTab:Paragraph({ Title = "Thong Tin Script Dev", Desc = "Script duoc phat trien boi:\n- HoangLong (@bonghoanhoxinh)\n- huydev (@huydev14)" })
		UIBuilder.FinderPara = infoTab:Paragraph({ Title = "Trang Thai Finder", Desc = ApiClient.ReportText(), Buttons = {{ Title = "Copy JobId Hien Tai", Icon = "copy", Variant = "Primary", Callback = function() if Utils.CopyToClipboard(game.JobId) then Utils.Notify("Copy JobId", "Da sao chep: " .. game.JobId, 3) end end }} })
		UIBuilder.EventStatusPara = infoTab:Paragraph({ Title = "Full Moon & Su Kien Server Nay", Desc = Scanner.EventStatusText() })
		UIBuilder.BossStatusPara = infoTab:Paragraph({ Title = "Trang Thai Boss Server Nay", Desc = Scanner.BossStatusText() })
	end)

	local customJobInput = ""
	pcall(function()
		tpTab:Input({ Title = "Join Server Bang JobId", Desc = "Dan JobId bat ky vao day", Placeholder = "Nhap JobId...", Callback = function(val) customJobInput = tostring(val or ""):gsub("%s+", "") end })
		tpTab:Button({ Title = "Join JobId Da Nhap", Desc = "Vao thang JobId da dan", Icon = "log-in", Callback = function() if customJobInput == "" then Utils.Notify("Loi", "Vui long nhap JobId truoc", 3) return end Hopper.Teleport(customJobInput) end })
		tpTab:Button({ Title = "Random Server Hop (Roblox)", Desc = "Chuyen server ngau nhien cung Sea", Icon = "shuffle", Callback = function() task.spawn(Hopper.RandomServerHop) end })
		tpTab:Button({ Title = "Rejoin Server Hien Tai", Desc = "Ket noi lai server dang choi", Icon = "rotate-cw", Callback = function() Hopper.Rejoin() end })
		tpTab:Section({ Title = "Di Chuyen Giua Cac Sea" })
		for _, tr in ipairs(Config.Travels) do tpTab:Button({ Title = tr.Title, Desc = tr.Desc, Icon = "compass", Callback = function() Utils.TravelToSea(tr.Sea) end }) end
	end)

	addDropdown(farmTab, "Select Tool", "Vu khi su dung de danh Boss", Config.ToolTypes)
	addDropdown(farmTab, "Attack Mode", "Normal | Fast (giong hien tai) | Super Fast (cuc nhanh)", Config.AttackModes)
	addDropdown(farmTab, "Select Boss", "Boss muc tieu de danh hoac Auto Hop", Config.SelectableBosses, function(bossName)
		SeaConfirmedFeatures["Auto Kill Boss"], SeaConfirmedFeatures["Auto Kill Boss [HOP]"] = nil, nil
		local reqSea, currentSea = Config.BossSea[bossName] or 0, Utils.GetSea()
		if (Settings["Auto Kill Boss"] or Settings["Auto Kill Boss [HOP]"]) and reqSea > 0 and currentSea > 0 and reqSea ~= currentSea then
			Utils.ShowSeaWarning(reqSea, bossName, function() SeaConfirmedFeatures["Auto Kill Boss"], SeaConfirmedFeatures["Auto Kill Boss [HOP]"] = true, true end)
		end
	end)
	pcall(function() farmTab:Section({ Title = "Cau Hinh Bay (Tween Speed)" }) end)
	addSlider(farmTab, "Tween Speed", "Toc do bay Tween (Mac dinh: 200)", 50, 500, 10, function(val) Config.TweenSpeed = val end)
	addToggle(farmTab, "Use Entrance Portal", "Dung cong dich chuyen dao khi bay xa", function(state) Config.UseEntrancePortal = state end)
	addToggle(farmTab, "Walk On Water", "Dung & di bo tren mat nuoc khong bi chet", function(state) if state then Movement.StartWaterWalk() else Movement.StopWaterWalk() end end)
	pcall(function() farmTab:Section({ Title = "Auto Boss" }) end)
	addToggle(farmTab, "Auto Kill Boss", "Tu dong bay toi va danh Boss da chon", function(state) if not state then Movement.CancelTween() DynamicIsland.SetStatus("San sang", "Da tat Auto Kill Boss", "idle") end end, true)
	addToggle(farmTab, "Auto Kill Boss [HOP]", "Khong co Boss thi tu hop sang server co Boss", nil, true)
	addToggle(farmTab, "Auto Elite Hunter", "Tu dong san Elite Hunter trong server [Sea 3]", function(state) if not state then Movement.CancelTween() end end, true)
	addToggle(farmTab, "Stop when have legendary items", "Dung Auto Hop khi dang giu vat pham hiem")
	addToggle(farmTab, "Auto Buy Legendary Sword", "Hop thong minh mua du 3 thanh kiem huyen thoai [Sea 2]", function(state) Automation.CheckedSwordServers[game.JobId] = nil if not state and not Settings["Auto True Triple Katana"] then Hopper.StopAutoHop() DynamicIsland.SetStatus("San sang", "Da tat Auto Buy Legendary Sword", "idle") end end, true)
	pcall(function() farmTab:Section({ Title = "Blox Fruit" }) end)
	addToggle(farmTab, "Auto Collect Fruit", "Tu bay toi nhat Fruit va tu dung khi het", function(state) if not state then Automation.StopFruitState("Da tat Auto Collect Fruit") end end)
	addToggle(farmTab, "Auto Store Fruit", "Tu dong cat Fruit vao kho")
	addToggle(farmTab, "Auto Collect Fruit [HOP]", "Hop tim server co Fruit", function(state) if not state and not Settings["Auto Collect Fruit"] then Automation.StopFruitState("Da tat Auto Collect Fruit [HOP]") end end)
	pcall(function() farmTab:Section({ Title = "Items & Race (Sea 2 / Sea 3)" }) end)
	addToggle(farmTab, "Auto Yama", "Farm du 30 Elite va rut kiem Yama tai thac Hydra [Sea 3]", function(state) if not state then Movement.CancelTween() end end, true)
	addToggle(farmTab, "Auto Yama [HOP]", "Hop tim Elite Hunter de lay Yama nhanh [Sea 3]", nil, true)
	addToggle(farmTab, "Auto Tushita", "Mo cua Tushita (Holy Torch) va danh Longma [Sea 3]", function(state) if not state then Movement.CancelTween() end end, true)
	addToggle(farmTab, "Auto Tushita [HOP]", "Hop tim rip_indra de mo cua Tushita [Sea 3]", nil, true)
	addToggle(farmTab, "Auto True Triple Katana", "Hop mua du 3 kiem, kiem tra Mastery va mua TTK [Sea 2]", function(state) Automation.CheckedSwordServers[game.JobId] = nil if not state then Movement.CancelTween() if not Settings["Auto Buy Legendary Sword"] then Hopper.StopAutoHop() end DynamicIsland.SetStatus("San sang", "Da tat Auto TTK", "idle") end end, true)
	addToggle(farmTab, "Auto Ghoul", "Hop Cursed Captain lay Hellfire Torch doi toc Ghoul [Sea 2]", function(state) if not state then Movement.CancelTween() end end, true)

	pcall(function() settingsTab:Section({ Title = "Auto Bat Toc V3/V4, Haki & Anti-AFK" }) end)
	addToggle(settingsTab, "Auto Bat Toc V3", "Tu dong kich hoat ky nang Toc V3 (ActivateAbility) khi hoi chieu")
	addToggle(settingsTab, "Auto Bat Toc V4", "Tu dong hoa hinh Toc V4 (Awakening) khi day thanh nang luong")
	
	addToggle(settingsTab, "Auto Bat Haki Vu Trang", "Tu dong bat Haki Vu Trang (Buso) khi nhan vat chua co")
	addToggle(settingsTab, "Anti AFK", "Chong bi kick AFK 20 phut khi treo may cho Full Moon / Boss")

	pcall(function() settingsTab:Section({ Title = "Nut Bat / Tat Menu & Dien Thoai" }) end)
	addToggle(settingsTab, "Mobile Toggle Button", "Hien nut tron MENU noi tren man hinh", function(state) MobileToggle.SetVisible(state) end)
	addDropdown(settingsTab, "Toggle Key", "Phim tat an / hien Menu tren PC", Config.ToggleKeys, function(keyName) local kc = Enum.KeyCode[keyName] if kc and MainWindow.SetToggleKey then pcall(MainWindow.SetToggleKey, MainWindow, kc) end end)
	pcall(function() settingsTab:Section({ Title = "Dieu Chinh WindUI (Liquid Glass)" }) end)
	addDropdown(settingsTab, "Window Theme", "Doi bang mau giao dien Hub", Config.Themes, function(theme)
		if WindUI.SetTheme then pcall(WindUI.SetTheme, WindUI, theme) end
		if Settings["Window Liquid Glass"] then task.defer(function() UIBuilder.ApplyWindowGlass(false) UIBuilder.ApplyWindowGlass(true) end) end
	end)
	addToggle(settingsTab, "Window Liquid Glass", "Bat / tat hieu ung kinh mo Liquid Glass", function(state) UIBuilder.ApplyWindowGlass(state) end)
	addSlider(settingsTab, "Window Glass Transparency", "Do trong suot cua nen kinh WindUI", 0.2, 0.88, 0.02, function(val) UIBuilder.ApplyWindowGlassTransparency(val) end)
	addSlider(settingsTab, "Window Blur Intensity", "Cuong do lam mo nen cua kinh WindUI", 0, 1, 0.05, function(val) UIBuilder.SetWindowBlurIntensity(val) end)
	addToggle(settingsTab, "Window Transparent", "Bat / tat do trong suot nen cua so", function(state) UIBuilder.ApplyWindowTransparent(state) end)
	addSlider(settingsTab, "UI Scale", "Phong to / thu nho kich thuoc cua so WindUI", 0.7, 1.3, 0.05, function(val) UIBuilder.ApplyWindowScale(val) end)
	pcall(function() settingsTab:Section({ Title = "Dieu Chinh Dynamic Island (iPhone Glass)" }) end)
	addToggle(settingsTab, "Dynamic Island", "Bat / tat thanh trang thai phia tren", function(state) DynamicIsland.SetVisible(state) end)
	addToggle(settingsTab, "Island Liquid Blur", "Hieu ung blur kinh mo thoi gian thuc", function(state) IslandGlass.SetEnabled(state) end)
	addSlider(settingsTab, "Island Blur Intensity", "Cuong do lam mo nen phia sau Island", 0, 1, 0.05, function(val) IslandGlass.SetIntensity(val) end)
	addSlider(settingsTab, "Island Transparency", "Do trong suot cua Dynamic Island", 0.1, 0.9, 0.02, function(val) DynamicIsland.SetTransparency(val) end)
	addSlider(settingsTab, "Island Scale", "Dieu chinh kich thuoc Dynamic Island", 0.75, 1.35, 0.05, function(val) DynamicIsland.SetScale(val) end)
	pcall(function() settingsTab:Section({ Title = "Fix Lag & Toi Uu FPS" }) end)
	addDropdown(settingsTab, "Fix Lag Level", "Chon muc (Nhe / Trung Binh / Manh / Cuc Manh)", Config.FixLagLevels, function(level) if Settings["Fix Lag"] then task.spawn(FixLag.Apply, level) end end)
	addToggle(settingsTab, "Fix Lag", "Bat / tat giam lag (Mac dinh: Tat, tu luu khi bat)", function(state) if state then task.spawn(FixLag.Apply, Settings["Fix Lag Level"] or "Fix Lag Nhe") else task.spawn(FixLag.Restore) end end)
	pcall(function() settingsTab:Section({ Title = "Loc Server, Di Chuyen & API" }) end)
	addSlider(settingsTab, "Tween Speed", "Toc do bay Tween (Mac dinh: 200)", 50, 500, 10, function(val) Config.TweenSpeed = val end)
	pcall(function() settingsTab:Button({ Title = "Reset Tween Speed (Mac Dinh 200)", Desc = "Dua Tween Speed ve mac dinh 200", Icon = "rotate-ccw", Callback = function() Config.TweenSpeed = 200 UIBuilder.SetSettingAndSync("Tween Speed", 200) Utils.Notify("Tween Speed", "Da reset ve mac dinh 200.", 3) end }) end)
	addToggle(settingsTab, "Walk On Water", "Bat / tat dung & di tren mat nuoc", function(state) if state then Movement.StartWaterWalk() else Movement.StopWaterWalk() end end)
	addDropdown(settingsTab, "Attack Mode", "Chon toc do danh (Normal / Fast / Super Fast)", Config.AttackModes)
	addSlider(settingsTab, "Attack Range", "Tam danh Attack", 60, 180, 10, function(val) Config.AttackRange = val end)
	addSlider(settingsTab, "Max Display Servers", "So server toi da hien thi trong moi tab Hop", 50, 500, 25, function(val) Config.MaxDisplayServers = val end)
	addToggle(settingsTab, "Exclude Full Servers", "An server day khoi danh sach")
	addToggle(settingsTab, "Warn Different Sea", "Canh bao truoc khi mo tab Sea khac")
	addToggle(settingsTab, "Copy Mode", "Bam vao nut server de Copy JobId")
	addToggle(settingsTab, "Auto Execute Script", "Tu chay lai script sau khi chuyen server")

	pcall(function()
		settingsTab:Button({ Title = "Dung Auto Hop Ngay", Desc = "Ngat ngay tien trinh Auto Hop dang chay", Icon = "square", Callback = function()
			Hopper.StopAutoHop()
			for _, hopKey in ipairs({ "Auto Kill Boss [HOP]", "Auto Collect Fruit [HOP]", "Auto Tushita [HOP]", "Auto Yama [HOP]", "Auto Buy Legendary Sword", "Auto True Triple Katana" }) do if Settings[hopKey] then UIBuilder.SetSettingAndSync(hopKey, false) end end
			DynamicIsland.SetStatus("Da dung Hop", "San sang", "idle") Utils.Notify("Hop Server", "Da dung tien trinh Auto Hop.", 3)
		end })
		settingsTab:Button({ Title = "Fix Mo & Khoa Man Hinh", Desc = "Xoa trang thai mo va hop thoai loi Teleport Roblox", Icon = "eye", Callback = function() Utils.DismissRobloxError() IslandGlass.SetPaused(false) Utils.Notify("Fix Blur", "Da lam sach man hinh.", 3) end })
		settingsTab:Button({ Title = "Xoa Blacklist & Reset Tried", Desc = "Lam moi danh sach server da tung vao de Hop lai tu dau", Icon = "trash-2", Callback = function() Storage.ClearBlacklist() table.clear(ApiClient.Tried) Utils.Notify("Blacklist", "Da xoa toan bo Blacklist JobId.", 3) end })
	end)

	local hopSec = MainWindow:Section({ Title = "Hop Server [API]", Icon = "server", Opened = true })
	for _, entry in ipairs(Config.HopTabs) do
		local reqSea = Config.ApiSea[entry.Api] or 0
		local okTab, tab = pcall(function() return hopSec:Tab({ Title = entry.Title .. (reqSea > 0 and (" [S" .. reqSea .. "]") or ""), Icon = entry.Icon or "server", ShowTabTitle = true }) end)
		if okTab and tab then
			entry.Tab, Hopper.Pool[entry.Title] = tab, {}
			pcall(function()
				tab:Button({ Title = "Refresh List", Desc = "Tim server " .. entry.Title .. " (server moi nhat o tren, server day o cuoi)", Icon = "refresh-cw", Callback = function()
					local currentSea = Utils.GetSea()
					if reqSea > 0 and currentSea > 0 and reqSea ~= currentSea then Utils.ShowSeaWarning(reqSea, "Tim server " .. entry.Title, function() task.spawn(UIBuilder.RefreshHopTab, entry, true) end)
					else task.spawn(UIBuilder.RefreshHopTab, entry, false) end
				end })
				tab:Button({ Title = "Auto Hop (" .. entry.Title .. ")", Desc = "Tu dong hop sang server " .. entry.Title .. " giong 100% logic chuan", Icon = "zap", Callback = function()
					local currentSea = Utils.GetSea()
					if reqSea > 0 and currentSea > 0 and reqSea ~= currentSea then Utils.ShowSeaWarning(reqSea, "Auto Hop " .. entry.Title, function() Hopper.StartManualHop(entry.Api, entry.Title, true) end)
					else Hopper.StartManualHop(entry.Api, entry.Title, false) end
				end })
				tab:Button({ Title = "Dung Auto Hop", Desc = "Ngat ngay Auto Hop dang chay", Icon = "square", Callback = function()
					Hopper.StopAutoHop()
					DynamicIsland.SetStatus("Da dung Hop", "San sang", "idle")
					Utils.Notify("Hop Server", "Da dung Auto Hop.", 3)
				end })
				entry.SummaryPara = tab:Paragraph({ Title = "Danh Sach Server (" .. entry.Title .. ")", Desc = "Bam 'Refresh List' de tai danh sach server cung Sea." })
			end)
		end
	end
	if MainWindow.SelectTab then pcall(MainWindow.SelectTab, MainWindow, 1) end
end

getgenv().HoangLongHubStop = function()
	Config.Running = false
	if FixLag and FixLag.Disconnect then FixLag.Disconnect() end
	if Hopper and Hopper.StopAutoHop then Hopper.StopAutoHop() end
	if Utils and Utils.CloseConfirmModal then Utils.CloseConfirmModal() end
	for _, conn in ipairs(GlobalConnections) do pcall(conn.Disconnect, conn) end
	table.clear(GlobalConnections)
	if Movement and Movement.StopWaterWalk then Movement.StopWaterWalk() end
	if Movement and Movement.CancelTween then Movement.CancelTween() end
	if MobileToggle and MobileToggle.Destroy then MobileToggle.Destroy() end
	if DynamicIsland and DynamicIsland.Destroy then DynamicIsland.Destroy() end
	if MainWindow then pcall(MainWindow.Destroy, MainWindow) MainWindow = nil end
end

Storage.Load()
Utils.JoinTeam()
Inventory.Init()
Combat.Setup()
if Settings["Walk On Water"] ~= false then Movement.StartWaterWalk() end
DynamicIsland.Create()
DynamicIsland.SetVisible(Settings["Dynamic Island"] ~= false)
MobileToggle.Create()

pcall(function()
	local map, stash = Workspace:FindFirstChild("Map"), ReplicatedStorage:FindFirstChild("MapStash")
	if map and stash and not map:FindFirstChild("Temple of Time") and stash:FindFirstChild("Temple of Time") then stash["Temple of Time"].Parent = map end
end)

UIBuilder.Build()
if Settings["Fix Lag"] == true then task.spawn(FixLag.Apply, Settings["Fix Lag Level"] or "Fix Lag Nhe") end

local function SpawnLoop(fn, interval)
	if type(fn) ~= "function" then return end
	task.spawn(function()
		while Config.Running do
			local ok, err = pcall(fn)
			if not ok then warn("[HoangLong Hub Loop]", err) end
			task.wait(interval)
		end
	end)
end

SpawnLoop(Automation.FruitStep, 0.35)
SpawnLoop(Automation.BossStep, 0.5)
SpawnLoop(Automation.EliteStep, 0.5)
SpawnLoop(Automation.YamaStep, 0.5)
SpawnLoop(Automation.GhoulStep, 0.5)
SpawnLoop(Automation.TushitaStep, 0.5)
SpawnLoop(Automation.TripleKatanaStep, 0.5)
SpawnLoop(Automation.LegendarySwordStep, 0.5)
SpawnLoop(Automation.RaceStep, 0.5)
table.insert(GlobalConnections, RunService.Heartbeat:Connect(function()
	if Config.Running then pcall(Combat.Attack) end
end))
SpawnLoop(Movement.Release, 0.5)

local lastFinderDesc, lastEventDesc, lastBossDesc = nil, nil, nil
SpawnLoop(function()
	if UIBuilder and UIBuilder.FinderPara and UIBuilder.FinderPara.SetDesc and ApiClient and ApiClient.ReportText then
		local txt = ApiClient.ReportText()
		if txt ~= lastFinderDesc then lastFinderDesc = txt pcall(UIBuilder.FinderPara.SetDesc, UIBuilder.FinderPara, txt) end
	end
	if UIBuilder and Scanner and Scanner.CollectAliveBossMap then
		local aliveMap = Scanner.CollectAliveBossMap()
		if UIBuilder.EventStatusPara and UIBuilder.EventStatusPara.SetDesc and Scanner.EventStatusText then
			local evTxt = Scanner.EventStatusText(aliveMap)
			if evTxt ~= lastEventDesc then lastEventDesc = evTxt pcall(UIBuilder.EventStatusPara.SetDesc, UIBuilder.EventStatusPara, evTxt) end
		end
		if UIBuilder.BossStatusPara and UIBuilder.BossStatusPara.SetDesc and Scanner.BossStatusText then
			local bossTxt = Scanner.BossStatusText(aliveMap)
			if bossTxt ~= lastBossDesc then lastBossDesc = bossTxt pcall(UIBuilder.BossStatusPara.SetDesc, UIBuilder.BossStatusPara, bossTxt) end
		end
	end
end, 1.5)

task.delay(2, function() SpawnLoop(ApiClient.Report, 5) end)

DynamicIsland.SetStatus("HoangLong Hop", "API san sang (" .. Utils.GetSeaName(Utils.GetSea()) .. ")", "idle")
Utils.Notify("HoangLong Hop", "Khoi dong thanh cong tai " .. Utils.GetSeaName(Utils.GetSea()) .. ". Cham nut MENU ben trai de an/hien.", 5)
