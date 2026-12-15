local Players: Players = game:GetService("Players")
local TweenService: TweenService = game:GetService("TweenService")
local RunService: RunService = game:GetService("RunService")
local UserInputService: UserInputService = game:GetService("UserInputService")
local CoreGui: CoreGui = game:GetService("CoreGui")
local InsertService: InsertService = game:GetService("InsertService")
local HttpService: HttpService = game:GetService("HttpService")
local TextService: TextService = game:GetService("TextService")
local Lighting: Lighting = game:GetService("Lighting")

local QHuyHubSettings = {
    Logo = "rbxassetid://87767314029312",
    Glow = "rbxassetid://127417757716538",
    Topo = "rbxassetid://131358528667987",
    DevicePath = "QHuyHub/Device.json",
    ThemePath = "QHuyHub/Theme.json",
    Size = Vector2.new(960, 660),
    Accent = Color3.fromRGB(235, 40, 40),
    AccentDeep = Color3.fromRGB(95, 9, 11),
    Surface = Color3.fromRGB(17, 17, 20),
    Black = Color3.fromRGB(6, 6, 7),
    White = Color3.fromRGB(250, 250, 250),
    Muted = Color3.fromRGB(165, 165, 172),
    FrontSign = -1,
    SideSign = 1,
    NoGethui = false,
    Folder = "QHuyHub",
    ToggleKey = Enum.KeyCode.RightControl,
    Icons = {
        ["swords"] = "rbxassetid://121269994906309",
        ["zap"] = "rbxassetid://92903770725027",
        ["eye"] = "rbxassetid://127610307163102",
        ["server"] = "rbxassetid://76014017390530",
        ["save"] = "rbxassetid://85647365869803",
        ["settings"] = "rbxassetid://137160583372151",
        ["message-circle"] = "rbxassetid://140396679292419",
        ["sliders-horizontal"] = "rbxassetid://106956847098135",
        ["crosshair"] = "rbxassetid://96540695322546",
        ["crown"] = "rbxassetid://115037727318634",
        ["globe"] = "rbxassetid://71756905856178",
        ["tag"] = "rbxassetid://92979743806353",
        ["arrow-left"] = "rbxassetid://107407814139868",
        ["chevron-right"] = "rbxassetid://122935920580153",
        ["user"] = "rbxassetid://111882894665866",
    },
    Fonts = {
        Heavy = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy),
        Bold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
        Medium = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
    },
    Poses = {
        Home = { Yaw = 28, Pitch = 4, Distance = 3.05, Fov = 17, Lift = 0.07, Shift = 0 },
        Page = { Yaw = 28, Pitch = 10, Distance = 3, Fov = 17, Lift = 0, Shift = 0 },
        About = { Yaw = 84, Pitch = 3, Distance = 2.4, Fov = 17, Lift = 0, Shift = -130 },
        Intro = { Yaw = 90, Pitch = 2, Distance = 2.5, Fov = 17, Lift = 0.02, Shift = 0 },
        IntroNear = { Yaw = 90, Pitch = 3, Distance = 2.2, Fov = 17, Lift = 0.02, Shift = 0 },
    },
    IntroWipe = 2.8,
    IntroHold = 0.9,
    IntroReveal = 2,
    Dim = { Home = 1, Page = 0.72, Tab = 0.36, About = 0.86, Settings = 0.40, Search = 0.40 },
    Scale = 0.8,
    GhostY = 186,
    BadgeTilt = 29,
    BadgeSpin = 90,
    CarParts = {
        { Name = "Carbon1", Mesh = "rbxassetid://96885118544362", Size = Vector3.new(5.1137, 1.0817, 2.0712), Position = Vector3.new(0.0452, 0.5830, -0.0000) },
        { Name = "Cover1", Mesh = "rbxassetid://128815395666130", Size = Vector3.new(3.6145, 0.5400, 2.0300), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Dash1", Mesh = "rbxassetid://111741507523362", Size = Vector3.new(0.0120, 0.0420, 1.0013), Position = Vector3.new(-0.9500, 0.8150, 0.0000) },
        { Name = "Glass1", Mesh = "rbxassetid://116142228796539", Size = Vector3.new(3.7597, 0.6063, 1.5593), Position = Vector3.new(-0.0500, 0.7912, 0.0000) },
        { Name = "GlossBlack1", Mesh = "rbxassetid://82937876311316", Size = Vector3.new(4.3215, 0.9579, 2.0071), Position = Vector3.new(0.3758, 0.5739, 0.0000) },
        { Name = "Glow1", Mesh = "rbxassetid://76291700910901", Size = Vector3.new(0.7128, 0.5886, 1.8855), Position = Vector3.new(-1.9336, 0.5589, -0.0000) },
        { Name = "Gun1", Mesh = "rbxassetid://78144924814802", Size = Vector3.new(3.6207, 0.6007, 1.9900), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Light1", Mesh = "rbxassetid://94558931971558", Size = Vector3.new(0.6913, 0.5621, 1.8365), Position = Vector3.new(-1.9250, 0.5478, -0.0000) },
        { Name = "Logo1", Mesh = "rbxassetid://85676145000940", Size = Vector3.new(0.1310, 0.0731, 0.1500), Position = Vector3.new(-2.2019, 0.6127, 0.0000) },
        { Name = "Paint1", Mesh = "rbxassetid://72456424034231", Size = Vector3.new(1.8256, 0.7764, 2.0420), Position = Vector3.new(1.5063, 0.5218, 0.0000) },
        { Name = "Paint2", Mesh = "rbxassetid://108194475163777", Size = Vector3.new(1.3975, 0.7281, 2.0420), Position = Vector3.new(-1.6946, 0.4548, 0.0000) },
        { Name = "Paint3", Mesh = "rbxassetid://70715501449707", Size = Vector3.new(1.6095, 0.7205, 2.0219), Position = Vector3.new(-0.1985, 0.4863, -0.0000) },
        { Name = "Tail1", Mesh = "rbxassetid://87090353621085", Size = Vector3.new(0.4425, 0.5206, 1.7966), Position = Vector3.new(2.2994, 0.6160, 0.0000) },
        { Name = "TailGlow1", Mesh = "rbxassetid://97875385361027", Size = Vector3.new(0.5050, 0.5831, 1.8586), Position = Vector3.new(2.2992, 0.6162, 0.0000) },
        { Name = "Text1", Mesh = "rbxassetid://123692243246315", Size = Vector3.new(0.0040, 0.0456, 0.1971), Position = Vector3.new(2.5040, 0.5263, -0.0015) },
        { Name = "Tire1", Mesh = "rbxassetid://75032771680899", Size = Vector3.new(3.7600, 0.7400, 2.0080), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Trim1", Mesh = "rbxassetid://104420356737513", Size = Vector3.new(4.6220, 1.0530, 2.0414), Position = Vector3.new(0.2910, 0.5235, 0.0000) },
    },
    TabTurn = 14,
    SlideTime = 1.05,
    SlideDrop = 34,
    Looks = {
        { Prefix = "TailGlow", Color = Color3.fromRGB(255, 30, 24), Transparency = 0.8 },
        { Prefix = "Glow", Color = Color3.fromRGB(255, 255, 255), Transparency = 0.82 },
        { Prefix = "Tail", Color = Color3.fromRGB(255, 46, 38), Transparency = 0 },
        { Prefix = "Light", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Dash", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Text", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
    },
    Presets = {
        { Name = "Crimson Carbon", Accent = Color3.fromRGB(235, 40, 40), AccentDeep = Color3.fromRGB(95, 9, 11), Surface = Color3.fromRGB(17, 17, 20), Black = Color3.fromRGB(6, 6, 7) },
        { Name = "Cyber Cyan", Accent = Color3.fromRGB(0, 212, 255), AccentDeep = Color3.fromRGB(8, 68, 98), Surface = Color3.fromRGB(12, 18, 25), Black = Color3.fromRGB(5, 7, 11) },
        { Name = "Phantom Violet", Accent = Color3.fromRGB(168, 78, 255), AccentDeep = Color3.fromRGB(62, 18, 110), Surface = Color3.fromRGB(17, 14, 24), Black = Color3.fromRGB(7, 5, 10) },
        { Name = "Emerald Toxic", Accent = Color3.fromRGB(24, 224, 132), AccentDeep = Color3.fromRGB(10, 82, 48), Surface = Color3.fromRGB(13, 20, 17), Black = Color3.fromRGB(5, 8, 7) },
        { Name = "Rose Quartz", Accent = Color3.fromRGB(255, 72, 148), AccentDeep = Color3.fromRGB(102, 18, 56), Surface = Color3.fromRGB(21, 15, 20), Black = Color3.fromRGB(8, 5, 8) },
        { Name = "Solar Gold", Accent = Color3.fromRGB(255, 186, 38), AccentDeep = Color3.fromRGB(106, 66, 10), Surface = Color3.fromRGB(21, 18, 13), Black = Color3.fromRGB(8, 7, 5) },
        { Name = "Arctic Ice", Accent = Color3.fromRGB(190, 218, 255), AccentDeep = Color3.fromRGB(48, 72, 110), Surface = Color3.fromRGB(16, 20, 28), Black = Color3.fromRGB(7, 9, 14) },
    },
}

local BuiltInDictionary = {
    ["Home"] = "Trang chủ",
    ["Tabs"] = "Chức năng",
    ["Studio"] = "Giao diện",
    ["About"] = "Thông tin",
    ["Search features..."] = "Tìm tính năng...",
    ["Explore Modules"] = "Mở Chức Năng",
    ["Theme Studio"] = "Chỉnh Giao Diện",
    ["QUICK ACCESS"] = "TRUY CẬP NHANH",
    ["ALL MODULES"] = "TẤT CẢ CHỨC NĂNG",
    ["THEME STUDIO"] = "XƯỞNG GIAO DIỆN",
    ["Save Theme"] = "Lưu Giao Diện",
    ["Reset"] = "Mặc Định",
    ["COLORS & PALETTE"] = "MÀU SẮC & BẢNG MÀU",
    ["GLASS & EFFECTS"] = "TRONG SUỐT & HIỆU ỨNG",
    ["3D CAR & STAGE"] = "XE 3D & SÂN KHẤU",
    ["SYSTEM & CONFIG"] = "HỆ THỐNG & CẤU HÌNH",
    ["Accent Color"] = "Màu chủ đạo",
    ["Secondary Glow"] = "Màu phụ / Gradient",
    ["Panel Surface"] = "Màu nền thẻ",
    ["Main Backdrop"] = "Màu nền chính",
    ["Main Transparency"] = "Độ trong suốt nền chính",
    ["Glass Opacity"] = "Độ trong suốt Panel/Card",
    ["Stage Darkness"] = "Độ tối phủ xe 3D",
    ["Border Glow"] = "Độ sáng viền kính",
    ["Ambient Glow & Topo"] = "Ánh sáng & Họa tiết",
    ["Corner Radius"] = "Độ bo góc UI",
    ["Lite Mode (Hide 3D Car)"] = "Chế độ nhẹ (Ẩn xe 3D)",
    ["Car Body Paint"] = "Màu sơn xe 3D",
    ["Sync Car Lights"] = "Đồng bộ đèn xe theo màu",
    ["Ghost Watermark"] = "Hiện chữ nền mờ",
    ["UI Scale"] = "Kích thước UI",
    ["Language"] = "Ngôn ngữ",
    ["Toggle UI Key"] = "Phím ẩn/hiện UI",
    ["Theme saved!"] = "Đã lưu giao diện!",
    ["Reset to default theme!"] = "Đã khôi phục mặc định!",
    ["Copied to clipboard!"] = "Đã sao chép!",
    ["None"] = "Không",
}

local QHuyHub = {}
local InstanceUtility = {}
local ThemeUtility = {}
local CardUtility = {}
local CarUtility = {}
local CameraUtility = {}
local PageUtility = {}
local TabUtility = {}
local ControlUtility = {}
local SectionUtility = {}
local WindowUtility = {}
local IntroUtility = {}
local DeviceUtility = {}
local LanguageUtility = { Dropdowns = setmetatable({}, { __mode = "k" }) }
local ConfigUtility = {}
local SearchUtility = {}
local StudioUtility = {}

--// Instance Utility
InstanceUtility.Junk = function()
    local Chars = {}
    for index = 1, math.random(8, 14) do
        Chars[index] = string.char(if math.random() < 0.5 then math.random(65, 90) else math.random(97, 122))
    end
    return table.concat(Chars)
end

InstanceUtility.Create = function(ClassName: string, Properties: { [string]: any }, Parent: Instance?)
    local Object = Instance.new(ClassName)
    for Name, Value in pairs(Properties) do
        Object[Name] = Value
    end
    if not Properties.Name or ClassName == "ScreenGui" then
        Object.Name = InstanceUtility.Junk()
    end
    Object.Parent = Parent
    return Object
end

InstanceUtility.Tween = function(Object: Instance, Time: number, Goal: { [string]: any })
    TweenService:Create(Object, TweenInfo.new(Time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), Goal):Play()
end

InstanceUtility.Slide = function(Object: Instance, Goal: { [string]: any })
    TweenService:Create(Object, TweenInfo.new(QHuyHubSettings.SlideTime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), Goal):Play()
end

InstanceUtility.Text = function(Parent: Instance, Text: string, Size: number, FontFace: Font, Color: Color3, Position: UDim2)
    return InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = Position,
        FontFace = FontFace,
        Text = Text,
        TextSize = Size,
        TextColor3 = Color,
        TextXAlignment = Enum.TextXAlignment.Left,
        RichText = true,
    }, Parent)
end

InstanceUtility.Icon = function(Parent: Instance, Name: string, Size: number, Position: UDim2, Color: Color3)
    return InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(Size, Size),
        Position = Position,
        Image = QHuyHubSettings.Icons[Name] or "",
        ImageColor3 = Color,
    }, Parent)
end

InstanceUtility.GetHost = function(NoGethui: boolean?)
    if not NoGethui and not QHuyHubSettings.NoGethui and typeof(gethui) == "function" then
        local ok, Host = pcall(gethui)
        if ok and Host then return Host end
    end
    local ok = pcall(function()
        return CoreGui.Name
    end)
    if ok then return CoreGui end
    return Players.LocalPlayer:WaitForChild("PlayerGui")
end

--// Theme Utility
ThemeUtility.Default = function()
    return {
        Preset = "Crimson Carbon",
        Accent = QHuyHubSettings.Accent,
        AccentDeep = QHuyHubSettings.AccentDeep,
        Surface = QHuyHubSettings.Surface,
        Black = QHuyHubSettings.Black,
        MainTransparency = 0.08,
        GlassTransparency = 0.16,
        StageDim = -1,
        StrokeOpacity = 0.78,
        GlowIntensity = 0.72,
        CornerRadius = 32,
        Scale = QHuyHubSettings.Scale,
        CarPaint = Color3.new(1, 1, 1),
        SyncCarLights = false,
        ShowGhost = true,
        ToggleKey = QHuyHubSettings.ToggleKey,
    }
end

ThemeUtility.Brighten = function(C: Color3, Amount: number)
    local h, s, v = C:ToHSV()
    return Color3.fromHSV(h, math.clamp(s * 0.85, 0, 1), math.clamp(v + Amount, 0, 1))
end

ThemeUtility.Init = function(Window: { [string]: any })
    Window.Theme = ThemeUtility.Default()
    Window.ThemeBindings = setmetatable({}, { __mode = "k" })
    Window.ThemeCallbacks = {}

    if isfile and readfile and isfile(QHuyHubSettings.ThemePath) then
        local ok, data = pcall(HttpService.JSONDecode, HttpService, readfile(QHuyHubSettings.ThemePath))
        if ok and type(data) == "table" then
            if data.Preset then Window.Theme.Preset = data.Preset end
            if data.Accent then Window.Theme.Accent = Color3.fromHex(data.Accent) end
            if data.AccentDeep then Window.Theme.AccentDeep = Color3.fromHex(data.AccentDeep) end
            if data.Surface then Window.Theme.Surface = Color3.fromHex(data.Surface) end
            if data.Black then Window.Theme.Black = Color3.fromHex(data.Black) end
            if type(data.MainTransparency) == "number" then Window.Theme.MainTransparency = math.clamp(data.MainTransparency, 0, 0.95) end
            if type(data.GlassTransparency) == "number" then Window.Theme.GlassTransparency = math.clamp(data.GlassTransparency, 0, 0.95) end
            if type(data.StageDim) == "number" then Window.Theme.StageDim = math.clamp(data.StageDim, -1, 1) end
            if type(data.StrokeOpacity) == "number" then Window.Theme.StrokeOpacity = math.clamp(data.StrokeOpacity, 0, 1) end
            if type(data.GlowIntensity) == "number" then Window.Theme.GlowIntensity = math.clamp(data.GlowIntensity, 0, 1) end
            if type(data.CornerRadius) == "number" then Window.Theme.CornerRadius = math.clamp(data.CornerRadius, 12, 46) end
            if type(data.Scale) == "number" then Window.Theme.Scale = math.clamp(data.Scale, 0.55, 1.15) end
            if data.CarPaint then Window.Theme.CarPaint = Color3.fromHex(data.CarPaint) end
            if type(data.SyncCarLights) == "boolean" then Window.Theme.SyncCarLights = data.SyncCarLights end
            if type(data.ShowGhost) == "boolean" then Window.Theme.ShowGhost = data.ShowGhost end
            if data.ToggleKey and Enum.KeyCode[data.ToggleKey] then
                Window.Theme.ToggleKey = Enum.KeyCode[data.ToggleKey]
                QHuyHubSettings.ToggleKey = Window.Theme.ToggleKey
            end
        end
    end
end

ThemeUtility.Bind = function(Window: { [string]: any }, Object: Instance, Updater: (Instance, { [string]: any }) -> ())
    if not Window or not Window.ThemeBindings then return end
    Window.ThemeBindings[Object] = Updater
    Updater(Object, Window.Theme)
end

ThemeUtility.GetDim = function(Window: { [string]: any }, PageName: string)
    local T = Window.Theme
    if T.StageDim >= 0 then
        local base = 1 - T.StageDim
        if PageName == "Home" then
            return math.clamp(base + 0.16, 0.05, 1)
        end
        return math.clamp(base, 0.05, 1)
    end
    return QHuyHubSettings.Dim[PageName] or QHuyHubSettings.Dim.Tab
end

ThemeUtility.Apply = function(Window: { [string]: any })
    local T = Window.Theme
    QHuyHubSettings.Accent = T.Accent
    QHuyHubSettings.AccentDeep = T.AccentDeep
    QHuyHubSettings.Surface = T.Surface
    QHuyHubSettings.Black = T.Black
    QHuyHubSettings.Scale = T.Scale
    QHuyHubSettings.ToggleKey = T.ToggleKey

    for Object, Updater in pairs(Window.ThemeBindings) do
        if Object and Object.Parent then
            pcall(Updater, Object, T)
        else
            Window.ThemeBindings[Object] = nil
        end
    end

    for _, Callback in ipairs(Window.ThemeCallbacks) do
        pcall(Callback, T)
    end

    if Window.Dim and Window.IntroDone then
        Window.Dim.BackgroundTransparency = ThemeUtility.GetDim(Window, Window.Current)
    end

    if Window.Scale then
        WindowUtility.Fit(Window)
    end

    CarUtility.ApplyCustomLook(Window)
end

ThemeUtility.Save = function(Window: { [string]: any })
    if not writefile then return false end
    local T = Window.Theme
    if not isfolder(QHuyHubSettings.Folder) then
        makefolder(QHuyHubSettings.Folder)
    end
    local Payload = {
        Preset = T.Preset,
        Accent = T.Accent:ToHex(),
        AccentDeep = T.AccentDeep:ToHex(),
        Surface = T.Surface:ToHex(),
        Black = T.Black:ToHex(),
        MainTransparency = T.MainTransparency,
        GlassTransparency = T.GlassTransparency,
        StageDim = T.StageDim,
        StrokeOpacity = T.StrokeOpacity,
        GlowIntensity = T.GlowIntensity,
        CornerRadius = T.CornerRadius,
        Scale = T.Scale,
        CarPaint = T.CarPaint:ToHex(),
        SyncCarLights = T.SyncCarLights,
        ShowGhost = T.ShowGhost,
        ToggleKey = T.ToggleKey.Name,
    }
    writefile(QHuyHubSettings.ThemePath, HttpService:JSONEncode(Payload))
    return true
end

--// Spatial Glass Card Utility
CardUtility.Create = function(Window: { [string]: any }, Parent: Instance, Size: UDim2, Position: UDim2, Radius: number?)
    local Card = InstanceUtility.Create("TextButton", {
        Size = Size,
        Position = Position,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = Window.Theme.GlassTransparency,
        AutoButtonColor = false,
        Text = "",
    }, Parent)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, Radius or 20) }, Card)

    local Gradient = InstanceUtility.Create("UIGradient", {
        Rotation = 135,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Window.Theme.AccentDeep),
            ColorSequenceKeypoint.new(0.45, Window.Theme.Surface),
            ColorSequenceKeypoint.new(1, Window.Theme.Surface),
        }),
    }, Card)

    local Stroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Thickness = 1.25,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Card)

    local StrokeGrad = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(Window.Theme.Accent, 0.15)),
            ColorSequenceKeypoint.new(0.5, Window.Theme.Accent),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
        }),
        Rotation = 25,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.65, 0.85),
            NumberSequenceKeypoint.new(1, 0.92),
        }),
    }, Stroke)

    ThemeUtility.Bind(Window, Card, function(Obj, T)
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.04, 0.95)
        Gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, T.AccentDeep),
            ColorSequenceKeypoint.new(0.45, T.Surface),
            ColorSequenceKeypoint.new(1, T.Surface),
        })
        StrokeGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(T.Accent, 0.15)),
            ColorSequenceKeypoint.new(0.5, T.Accent),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
        })
        Stroke.Transparency = 1 - T.StrokeOpacity
    end)

    Card.MouseEnter:Connect(function()
        InstanceUtility.Tween(Stroke, 0.25, { Thickness = 2.1 })
    end)

    Card.MouseLeave:Connect(function()
        InstanceUtility.Tween(Stroke, 0.25, { Thickness = 1.25 })
    end)

    return Card
end

CardUtility.Tile = function(Window: { [string]: any }, Card: Instance, Icon: string, Position: UDim2, TileSize: number?)
    local S = TileSize or 44
    local IconSize = math.floor(S * 0.5)
    local Offset = math.floor((S - IconSize) / 2)

    local Tile = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(S, S),
        Position = Position,
        BackgroundColor3 = Window.Theme.Accent,
        BackgroundTransparency = 0.82,
    }, Card)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, math.floor(S * 0.32)) }, Tile)
    local Stroke = InstanceUtility.Create("UIStroke", { Color = Window.Theme.Accent, Transparency = 0.4 }, Tile)
    local Img = InstanceUtility.Icon(Tile, Icon, IconSize, UDim2.fromOffset(Offset, Offset), QHuyHubSettings.White)

    ThemeUtility.Bind(Window, Tile, function(Obj, T)
        Obj.BackgroundColor3 = T.Accent
        Stroke.Color = T.Accent
        Stroke.Transparency = math.clamp(1 - T.StrokeOpacity * 0.85, 0.15, 0.95)
    end)

    return Tile, Img
end

--// 3D Car Utility (PRESERVED 100%)
CarUtility.GetLook = function(Part: BasePart)
    for _, Look in ipairs(QHuyHubSettings.Looks) do
        if string.sub(Part.Name, 1, #Look.Prefix) == Look.Prefix then return Look end
    end
end

CarUtility.Paint = function(Part: BasePart)
    local Look = CarUtility.GetLook(Part)
    Part.Color = Look and Look.Color or Color3.new(1, 1, 1)
    Part.Material = Look and Enum.Material.Neon or Enum.Material.SmoothPlastic
    Part.Transparency = Look and Look.Transparency or 0
    Part.Anchored = true
    Part.CastShadow = false
end

CarUtility.ApplyCustomLook = function(Window: { [string]: any })
    if not Window.Car or not Window.Car.Model then return end
    local T = Window.Theme
    for _, Part in ipairs(Window.Car.Model:GetChildren()) do
        if Part:IsA("BasePart") and Part.Name ~= "Badge" then
            if string.sub(Part.Name, 1, 5) == "Paint" then
                Part.Color = T.CarPaint
            elseif T.SyncCarLights and (string.sub(Part.Name, 1, 8) == "TailGlow" or string.sub(Part.Name, 1, 4) == "Tail") then
                Part.Color = T.Accent
            else
                local Look = CarUtility.GetLook(Part)
                if Look then
                    Part.Color = Look.Color
                end
            end
        end
    end
end

CarUtility.AddBadge = function(Model: Model, Info: { [string]: any })
    local Plate = InstanceUtility.Create("Part", {
        Name = "Badge",
        Size = Vector3.new(0.125, 0.002, 0.125),
        CFrame = CFrame.new(Info.Position + Vector3.new(0, 0.006, 0)) * CFrame.Angles(0, 0, math.rad(QHuyHubSettings.BadgeTilt)) * CFrame.Angles(0, math.rad(QHuyHubSettings.BadgeSpin), 0),
        Transparency = 1,
        Anchored = true,
        CastShadow = false,
    }, Model)
    InstanceUtility.Create("Decal", { Face = Enum.NormalId.Top, Texture = QHuyHubSettings.Logo }, Plate)
end

CarUtility.Build = function(Model: Model, Info: { [string]: any })
    local ok, Part = pcall(function()
        return InsertService:CreateMeshPartAsync(Info.Mesh, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Performance)
    end)
    if not ok then return end

    Part.Name = Info.Name
    Part.Size = Info.Size
    Part.CFrame = CFrame.new(Info.Position)
    CarUtility.Paint(Part)
    Part.Parent = Model

    if string.sub(Info.Name, 1, 4) ~= "Logo" then return end
    CarUtility.AddBadge(Model, Info)
end

CarUtility.Load = function(Window: { [string]: any })
    local Model = Instance.new("Model")
    local left = #QHuyHubSettings.CarParts
    local start = os.clock()

    for _, Info in ipairs(QHuyHubSettings.CarParts) do
        task.spawn(function()
            CarUtility.Build(Model, Info)
            left -= 1
        end)
    end

    while left > 0 and os.clock() - start < 25 do
        task.wait(0.1)
    end

    if #Model:GetChildren() == 0 then return end

    Model.Parent = Window.Viewport

    local cf, size = Model:GetBoundingBox()
    local front = size.X > size.Z and cf.XVector or cf.ZVector

    Window.Car = {
        Model = Model,
        Center = cf.Position,
        Length = math.max(size.X, size.Z),
        Front = front * QHuyHubSettings.FrontSign,
        Up = cf.YVector,
        Side = front:Cross(cf.YVector) * QHuyHubSettings.SideSign * QHuyHubSettings.FrontSign,
    }

    CarUtility.ApplyCustomLook(Window)
end

--// Camera Utility (PRESERVED 100%)
CameraUtility.Copy = function(Pose: { [string]: number })
    local out = {}
    for Name, Value in pairs(Pose) do
        out[Name] = Value
    end
    return out
end

CameraUtility.Go = function(Window: { [string]: any }, Queue: { { [string]: number } })
    Window.Queue = Queue
    Window.Goal = table.remove(Queue, 1)
    Window.Speed = 1.5
end

CameraUtility.GetGap = function(Window: { [string]: any })
    local Pose = Window.Pose
    local Goal = Window.Goal
    return math.abs(Pose.Yaw - Goal.Yaw) / 60 + math.abs(Pose.Pitch - Goal.Pitch) / 40 + math.abs(Pose.Distance - Goal.Distance)
end

CameraUtility.Step = function(Window: { [string]: any }, dt: number)
    local Car = Window.Car
    if not Car then return end

    local Pose = Window.Pose
    local Goal = Window.Goal
    local moving = #Window.Queue > 0

    for Name, Value in pairs(Goal) do
        moving = moving or math.abs(Pose[Name] - Value) > 0.01
    end

    Window.Viewport.Visible = not Window.Lite and Window.Open ~= false and not Window.Sliding
    if Window.Lite then return end
    if not moving and Window.Settled == Goal then return end

    Window.Settled = if moving then nil else Goal
    Window.Speed = math.min(7, Window.Speed + dt * 9)

    local k = 1 - math.exp(-dt * Window.Speed)

    for Name, Value in pairs(Goal) do
        Pose[Name] = Pose[Name] + (Value - Pose[Name]) * k
    end

    if #Window.Queue > 0 and CameraUtility.GetGap(Window) < 0.12 then
        Window.Goal = table.remove(Window.Queue, 1)
        Window.Speed = 1.5
    end

    local yaw = math.rad(Pose.Yaw)
    local pitch = math.rad(Pose.Pitch)
    local dir = Car.Front * math.sin(yaw) * math.cos(pitch) + Car.Side * math.cos(yaw) * math.cos(pitch) + Car.Up * math.sin(pitch)
    local target = Car.Center + Car.Up * Pose.Lift * Car.Length
    local up = Pose.Pitch > 75 and Car.Front or Car.Up

    Window.Camera.FieldOfView = Pose.Fov
    Window.Camera.CFrame = CFrame.lookAt(target + dir * Pose.Distance * Car.Length, target, up)
    Window.Viewport.Position = UDim2.fromOffset(Pose.Shift, 0)
end

--// Page Utility
PageUtility.GetSlot = function(Name: string)
    if Name == "Home" then return 0 end
    if Name == "Page" then return 1 end
    if Name == "Settings" then return 3 end
    if Name == "About" then return 4 end
    if Name == "Search" then return 5 end
    return 2
end

PageUtility.Create = function(Window: { [string]: any }, Name: string)
    local Page = InstanceUtility.Create("Frame", {
        Name = Name,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(PageUtility.GetSlot(Name), 0),
        BackgroundTransparency = 1,
    }, Window.Layout)

    Window.Pages[Name] = Page
    return Page
end

PageUtility.GetPose = function(Window: { [string]: any }, Name: string)
    local Poses = QHuyHubSettings.Poses
    local Tab = Window.TabByPage[Name]
    if not Tab and Name ~= "Page" then
        return Poses[Name] or Poses.Page
    end

    local Pose = CameraUtility.Copy(Poses.Page)
    local step = 180 / math.max(1, #Window.Tabs)
    Pose.Yaw = Poses.Page.Yaw + step * ((Tab and Tab.Index or Window.Hover) - 1) + (Tab and QHuyHubSettings.TabTurn or 0)
    return Pose
end

PageUtility.Show = function(Window: { [string]: any }, Name: string)
    if Window.Current == Name then return end
    local New = Window.Pages[Name]
    if not New then return end

    if Name ~= "Search" then
        Window.LastNonSearch = Name
    end

    local Section = Window.TabByPage[Name] and "Page" or Name

    for _, Tab in ipairs(Window.Tabs) do
        Tab.Page.Visible = Tab.Page == New or Tab.PageName == Window.Current
    end

    local Old = Window.Pages[Window.Current]

    CameraUtility.Go(Window, { PageUtility.GetPose(Window, Name) })
    Window.Current = Name

    New.Position = UDim2.new(PageUtility.GetSlot(Name), 0, 0, QHuyHubSettings.SlideDrop)
    InstanceUtility.Slide(New, { Position = UDim2.fromScale(PageUtility.GetSlot(Name), 0) })
    InstanceUtility.Slide(Old, { Position = UDim2.new(PageUtility.GetSlot(Old.Name), 0, 0, QHuyHubSettings.SlideDrop) })
    InstanceUtility.Slide(Window.Layout, { Position = UDim2.fromScale(-PageUtility.GetSlot(Name), 0) })

    if Window.TabByPage[Old.Name] and PageUtility.GetSlot(Old.Name) == PageUtility.GetSlot(Name) then
        Old.Visible = false
    end

    task.delay(0.6, function()
        if Window.TabByPage[Old.Name] and Window.Current ~= Old.Name then
            Old.Visible = false
        end
    end)

    InstanceUtility.Tween(Window.Dim, 0.45, { BackgroundTransparency = ThemeUtility.GetDim(Window, Name) })
    local ghostAlpha = (Name == "Home" and Window.Theme.ShowGhost) and 0.76 or 1
    InstanceUtility.Tween(Window.Ghost, 0.45, { TextTransparency = ghostAlpha })
    local glowAlpha = Name == "Home" and (1 - Window.Theme.GlowIntensity * 0.78) or (1 - Window.Theme.GlowIntensity * 0.45)
    InstanceUtility.Tween(Window.GlowImage, 0.45, { ImageTransparency = math.clamp(glowAlpha, 0.08, 1) })

    for Key, Info in pairs(Window.NavButtons) do
        local active = Key == Section
        InstanceUtility.Tween(Info.Label, 0.3, { TextColor3 = active and Color3.new(1, 1, 1) or QHuyHubSettings.Muted })
        InstanceUtility.Tween(Info.Icon, 0.3, { ImageColor3 = active and Color3.new(1, 1, 1) or QHuyHubSettings.Muted })
    end

    if Window.NavButtons[Section] then
        WindowUtility.MovePill(Window, Section)
    end
end

--// HOME PAGE — Spatial Supercar Cockpit
PageUtility.BuildHome = function(Window: { [string]: any })
    local Page = PageUtility.Create(Window, "Home")
    local Fonts = QHuyHubSettings.Fonts

    -- Left Hero Stack
    local Pill = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(18, 20),
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Window.Theme.Accent,
        BackgroundTransparency = 0.84,
    }, Page)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Pill)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14) }, Pill)
    local PillStroke = InstanceUtility.Create("UIStroke", { Color = Window.Theme.Accent, Transparency = 0.4 }, Pill)

    local PillDot = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(7, 7),
        Position = UDim2.fromOffset(0, 10.5),
        BackgroundColor3 = Window.Theme.Accent,
    }, Pill)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, PillDot)
    InstanceUtility.Text(Pill, "    SPATIAL EDITION  •  2026", 11, Fonts.Bold, QHuyHubSettings.White, UDim2.fromOffset(6, 7))

    ThemeUtility.Bind(Window, Pill, function(Obj, T)
        Obj.BackgroundColor3 = T.Accent
        PillStroke.Color = T.Accent
        PillDot.BackgroundColor3 = T.Accent
    end)

    -- Giant Brand Display
    local TitleRow = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(14, 56),
        AutomaticSize = Enum.AutomaticSize.XY,
    }, Page)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder }, TitleRow)

    local MainWord = InstanceUtility.Text(TitleRow, "QHUY", 64, Fonts.Heavy, QHuyHubSettings.White, UDim2.new())
    MainWord.LayoutOrder = 1
    local AccentWord = InstanceUtility.Text(TitleRow, "HUB", 64, Fonts.Heavy, Window.Theme.Accent, UDim2.new())
    AccentWord.LayoutOrder = 2

    local AccentWordGrad = InstanceUtility.Create("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(Window.Theme.Accent, 0.25)),
            ColorSequenceKeypoint.new(1, Window.Theme.Accent),
        }),
    }, AccentWord)

    ThemeUtility.Bind(Window, AccentWord, function(Obj, T)
        Obj.TextColor3 = Color3.new(1, 1, 1)
        AccentWordGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(T.Accent, 0.25)),
            ColorSequenceKeypoint.new(1, T.Accent),
        })
    end)

    local Line = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(56, 3),
        Position = UDim2.fromOffset(18, 134),
        BackgroundColor3 = Window.Theme.Accent,
        BorderSizePixel = 0,
    }, Page)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Line)
    ThemeUtility.Bind(Window, Line, function(Obj, T)
        Obj.BackgroundColor3 = T.Accent
    end)

    local Tagline = InstanceUtility.Text(Page, "Precision automation wrapped in spatial glass & 3D telemetry.", 14, Fonts.Medium, Color3.fromRGB(206, 206, 214), UDim2.fromOffset(88, 125))
    Tagline.AutomaticSize = Enum.AutomaticSize.None
    Tagline.Size = UDim2.fromOffset(370, 24)

    -- CTA Buttons
    local CtaRow = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 162),
        AutomaticSize = Enum.AutomaticSize.XY,
    }, Page)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, CtaRow)

    local ExploreBtn = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromOffset(0, 42),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false,
        FontFace = Fonts.Bold,
        Text = "Explore Modules",
        TextSize = 14,
        TextColor3 = Color3.new(1, 1, 1),
        LayoutOrder = 1,
    }, CtaRow)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, ExploreBtn)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 22), PaddingRight = UDim.new(0, 22) }, ExploreBtn)
    local ExploreGrad = InstanceUtility.Create("UIGradient", {
        Rotation = 25,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(Window.Theme.Accent, 0.14)),
            ColorSequenceKeypoint.new(1, Window.Theme.AccentDeep),
        }),
    }, ExploreBtn)
    ThemeUtility.Bind(Window, ExploreBtn, function(_, T)
        ExploreGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(T.Accent, 0.14)),
            ColorSequenceKeypoint.new(1, T.AccentDeep),
        })
    end)
    ExploreBtn.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, "Page")
    end)

    local StudioBtn = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromOffset(0, 42),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency + 0.08, 0.1, 0.9),
        AutoButtonColor = false,
        FontFace = Fonts.Bold,
        Text = "Theme Studio",
        TextSize = 14,
        TextColor3 = QHuyHubSettings.White,
        LayoutOrder = 2,
    }, CtaRow)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, StudioBtn)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 22), PaddingRight = UDim.new(0, 22) }, StudioBtn)
    local StudioStroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.72 }, StudioBtn)
    ThemeUtility.Bind(Window, StudioBtn, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency + 0.08, 0.1, 0.9)
        StudioStroke.Transparency = 1 - T.StrokeOpacity * 0.55
    end)
    StudioBtn.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, "Settings")
    end)

    -- Right Floating Cockpit Telemetry Cluster (Leaves 3D Car Center Completely Unobstructed!)
    local Telemetry = CardUtility.Create(Window, Page, UDim2.fromOffset(252, 198), UDim2.new(1, -268, 0, 18), 22)

    local LP = Players.LocalPlayer
    local Avatar = InstanceUtility.Create("ImageLabel", {
        Size = UDim2.fromOffset(38, 38),
        Position = UDim2.fromOffset(16, 16),
        BackgroundColor3 = Window.Theme.Accent,
        BackgroundTransparency = 0.85,
        Image = QHuyHubSettings.Icons["user"],
    }, Telemetry)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Avatar)
    local AvStroke = InstanceUtility.Create("UIStroke", { Color = Window.Theme.Accent, Transparency = 0.45 }, Avatar)
    ThemeUtility.Bind(Window, Avatar, function(_, T)
        AvStroke.Color = T.Accent
    end)

    task.spawn(function()
        if not LP then return end
        local ok, img = pcall(Players.GetUserThumbnailAsync, Players, LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        if ok and img and Avatar.Parent then
            Avatar.Image = img
            Avatar.BackgroundTransparency = 1
        end
    end)

    local PlayerName = InstanceUtility.Text(Telemetry, LP and LP.DisplayName or "Driver", 14, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(64, 17))
    PlayerName.AutomaticSize = Enum.AutomaticSize.None
    PlayerName.Size = UDim2.fromOffset(170, 18)
    PlayerName.TextTruncate = Enum.TextTruncate.AtEnd

    local OnlineDot = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(7, 7),
        Position = UDim2.fromOffset(64, 40),
        BackgroundColor3 = Color3.fromRGB(52, 232, 136),
    }, Telemetry)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, OnlineDot)
    InstanceUtility.Text(Telemetry, "COCKPIT ONLINE", 10, Fonts.Bold, Color3.fromRGB(152, 230, 185), UDim2.fromOffset(76, 36))

    InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -32, 0, 1),
        Position = UDim2.fromOffset(16, 66),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        BorderSizePixel = 0,
    }, Telemetry)

    -- FPS Meter
    InstanceUtility.Text(Telemetry, "FRAME RATE", 10, Fonts.Bold, QHuyHubSettings.Muted, UDim2.fromOffset(16, 78))
    local FpsLbl = InstanceUtility.Text(Telemetry, "60 FPS", 13, Fonts.Heavy, Window.Theme.Accent, UDim2.new(1, -16, 0, 76))
    FpsLbl.AnchorPoint = Vector2.new(1, 0)

    local FpsTrack = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -32, 0, 5),
        Position = UDim2.fromOffset(16, 98),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        BorderSizePixel = 0,
    }, Telemetry)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, FpsTrack)
    local FpsFill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(0.85, 1),
        BackgroundColor3 = Window.Theme.Accent,
        BorderSizePixel = 0,
    }, FpsTrack)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, FpsFill)

    ThemeUtility.Bind(Window, FpsLbl, function(Obj, T)
        Obj.TextColor3 = T.Accent
        FpsFill.BackgroundColor3 = T.Accent
    end)

    -- Mini Pills: Stage & Modules
    local StageTag = InstanceUtility.Text(Telemetry, "STAGE", 10, Fonts.Bold, QHuyHubSettings.Muted, UDim2.fromOffset(16, 118))
    Window.EngineStat = InstanceUtility.Text(Telemetry, Window.Lite and "LITE" or "3D CAR", 14, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(16, 134))

    InstanceUtility.Text(Telemetry, "MODULES", 10, Fonts.Bold, QHuyHubSettings.Muted, UDim2.fromOffset(138, 118))
    Window.ModulesStat = InstanceUtility.Text(Telemetry, "0 TABS", 14, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(138, 134))

    local HintLbl = InstanceUtility.Text(Telemetry, "Click to open Theme Studio  →", 11, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(16, 168))
    ThemeUtility.Bind(Window, HintLbl, function(Obj, T)
        Obj.TextColor3 = T.Accent
    end)

    Telemetry.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, "Settings")
    end)

    local frames = 0
    local lastTick = os.clock()
    table.insert(Window.Connections, RunService.RenderStepped:Connect(function()
        frames += 1
        local now = os.clock()
        if now - lastTick >= 0.5 then
            local fps = math.floor(frames / (now - lastTick) + 0.5)
            FpsLbl.Text = fps .. " FPS"
            InstanceUtility.Tween(FpsFill, 0.35, { Size = UDim2.fromScale(math.clamp(fps / 60, 0.1, 1), 1) })
            frames = 0
            lastTick = now
        end
    end))

    -- Lite Mode Banner
    PageUtility.BuildBanner(Window, Page)

    -- Bottom Quick Access Dock Strip
    InstanceUtility.Text(Page, "QUICK ACCESS", 11, Fonts.Bold, QHuyHubSettings.Muted, UDim2.fromOffset(18, 412))

    Window.Quick = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(12, 432),
        Size = UDim2.new(1, -24, 0, 118),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
    }, Page)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Quick)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 6), PaddingRight = UDim.new(0, 4) }, Window.Quick)
end

PageUtility.BuildBanner = function(Window: { [string]: any }, Page: Instance)
    local Fonts = QHuyHubSettings.Fonts

    local Banner = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(16, 226),
        Size = UDim2.new(1, -32, 0, 166),
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency + 0.04, 0.08, 0.92),
        ClipsDescendants = true,
        Visible = false,
    }, Page)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 24) }, Banner)

    local Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.4 }, Banner)
    local StrokeGrad = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(Window.Theme.Accent),
        Rotation = 20,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.6, 0.9),
            NumberSequenceKeypoint.new(1, 0.5),
        }),
    }, Stroke)

    local Glyph = InstanceUtility.Text(Banner, "Q", 260, Fonts.Heavy, Window.Theme.Accent, UDim2.fromOffset(660, -65))
    Glyph.TextTransparency = 0.86

    local Tag = InstanceUtility.Text(Banner, "L I T E   P E R F O R M A N C E", 11, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(28, 24))
    InstanceUtility.Text(Banner, "Everything. One Hub.", 34, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(26, 42))
    InstanceUtility.Text(Banner, "Ultra-light glass showcase  •  Switch back to 3D Supercar anytime in Theme Studio", 13, Fonts.Medium, QHuyHubSettings.Muted, UDim2.fromOffset(28, 86))

    local Chips = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(26, 118),
        AutomaticSize = Enum.AutomaticSize.XY,
    }, Banner)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Chips)

    for Order, Label in ipairs({ "60+ FPS", "AUTO SAVE", "THEME STUDIO" }) do
        local Chip = InstanceUtility.Create("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 28),
            BackgroundColor3 = if Order == 3 then Window.Theme.Accent else Color3.new(1, 1, 1),
            BackgroundTransparency = if Order == 3 then 0.15 else 0.9,
            FontFace = Fonts.Bold,
            Text = Label,
            TextSize = 11,
            TextColor3 = QHuyHubSettings.White,
            LayoutOrder = Order,
        }, Chips)
        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Chip)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Chip)
        if Order == 3 then
            ThemeUtility.Bind(Window, Chip, function(Obj, T)
                Obj.BackgroundColor3 = T.Accent
            end)
        end
    end

    ThemeUtility.Bind(Window, Banner, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency + 0.04, 0.08, 0.92)
        StrokeGrad.Color = ColorSequence.new(T.Accent)
        Glyph.TextColor3 = T.Accent
        Tag.TextColor3 = T.Accent
    end)

    Window.Banner = Banner
end

--// Search Utility
SearchUtility.GetPath = function(Holder: { [string]: any })
    local Path = {}
    local Node = Holder
    while Node do
        local Label = Node.Title or (Node.Pill and Node.Pill.Text) or (Node.PageName and Node.Name)
        if Label then
            table.insert(Path, 1, Label)
        end
        Node = Node.Parent
    end
    return table.concat(Path, "  >  ")
end

SearchUtility.Go = function(Window: { [string]: any }, Entry: { [string]: any })
    local Node = Entry.Holder
    local SubTab = nil

    while Node and not Node.PageName do
        if Node.Pill then
            SubTab = Node
        end
        Node = Node.Parent
    end

    if not Node then return end

    PageUtility.Show(Window, Node.PageName)
    if SubTab then
        TabUtility.Select(Node, SubTab)
    end

    task.delay(QHuyHubSettings.SlideTime, function()
        local Container = SubTab and SubTab.Container or Node.Container
        local y = (Entry.Row.AbsolutePosition.Y - Container.AbsolutePosition.Y) / Window.Scale.Scale

        Container.CanvasPosition = Vector2.new(0, math.max(0, Container.CanvasPosition.Y + y - 100))
        Entry.Row.BackgroundColor3 = Window.Theme.Accent
        Entry.Row.BackgroundTransparency = 0.45
        InstanceUtility.Tween(Entry.Row, 1.5, { BackgroundTransparency = Entry.Holder.Compact and 1 or math.clamp(Window.Theme.GlassTransparency, 0.05, 0.92) })
    end)
end

SearchUtility.Match = function(Entry: { [string]: any }, Query: string)
    local Title = Entry.Row:FindFirstChild("Title")
    local Text = string.lower((Title and Title.Text or "") .. " " .. Entry.Name .. " " .. Entry.Desc .. " " .. SearchUtility.GetPath(Entry.Holder))
    return string.find(Text, Query, 1, true) ~= nil
end

SearchUtility.AddResult = function(Window: { [string]: any }, Entry: { [string]: any }, Order: number)
    local Title = Entry.Row:FindFirstChild("Title")
    local Result = CardUtility.Create(Window, Window.Results, UDim2.new(1, -8, 0, 62), UDim2.new(), 16)
    Result.LayoutOrder = Order

    InstanceUtility.Text(Result, Title and Title.Text or "", 15, QHuyHubSettings.Fonts.Bold, QHuyHubSettings.White, UDim2.fromOffset(20, 11))
    local PathLbl = InstanceUtility.Text(Result, SearchUtility.GetPath(Entry.Holder), 12, QHuyHubSettings.Fonts.Medium, Window.Theme.Accent, UDim2.fromOffset(20, 34))
    local Chev = InstanceUtility.Icon(Result, "chevron-right", 18, UDim2.new(1, -38, 0.5, -9), Window.Theme.Accent)

    ThemeUtility.Bind(Window, PathLbl, function(Obj, T)
        Obj.TextColor3 = T.Accent
        Chev.ImageColor3 = T.Accent
    end)

    Result.MouseButton1Click:Connect(function()
        SearchUtility.Go(Window, Entry)
    end)
end

SearchUtility.Refresh = function(Window: { [string]: any })
    local Query = string.lower(Window.SearchBox.Text)

    for _, Child in ipairs(Window.Results:GetChildren()) do
        if Child:IsA("GuiObject") then
            Child:Destroy()
        end
    end

    if Query == "" then
        if Window.Current == "Search" then
            PageUtility.Show(Window, Window.LastNonSearch or "Home")
        end
        return
    end

    if Window.Current ~= "Search" then
        PageUtility.Show(Window, "Search")
    end

    local found = 0
    for _, Entry in ipairs(Window.Index) do
        if found < 40 and Entry.Row.Parent and SearchUtility.Match(Entry, Query) then
            found += 1
            SearchUtility.AddResult(Window, Entry, found)
        end
    end

    if Window.SearchCount then
        Window.SearchCount.Text = found .. (found == 1 and " MATCH" or " MATCHES")
    end
end

PageUtility.BuildSearch = function(Window: { [string]: any })
    local Page = PageUtility.Create(Window, "Search")
    local Fonts = QHuyHubSettings.Fonts

    local Tag = InstanceUtility.Text(Page, "S P O T L I G H T   S E A R C H", 11, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(18, 10))
    InstanceUtility.Text(Page, "Search Results", 28, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(16, 26))
    ThemeUtility.Bind(Window, Tag, function(Obj, T)
        Obj.TextColor3 = T.Accent
    end)

    Window.SearchCount = InstanceUtility.Create("TextLabel", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -18, 0, 26),
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Window.Theme.Accent,
        BackgroundTransparency = 0.84,
        FontFace = Fonts.Bold,
        Text = "0 MATCHES",
        TextSize = 11,
        TextColor3 = QHuyHubSettings.White,
    }, Page)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Window.SearchCount)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Window.SearchCount)
    ThemeUtility.Bind(Window, Window.SearchCount, function(Obj, T)
        Obj.BackgroundColor3 = T.Accent
    end)

    Window.Results = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(12, 68),
        Size = UDim2.new(1, -24, 1, -76),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Window.Theme.Accent,
    }, Page)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Results)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 14) }, Window.Results)

    ThemeUtility.Bind(Window, Window.Results, function(Obj, T)
        Obj.ScrollBarImageColor3 = T.Accent
    end)
end

--// ALL MODULES PAGE
PageUtility.BuildPage = function(Window: { [string]: any })
    local Page = PageUtility.Create(Window, "Page")
    local Fonts = QHuyHubSettings.Fonts

    local Tag = InstanceUtility.Text(Page, "M O D U L E   D I R E C T O R Y", 11, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(18, 10))
    InstanceUtility.Text(Page, "ALL MODULES", 30, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(16, 26))
    ThemeUtility.Bind(Window, Tag, function(Obj, T)
        Obj.TextColor3 = T.Accent
    end)

    local Tip = InstanceUtility.Create("TextLabel", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -18, 0, 26),
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
        FontFace = Fonts.Medium,
        Text = "Hover card to rotate 3D car",
        TextSize = 12,
        TextColor3 = QHuyHubSettings.Muted,
    }, Page)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Tip)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Tip)

    Window.Grid = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(12, 68),
        Size = UDim2.new(1, -24, 1, -76),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
    }, Page)

    InstanceUtility.Create("UIGridLayout", { CellSize = UDim2.fromOffset(288, 118), CellPadding = UDim2.fromOffset(14, 14), SortOrder = Enum.SortOrder.LayoutOrder }, Window.Grid)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 14) }, Window.Grid)
end

--// ABOUT PAGE (Preserves Poses.About Shift = -130 with Luxury Right Dossier)
PageUtility.AddInfo = function(Window: { [string]: any }, Parent: Instance, y: number, Icon: string, Label: string, Value: string)
    local Card = CardUtility.Create(Window, Parent, UDim2.fromOffset(396, 84), UDim2.fromOffset(500, y), 20)
    CardUtility.Tile(Window, Card, Icon, UDim2.fromOffset(16, 20), 44)
    local Lbl = InstanceUtility.Text(Card, Label, 11, QHuyHubSettings.Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(78, 20))
    InstanceUtility.Text(Card, Value, 17, QHuyHubSettings.Fonts.Bold, QHuyHubSettings.White, UDim2.fromOffset(78, 39))

    ThemeUtility.Bind(Window, Lbl, function(Obj, T)
        Obj.TextColor3 = T.Accent
    end)

    Card.MouseButton1Click:Connect(function()
        if Value ~= "" and typeof(setclipboard) == "function" then
            pcall(setclipboard, Value)
            WindowUtility.Notify(Window, { Title = "CLIPBOARD", Content = "Copied to clipboard!", Time = 2.5 })
        end
    end)

    return Card
end

PageUtility.BuildAbout = function(Window: { [string]: any }, Config: { [string]: any })
    local Page = PageUtility.Create(Window, "About")
    local Fonts = QHuyHubSettings.Fonts
    local Subscription = Config.Subscription or {}
    local now = os.time()
    local started = Subscription.Started or now
    local expires = Subscription.Expires or now
    local left = math.max(0, math.ceil((expires - now) / 86400))
    local used = math.clamp((now - started) / math.max(1, expires - started), 0, 1)

    local OwnerTag = InstanceUtility.Text(Page, "O W N E R   &   L I C E N S E", 11, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(504, 24))
    ThemeUtility.Bind(Window, OwnerTag, function(Obj, T)
        Obj.TextColor3 = T.Accent
    end)

    local Head = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(500, 40),
        AutomaticSize = Enum.AutomaticSize.XY,
    }, Page)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder }, Head)

    local OwnerLabel = InstanceUtility.Text(Head, Config.Owner or "QHuy", 50, Fonts.Heavy, QHuyHubSettings.White, UDim2.new())
    OwnerLabel.LayoutOrder = 1

    local Version = InstanceUtility.Create("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 26),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.88,
        FontFace = Fonts.Bold,
        Text = Config.Version or "",
        TextSize = 12,
        TextColor3 = Color3.fromRGB(220, 220, 226),
        LayoutOrder = 2,
    }, Head)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Version)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, Version)

    local FitOwner = function()
        local Params = Instance.new("GetTextBoundsParams")
        Params.Text = OwnerLabel.Text
        Params.Font = Fonts.Heavy
        Params.Size = 50
        Params.Width = math.huge

        local ok, Bounds = pcall(TextService.GetTextBoundsAsync, TextService, Params)
        local room = 392 - (if Version.Text ~= "" then #Version.Text * 8 + 40 else 0)
        if not ok then return end
        OwnerLabel.TextSize = if Bounds.X <= room then 50 else math.max(22, math.floor(50 * room / Bounds.X))
    end

    task.spawn(FitOwner)
    OwnerLabel:GetPropertyChangedSignal("Text"):Connect(function()
        task.spawn(FitOwner)
    end)

    local AboutTxt = InstanceUtility.Text(Page, Config.About or "", 14, Fonts.Medium, Color3.fromRGB(178, 178, 186), UDim2.fromOffset(504, 102))
    AboutTxt.AutomaticSize = Enum.AutomaticSize.None
    AboutTxt.Size = UDim2.fromOffset(392, 42)
    AboutTxt.TextWrapped = true

    local Card = CardUtility.Create(Window, Page, UDim2.fromOffset(396, 134), UDim2.fromOffset(500, 154), 22)
    CardUtility.Tile(Window, Card, "crown", UDim2.fromOffset(16, 18), 46)

    local SubTitle = InstanceUtility.Text(Card, "S U B S C R I P T I O N", 11, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(78, 18))
    InstanceUtility.Text(Card, Subscription.Plan or "Free", 21, Fonts.Bold, QHuyHubSettings.White, UDim2.fromOffset(78, 37))
    InstanceUtility.Text(Card, "Expires in " .. left .. " days", 12, Fonts.Medium, Color3.fromRGB(175, 175, 182), UDim2.fromOffset(18, 86))

    local Date = InstanceUtility.Text(Card, os.date("%d %b %Y", expires), 12, Fonts.Bold, Color3.fromRGB(225, 225, 230), UDim2.new(1, -18, 0, 86))
    Date.AnchorPoint = Vector2.new(1, 0)

    local Badge = InstanceUtility.Create("TextLabel", {
        Size = UDim2.fromOffset(70, 24),
        Position = UDim2.new(1, -88, 0, 20),
        BackgroundColor3 = Window.Theme.Accent,
        FontFace = Fonts.Bold,
        Text = Subscription.Status or "ACTIVE",
        TextSize = 11,
        TextColor3 = Color3.new(1, 1, 1),
    }, Card)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Badge)

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -36, 0, 6),
        Position = UDim2.fromOffset(18, 110),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
    }, Card)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

    local Fill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(used, 1),
        BackgroundColor3 = Window.Theme.Accent,
        BorderSizePixel = 0,
    }, Track)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Fill)

    ThemeUtility.Bind(Window, SubTitle, function(Obj, T)
        Obj.TextColor3 = T.Accent
        Badge.BackgroundColor3 = T.Accent
        Fill.BackgroundColor3 = T.Accent
    end)

    PageUtility.AddInfo(Window, Page, 302, "message-circle", "D I S C O R D", Config.Discord or "")
    PageUtility.AddInfo(Window, Page, 400, "globe", "W E B S I T E", Config.Website or "")
end

--// Section Utility
SectionUtility.GetColumns = function(Tab: { [string]: any })
    if Tab.Columns then return Tab.Columns end

    local Holder = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    }, Tab.Container)

    Tab.Columns = {}
    for Index = 0, 1 do
        local Column = InstanceUtility.Create("Frame", {
            Size = UDim2.new(0.5, -7, 0, 0),
            Position = UDim2.new(Index * 0.5, Index * 7, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
        }, Holder)

        InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder }, Column)
        table.insert(Tab.Columns, Column)
    end

    return Tab.Columns
end

SectionUtility.AddSection = function(Tab: { [string]: any }, Config: { [string]: any })
    local Columns = SectionUtility.GetColumns(Tab)
    local Fonts = QHuyHubSettings.Fonts
    local Window = Tab.Window

    Tab.SectionCount = (Tab.SectionCount or 0) + 1

    local Card = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.04, 0.95),
        LayoutOrder = Tab.SectionCount,
    }, Columns[(Tab.SectionCount - 1) % 2 + 1])

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 20) }, Card)
    InstanceUtility.Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, Card)
    InstanceUtility.Create("UIPadding", { PaddingBottom = UDim.new(0, 10) }, Card)

    local Stroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Thickness = 1.25,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Card)

    local StrokeGrad = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(Window.Theme.Accent, 0.15)),
            ColorSequenceKeypoint.new(0.6, Window.Theme.Accent),
            ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
        }),
        Rotation = 35,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(0.75, 0.9),
            NumberSequenceKeypoint.new(1, 0.95),
        }),
    }, Stroke)

    ThemeUtility.Bind(Window, Card, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.04, 0.95)
        StrokeGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(T.Accent, 0.15)),
            ColorSequenceKeypoint.new(0.6, T.Accent),
            ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
        })
        Stroke.Transparency = 1 - T.StrokeOpacity
    end)

    local Head = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 72),
        BackgroundTransparency = 1,
    }, Card)

    local Strip = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(3, 30),
        Position = UDim2.fromOffset(18, 20),
        BackgroundColor3 = Window.Theme.Accent,
        BorderSizePixel = 0,
    }, Head)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Strip)
    ThemeUtility.Bind(Window, Strip, function(Obj, T)
        Obj.BackgroundColor3 = T.Accent
    end)

    InstanceUtility.Text(Head, string.upper(Config.Name), 16, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(32, 18))

    local Desc = InstanceUtility.Text(Head, Config.Desc or "", 12, Fonts.Medium, Color3.fromRGB(160, 160, 170), UDim2.fromOffset(32, 39))
    Desc.AutomaticSize = Enum.AutomaticSize.None
    Desc.Size = UDim2.new(1, -98, 0, 28)
    Desc.TextWrapped = true
    Desc.TextYAlignment = Enum.TextYAlignment.Top

    CardUtility.Tile(Window, Head, Config.Icon or "settings", UDim2.new(1, -60, 0, 14), 42)

    InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -36, 0, 1),
        Position = UDim2.fromOffset(18, 71),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
        BorderSizePixel = 0,
    }, Head)

    local Body = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
    }, Card)

    InstanceUtility.Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, Body)

    return {
        Window = Window,
        Parent = Tab,
        Title = Config.Name,
        Container = Body,
        Compact = true,
        AddToggle = ControlUtility.AddToggle,
        AddButton = ControlUtility.AddButton,
        AddSlider = ControlUtility.AddSlider,
        AddDropdown = ControlUtility.AddDropdown,
        AddInput = ControlUtility.AddInput,
        AddColor = ControlUtility.AddColor,
        AddKeybind = ControlUtility.AddKeybind,
        AddLabel = ControlUtility.AddLabel,
    }
end

--// Controls
ControlUtility.Row = function(Tab: { [string]: any }, Name: string, Desc: string?)
    local Window = Tab.Window
    local h = (Tab.Compact and 46 or 62) + (Desc and 15 or 0)
    local y = Tab.Compact and 14 or 21

    local Row = InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, 0, 0, h),
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = Tab.Compact and 1 or math.clamp(Window.Theme.GlassTransparency, 0.04, 0.95),
        AutoButtonColor = false,
        Text = "",
    }, Tab.Container)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Row)
    local Stroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Transparency = Tab.Compact and 1 or 0.9,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Row)

    if not Tab.Compact then
        ThemeUtility.Bind(Window, Row, function(Obj, T)
            Obj.BackgroundColor3 = T.Surface
            Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.04, 0.95)
            Stroke.Transparency = 1 - T.StrokeOpacity * 0.3
        end)
    else
        Row.MouseEnter:Connect(function()
            InstanceUtility.Tween(Row, 0.2, { BackgroundTransparency = 0.88 })
        end)
        Row.MouseLeave:Connect(function()
            InstanceUtility.Tween(Row, 0.2, { BackgroundTransparency = 1 })
        end)
    end

    InstanceUtility.Text(Row, Name, Tab.Compact and 14 or 16, Tab.Compact and QHuyHubSettings.Fonts.Medium or QHuyHubSettings.Fonts.Bold, QHuyHubSettings.White, UDim2.fromOffset(20, y)).Name = "Title"

    if Desc then
        InstanceUtility.Text(Row, Desc, 12, QHuyHubSettings.Fonts.Medium, Color3.fromRGB(140, 140, 150), UDim2.fromOffset(20, y + 19))
    end

    if Window then
        table.insert(Window.Index, { Row = Row, Name = Name, Desc = Desc or "", Holder = Tab })
    end

    return Row
end

ControlUtility.Register = function(Tab: { [string]: any }, Config: { [string]: any }, Control: { [string]: any })
    Control.SetName = function(Text: string)
        Control.Row.Title.Text = Text
    end
    if not Config.Flag then return end
    Control.Default = Config.Default
    Tab.Window.Flags[Config.Flag] = Control
end

ControlUtility.AddToggle = function(Tab: { [string]: any }, Config: { [string]: any })
    local Window = Tab.Window
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Toggle = { Value = Config.Default == true }

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(50, 26),
        Position = UDim2.new(1, -68, 0.5, -13),
        BackgroundColor3 = Color3.fromRGB(50, 50, 58),
    }, Row)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)
    local TrackStroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.86 }, Track)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(20, 20),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Track)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)

    ThemeUtility.Bind(Window, Track, function(Obj, T)
        if Toggle.Value then
            Obj.BackgroundColor3 = T.Accent
            TrackStroke.Color = T.Accent
        end
    end)

    Toggle.Set = function(arg1: any, arg2: any)
        local Value = if arg1 == Toggle then arg2 else arg1
        Toggle.Value = Value == true

        InstanceUtility.Tween(Track, 0.25, { BackgroundColor3 = Toggle.Value and Window.Theme.Accent or Color3.fromRGB(50, 50, 58) })
        InstanceUtility.Tween(TrackStroke, 0.25, { Color = Toggle.Value and Window.Theme.Accent or Color3.new(1, 1, 1), Transparency = Toggle.Value and 0.35 or 0.86 })
        InstanceUtility.Tween(Knob, 0.25, { Position = UDim2.fromOffset(Toggle.Value and 27 or 3, 3) })

        if Config.Callback then
            task.spawn(Config.Callback, Toggle.Value)
        end
    end

    Row.MouseButton1Click:Connect(function()
        Toggle.Set(not Toggle.Value)
    end)

    if Toggle.Value then
        Toggle.Set(true)
    end

    Toggle.Row = Row
    ControlUtility.Register(Tab, Config, Toggle)
    return Toggle
end

ControlUtility.AddButton = function(Tab: { [string]: any }, Config: { [string]: any })
    local Window = Tab.Window
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Icon = InstanceUtility.Icon(Row, "chevron-right", 18, UDim2.new(1, -38, 0.5, -9), Window.Theme.Accent)

    ThemeUtility.Bind(Window, Icon, function(Obj, T)
        Obj.ImageColor3 = T.Accent
    end)

    Row.MouseButton1Click:Connect(function()
        InstanceUtility.Tween(Icon, 0.14, { Position = UDim2.new(1, -31, 0.5, -9) })
        task.delay(0.14, function()
            if Icon.Parent then
                InstanceUtility.Tween(Icon, 0.2, { Position = UDim2.new(1, -38, 0.5, -9) })
            end
        end)
        if Config.Callback then
            task.spawn(Config.Callback)
        end
    end)

    return Row
end

ControlUtility.GetAlpha = function(Target: GuiObject, Position: Vector3)
    local x = (Position.X - Target.AbsolutePosition.X) / math.max(1, Target.AbsoluteSize.X)
    local y = (Position.Y - Target.AbsolutePosition.Y) / math.max(1, Target.AbsoluteSize.Y)
    return math.clamp(x, 0, 1), math.clamp(y, 0, 1)
end

ControlUtility.IsPress = function(Input: InputObject)
    return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

ControlUtility.IsMove = function(Input: InputObject)
    return Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch
end

ControlUtility.Drag = function(Target: GuiObject, Move: (number, number) -> ())
    Target.Active = true

    Target.InputBegan:Connect(function(Input: InputObject)
        if not ControlUtility.IsPress(Input) then return end

        local Scroller = Target:FindFirstAncestorWhichIsA("ScrollingFrame")
        if Scroller then Scroller.ScrollingEnabled = false end

        local Changed
        local Ended

        Move(ControlUtility.GetAlpha(Target, Input.Position))

        Changed = UserInputService.InputChanged:Connect(function(Other: InputObject)
            if not ControlUtility.IsMove(Other) then return end
            Move(ControlUtility.GetAlpha(Target, Other.Position))
        end)

        Ended = UserInputService.InputEnded:Connect(function(Other: InputObject)
            if not ControlUtility.IsPress(Other) then return end
            if Scroller then Scroller.ScrollingEnabled = true end
            Changed:Disconnect()
            Ended:Disconnect()
        end)
    end)
end

ControlUtility.Head = function(Row: Instance, Height: number)
    return InstanceUtility.Create("TextButton", {
        Size = UDim2.new(1, 0, 0, Height),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
    }, Row)
end

ControlUtility.AddSlider = function(Tab: { [string]: any }, Config: { [string]: any })
    local Window = Tab.Window
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Min = Config.Min or 0
    local Max = Config.Max or 100
    local Step = Config.Step or 1
    local Slider = { Value = Min }
    local top = Row.Size.Y.Offset

    Row.Size = UDim2.new(1, 0, 0, top + 20)

    local Label = InstanceUtility.Text(Row, "", 13, QHuyHubSettings.Fonts.Bold, Window.Theme.Accent, UDim2.new(1, -20, 0, top / 2 - 8))
    Label.AnchorPoint = Vector2.new(1, 0)

    local Bar = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -40, 0, 22),
        Position = UDim2.fromOffset(20, top - 10),
        BackgroundTransparency = 1,
    }, Row)

    local Track = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 6),
        Position = UDim2.new(0, 0, 0.5, -3),
        BackgroundColor3 = Color3.fromRGB(52, 52, 60),
        BorderSizePixel = 0,
    }, Bar)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

    local Fill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, Track)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Fill)
    local FillGrad = InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Window.Theme.AccentDeep),
            ColorSequenceKeypoint.new(1, ThemeUtility.Brighten(Window.Theme.Accent, 0.15)),
        }),
    }, Fill)

    local Knob = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(15, 15),
        Position = UDim2.new(0, -7.5, 0.5, -7.5),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Track)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)

    ThemeUtility.Bind(Window, Fill, function(_, T)
        FillGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, T.AccentDeep),
            ColorSequenceKeypoint.new(1, ThemeUtility.Brighten(T.Accent, 0.15)),
        })
        Label.TextColor3 = T.Accent
    end)

    Slider.Set = function(arg1: any, arg2: any)
        local Value = if arg1 == Slider then arg2 else arg1
        local v = math.clamp(Min + math.floor((Value - Min) / Step + 0.5) * Step, Min, Max)
        local alpha = (v - Min) / math.max(0.0001, Max - Min)

        Label.Text = string.format("%." .. (Config.Decimals or 0) .. "f", v) .. (Config.Suffix or "")
        InstanceUtility.Tween(Fill, 0.14, { Size = UDim2.fromScale(alpha, 1) })
        InstanceUtility.Tween(Knob, 0.14, { Position = UDim2.new(alpha, -7.5, 0.5, -7.5) })

        if v == Slider.Value then return end
        Slider.Value = v

        if Config.Callback then
            task.spawn(Config.Callback, v)
        end
    end

    ControlUtility.Drag(Bar, function(x: number)
        Slider.Set(Min + (Max - Min) * x)
    end)

    Slider.Set(Config.Default ~= nil and Config.Default or Min)

    Slider.Row = Row
    ControlUtility.Register(Tab, Config, Slider)
    return Slider
end

ControlUtility.GetChoice = function(Dropdown: { [string]: any }, Values: { string })
    if not Dropdown.Multi then return Dropdown.Value or "None" end
    local out = {}
    for _, Name in ipairs(Values) do
        if Dropdown.Picked[Name] then
            table.insert(out, Name)
        end
    end
    if #out == 0 then return "None" end
    return table.concat(out, ", ")
end

ControlUtility.AddDropdown = function(Tab: { [string]: any }, Config: { [string]: any })
    local Window = Tab.Window
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Values = Config.Values or {}
    local Dropdown = { Value = Config.Default, Multi = Config.Multi == true, Open = false, Options = {} }
    local top = Row.Size.Y.Offset

    if Dropdown.Multi then
        Dropdown.Value = {}
    end

    Row.ClipsDescendants = true

    local Label = InstanceUtility.Text(Row, "", 13, QHuyHubSettings.Fonts.Medium, QHuyHubSettings.Muted, UDim2.new(1, -46, 0, top / 2 - 8))
    Label.AnchorPoint = Vector2.new(1, 0)
    Label.AutomaticSize = Enum.AutomaticSize.None
    Label.Size = UDim2.fromOffset(160, 16)
    Label.TextXAlignment = Enum.TextXAlignment.Right
    Label.TextTruncate = Enum.TextTruncate.AtEnd

    local Arrow = InstanceUtility.Icon(Row, "chevron-right", 16, UDim2.new(1, -36, 0, top / 2 - 8), Window.Theme.Accent)
    Arrow.Rotation = 90

    ThemeUtility.Bind(Window, Arrow, function(Obj, T)
        Obj.ImageColor3 = T.Accent
    end)

    local List = InstanceUtility.Create("ScrollingFrame", {
        Size = UDim2.new(1, -24, 0, math.min(#Values, 6) * 34),
        CanvasSize = UDim2.fromOffset(0, #Values * 34),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Window.Theme.Accent,
        Position = UDim2.fromOffset(12, top),
        BackgroundTransparency = 1,
    }, Row)

    ThemeUtility.Bind(Window, List, function(Obj, T)
        Obj.ScrollBarImageColor3 = T.Accent
    end)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, List)

    Dropdown.Refresh = function()
        Label:SetAttribute("En", nil)
        Label.Text = LanguageUtility.Say(ControlUtility.GetChoice(Dropdown, Values))
        LanguageUtility.Dropdowns[Dropdown] = true

        for Name, Option in pairs(Dropdown.Options) do
            local on = Dropdown.Multi and Dropdown.Picked[Name] or Dropdown.Value == Name
            Option.BackgroundColor3 = Window.Theme.Accent
            InstanceUtility.Tween(Option, 0.2, {
                BackgroundTransparency = on and 0.82 or 1,
                TextColor3 = on and QHuyHubSettings.White or QHuyHubSettings.Muted,
            })
        end
    end

    table.insert(Window.ThemeCallbacks, function()
        Dropdown.Refresh()
    end)

    Dropdown.Toggle = function(Open: boolean)
        Dropdown.Open = Open
        InstanceUtility.Tween(Row, 0.35, { Size = UDim2.new(1, 0, 0, Open and top + math.min(#Values, 6) * 34 + 8 or top) })
        InstanceUtility.Tween(Arrow, 0.35, { Rotation = Open and 270 or 90 })
    end

    Dropdown.Set = function(arg1: any, arg2: any)
        local Value = if arg1 == Dropdown then arg2 else arg1
        if Dropdown.Multi then
            local picked, list = {}, {}
            for Key, On in pairs(type(Value) == "table" and Value or {}) do
                picked[if type(Key) == "number" then On else Key] = true
            end
            for _, Name in ipairs(Values) do
                if picked[Name] then
                    table.insert(list, Name)
                end
            end
            for Name in pairs(picked) do
                if not table.find(list, Name) then
                    table.insert(list, Name)
                end
            end
            Dropdown.Picked, Value = picked, list
        end

        Dropdown.Value = Value
        Dropdown.Refresh()

        if Config.Callback then
            task.spawn(Config.Callback, Value)
        end
    end

    Dropdown.Pick = function(Name: string)
        if not Dropdown.Multi then
            Dropdown.Toggle(false)
            Dropdown.Set(Name)
            return
        end
        Dropdown.Picked[Name] = not Dropdown.Picked[Name] or nil
        Dropdown.Set(Dropdown.Picked)
    end

    Dropdown.AddOption = function(Order: number, Name: string)
        local Option = InstanceUtility.Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Window.Theme.Accent,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            FontFace = QHuyHubSettings.Fonts.Medium,
            Text = Name,
            TextSize = 13,
            TextColor3 = QHuyHubSettings.Muted,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = Order,
        }, List)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Option)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12) }, Option)

        Option.MouseButton1Click:Connect(function()
            Dropdown.Pick(Name)
        end)

        Dropdown.Options[Name] = Option
    end

    Dropdown.SetValues = function(arg1: any, arg2: any)
        local New = if arg1 == Dropdown then arg2 else arg1
        for _, Option in pairs(Dropdown.Options) do
            Option:Destroy()
        end
        Values = New
        Dropdown.Options = {}
        List.Size = UDim2.new(1, -24, 0, math.min(#Values, 6) * 34)
        List.CanvasSize = UDim2.fromOffset(0, #Values * 34)

        for Order, Name in ipairs(Values) do
            Dropdown.AddOption(Order, Name)
        end

        Dropdown.Toggle(Dropdown.Open)
        Dropdown.Refresh()
    end

    for Order, Name in ipairs(Values) do
        Dropdown.AddOption(Order, Name)
    end

    ControlUtility.Head(Row, top).MouseButton1Click:Connect(function()
        Dropdown.Toggle(not Dropdown.Open)
    end)

    if Dropdown.Multi then
        Dropdown.Picked = {}
        Dropdown.Value = {}
        for _, Name in ipairs(Config.Default or {}) do
            Dropdown.Picked[Name] = true
            table.insert(Dropdown.Value, Name)
        end
    end

    Dropdown.Refresh()
    Dropdown.Row = Row
    ControlUtility.Register(Tab, Config, Dropdown)
    return Dropdown
end

ControlUtility.AddInput = function(Tab: { [string]: any }, Config: { [string]: any })
    local Window = Tab.Window
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Input = { Value = Config.Default or "" }

    local Box = InstanceUtility.Create("TextBox", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -20, 0.5, 0),
        Size = UDim2.fromOffset(166, 32),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.92,
        FontFace = QHuyHubSettings.Fonts.Medium,
        Text = Input.Value,
        PlaceholderText = Config.Placeholder or "Type here",
        PlaceholderColor3 = Color3.fromRGB(115, 115, 125),
        TextSize = 13,
        TextColor3 = QHuyHubSettings.White,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
    }, Row)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 10) }, Box)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, Box)

    local Stroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Transparency = 0.86,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Box)

    Input.Set = function(arg1: any, arg2: any)
        local Value = if arg1 == Input then arg2 else arg1
        Input.Value = tostring(Value)
        Box.Text = Input.Value
        if Config.Callback then
            task.spawn(Config.Callback, Config.Numeric and tonumber(Value) or Value)
        end
    end

    Input.SetPlaceholder = function(arg1: any, arg2: any)
        local Text = if arg1 == Input then arg2 else arg1
        Box.PlaceholderText = Text
    end

    Box.Focused:Connect(function()
        InstanceUtility.Tween(Stroke, 0.2, { Color = Window.Theme.Accent, Transparency = 0.2 })
    end)

    Box.FocusLost:Connect(function()
        InstanceUtility.Tween(Stroke, 0.2, { Color = Color3.new(1, 1, 1), Transparency = 0.86 })
        if Config.Numeric and not tonumber(Box.Text) then
            Box.Text = Input.Value
            return
        end
        Input.Set(Box.Text)
    end)

    Row.MouseButton1Click:Connect(function()
        Box:CaptureFocus()
    end)

    Input.Row = Row
    ControlUtility.Register(Tab, Config, Input)
    return Input
end

ControlUtility.AddColor = function(Tab: { [string]: any }, Config: { [string]: any })
    local Window = Tab.Window
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Picker = { Value = Config.Default or Window.Theme.Accent, Open = false }
    local top = Row.Size.Y.Offset
    local h, s, v = Picker.Value:ToHSV()

    Row.ClipsDescendants = true

    local HexTag = InstanceUtility.Text(Row, "#" .. string.upper(Picker.Value:ToHex()), 11, QHuyHubSettings.Fonts.Bold, QHuyHubSettings.Muted, UDim2.new(1, -72, 0, top / 2 - 7))
    HexTag.AnchorPoint = Vector2.new(1, 0)

    local Swatch = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(44, 24),
        Position = UDim2.new(1, -64, 0, top / 2 - 12),
        BackgroundColor3 = Picker.Value,
    }, Row)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 8) }, Swatch)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.65 }, Swatch)

    local Square = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, -82, 0, 118),
        Position = UDim2.fromOffset(20, top + 8),
        BackgroundColor3 = Color3.fromHSV(h, 1, 1),
    }, Row)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Square)

    local Light = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1) }, Square)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Light)
    InstanceUtility.Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }, Light)

    local Dark = InstanceUtility.Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0) }, Square)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 12) }, Dark)
    InstanceUtility.Create("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, Dark)

    local Dot = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(12, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        ZIndex = 2,
    }, Square)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Dot)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }, Dot)

    local Hue = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(18, 118),
        Position = UDim2.new(1, -38, 0, top + 8),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }, Row)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 9) }, Hue)

    local Keys = {}
    for Index = 0, 6 do
        table.insert(Keys, ColorSequenceKeypoint.new(Index / 6, Color3.fromHSV(Index / 6, 1, 1)))
    end
    InstanceUtility.Create("UIGradient", { Color = ColorSequence.new(Keys), Rotation = 90 }, Hue)

    local Mark = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 6, 0, 4),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, Hue)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Mark)

    Picker.Refresh = function(Silent: boolean?)
        Picker.Value = Color3.fromHSV(h, s, v)
        Swatch.BackgroundColor3 = Picker.Value
        HexTag.Text = "#" .. string.upper(Picker.Value:ToHex())
        Square.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
        Dot.Position = UDim2.fromScale(s, 1 - v)
        Mark.Position = UDim2.fromScale(0.5, h)

        if not Silent and Config.Callback then
            task.spawn(Config.Callback, Picker.Value)
        end
    end

    Picker.Set = function(arg1: any, arg2: any, arg3: any)
        local Value, Silent
        if arg1 == Picker then
            Value, Silent = arg2, arg3
        else
            Value, Silent = arg1, arg2
        end
        h, s, v = Value:ToHSV()
        Picker.Refresh(Silent)
    end

    ControlUtility.Drag(Square, function(x: number, y: number)
        s = x
        v = 1 - y
        Picker.Refresh()
    end)

    ControlUtility.Drag(Hue, function(_: number, y: number)
        h = y
        Picker.Refresh()
    end)

    Picker.Toggle = function(Open: boolean)
        Picker.Open = Open
        InstanceUtility.Tween(Row, 0.35, { Size = UDim2.new(1, 0, 0, Open and top + 140 or top) })
    end

    ControlUtility.Head(Row, top).MouseButton1Click:Connect(function()
        Picker.Toggle(not Picker.Open)
    end)

    Dot.Position = UDim2.fromScale(s, 1 - v)
    Mark.Position = UDim2.fromScale(0.5, h)

    Picker.Row = Row
    ControlUtility.Register(Tab, Config, Picker)
    return Picker
end

ControlUtility.AddLabel = function(Tab: { [string]: any }, Text: string)
    local Label = InstanceUtility.Text(Tab.Container, Text, 13, QHuyHubSettings.Fonts.Medium, QHuyHubSettings.Muted, UDim2.new())
    Label.AutomaticSize = Enum.AutomaticSize.Y
    Label.Size = UDim2.new(1, 0, 0, 0)
    Label.TextWrapped = true
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 20), PaddingRight = UDim.new(0, 20), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, Label)
    return Label
end

ControlUtility.AddKeybind = function(Tab: { [string]: any }, Config: { [string]: any })
    local Row = ControlUtility.Row(Tab, Config.Name, Config.Desc)
    local Keybind = { Value = Config.Default, Listening = false }

    local Pill = InstanceUtility.Create("TextLabel", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -20, 0.5, 0),
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.89,
        FontFace = QHuyHubSettings.Fonts.Bold,
        Text = "",
        TextSize = 12,
        TextColor3 = QHuyHubSettings.White,
    }, Row)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 8) }, Pill)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, Pill)
    InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.84 }, Pill)

    Keybind.Set = function(arg1: any, arg2: any)
        local Value = if arg1 == Keybind then arg2 else arg1
        local changed = Keybind.Value ~= Value
        Keybind.Value = Value
        Keybind.Listening = false
        Pill.Text = Value and Value.Name or "None"
        if changed and Config.OnChanged then
            task.spawn(Config.OnChanged, Value)
        end
    end

    Keybind.Press = function(Input: InputObject, Processed: boolean)
        if Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if Keybind.Listening then
            Keybind.Set(Input.KeyCode ~= Enum.KeyCode.Escape and Input.KeyCode or nil)
            return
        end
        if Processed then return end
        if Input.KeyCode ~= Keybind.Value then return end
        if not Config.Callback then return end
        task.spawn(Config.Callback)
    end

    Row.MouseButton1Click:Connect(function()
        Keybind.Listening = true
        Pill.Text = "..."
    end)

    table.insert(Tab.Window.Connections, UserInputService.InputBegan:Connect(Keybind.Press))

    Keybind.Value = Config.Default
    Pill.Text = Config.Default and Config.Default.Name or "None"
    Keybind.Row = Row
    ControlUtility.Register(Tab, Config, Keybind)
    return Keybind
end

--// Tab Utility
TabUtility.CreateContainer = function(Parent: Instance, Slot: number)
    local Container = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(Slot, 0),
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
    }, Parent)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Container)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 14) }, Container)
    return Container
end

TabUtility.Select = function(Tab: { [string]: any }, SubTab: { [string]: any })
    local Window = Tab.Window
    Tab.SelectedSubTab = SubTab
    InstanceUtility.Slide(Tab.Slides, { Position = UDim2.fromScale(-SubTab.Slot, 0) })

    for _, Other in ipairs(Tab.SubTabs) do
        InstanceUtility.Slide(Other.Container, { Position = UDim2.new(Other.Slot, 0, 0, Other == SubTab and 0 or QHuyHubSettings.SlideDrop) })
    end

    for _, Other in ipairs(Tab.SubTabs) do
        InstanceUtility.Tween(Other.Pill, 0.25, {
            BackgroundTransparency = Other == SubTab and 0 or 0.9,
            BackgroundColor3 = Other == SubTab and Window.Theme.Accent or Color3.new(1, 1, 1),
        })
    end
end

TabUtility.AddSubTab = function(Tab: { [string]: any }, Name: string)
    local Window = Tab.Window
    local Pill = InstanceUtility.Create("TextButton", {
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 36),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        AutoButtonColor = false,
        FontFace = QHuyHubSettings.Fonts.Bold,
        Text = Name,
        TextSize = 13,
        TextColor3 = Color3.new(1, 1, 1),
    }, Tab.Pills)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Pill)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) }, Pill)

    local SubTab = {
        Window = Window,
        Parent = Tab,
        Pill = Pill,
        Slot = #Tab.SubTabs,
        Container = TabUtility.CreateContainer(Tab.Slides, #Tab.SubTabs),
        AddSection = SectionUtility.AddSection,
        AddToggle = ControlUtility.AddToggle,
        AddButton = ControlUtility.AddButton,
        AddSlider = ControlUtility.AddSlider,
        AddDropdown = ControlUtility.AddDropdown,
        AddInput = ControlUtility.AddInput,
        AddColor = ControlUtility.AddColor,
        AddKeybind = ControlUtility.AddKeybind,
        AddLabel = ControlUtility.AddLabel,
    }

    ThemeUtility.Bind(Window, Pill, function(Obj, T)
        if Tab.SelectedSubTab == SubTab then
            Obj.BackgroundColor3 = T.Accent
        end
    end)

    table.insert(Tab.SubTabs, SubTab)
    Tab.HasSubTabs = true
    Tab.Container.Visible = false
    Tab.Clip.Visible = true
    Tab.Pills.Visible = true

    Pill.MouseButton1Click:Connect(function()
        TabUtility.Select(Tab, SubTab)
    end)

    if #Tab.SubTabs == 1 then
        TabUtility.Select(Tab, SubTab)
    end

    return SubTab
end

TabUtility.AddCard = function(Window: { [string]: any }, Tab: { [string]: any }, Parent: Instance, Wide: boolean)
    local Card = CardUtility.Create(Window, Parent, Wide and UDim2.fromOffset(288, 118) or UDim2.fromOffset(214, 102), UDim2.new(), 20)
    local Fonts = QHuyHubSettings.Fonts

    Card.LayoutOrder = Tab.Index

    -- Glowing Bottom Accent Line on Quick Access Cards
    if not Wide then
        local GlowBar = InstanceUtility.Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -1),
            Size = UDim2.fromOffset(72, 2),
            BackgroundColor3 = Window.Theme.Accent,
            BorderSizePixel = 0,
        }, Card)
        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, GlowBar)
        ThemeUtility.Bind(Window, GlowBar, function(Obj, T)
            Obj.BackgroundColor3 = T.Accent
        end)

        InstanceUtility.Text(Card, Tab.Name, 19, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(18, 16))
        local Desc = InstanceUtility.Text(Card, Tab.Desc, 12, Fonts.Medium, Color3.fromRGB(172, 168, 174), UDim2.fromOffset(18, 44))
        Desc.AutomaticSize = Enum.AutomaticSize.None
        Desc.Size = UDim2.fromOffset(128, 38)
        Desc.TextWrapped = true
        Desc.TextYAlignment = Enum.TextYAlignment.Top

        local Ic = InstanceUtility.Icon(Card, Tab.Icon, 34, UDim2.new(1, -50, 0.5, -17), Window.Theme.Accent)
        ThemeUtility.Bind(Window, Ic, function(Obj, T)
            Obj.ImageColor3 = T.Accent
        end)
    else
        CardUtility.Tile(Window, Card, Tab.Icon, UDim2.fromOffset(16, 18), 44)
        InstanceUtility.Text(Card, Tab.Name, 18, Fonts.Bold, QHuyHubSettings.White, UDim2.fromOffset(74, 21))
        local Desc = InstanceUtility.Text(Card, Tab.Desc, 12, Fonts.Medium, Color3.fromRGB(165, 165, 174), UDim2.fromOffset(18, 72))
        Desc.AutomaticSize = Enum.AutomaticSize.None
        Desc.Size = UDim2.fromOffset(252, 34)
        Desc.TextWrapped = true
        Desc.TextYAlignment = Enum.TextYAlignment.Top
        InstanceUtility.Text(Card, string.format("%02d", Tab.Index), 10, Fonts.Bold, Color3.fromRGB(125, 125, 134), UDim2.new(1, -32, 0, 14))
    end

    Card.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, Tab.PageName)
    end)

    Card.MouseEnter:Connect(function()
        if Window.Current ~= "Page" and Window.Current ~= "Home" then return end
        Window.Hover = Tab.Index
        CameraUtility.Go(Window, { PageUtility.GetPose(Window, "Page") })
    end)

    return Card
end

--// THEME STUDIO PAGE (Visual Presets Strip + Real-time Controls)
StudioUtility.Build = function(Window: { [string]: any })
    local Page = PageUtility.Create(Window, "Settings")
    local Fonts = QHuyHubSettings.Fonts

    -- Studio Header
    local Tag = InstanceUtility.Text(Page, "L I V E   C U S T O M I Z E R", 11, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(18, 8))
    InstanceUtility.Text(Page, "THEME STUDIO", 26, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(16, 22))
    ThemeUtility.Bind(Window, Tag, function(Obj, T)
        Obj.TextColor3 = T.Accent
    end)

    -- Header Quick Actions (Save & Reset)
    local Actions = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -16, 0, 14),
        Size = UDim2.fromOffset(0, 38),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
    }, Page)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Actions)

    local ResetBtn = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromOffset(0, 36),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.9,
        AutoButtonColor = false,
        FontFace = Fonts.Bold,
        Text = "Reset",
        TextSize = 13,
        TextColor3 = QHuyHubSettings.White,
        LayoutOrder = 1,
    }, Actions)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, ResetBtn)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) }, ResetBtn)

    local SaveBtn = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromOffset(0, 36),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Window.Theme.Accent,
        AutoButtonColor = false,
        FontFace = Fonts.Bold,
        Text = "Save Theme",
        TextSize = 13,
        TextColor3 = Color3.new(1, 1, 1),
        LayoutOrder = 2,
    }, Actions)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SaveBtn)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 20), PaddingRight = UDim.new(0, 20) }, SaveBtn)
    ThemeUtility.Bind(Window, SaveBtn, function(Obj, T)
        Obj.BackgroundColor3 = T.Accent
    end)

    -- Visual Color Preset Swatch Carousel
    local PresetStrip = InstanceUtility.Create("ScrollingFrame", {
        Position = UDim2.fromOffset(12, 62),
        Size = UDim2.new(1, -24, 0, 58),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarThickness = 0,
    }, Page)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, PresetStrip)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }, PresetStrip)

    local Container = TabUtility.CreateContainer(Page, 0)
    Container.Position = UDim2.fromOffset(12, 126)
    Container.Size = UDim2.new(1, -24, 1, -134)

    local TabProxy = {
        Window = Window,
        Name = "THEME STUDIO",
        PageName = "Settings",
        Container = Container,
        AddSection = SectionUtility.AddSection,
    }

    -- Sections
    local ColorsSec = TabProxy:AddSection({ Name = "COLORS & PALETTE", Desc = "Live accent & glass tints", Icon = "sliders-horizontal" })
    local GlassSec = TabProxy:AddSection({ Name = "GLASS & EFFECTS", Desc = "See-through opacity & glow", Icon = "eye" })
    local CarSec = TabProxy:AddSection({ Name = "3D CAR & STAGE", Desc = "Supercar paint & performance", Icon = "zap" })
    local SysSec = TabProxy:AddSection({ Name = "SYSTEM & CONFIG", Desc = "Scale, language & keybind", Icon = "settings" })

    local AccentPicker, DeepPicker, SurfacePicker, BgPicker

    local function SelectPreset(P: { [string]: any })
        Window.Theme.Preset = P.Name
        Window.Theme.Accent = P.Accent
        Window.Theme.AccentDeep = P.AccentDeep
        Window.Theme.Surface = P.Surface
        Window.Theme.Black = P.Black
        AccentPicker.Set(P.Accent, true)
        DeepPicker.Set(P.AccentDeep, true)
        SurfacePicker.Set(P.Surface, true)
        BgPicker.Set(P.Black, true)
        ThemeUtility.Apply(Window)
    end

    local PresetButtons = {}
    for Order, P in ipairs(QHuyHubSettings.Presets) do
        local Chip = InstanceUtility.Create("TextButton", {
            Size = UDim2.fromOffset(0, 46),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Window.Theme.Surface,
            BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.05, 0.9),
            AutoButtonColor = false,
            Text = "",
            LayoutOrder = Order,
        }, PresetStrip)
        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 14) }, Chip)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 16) }, Chip)
        local ChipStroke = InstanceUtility.Create("UIStroke", { Color = P.Accent, Thickness = 1.4, Transparency = 0.65 }, Chip)

        local Orb = InstanceUtility.Create("Frame", {
            Size = UDim2.fromOffset(22, 22),
            Position = UDim2.new(0, 0, 0.5, -11),
            BackgroundColor3 = Color3.new(1, 1, 1),
        }, Chip)
        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Orb)
        InstanceUtility.Create("UIGradient", {
            Rotation = 45,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, P.Accent),
                ColorSequenceKeypoint.new(1, P.AccentDeep),
            }),
        }, Orb)

        local Label = InstanceUtility.Text(Chip, P.Name, 13, Fonts.Bold, QHuyHubSettings.White, UDim2.new(0, 32, 0.5, -8))
        Label.AutomaticSize = Enum.AutomaticSize.X
        Label.Size = UDim2.fromOffset(0, 16)

        ThemeUtility.Bind(Window, Chip, function(Obj, T)
            Obj.BackgroundColor3 = T.Surface
            Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.05, 0.9)
            local active = T.Preset == P.Name
            ChipStroke.Transparency = active and 0.1 or 0.78
            ChipStroke.Thickness = active and 2 or 1.2
        end)

        Chip.MouseButton1Click:Connect(function()
            SelectPreset(P)
        end)
        PresetButtons[P.Name] = Chip
    end

    AccentPicker = ColorsSec:AddColor({
        Name = "Accent Color",
        Default = Window.Theme.Accent,
        Callback = function(C)
            Window.Theme.Accent = C
            Window.Theme.Preset = "Custom"
            ThemeUtility.Apply(Window)
        end,
    })

    DeepPicker = ColorsSec:AddColor({
        Name = "Secondary Glow",
        Default = Window.Theme.AccentDeep,
        Callback = function(C)
            Window.Theme.AccentDeep = C
            Window.Theme.Preset = "Custom"
            ThemeUtility.Apply(Window)
        end,
    })

    SurfacePicker = ColorsSec:AddColor({
        Name = "Panel Surface",
        Default = Window.Theme.Surface,
        Callback = function(C)
            Window.Theme.Surface = C
            Window.Theme.Preset = "Custom"
            ThemeUtility.Apply(Window)
        end,
    })

    BgPicker = ColorsSec:AddColor({
        Name = "Main Backdrop",
        Default = Window.Theme.Black,
        Callback = function(C)
            Window.Theme.Black = C
            Window.Theme.Preset = "Custom"
            ThemeUtility.Apply(Window)
        end,
    })

    local MainTransSlider = GlassSec:AddSlider({
        Name = "Main Transparency",
        Min = 0, Max = 95, Step = 1, Suffix = "%",
        Default = math.floor(Window.Theme.MainTransparency * 100 + 0.5),
        Callback = function(v)
            Window.Theme.MainTransparency = v / 100
            ThemeUtility.Apply(Window)
        end,
    })

    local GlassTransSlider = GlassSec:AddSlider({
        Name = "Glass Opacity",
        Min = 0, Max = 95, Step = 1, Suffix = "%",
        Default = math.floor(Window.Theme.GlassTransparency * 100 + 0.5),
        Callback = function(v)
            Window.Theme.GlassTransparency = v / 100
            ThemeUtility.Apply(Window)
        end,
    })

    local DimSlider = GlassSec:AddSlider({
        Name = "Stage Darkness",
        Min = 0, Max = 100, Step = 1, Suffix = "%",
        Default = Window.Theme.StageDim >= 0 and math.floor(Window.Theme.StageDim * 100 + 0.5) or 35,
        Callback = function(v)
            Window.Theme.StageDim = v / 100
            ThemeUtility.Apply(Window)
        end,
    })

    local StrokeSlider = GlassSec:AddSlider({
        Name = "Border Glow",
        Min = 0, Max = 100, Step = 1, Suffix = "%",
        Default = math.floor(Window.Theme.StrokeOpacity * 100 + 0.5),
        Callback = function(v)
            Window.Theme.StrokeOpacity = v / 100
            ThemeUtility.Apply(Window)
        end,
    })

    local GlowSlider = GlassSec:AddSlider({
        Name = "Ambient Glow & Topo",
        Min = 0, Max = 100, Step = 1, Suffix = "%",
        Default = math.floor(Window.Theme.GlowIntensity * 100 + 0.5),
        Callback = function(v)
            Window.Theme.GlowIntensity = v / 100
            ThemeUtility.Apply(Window)
        end,
    })

    local CornerSlider = GlassSec:AddSlider({
        Name = "Corner Radius",
        Min = 12, Max = 46, Step = 1, Suffix = "px",
        Default = Window.Theme.CornerRadius,
        Callback = function(v)
            Window.Theme.CornerRadius = v
            ThemeUtility.Apply(Window)
        end,
    })

    local LiteToggle = CarSec:AddToggle({
        Name = "Lite Mode (Hide 3D Car)",
        Default = Window.Lite,
        Callback = function(On)
            local Kind = On and "Weak" or "Strong"
            pcall(function()
                if not isfolder("QHuyHub") then makefolder("QHuyHub") end
                writefile(QHuyHubSettings.DevicePath, HttpService:JSONEncode({ Device = Kind }))
            end)
            Window.Lite = On
            Window.Banner.Visible = On
            if Window.EngineStat then
                Window.EngineStat.Text = On and "LITE" or "3D CAR"
            end
            Window.Settled = nil
            if not On and not Window.Car then
                task.spawn(CarUtility.Load, Window)
            end
        end,
    })

    local PaintPicker = CarSec:AddColor({
        Name = "Car Body Paint",
        Default = Window.Theme.CarPaint,
        Callback = function(C)
            Window.Theme.CarPaint = C
            CarUtility.ApplyCustomLook(Window)
        end,
    })

    local LightSyncToggle = CarSec:AddToggle({
        Name = "Sync Car Lights",
        Default = Window.Theme.SyncCarLights,
        Callback = function(On)
            Window.Theme.SyncCarLights = On
            CarUtility.ApplyCustomLook(Window)
        end,
    })

    local GhostToggle = CarSec:AddToggle({
        Name = "Ghost Watermark",
        Default = Window.Theme.ShowGhost,
        Callback = function(On)
            Window.Theme.ShowGhost = On
            if Window.Ghost and Window.IntroDone then
                InstanceUtility.Tween(Window.Ghost, 0.35, { TextTransparency = (Window.Current == "Home" and On) and 0.76 or 1 })
            end
        end,
    })

    local ScaleSlider = SysSec:AddSlider({
        Name = "UI Scale",
        Min = 0.55, Max = 1.15, Step = 0.05, Decimals = 2,
        Default = Window.Theme.Scale,
        Callback = function(v)
            Window.Theme.Scale = v
            ThemeUtility.Apply(Window)
        end,
    })

    SysSec:AddDropdown({
        Name = "Language",
        Values = { "English", "Tiếng Việt" },
        Default = Window.Language or "English",
        Callback = function(Lang)
            Window.SetLanguage(Lang)
            if Window.OnLanguage then
                pcall(Window.OnLanguage, Lang)
            end
        end,
    })

    local KeyBindCtrl = SysSec:AddKeybind({
        Name = "Toggle UI Key",
        Default = Window.Theme.ToggleKey,
        OnChanged = function(Key)
            Window.Theme.ToggleKey = Key or Enum.KeyCode.RightControl
            QHuyHubSettings.ToggleKey = Window.Theme.ToggleKey
        end,
    })

    SaveBtn.MouseButton1Click:Connect(function()
        if ThemeUtility.Save(Window) then
            WindowUtility.Notify(Window, { Title = "THEME STUDIO", Content = "Theme saved!", Time = 3 })
        end
    end)

    ResetBtn.MouseButton1Click:Connect(function()
        local Def = ThemeUtility.Default()
        Window.Theme = Def
        pcall(delfile, QHuyHubSettings.ThemePath)
        SelectPreset(QHuyHubSettings.Presets[1])
        MainTransSlider.Set(math.floor(Def.MainTransparency * 100))
        GlassTransSlider.Set(math.floor(Def.GlassTransparency * 100))
        DimSlider.Set(35)
        Window.Theme.StageDim = -1
        StrokeSlider.Set(math.floor(Def.StrokeOpacity * 100))
        GlowSlider.Set(math.floor(Def.GlowIntensity * 100))
        CornerSlider.Set(Def.CornerRadius)
        ScaleSlider.Set(Def.Scale)
        PaintPicker.Set(Def.CarPaint)
        LightSyncToggle.Set(Def.SyncCarLights)
        GhostToggle.Set(Def.ShowGhost)
        KeyBindCtrl.Set(Def.ToggleKey)
        ThemeUtility.Apply(Window)
        WindowUtility.Notify(Window, { Title = "THEME STUDIO", Content = "Reset to default theme!", Time = 3 })
    end)

    Window.SyncLiteToggle = function(isLite: boolean)
        LiteToggle.Value = isLite
        if Window.EngineStat then
            Window.EngineStat.Text = isLite and "LITE" or "3D CAR"
        end
    end
end

--// Floating Top Dynamic Island & Command Clusters
WindowUtility.MovePill = function(Window: { [string]: any }, Name: string)
    local Info = Window.NavButtons[Name]
    if not Info then return end
    local s = Window.Scale.Scale
    InstanceUtility.Tween(Window.NavPill, 0.5, {
        Position = UDim2.fromOffset((Info.Button.AbsolutePosition.X - Window.NavList.AbsolutePosition.X) / s, 0),
        Size = UDim2.fromOffset(Info.Button.AbsoluteSize.X / s, 36),
    })
end

WindowUtility.BuildTop = function(Window: { [string]: any }, Config: { [string]: any })
    local Fonts = QHuyHubSettings.Fonts

    local Top = InstanceUtility.Create("Frame", {
        Name = "Top",
        Position = UDim2.fromOffset(0, 16),
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundTransparency = 1,
        ZIndex = 7,
    }, Window.Main)

    -- 1. Left Floating Brand Pill (Draggable)
    local Brand = InstanceUtility.Create("Frame", {
        Position = UDim2.fromOffset(22, 2),
        Size = UDim2.fromOffset(210, 48),
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.04, 0.95),
    }, Top)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Brand)
    local BrandStroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.84 }, Brand)

    local LogoBg = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(34, 34),
        Position = UDim2.fromOffset(7, 7),
        BackgroundColor3 = Window.Theme.Accent,
        BackgroundTransparency = 0.82,
    }, Brand)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, LogoBg)
    InstanceUtility.Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(24, 24),
        BackgroundTransparency = 1,
        Image = QHuyHubSettings.Logo,
    }, LogoBg)

    local BrandTitle = InstanceUtility.Text(Brand, Config.Title or "QHUY HUB", 15, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(50, 9))
    BrandTitle.AutomaticSize = Enum.AutomaticSize.None
    BrandTitle.Size = UDim2.fromOffset(146, 17)
    BrandTitle.TextTruncate = Enum.TextTruncate.AtEnd

    local BrandSub = InstanceUtility.Text(Brand, Config.SubTitle or "SPATIAL GLASS", 10, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(50, 27))
    BrandSub.AutomaticSize = Enum.AutomaticSize.None
    BrandSub.Size = UDim2.fromOffset(146, 14)
    BrandSub.TextTruncate = Enum.TextTruncate.AtEnd

    ThemeUtility.Bind(Window, Brand, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.04, 0.95)
        BrandStroke.Transparency = 1 - T.StrokeOpacity * 0.45
        LogoBg.BackgroundColor3 = T.Accent
        BrandSub.TextColor3 = T.Accent
    end)

    -- 2. Center Dynamic Island Navigation
    local Nav = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, -18, 0, 2),
        Size = UDim2.fromOffset(0, 48),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.04, 0.95),
    }, Top)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Nav)
    local NavStroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.84 }, Nav)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, Nav)

    Window.NavPill = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(0, 36),
        BackgroundColor3 = Window.Theme.Accent,
    }, Nav)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Window.NavPill)
    local NavPillGrad = InstanceUtility.Create("UIGradient", {
        Rotation = 25,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(Window.Theme.Accent, 0.16)),
            ColorSequenceKeypoint.new(1, Window.Theme.AccentDeep),
        }),
    }, Window.NavPill)

    ThemeUtility.Bind(Window, Nav, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.04, 0.95)
        NavStroke.Transparency = 1 - T.StrokeOpacity * 0.45
        Window.NavPill.BackgroundColor3 = Color3.new(1, 1, 1)
        NavPillGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(T.Accent, 0.16)),
            ColorSequenceKeypoint.new(1, T.AccentDeep),
        })
    end)

    Window.NavList = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 36),
        AutomaticSize = Enum.AutomaticSize.X,
        ZIndex = 2,
    }, Nav)
    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, Window.NavList)

    local NavSpecs = {
        { Key = "Home", Text = "Home", Icon = "zap" },
        { Key = "Page", Text = "Tabs", Icon = "server" },
        { Key = "Settings", Text = "Studio", Icon = "sliders-horizontal" },
        { Key = "About", Text = "About", Icon = "crown" },
    }

    for Order, Spec in ipairs(NavSpecs) do
        local Btn = InstanceUtility.Create("TextButton", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 36),
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Text = "",
            LayoutOrder = Order,
        }, Window.NavList)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, Btn)

        local Inner = InstanceUtility.Create("Frame", {
            Size = UDim2.fromOffset(0, 36),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
        }, Btn)
        InstanceUtility.Create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 7),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, Inner)

        local Ic = InstanceUtility.Icon(Inner, Spec.Icon, 14, UDim2.new(), Spec.Key == "Home" and Color3.new(1, 1, 1) or QHuyHubSettings.Muted)
        Ic.LayoutOrder = 1

        local Lbl = InstanceUtility.Text(Inner, Spec.Text, 13, Fonts.Bold, Spec.Key == "Home" and Color3.new(1, 1, 1) or QHuyHubSettings.Muted, UDim2.new())
        Lbl.LayoutOrder = 2

        Btn.MouseButton1Click:Connect(function()
            PageUtility.Show(Window, Spec.Key)
        end)

        Window.NavButtons[Spec.Key] = { Button = Btn, Icon = Ic, Label = Lbl }
    end

    task.delay(0.25, WindowUtility.MovePill, Window, "Home")

    -- 3. Right Command Cluster (Search Pill + Minimize)
    local RightCluster = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -22, 0, 2),
        Size = UDim2.fromOffset(238, 48),
        BackgroundTransparency = 1,
    }, Top)

    Window.SearchBox = InstanceUtility.Create("TextBox", {
        Position = UDim2.fromOffset(0, 3),
        Size = UDim2.fromOffset(186, 42),
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.04, 0.95),
        FontFace = Fonts.Medium,
        PlaceholderText = "Search features...",
        PlaceholderColor3 = Color3.fromRGB(130, 130, 142),
        Text = "",
        TextSize = 13,
        TextColor3 = QHuyHubSettings.White,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
    }, RightCluster)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Window.SearchBox)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 36), PaddingRight = UDim.new(0, 12) }, Window.SearchBox)
    local SearchStroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.84, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Window.SearchBox)
    local SearchIcon = InstanceUtility.Icon(Window.SearchBox, "eye", 15, UDim2.new(0, -23, 0.5, -7.5), Window.Theme.Accent)

    ThemeUtility.Bind(Window, Window.SearchBox, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.04, 0.95)
        SearchStroke.Transparency = 1 - T.StrokeOpacity * 0.45
        SearchIcon.ImageColor3 = T.Accent
    end)

    Window.SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        SearchUtility.Refresh(Window)
    end)

    local MinBtn = InstanceUtility.Create("TextButton", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 3),
        Size = UDim2.fromOffset(42, 42),
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.04, 0.95),
        AutoButtonColor = false,
        FontFace = Fonts.Heavy,
        Text = "—",
        TextSize = 14,
        TextColor3 = QHuyHubSettings.White,
    }, RightCluster)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, MinBtn)
    local MinStroke = InstanceUtility.Create("UIStroke", { Color = Window.Theme.Accent, Transparency = 0.55 }, MinBtn)
    ThemeUtility.Bind(Window, MinBtn, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.04, 0.95)
        MinStroke.Color = T.Accent
    end)
    MinBtn.MouseButton1Click:Connect(function()
        WindowUtility.SetOpen(Window, false)
    end)

    -- Window Dragging from Brand or Top bar
    local origin
    local start

    Top.InputBegan:Connect(function(Input: InputObject)
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
        origin = Input.Position
        start = Window.Main.Position
    end)

    Window.DragEnd = UserInputService.InputEnded:Connect(function(Input: InputObject)
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
        origin = nil
    end)

    Window.DragMove = UserInputService.InputChanged:Connect(function(Input: InputObject)
        if not origin then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then return end
        local d = Input.Position - origin
        Window.Main.Position = UDim2.new(start.X.Scale, start.X.Offset + d.X, start.Y.Scale, start.Y.Offset + d.Y)
    end)

    Window.Top = Top
end

WindowUtility.AddTab = function(Window: { [string]: any }, Config: { [string]: any })
    local Fonts = QHuyHubSettings.Fonts
    local Index = #Window.Tabs + 1
    local PageName = "Tab" .. Index
    local Page = PageUtility.Create(Window, PageName)

    local Tab = {
        Window = Window,
        Name = string.upper(Config.Name),
        Desc = Config.Desc or "",
        Icon = Config.Icon or "settings",
        Index = Index,
        PageName = PageName,
        Page = Page,
        SubTabs = {},
        HasSubTabs = false,
        AddSubTab = TabUtility.AddSubTab,
        AddSection = SectionUtility.AddSection,
        AddToggle = ControlUtility.AddToggle,
        AddButton = ControlUtility.AddButton,
        AddSlider = ControlUtility.AddSlider,
        AddDropdown = ControlUtility.AddDropdown,
        AddInput = ControlUtility.AddInput,
        AddColor = ControlUtility.AddColor,
        AddKeybind = ControlUtility.AddKeybind,
        AddLabel = ControlUtility.AddLabel,
    }

    -- Sleek Integrated Module Header (Back + Icon Tile + Title + SubTabs on the same row!)
    local Back = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromOffset(40, 40),
        Position = UDim2.fromOffset(14, 10),
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.05, 0.92),
        AutoButtonColor = false,
        Text = "",
    }, Page)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Back)
    local BackStroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.84 }, Back)
    InstanceUtility.Icon(Back, "arrow-left", 18, UDim2.fromOffset(11, 11), QHuyHubSettings.White)
    ThemeUtility.Bind(Window, Back, function(Obj, T)
        Obj.BackgroundColor3 = T.Surface
        Obj.BackgroundTransparency = math.clamp(T.GlassTransparency, 0.05, 0.92)
        BackStroke.Transparency = 1 - T.StrokeOpacity * 0.45
    end)

    local Crumb = InstanceUtility.Text(Page, "M O D U L E   /   " .. string.format("%02d", Index), 10, Fonts.Bold, Window.Theme.Accent, UDim2.fromOffset(66, 11))
    ThemeUtility.Bind(Window, Crumb, function(Obj, T)
        Obj.TextColor3 = T.Accent
    end)
    InstanceUtility.Text(Page, Tab.Name, 26, Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(66, 24))

    -- SubTab Pills aligned cleanly to the right of Tab Header
    Tab.Pills = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(290, 12),
        Size = UDim2.new(1, -304, 0, 40),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
        Visible = false,
    }, Page)
    InstanceUtility.Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, Tab.Pills)

    Tab.Container = TabUtility.CreateContainer(Page, 0)
    Tab.Container.Position = UDim2.fromOffset(12, 64)
    Tab.Container.Size = UDim2.new(1, -24, 1, -72)

    Tab.Clip = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(12, 64),
        Size = UDim2.new(1, -24, 1, -72),
        ClipsDescendants = true,
        Visible = false,
    }, Page)

    Tab.Slides = InstanceUtility.Create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, Tab.Clip)
    Page.Visible = false

    Back.MouseButton1Click:Connect(function()
        PageUtility.Show(Window, "Page")
    end)

    table.insert(Window.Tabs, Tab)
    Window.TabByPage[PageName] = Tab

    if Window.ModulesStat then
        Window.ModulesStat.Text = #Window.Tabs .. (#Window.Tabs == 1 and " TAB" or " TABS")
    end

    TabUtility.AddCard(Window, Tab, Window.Quick, false)
    TabUtility.AddCard(Window, Tab, Window.Grid, true)

    return Tab
end

WindowUtility.Dialog = function(Window: { [string]: any }, Config: { [string]: any })
    local Fonts = QHuyHubSettings.Fonts
    local Dialog = {}

    local Shade = InstanceUtility.Create("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        ZIndex = 40,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, Window.Theme.CornerRadius) }, Shade)

    local Card = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 1.5),
        Size = UDim2.fromOffset(460, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Window.Theme.Surface,
    }, Shade)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 26) }, Card)
    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, Card)
    InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 28), PaddingRight = UDim.new(0, 28), PaddingTop = UDim.new(0, 26), PaddingBottom = UDim.new(0, 24) }, Card)

    local Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5 }, Card)
    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(Window.Theme.Accent),
        Rotation = 35,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.8, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, Stroke)

    local title = Config.Title or "QHUY HUB"
    InstanceUtility.Text(Card, if string.find(title, "[\128-\255]") then title else string.upper(title), 22, Fonts.Heavy, QHuyHubSettings.White, UDim2.new())

    local Content = InstanceUtility.Text(Card, Config.Content or "", 15, Fonts.Medium, QHuyHubSettings.Muted, UDim2.new())
    Content.AutomaticSize = Enum.AutomaticSize.Y
    Content.Size = UDim2.new(1, 0, 0, 0)
    Content.TextWrapped = true
    Content.LayoutOrder = 1

    local Buttons = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundTransparency = 1,
        LayoutOrder = 2,
    }, Card)

    InstanceUtility.Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, Buttons)

    Dialog.Close = function()
        InstanceUtility.Slide(Card, { Position = UDim2.fromScale(0.5, 1.5) })
        InstanceUtility.Tween(Shade, 0.5, { BackgroundTransparency = 1 })
        task.delay(0.6, Shade.Destroy, Shade)
    end

    for Order, Info in ipairs(Config.Buttons or { { Name = "OK", Primary = true } }) do
        local Button = InstanceUtility.Create("TextButton", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 42),
            BackgroundColor3 = Info.Primary and Window.Theme.Accent or Color3.new(1, 1, 1),
            BackgroundTransparency = Info.Primary and 0 or 0.9,
            AutoButtonColor = false,
            FontFace = Fonts.Bold,
            Text = Info.Name,
            TextSize = 14,
            TextColor3 = QHuyHubSettings.White,
            LayoutOrder = Order,
        }, Buttons)

        InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Button)
        InstanceUtility.Create("UIPadding", { PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24) }, Button)

        Button.MouseButton1Click:Connect(function()
            Dialog.Close()
            if Info.Callback then
                task.spawn(Info.Callback)
            end
        end)
    end

    InstanceUtility.Tween(Shade, 0.5, { BackgroundTransparency = 0.3 })
    InstanceUtility.Slide(Card, { Position = UDim2.fromScale(0.5, 0.5) })
    return Dialog
end

WindowUtility.Notify = function(Window: { [string]: any }, Config: { [string]: any })
    local Slot = InstanceUtility.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 80),
        BackgroundTransparency = 1,
    }, Window.Toasts)

    local Card = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(1.3, 0),
        BackgroundColor3 = Window.Theme.Surface,
        BackgroundTransparency = math.clamp(Window.Theme.GlassTransparency, 0.02, 0.85),
    }, Slot)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 20) }, Card)

    local Stroke = InstanceUtility.Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.4 }, Card)
    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(Window.Theme.Accent),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.8, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, Stroke)

    local Bar = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(3, 44),
        Position = UDim2.fromOffset(14, 18),
        BackgroundColor3 = Window.Theme.Accent,
        BorderSizePixel = 0,
    }, Card)
    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Bar)

    InstanceUtility.Text(Card, string.upper(Config.Title or "QHUY HUB"), 15, QHuyHubSettings.Fonts.Heavy, QHuyHubSettings.White, UDim2.fromOffset(26, 16))

    local Content = InstanceUtility.Text(Card, Config.Content or "", 13, QHuyHubSettings.Fonts.Medium, QHuyHubSettings.Muted, UDim2.fromOffset(26, 38))
    Content.AutomaticSize = Enum.AutomaticSize.None
    Content.Size = UDim2.new(1, -42, 0, 32)
    Content.TextWrapped = true
    Content.TextYAlignment = Enum.TextYAlignment.Top
    Content.TextTruncate = Enum.TextTruncate.AtEnd

    InstanceUtility.Slide(Card, { Position = UDim2.new() })

    task.delay(Config.Time or 4, function()
        InstanceUtility.Slide(Card, { Position = UDim2.fromScale(1.3, 0) })
        task.delay(0.8, Slot.Destroy, Slot)
    end)
end

--// Config Save/Load
ConfigUtility.Pack = function(Control: { [string]: any })
    local Value = Control.Value
    if typeof(Value) == "Color3" then return { Color = Value:ToHex() } end
    if typeof(Value) == "EnumItem" then return { Key = Value.Name } end
    return Value
end

ConfigUtility.Unpack = function(Value: any)
    if type(Value) ~= "table" then return Value end
    if Value.Color then return Color3.fromHex(Value.Color) end
    if Value.Key then return Enum.KeyCode[Value.Key] end
    return Value
end

ConfigUtility.Save = function(Window: { [string]: any }, Name: string)
    if not writefile then return end
    local out = {}
    for Flag, Control in pairs(Window.Flags) do
        if not Control.NoSave then
            out[Flag] = ConfigUtility.Pack(Control)
        end
    end
    if not isfolder(QHuyHubSettings.Folder) then
        makefolder(QHuyHubSettings.Folder)
    end
    writefile(QHuyHubSettings.Folder .. "/" .. Name .. ".json", HttpService:JSONEncode(out))
    return true
end

ConfigUtility.Load = function(Window: { [string]: any }, Name: string)
    if not readfile then return end
    if not isfile(QHuyHubSettings.Folder .. "/" .. Name .. ".json") then return end
    local ok, data = pcall(HttpService.JSONDecode, HttpService, readfile(QHuyHubSettings.Folder .. "/" .. Name .. ".json"))
    if not ok then return end
    for Flag, Value in pairs(data) do
        if Window.Flags[Flag] and not Window.Flags[Flag].NoSave then
            Window.Flags[Flag].Set(ConfigUtility.Unpack(Value))
        end
    end
    return true
end

WindowUtility.SetOpen = function(Window: { [string]: any }, Open: boolean)
    Window.Open = Open
    Window.Home = if Open then Window.Home or Window.Main.Position else Window.Main.Position
    Window.Main.Visible = true

    local Tween = TweenService:Create(Window.Main, TweenInfo.new(0.45, Enum.EasingStyle.Back, Open and Enum.EasingDirection.Out or Enum.EasingDirection.In), {
        Position = Open and Window.Home or Window.Home + UDim2.fromScale(0, 1.2),
    })

    Window.Sliding = true

    Tween.Completed:Connect(function()
        Window.Sliding = false
        if Window.Open then return end
        Window.Main.Visible = false
    end)

    Tween:Play()
    InstanceUtility.Tween(Window.ToggleStroke, 0.3, { Transparency = Open and 0.2 or 0.6 })
end

WindowUtility.BuildToggle = function(Window: { [string]: any })
    local Button = InstanceUtility.Create("ImageButton", {
        Name = "Toggle",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 70, 0, 110),
        Size = UDim2.fromOffset(58, 58),
        BackgroundColor3 = Window.Theme.Black,
        AutoButtonColor = false,
        Image = "",
        ZIndex = 10,
    }, Window.Gui)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Button)

    Window.ToggleStroke = InstanceUtility.Create("UIStroke", {
        Color = Window.Theme.Accent,
        Thickness = 2,
        Transparency = 0.2,
    }, Button)

    ThemeUtility.Bind(Window, Button, function(Obj, T)
        Obj.BackgroundColor3 = T.Black
        Window.ToggleStroke.Color = T.Accent
    end)

    InstanceUtility.Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.72, 0.72),
        BackgroundTransparency = 1,
        Image = QHuyHubSettings.Logo,
        ZIndex = 11,
    }, Button)

    local Scale = InstanceUtility.Create("UIScale", { Scale = 1 }, Button)
    local origin
    local start
    local moved = false

    Button.InputBegan:Connect(function(Input: InputObject)
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
        origin = Input.Position
        start = Button.Position
        moved = false
        InstanceUtility.Tween(Scale, 0.15, { Scale = 0.9 })
    end)

    table.insert(Window.Connections, UserInputService.InputChanged:Connect(function(Input: InputObject)
        if not origin then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then return end
        local d = Input.Position - origin
        if d.Magnitude > 6 then
            moved = true
        end
        if not moved then return end
        Button.Position = UDim2.new(start.X.Scale, start.X.Offset + d.X, start.Y.Scale, start.Y.Offset + d.Y)
    end))

    table.insert(Window.Connections, UserInputService.InputEnded:Connect(function(Input: InputObject)
        if not origin then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
        origin = nil
        InstanceUtility.Tween(Scale, 0.2, { Scale = 1 })
        if moved then return end
        WindowUtility.SetOpen(Window, not Window.Open)
    end))

    Window.ToggleButton = Button
end

WindowUtility.Fit = function(Window: { [string]: any })
    local Viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    local Size = QHuyHubSettings.Size
    Window.Scale.Scale = math.min(Window.Theme.Scale, (Viewport.X - 24) / Size.X, (Viewport.Y - 24) / Size.Y)
end

WindowUtility.BuildStage = function(Window: { [string]: any })
    local Main = Window.Main

    Window.GlowImage = InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(480, 380),
        Size = UDim2.fromOffset(1150, 640),
        Image = QHuyHubSettings.Glow,
        ImageColor3 = Window.Theme.Accent,
        ImageTransparency = 0.35,
        ZIndex = 1,
    }, Main)

    -- Subtle Floor Spotlight Reflection under the car
    Window.FloorSpot = InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(480, 510),
        Size = UDim2.fromOffset(880, 220),
        Image = QHuyHubSettings.Glow,
        ImageColor3 = Window.Theme.Accent,
        ImageTransparency = 0.65,
        ZIndex = 1,
    }, Main)

    Window.Ghost = InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(300, 96),
        Position = UDim2.fromOffset(0, QHuyHubSettings.GhostY),
        FontFace = QHuyHubSettings.Fonts.Heavy,
        Text = "QHUYHUB",
        TextSize = 96,
        TextColor3 = Window.Theme.Accent,
        TextTransparency = 0.76,
        ZIndex = 2,
    }, Main)

    InstanceUtility.Create("UIScale", { Scale = 3.2 }, Window.Ghost)

    ThemeUtility.Bind(Window, Window.GlowImage, function(Obj, T)
        Obj.ImageColor3 = T.Accent
        Window.FloorSpot.ImageColor3 = T.Accent
        if Window.IntroDone then
            local alpha = Window.Current == "Home" and (1 - T.GlowIntensity * 0.78) or (1 - T.GlowIntensity * 0.45)
            Obj.ImageTransparency = math.clamp(alpha, 0.08, 1)
            Window.FloorSpot.ImageTransparency = math.clamp(alpha + 0.25, 0.3, 1)
        end
    end)

    ThemeUtility.Bind(Window, Window.Ghost, function(Obj, T)
        Obj.TextColor3 = T.Accent
        if Window.IntroDone then
            Obj.TextTransparency = (Window.Current == "Home" and T.ShowGhost) and 0.76 or 1
        end
    end)

    Window.Viewport = InstanceUtility.Create("ViewportFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Ambient = Color3.new(1, 1, 1),
        LightColor = Color3.new(0, 0, 0),
        LightDirection = Vector3.new(0, -1, 0),
        ZIndex = 3,
    }, Main)

    local ViewCorner = InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, Window.Theme.CornerRadius) }, Window.Viewport)
    Window.Camera = InstanceUtility.Create("Camera", { FieldOfView = 17 }, Window.Viewport)
    Window.Viewport.CurrentCamera = Window.Camera

    Window.Dim = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(4, 4, 5),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 4,
    }, Main)

    local DimCorner = InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, Window.Theme.CornerRadius) }, Window.Dim)

    ThemeUtility.Bind(Window, ViewCorner, function(_, T)
        ViewCorner.CornerRadius = UDim.new(0, T.CornerRadius)
        DimCorner.CornerRadius = UDim.new(0, T.CornerRadius)
    end)
end

--// Language Utility
LanguageUtility.Translate = function(Window: { [string]: any }, Item: Instance)
    if not Item:IsA("TextLabel") and not Item:IsA("TextButton") and not Item:IsA("TextBox") then return end

    local Dict = Window.Dictionary or {}
    local function Lookup(Key: string)
        return Dict[Key] or BuiltInDictionary[Key]
    end

    if Item:IsA("TextBox") then
        local en = Item:GetAttribute("EnPlaceholder")
        if not en then
            en = Item.PlaceholderText
            if not Lookup(en) then return end
            Item:SetAttribute("EnPlaceholder", en)
        end
        local vi = Lookup(en)
        Item.PlaceholderText = if Window.Language == "Tiếng Việt" and vi then vi else en
        return
    end

    local english = Item:GetAttribute("En")
    if not english then
        english = Item.Text
        if not Lookup(english) then return end
        Item:SetAttribute("En", english)
    end

    local vietnamese = Lookup(english)
    Item.Text = if Window.Language == "Tiếng Việt" and vietnamese then vietnamese else english
end

LanguageUtility.Say = function(Text: string)
    local Window = LanguageUtility.Window
    if not Window or Window.Language ~= "Tiếng Việt" then return Text end

    local Dict = Window.Dictionary or {}
    local parts = {}
    for part in string.gmatch(Text, "[^,]+") do
        part = string.gsub(part, "^%s+", "")
        table.insert(parts, Dict[part] or BuiltInDictionary[part] or part)
    end
    return table.concat(parts, ", ")
end

LanguageUtility.Apply = function(Window: { [string]: any })
    for _, Item in Window.Gui:GetDescendants() do
        LanguageUtility.Translate(Window, Item)
    end
    for Dropdown in LanguageUtility.Dropdowns do
        pcall(Dropdown.Refresh)
    end
    task.defer(function()
        local Section = Window.TabByPage[Window.Current] and "Page" or Window.Current
        if Window.NavButtons[Section] then
            WindowUtility.MovePill(Window, Section)
        end
    end)
end

--// Device Utility
DeviceUtility.Read = function()
    local ok, kind = pcall(function()
        return HttpService:JSONDecode(readfile(QHuyHubSettings.DevicePath)).Device
    end)
    return if ok and (kind == "Strong" or kind == "Weak") then kind else nil
end

DeviceUtility.Apply = function(Window: { [string]: any }, Kind: string)
    pcall(function()
        if not isfolder("QHuyHub") then
            makefolder("QHuyHub")
        end
        writefile(QHuyHubSettings.DevicePath, HttpService:JSONEncode({ Device = Kind }))
    end)

    DeviceUtility.Blur(Window, false)
    Window.Lite = Kind == "Weak"
    Window.Banner.Visible = Window.Lite
    if Window.SyncLiteToggle then
        Window.SyncLiteToggle(Window.Lite)
    end
    Window.Settled = nil
    Window.Queue = {}

    IntroUtility.Prepare(Window)
    task.spawn(IntroUtility.Play, Window)
end

DeviceUtility.Blur = function(Window: { [string]: any }, On: boolean)
    if On and not Window.SetupBlur then
        Window.SetupBlur = Instance.new("BlurEffect")
        Window.SetupBlur.Size = 0
        Window.SetupBlur.Parent = Lighting
        TweenService:Create(Window.SetupBlur, TweenInfo.new(0.5), { Size = 14 }):Play()
    elseif not On and Window.SetupBlur then
        local Blur = Window.SetupBlur
        Window.SetupBlur = nil
        TweenService:Create(Blur, TweenInfo.new(0.6), { Size = 0 }):Play()
        task.delay(0.7, Blur.Destroy, Blur)
    end
end

DeviceUtility.Ask = function(Window: { [string]: any }, Config: { [string]: any }, Device: string?)
    if (not Config.Language and Config.OnLanguage) or not Device then
        DeviceUtility.Blur(Window, true)
    end

    if not Config.Language and Config.OnLanguage then
        WindowUtility.Dialog(Window, {
            Title = "LANGUAGE / NGÔN NGỮ",
            Content = "Pick the hub language.\nChọn ngôn ngữ cho hub.",
            Buttons = {
                { Name = "English", Callback = function()
                    Config.Language = "English"
                    pcall(Config.OnLanguage, "English")
                    DeviceUtility.Ask(Window, Config, Device)
                end },
                { Name = "Tiếng Việt", Primary = true, Callback = function()
                    Config.Language = "Tiếng Việt"
                    pcall(Config.OnLanguage, "Tiếng Việt")
                    DeviceUtility.Ask(Window, Config, Device)
                end },
            },
        })
        return
    end

    if Device then
        DeviceUtility.Blur(Window, false)
        task.spawn(IntroUtility.Play, Window)
        return
    end

    local isVietnamese = Config.Language == "Tiếng Việt"
    WindowUtility.Dialog(Window, {
        Title = if isVietnamese then "THIẾT BỊ CỦA BẠN" else "YOUR DEVICE",
        Content = if isVietnamese
            then "Máy mạnh: có siêu xe 3D làm nền giao diện, rất đẹp nhưng nặng.\nMáy yếu / điện thoại: bỏ xe, thay bằng banner nhẹ.\nĐổi lại được trong Theme Studio."
            else "Strong PC: a 3D supercar sits behind the interface, looks great but heavy.\nWeak PC / phone: no car, a light banner instead.\nYou can change this later in Theme Studio.",
        Buttons = {
            { Name = if isVietnamese then "Máy Yếu" else "Weak", Callback = function()
                DeviceUtility.Apply(Window, "Weak")
            end },
            { Name = if isVietnamese then "Máy Mạnh" else "Strong", Primary = true, Callback = function()
                DeviceUtility.Apply(Window, "Strong")
            end },
        },
    })
end

--// Intro Utility (PRESERVED 100%)
IntroUtility.Prepare = function(Window: { [string]: any })
    Window.IntroDone = false
    Window.Pose = CameraUtility.Copy(QHuyHubSettings.Poses.Intro)
    Window.Goal = QHuyHubSettings.Poses.Intro
    Window.Viewport.Ambient = Color3.new(0, 0, 0)
    Window.Viewport.ImageTransparency = 1
    Window.Main.BackgroundColor3 = Color3.new(0, 0, 0)
    Window.Main.BackgroundTransparency = 0
    Window.Layout.Position = UDim2.fromScale(0, 1)
    Window.Top.Position = UDim2.fromOffset(0, -120)
    Window.Ghost.TextTransparency = 1
    Window.GlowImage.ImageTransparency = 1
    Window.FloorSpot.ImageTransparency = 1
    Window.Topo.ImageTransparency = 1
end

IntroUtility.AddCover = function(Window: { [string]: any }, Sign: number)
    local side = if Sign > 0 then 1 else 0

    local Cover = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(side, 0),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(side, 0),
        Size = UDim2.fromScale(0.5, 1),
        ZIndex = 4,
    }, Window.Main)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, Window.Theme.CornerRadius) }, Cover)

    TweenService:Create(Cover, TweenInfo.new(QHuyHubSettings.IntroWipe, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Size = UDim2.fromScale(0.17, 1),
    }):Play()

    task.delay(QHuyHubSettings.IntroWipe, function()
        TweenService:Create(Cover, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(0, 1),
        }):Play()
    end)

    return Cover
end

IntroUtility.Finish = function(Window: { [string]: any })
    local T = Window.Theme
    Window.IntroDone = true

    InstanceUtility.Slide(Window.Layout, { Position = UDim2.fromScale(-PageUtility.GetSlot(Window.Current), 0) })
    InstanceUtility.Slide(Window.Top, { Position = UDim2.fromOffset(0, 16) })

    InstanceUtility.Tween(Window.Main, 1.2, {
        BackgroundColor3 = T.Black,
        BackgroundTransparency = T.MainTransparency,
    })

    local ghostAlpha = (Window.Current == "Home" and T.ShowGhost) and 0.76 or 1
    InstanceUtility.Tween(Window.Ghost, 1.2, { TextTransparency = ghostAlpha })
    local glowAlpha = Window.Current == "Home" and (1 - T.GlowIntensity * 0.78) or (1 - T.GlowIntensity * 0.45)
    InstanceUtility.Tween(Window.GlowImage, 1.2, { ImageTransparency = math.clamp(glowAlpha, 0.08, 1) })
    InstanceUtility.Tween(Window.FloorSpot, 1.2, { ImageTransparency = math.clamp(glowAlpha + 0.25, 0.3, 1) })
    InstanceUtility.Tween(Window.Topo, 1.2, { ImageTransparency = math.clamp(1 - T.GlowIntensity * 0.35, 0.45, 1) })
    InstanceUtility.Tween(Window.Dim, 0.6, { BackgroundTransparency = ThemeUtility.GetDim(Window, Window.Current) })
end

IntroUtility.Play = function(Window: { [string]: any })
    if not Window.Lite and not Window.Car then
        CarUtility.Load(Window)
    end

    if not Window.Car or Window.Lite then
        IntroUtility.Finish(Window)
        return
    end

    local Covers = { IntroUtility.AddCover(Window, 1), IntroUtility.AddCover(Window, -1) }

    Window.Viewport.ImageTransparency = 0
    task.wait(QHuyHubSettings.IntroWipe + QHuyHubSettings.IntroHold)

    for _, Cover in ipairs(Covers) do
        Cover:Destroy()
    end

    CameraUtility.Go(Window, { QHuyHubSettings.Poses.IntroNear })
    InstanceUtility.Tween(Window.Viewport, QHuyHubSettings.IntroReveal, { Ambient = Color3.new(1, 1, 1) })
    task.wait(QHuyHubSettings.IntroReveal * 0.7)

    CameraUtility.Go(Window, { QHuyHubSettings.Poses.Home })
    task.wait(0.55)

    IntroUtility.Finish(Window)
end

--// CreateWindow
QHuyHub.CreateWindow = function(Config: { [string]: any })
    Config = Config or {}

    local Window = {
        Pages = {},
        Tabs = {},
        TabByPage = {},
        NavButtons = {},
        Flags = {},
        Index = {},
        Connections = {},
        Current = "Home",
        LastNonSearch = "Home",
        Open = true,
        Hover = 1,
        Queue = {},
        Speed = 1.5,
        Language = Config.Language or "English",
        OnLanguage = Config.OnLanguage,
        Dictionary = Config.Dictionary,
        AddTab = WindowUtility.AddTab,
    }

    ThemeUtility.Init(Window)
    Window.Pose = CameraUtility.Copy(QHuyHubSettings.Poses.Home)
    Window.Goal = QHuyHubSettings.Poses.Home

    LanguageUtility.Window = Window

    Window.Gui = InstanceUtility.Create("ScreenGui", {
        Name = HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 12),
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 9999,
    }, InstanceUtility.GetHost(Config.NoGethui))

    Window.Toasts = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -24, 1, -24),
        Size = UDim2.fromOffset(330, 600),
        BackgroundTransparency = 1,
        ZIndex = 12,
    }, Window.Gui)

    InstanceUtility.Create("UIListLayout", { Padding = UDim.new(0, 10), VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder }, Window.Toasts)

    Window.Main = InstanceUtility.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(QHuyHubSettings.Size.X, QHuyHubSettings.Size.Y),
        BackgroundColor3 = Window.Theme.Black,
        BackgroundTransparency = Window.Theme.MainTransparency,
        ClipsDescendants = true,
    }, Window.Gui)

    local MainCorner = InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, Window.Theme.CornerRadius) }, Window.Main)
    local MainStroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Thickness = 1.4,
        Transparency = 1 - Window.Theme.StrokeOpacity * 0.6,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Window.Main)
    local MainStrokeGrad = InstanceUtility.Create("UIGradient", {
        Rotation = 35,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(Window.Theme.Accent, 0.15)),
            ColorSequenceKeypoint.new(0.5, Window.Theme.Accent),
            ColorSequenceKeypoint.new(1, Window.Theme.AccentDeep),
        }),
    }, MainStroke)

    ThemeUtility.Bind(Window, Window.Main, function(Obj, T)
        if Window.IntroDone then
            Obj.BackgroundColor3 = T.Black
            Obj.BackgroundTransparency = T.MainTransparency
        end
        MainCorner.CornerRadius = UDim.new(0, T.CornerRadius)
        MainStroke.Transparency = 1 - T.StrokeOpacity * 0.65
        MainStrokeGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ThemeUtility.Brighten(T.Accent, 0.15)),
            ColorSequenceKeypoint.new(0.5, T.Accent),
            ColorSequenceKeypoint.new(1, T.AccentDeep),
        })
    end)

    Window.Scale = InstanceUtility.Create("UIScale", { Scale = Window.Theme.Scale }, Window.Main)
    WindowUtility.Fit(Window)
    if workspace.CurrentCamera then
        table.insert(Window.Connections, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            WindowUtility.Fit(Window)
        end))
    end

    Window.Topo = InstanceUtility.Create("ImageLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = QHuyHubSettings.Topo,
        ImageColor3 = Window.Theme.Accent,
        ImageTransparency = 1,
        ScaleType = Enum.ScaleType.Crop,
    }, Window.Main)

    ThemeUtility.Bind(Window, Window.Topo, function(Obj, T)
        Obj.ImageColor3 = T.Accent
        if Window.IntroDone then
            Obj.ImageTransparency = math.clamp(1 - T.GlowIntensity * 0.35, 0.45, 1)
        end
    end)

    WindowUtility.BuildStage(Window)

    -- Panoramic Content Stage below Top Dynamic Island
    Window.ContentFrame = InstanceUtility.Create("Frame", {
        Name = "ContentStage",
        Position = UDim2.fromOffset(22, 82),
        Size = UDim2.fromOffset(916, 560),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 5,
    }, Window.Main)

    Window.Layout = InstanceUtility.Create("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ZIndex = 5,
    }, Window.ContentFrame)

    local device = DeviceUtility.Read()
    Window.Lite = device == "Weak"

    PageUtility.BuildHome(Window)
    PageUtility.BuildPage(Window)
    StudioUtility.Build(Window)
    PageUtility.BuildAbout(Window, Config)
    PageUtility.BuildSearch(Window)

    Window.Banner.Visible = Window.Lite

    WindowUtility.BuildTop(Window, Config)

    IntroUtility.Prepare(Window)
    task.defer(DeviceUtility.Ask, Window, Config, device)

    Window.Step = RunService.Heartbeat:Connect(function(dt: number)
        CameraUtility.Step(Window, dt)
    end)

    Window.SetDevice = function(arg1: any, arg2: any)
        local Kind = if arg1 == Window then arg2 else arg1
        DeviceUtility.Apply(Window, Kind)
    end

    Window.Restart = function()
        Config.Language = nil
        pcall(delfile, QHuyHubSettings.DevicePath)
        IntroUtility.Prepare(Window)
        DeviceUtility.Ask(Window, Config, nil)
    end

    Window.SetLanguage = function(arg1: any, arg2: any)
        local Language = if arg1 == Window then arg2 else arg1
        Window.Language = Language
        LanguageUtility.Apply(Window)
    end

    Window.LanguageHook = Window.Gui.DescendantAdded:Connect(function(Item: Instance)
        if Window.Language ~= "Tiếng Việt" then return end
        task.defer(LanguageUtility.Translate, Window, Item)
    end)

    Window.Key = UserInputService.InputBegan:Connect(function(Input: InputObject, Processed: boolean)
        if Processed then return end
        if Input.KeyCode ~= Window.Theme.ToggleKey then return end
        WindowUtility.SetOpen(Window, not Window.Open)
    end)

    WindowUtility.BuildToggle(Window)

    Window.SetOpen = function(arg1: any, arg2: any)
        local Open = if arg1 == Window then arg2 else arg1
        WindowUtility.SetOpen(Window, Open)
    end

    Window.Show = function(arg1: any, arg2: any)
        local Name = if arg1 == Window then arg2 else arg1
        PageUtility.Show(Window, Name)
    end

    Window.Notify = function(arg1: any, arg2: any)
        local Info = if arg1 == Window then arg2 else arg1
        WindowUtility.Notify(Window, Info)
    end

    Window.Save = function(arg1: any, arg2: any)
        local Name = if arg1 == Window then arg2 else arg1
        return ConfigUtility.Save(Window, Name)
    end

    Window.Load = function(arg1: any, arg2: any)
        local Name = if arg1 == Window then arg2 else arg1
        return ConfigUtility.Load(Window, Name)
    end

    Window.Dialog = function(arg1: any, arg2: any)
        local Info = if arg1 == Window then arg2 else arg1
        return WindowUtility.Dialog(Window, Info)
    end

    Window.Destroy = function()
        if Window.SetupBlur then
            Window.SetupBlur:Destroy()
        end
        Window.LanguageHook:Disconnect()
        Window.Step:Disconnect()
        Window.Key:Disconnect()
        Window.DragEnd:Disconnect()
        Window.DragMove:Disconnect()
        for _, Connection in ipairs(Window.Connections) do
            Connection:Disconnect()
        end
        Window.Gui:Destroy()
    end

    if Window.Language == "Tiếng Việt" then
        task.defer(LanguageUtility.Apply, Window)
    end

    return Window
end

return QHuyHub
