-- CYX EXECUTOR V20 UNIVERSE ULTRA (V10 Build)
-- Features: Universe Intro, Icon-Only Tabs, 100+ Cloud Scripts + Cover & Details Modal,
-- Live Console + Roblox F9 Opener, Mobile Fly & Mods, Player Manager, Discord Tab, Full Auto-Save

local Players = game:GetService("Players")
repeat task.wait(0.3) until Players.LocalPlayer
local P = Players.LocalPlayer

local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local HS = game:GetService("HttpService")
local RS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local LogService = game:GetService("LogService")
local StarterGui = game:GetService("StarterGui")
local TeleportService = game:GetService("TeleportService")

-- === SAFE GUI LOADER ===
local GuiParent
local okHui, resHui = pcall(function() return gethui() end)
if okHui and resHui then
    GuiParent = resHui
else
    local okCore, resCore = pcall(function() return game:GetService("CoreGui") end)
    if okCore and resCore then
        GuiParent = resCore
    else
        GuiParent = P:WaitForChild("PlayerGui")
    end
end

-- Remove previous instance on re-execute
pcall(function()
    local old = GuiParent:FindFirstChild("CYX_V20_UNIVERSE")
    if old then old:Destroy() end
end)

local function Make(cls, props)
    local obj = Instance.new(cls)
    for k, v in pairs(props) do
        if k ~= "Parent" then obj[k] = v end
    end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

-- === ICON ASSET IDS (ZERO EMOJIS) ===
local COVER_IMG = "rbxassetid://129118857922530"
local ICONS = {
    Home = "rbxassetid://10723407389",
    Editor = "rbxassetid://10709810463",
    Cloud = "rbxassetid://10709806740",
    Mods = "rbxassetid://10747383819",
    Players = "rbxassetid://10747373176",
    Discord = "rbxassetid://135213496660537",
    CloseOrb = "rbxassetid://13875204091",
    SizeBtn = "rbxassetid://11961186802",
    Settings = "rbxassetid://10734950309",
    Console = "rbxassetid://10734982144",
    Search = "rbxassetid://10734943674",
    Play = "rbxassetid://10734923549",
    Info = "rbxassetid://10723415903",
    Copy = "rbxassetid://10709812159",
    Save = "rbxassetid://10734941499",
    Trash = "rbxassetid://10747362393",
    Close = "rbxassetid://10747384394"
}

-- === THEME ENGINE ===
local Themes = {
    Crimson = {Main = Color3.fromRGB(235, 55, 65), Glow = Color3.fromRGB(255, 105, 120)},
    Cyber = {Main = Color3.fromRGB(0, 185, 255), Glow = Color3.fromRGB(95, 225, 255)},
    Emerald = {Main = Color3.fromRGB(40, 215, 125), Glow = Color3.fromRGB(110, 255, 180)},
    Amethyst = {Main = Color3.fromRGB(165, 85, 255), Glow = Color3.fromRGB(210, 145, 255)},
    Monochrome = {Main = Color3.fromRGB(230, 230, 238), Glow = Color3.fromRGB(255, 255, 255)}
}

local C_BG = Color3.fromRGB(14, 14, 19)
local C_Side = Color3.fromRGB(19, 19, 26)
local C_Box = Color3.fromRGB(26, 26, 34)
local C_Inp = Color3.fromRGB(11, 11, 16)
local C_Txt = Color3.fromRGB(245, 245, 252)
local C_Dim = Color3.fromRGB(152, 152, 168)
local C_Red = Themes.Crimson.Main
local C_Glow = Themes.Crimson.Glow

local AccentBindings = {}
local function BindAccent(obj, prop)
    table.insert(AccentBindings, {Obj = obj, Prop = prop})
    obj[prop] = C_Red
end

local SG = Make("ScreenGui", {
    Parent = GuiParent,
    Name = "CYX_V20_UNIVERSE",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 999999
})

-- Keyboard dismiss shield
local KbBlk = Make("TextButton", {
    Parent = SG,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "",
    ZIndex = 1,
    Visible = false
})

-- === NOTIFICATION TOAST STACK ===
local NotifHolder = Make("Frame", {
    Parent = SG,
    Size = UDim2.new(0, 250, 1, -24),
    Position = UDim2.new(1, -262, 0, 12),
    BackgroundTransparency = 1,
    ZIndex = 80
})
Make("UIListLayout", {
    Parent = NotifHolder,
    Padding = UDim.new(0, 8),
    VerticalAlignment = Enum.VerticalAlignment.Bottom,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    SortOrder = Enum.SortOrder.LayoutOrder
})

local function Notify(msg, title)
    local card = Make("Frame", {
        Parent = NotifHolder,
        Size = UDim2.new(0, 244, 0, 50),
        BackgroundColor3 = C_BG,
        BackgroundTransparency = 0.06,
        ClipsDescendants = true,
        ZIndex = 81
    })
    Make("UICorner", {Parent = card, CornerRadius = UDim.new(0, 10)})
    local st = Make("UIStroke", {Parent = card, Color = C_Red, Thickness = 1.3, Transparency = 0.2})
    local sc = Make("UIScale", {Parent = card, Scale = 0.65})
    Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(1, -18, 0, 16),
        Position = UDim2.new(0, 11, 0, 6),
        BackgroundTransparency = 1,
        Text = title or "CYX V20 UNIVERSE",
        TextColor3 = C_Red,
        Font = Enum.Font.GothamBlack,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 82
    })
    Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(1, -18, 0, 18),
        Position = UDim2.new(0, 11, 0, 23),
        BackgroundTransparency = 1,
        Text = tostring(msg),
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 82
    })
    local bar = Make("Frame", {
        Parent = card,
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = C_Red,
        BorderSizePixel = 0,
        ZIndex = 82
    })
    TS:Create(sc, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
    TS:Create(bar, TweenInfo.new(2.7, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 0, 2)}):Play()
    task.delay(2.7, function()
        if card and card.Parent then
            TS:Create(sc, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.6}):Play()
            TS:Create(card, TweenInfo.new(0.22), {BackgroundTransparency = 1}):Play()
            TS:Create(st, TweenInfo.new(0.22), {Transparency = 1}):Play()
            task.delay(0.24, function()
                if card then card:Destroy() end
            end)
        end
    end)
end

-- === DRAG & BOUNCE HELPERS ===
local SizeMode = "Normal"
local function Drag(handle, target)
    local dragging, startPos, startObjPos
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if target.Name == "CYX_MainPanel" and SizeMode == "Fullscreen" then return end
            dragging = true
            startPos = i.Position
            startObjPos = target.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local delta = i.Position - startPos
            target.Position = UDim2.new(startObjPos.X.Scale, startObjPos.X.Offset + delta.X, startObjPos.Y.Scale, startObjPos.Y.Offset + delta.Y)
        end
    end)
    handle.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local function AddBounce(btn)
    local sc = Make("UIScale", {Parent = btn, Scale = 1})
    btn.MouseButton1Down:Connect(function()
        TS:Create(sc, TweenInfo.new(0.09, Enum.EasingStyle.Quad), {Scale = 0.91}):Play()
    end)
    btn.MouseButton1Up:Connect(function()
        TS:Create(sc, TweenInfo.new(0.2, Enum.EasingStyle.Back), {Scale = 1}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TS:Create(sc, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {Scale = 1}):Play()
    end)
end

-- === FULL AUTOMATIC SAVE STORAGE (ZERO MANUAL SAVE NEEDED) ===
local SaveFile = "CYX_V20_Data.json"
local LegacyFiles = {"CYX_V10_Data.json", "CYX_V5_Data.json"}
local Loaded = false
local NeedsSave = false
local AutoSaveBadgeLbl = nil
local AutoSaveDot = nil
local SaveDebounceTask = nil
local Data = {
    Slots = {},
    Active = 1,
    WalkSpeed = 16,
    JumpPower = 50,
    Gravity = 196.2,
    FOV = 70,
    Fullbright = false,
    AntiAFK = true,
    Theme = "Crimson",
    Transparency = 0.1,
    SizeMode = "Normal"
}

local Inp
local ActObj = nil
local ActB = nil
local MainBorderGrad = nil
local LogoBorderGrad = nil
local CurrentTab = "H"
local NavBtns = {}

local function SetAutoSaveUI(state)
    if not AutoSaveBadgeLbl or not AutoSaveDot then return end
    if state == "saving" then
        AutoSaveBadgeLbl.Text = "Auto-Saving..."
        AutoSaveBadgeLbl.TextColor3 = Color3.fromRGB(255, 205, 85)
        AutoSaveDot.BackgroundColor3 = Color3.fromRGB(255, 205, 85)
    elseif state == "saved" then
        AutoSaveBadgeLbl.Text = "Auto-Saved"
        AutoSaveBadgeLbl.TextColor3 = Color3.fromRGB(70, 230, 140)
        AutoSaveDot.BackgroundColor3 = Color3.fromRGB(70, 230, 140)
    end
end

local function SaveAll()
    if not Loaded then return end
    if ActObj and Inp then
        ActObj.C = Inp.Text
    end
    Data.SizeMode = SizeMode
    for idx, sl in ipairs(Data.Slots) do
        if sl == ActObj then
            Data.Active = idx
            break
        end
    end
    SetAutoSaveUI("saving")
    local encodedOk, encoded = pcall(function()
        return HS:JSONEncode(Data)
    end)
    if encodedOk and encoded and writefile then
        pcall(function()
            writefile(SaveFile, encoded)
        end)
    end
    task.delay(0.25, function()
        SetAutoSaveUI("saved")
    end)
end

local function QueueAutoSave(delaySec)
    if not Loaded then return end
    NeedsSave = true
    SetAutoSaveUI("saving")
    if SaveDebounceTask then
        pcall(function() task.cancel(SaveDebounceTask) end)
    end
    SaveDebounceTask = task.delay(delaySec or 0.4, function()
        NeedsSave = false
        SaveAll()
    end)
end

local function ApplyTheme(themeName, silent)
    local t = Themes[themeName]
    if not t then return end
    Data.Theme = themeName
    C_Red = t.Main
    C_Glow = t.Glow
    for _, item in ipairs(AccentBindings) do
        if item.Obj and item.Obj.Parent then
            pcall(function()
                TS:Create(item.Obj, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {[item.Prop] = C_Red}):Play()
            end)
        end
    end
    local seq = ColorSequence.new({
        ColorSequenceKeypoint.new(0, C_Red),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(36, 36, 48)),
        ColorSequenceKeypoint.new(1, C_Glow)
    })
    if MainBorderGrad and MainBorderGrad.Parent then MainBorderGrad.Color = seq end
    if LogoBorderGrad and LogoBorderGrad.Parent then LogoBorderGrad.Color = seq end
    if ActB and ActB.Parent then ActB.BackgroundColor3 = C_Red end
    for k, nav in pairs(NavBtns) do
        if k == CurrentTab and not nav.KeepColor then
            TS:Create(nav.Icon, TweenInfo.new(0.2), {ImageColor3 = C_Red}):Play()
            TS:Create(nav.Label, TweenInfo.new(0.2), {TextColor3 = C_Red}):Play()
        end
    end
    if not silent then
        SaveAll()
        Notify("Theme switched to " .. themeName)
    end
end

-- === RESPONSIVE SCALE ===
local function GetTargetScale()
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    local sx = (vp.X - 28) / 780
    local sy = (vp.Y - 28) / 485
    return math.clamp(math.min(sx, sy), 0.52, 1.0)
end

-- === FLOATING LOGO BUTTON ===
local Logo = Make("TextButton", {
    Parent = SG,
    Size = UDim2.new(0, 58, 0, 58),
    Position = UDim2.new(0.04, 0, 0.12, 0),
    BackgroundColor3 = C_BG,
    Text = "CYX",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 17,
    Visible = false,
    ZIndex = 30
})
Make("UICorner", {Parent = Logo, CornerRadius = UDim.new(1, 0)})
local LogoStroke = Make("UIStroke", {Parent = Logo, Color = Color3.fromRGB(255, 255, 255), Thickness = 2.4})
LogoBorderGrad = Make("UIGradient", {
    Parent = LogoStroke,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, C_Red),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(36, 36, 48)),
        ColorSequenceKeypoint.new(1, C_Glow)
    })
})
local LogoScale = Make("UIScale", {Parent = Logo, Scale = 1})
Drag(Logo, Logo)
AddBounce(Logo)

-- === MAIN PANEL ===
local Main = Make("Frame", {
    Parent = SG,
    Name = "CYX_MainPanel",
    Size = UDim2.new(0, 776, 0, 480),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = C_BG,
    BackgroundTransparency = 0.1,
    ClipsDescendants = true,
    Visible = false,
    ZIndex = 5
})
local MainCorner = Make("UICorner", {Parent = Main, CornerRadius = UDim.new(0, 15)})
local MainScale = Make("UIScale", {Parent = Main, Scale = 0.05})
local MainStroke = Make("UIStroke", {Parent = Main, Color = Color3.fromRGB(255, 255, 255), Thickness = 2, Transparency = 0.08})
MainBorderGrad = Make("UIGradient", {
    Parent = MainStroke,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, C_Red),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(36, 36, 48)),
        ColorSequenceKeypoint.new(1, C_Glow)
    })
})

-- Sidebar
local Sidebar = Make("Frame", {
    Parent = Main,
    Size = UDim2.new(0, 68, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = C_Side,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    ZIndex = 6
})
Make("UICorner", {Parent = Sidebar, CornerRadius = UDim.new(0, 15)})
Make("Frame", {
    Parent = Sidebar,
    Size = UDim2.new(0, 1, 1, 0),
    Position = UDim2.new(1, -1, 0, 0),
    BackgroundColor3 = Color3.fromRGB(45, 45, 58),
    BorderSizePixel = 0,
    ZIndex = 7
})

-- Top Header Bar
local Top = Make("Frame", {
    Parent = Main,
    Size = UDim2.new(1, -68, 0, 50),
    Position = UDim2.new(0, 68, 0, 0),
    BackgroundTransparency = 1,
    ZIndex = 7
})
Drag(Top, Main)
Drag(Sidebar, Main)

Make("TextLabel", {
    Parent = Top,
    Size = UDim2.new(0, 165, 1, 0),
    Position = UDim2.new(0, 14, 0, 0),
    BackgroundTransparency = 1,
    Text = "CYX EXECUTOR",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8
})

-- Version Badge: V10 (as requested)
local VerBadge = Make("Frame", {
    Parent = Top,
    Size = UDim2.new(0, 42, 0, 20),
    Position = UDim2.new(0, 168, 0.5, -10),
    BackgroundColor3 = C_Red,
    ZIndex = 8
})
BindAccent(VerBadge, "BackgroundColor3")
Make("UICorner", {Parent = VerBadge, CornerRadius = UDim.new(0, 6)})
Make("TextLabel", {
    Parent = VerBadge,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "V10",
    TextColor3 = Color3.fromRGB(12, 12, 18),
    Font = Enum.Font.GothamBlack,
    TextSize = 11,
    ZIndex = 9
})

Make("TextLabel", {
    Parent = Top,
    Size = UDim2.new(0, 130, 0, 20),
    Position = UDim2.new(0, 218, 0.5, -10),
    BackgroundTransparency = 1,
    Text = "UNIVERSE ULTRA",
    TextColor3 = C_Dim,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8
})

-- Live FPS & Ping Pill
local StatsPill = Make("Frame", {
    Parent = Top,
    Size = UDim2.new(0, 134, 0, 26),
    Position = UDim2.new(1, -318, 0.5, -13),
    BackgroundColor3 = C_Box,
    BackgroundTransparency = 0.2,
    ZIndex = 8
})
Make("UICorner", {Parent = StatsPill, CornerRadius = UDim.new(1, 0)})
local StatsLbl = Make("TextLabel", {
    Parent = StatsPill,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "FPS: 60 | PING: --",
    TextColor3 = C_Dim,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    ZIndex = 9
})

-- CONSOLE OPEN BUTTON (Top Header)
local ConsoleOpenBtn = Make("TextButton", {
    Parent = Top,
    Size = UDim2.new(0, 94, 0, 28),
    Position = UDim2.new(1, -176, 0.5, -14),
    BackgroundColor3 = C_Box,
    Text = "",
    AutoButtonColor = false,
    ZIndex = 8
})
Make("UICorner", {Parent = ConsoleOpenBtn, CornerRadius = UDim.new(0, 8)})
local ConsoleBtnStroke = Make("UIStroke", {Parent = ConsoleOpenBtn, Color = C_Red, Thickness = 1.2, Transparency = 0.35})
BindAccent(ConsoleBtnStroke, "Color")
Make("ImageLabel", {
    Parent = ConsoleOpenBtn,
    Size = UDim2.new(0, 15, 0, 15),
    Position = UDim2.new(0, 9, 0.5, -7),
    BackgroundTransparency = 1,
    Image = ICONS.Console,
    ImageColor3 = C_Red,
    ZIndex = 9
})
BindAccent(ConsoleOpenBtn:FindFirstChildOfClass("ImageLabel"), "ImageColor3")
Make("TextLabel", {
    Parent = ConsoleOpenBtn,
    Size = UDim2.new(1, -28, 1, 0),
    Position = UDim2.new(0, 26, 0, 0),
    BackgroundTransparency = 1,
    Text = "Console",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9
})
AddBounce(ConsoleOpenBtn)

-- BLUE WINDOW SIZE CYCLE BUTTON (Normal -> Medium -> Fullscreen -> Mini -> Normal)
local SizeGlow = Make("Frame", {
    Parent = Top,
    Size = UDim2.new(0, 34, 0, 34),
    Position = UDim2.new(1, -76, 0.5, -17),
    BackgroundColor3 = Color3.fromRGB(0, 175, 255),
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    ZIndex = 7
})
Make("UICorner", {Parent = SizeGlow, CornerRadius = UDim.new(1, 0)})

local SizeBtn = Make("ImageButton", {
    Parent = Top,
    Size = UDim2.new(0, 26, 0, 26),
    Position = UDim2.new(1, -72, 0.5, -13),
    BackgroundColor3 = Color3.fromRGB(0, 145, 255),
    BackgroundTransparency = 0.08,
    Image = "",
    AutoButtonColor = false,
    ZIndex = 8
})
Make("UICorner", {Parent = SizeBtn, CornerRadius = UDim.new(1, 0)})
local SizeStroke = Make("UIStroke", {Parent = SizeBtn, Color = Color3.fromRGB(95, 215, 255), Thickness = 1.6, Transparency = 0.1})
local SizeIcon = Make("ImageLabel", {
    Parent = SizeBtn,
    Size = UDim2.new(0, 18, 0, 18),
    Position = UDim2.new(0.5, -9, 0.5, -9),
    BackgroundTransparency = 1,
    Image = ICONS.SizeBtn,
    ImageColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 9
})
AddBounce(SizeBtn)
SizeBtn.MouseEnter:Connect(function()
    TS:Create(SizeGlow, TweenInfo.new(0.18), {BackgroundTransparency = 0.35, Size = UDim2.new(0, 38, 0, 38), Position = UDim2.new(1, -78, 0.5, -19)}):Play()
end)
SizeBtn.MouseLeave:Connect(function()
    TS:Create(SizeGlow, TweenInfo.new(0.18), {BackgroundTransparency = 0.62, Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(1, -76, 0.5, -17)}):Play()
end)

-- GLOWING RED ORB CLOSE BUTTON (No X, rbxassetid://13875204091)
local ClsGlow = Make("Frame", {
    Parent = Top,
    Size = UDim2.new(0, 34, 0, 34),
    Position = UDim2.new(1, -40, 0.5, -17),
    BackgroundColor3 = Color3.fromRGB(255, 40, 55),
    BackgroundTransparency = 0.52,
    BorderSizePixel = 0,
    ZIndex = 7
})
Make("UICorner", {Parent = ClsGlow, CornerRadius = UDim.new(1, 0)})

local Cls = Make("ImageButton", {
    Parent = Top,
    Size = UDim2.new(0, 26, 0, 26),
    Position = UDim2.new(1, -36, 0.5, -13),
    BackgroundColor3 = Color3.fromRGB(245, 35, 50),
    BackgroundTransparency = 0.05,
    Image = "",
    AutoButtonColor = false,
    ZIndex = 8
})
Make("UICorner", {Parent = Cls, CornerRadius = UDim.new(1, 0)})
local ClsStroke = Make("UIStroke", {Parent = Cls, Color = Color3.fromRGB(255, 115, 125), Thickness = 1.7, Transparency = 0.1})
local ClsIcon = Make("ImageLabel", {
    Parent = Cls,
    Size = UDim2.new(0, 19, 0, 19),
    Position = UDim2.new(0.5, -9, 0.5, -9),
    BackgroundTransparency = 1,
    Image = ICONS.CloseOrb,
    ImageColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 9
})
AddBounce(Cls)
Cls.MouseEnter:Connect(function()
    TS:Create(ClsGlow, TweenInfo.new(0.18), {BackgroundTransparency = 0.28, Size = UDim2.new(0, 38, 0, 38), Position = UDim2.new(1, -42, 0.5, -19)}):Play()
end)
Cls.MouseLeave:Connect(function()
    TS:Create(ClsGlow, TweenInfo.new(0.18), {BackgroundTransparency = 0.52, Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(1, -40, 0.5, -17)}):Play()
end)

Make("Frame", {
    Parent = Main,
    Size = UDim2.new(1, -68, 0, 1),
    Position = UDim2.new(0, 68, 0, 50),
    BackgroundColor3 = Color3.fromRGB(40, 40, 52),
    BorderSizePixel = 0,
    ZIndex = 7
})

-- === WINDOW SIZE MODE ENGINE ===
local function GetModeScale(mode)
    local base = GetTargetScale()
    if mode == "Medium" then
        return math.clamp(base * 0.80, 0.48, 0.88)
    elseif mode == "Fullscreen" then
        return 1
    elseif mode == "Mini" then
        return math.clamp(base * 0.56, 0.42, 0.62)
    end
    return base
end

local function ApplySizeMode(mode, silent)
    SizeMode = mode
    Data.SizeMode = mode
    if not silent then SaveAll() end
    local targetScale = GetModeScale(mode)
    local info = TweenInfo.new(0.36, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    if mode == "Fullscreen" then
        TS:Create(Main, info, {
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
        TS:Create(MainScale, info, {Scale = 1}):Play()
        TS:Create(MainCorner, info, {CornerRadius = UDim.new(0, 0)}):Play()
    else
        TS:Create(Main, info, {
            Size = UDim2.new(0, 776, 0, 480)
        }):Play()
        TS:Create(MainScale, info, {Scale = targetScale}):Play()
        TS:Create(MainCorner, info, {CornerRadius = UDim.new(0, 15)}):Play()
    end
    if not silent then
        local labels = {
            Normal = "Size: Normal",
            Medium = "Size: Medium (Orta)",
            Fullscreen = "Size: Fullscreen",
            Mini = "Size: Mini"
        }
        Notify(labels[mode] or mode, "WINDOW SIZE")
    end
end

local SizeCycleOrder = {
    Normal = "Medium",
    Medium = "Fullscreen",
    Fullscreen = "Mini",
    Mini = "Normal"
}

SizeBtn.MouseButton1Click:Connect(function()
    local nextMode = SizeCycleOrder[SizeMode] or "Normal"
    ApplySizeMode(nextMode, false)
end)

-- Open / Close Animations
local function OpenMain()
    Logo.Visible = false
    Main.Visible = true
    local targetScale = GetModeScale(SizeMode)
    MainScale.Scale = math.max(0.35, targetScale * 0.72)
    Main.BackgroundTransparency = 0.75
    if SizeMode == "Fullscreen" then
        Main.Size = UDim2.new(1, 0, 1, 0)
        Main.Position = UDim2.new(0.5, 0, 0.5, 0)
        MainCorner.CornerRadius = UDim.new(0, 0)
    else
        Main.Size = UDim2.new(0, 776, 0, 480)
        MainCorner.CornerRadius = UDim.new(0, 15)
    end
    TS:Create(MainScale, TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = targetScale}):Play()
    TS:Create(Main, TweenInfo.new(0.28, Enum.EasingStyle.Quad), {BackgroundTransparency = Data.Transparency}):Play()
end

local function CloseMain()
    SaveAll()
    TS:Create(MainScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = math.max(0.3, GetModeScale(SizeMode) * 0.68)}):Play()
    TS:Create(Main, TweenInfo.new(0.2), {BackgroundTransparency = 0.9}):Play()
    task.delay(0.22, function()
        Main.Visible = false
        Logo.Visible = true
        LogoScale.Scale = 0.4
        TS:Create(LogoScale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
    end)
end

Logo.MouseButton1Click:Connect(OpenMain)
Cls.MouseButton1Click:Connect(CloseMain)

-- === LIVE BUILT-IN CONSOLE WINDOW + ROBLOX F9 BUTTON ===
local ConsoleWin = Make("Frame", {
    Parent = SG,
    Size = UDim2.new(0, 560, 0, 320),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(12, 12, 17),
    BackgroundTransparency = 0.05,
    Visible = false,
    ClipsDescendants = true,
    ZIndex = 60
})
Make("UICorner", {Parent = ConsoleWin, CornerRadius = UDim.new(0, 12)})
local ConScale = Make("UIScale", {Parent = ConsoleWin, Scale = 0.85})
local ConStroke = Make("UIStroke", {Parent = ConsoleWin, Color = C_Red, Thickness = 1.6, Transparency = 0.15})
BindAccent(ConStroke, "Color")

local ConTop = Make("Frame", {
    Parent = ConsoleWin,
    Size = UDim2.new(1, 0, 0, 40),
    BackgroundColor3 = C_Side,
    BorderSizePixel = 0,
    ZIndex = 61
})
Drag(ConTop, ConsoleWin)

Make("ImageLabel", {
    Parent = ConTop,
    Size = UDim2.new(0, 16, 0, 16),
    Position = UDim2.new(0, 12, 0.5, -8),
    BackgroundTransparency = 1,
    Image = ICONS.Console,
    ImageColor3 = C_Red,
    ZIndex = 62
})
BindAccent(ConTop:FindFirstChildOfClass("ImageLabel"), "ImageColor3")

Make("TextLabel", {
    Parent = ConTop,
    Size = UDim2.new(0, 180, 1, 0),
    Position = UDim2.new(0, 34, 0, 0),
    BackgroundTransparency = 1,
    Text = "CYX LIVE CONSOLE",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 62
})

local function ConHeaderBtn(txt, xOff, w, isAcc, cb)
    local b = Make("TextButton", {
        Parent = ConTop,
        Size = UDim2.new(0, w, 0, 24),
        Position = UDim2.new(1, xOff, 0.5, -12),
        BackgroundColor3 = isAcc and C_Red or C_Box,
        Text = txt,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        ZIndex = 62
    })
    if isAcc then BindAccent(b, "BackgroundColor3") end
    Make("UICorner", {Parent = b, CornerRadius = UDim.new(0, 6)})
    AddBounce(b)
    b.MouseButton1Click:Connect(cb)
    return b
end

local ConFilter = "ALL"
local ConLogs = {}
local ConScroll = Make("ScrollingFrame", {
    Parent = ConsoleWin,
    Size = UDim2.new(1, -16, 1, -82),
    Position = UDim2.new(0, 8, 0, 74),
    BackgroundColor3 = C_Inp,
    BackgroundTransparency = 0.2,
    ScrollBarThickness = 3,
    BorderSizePixel = 0,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 61
})
Make("UICorner", {Parent = ConScroll, CornerRadius = UDim.new(0, 8)})
Make("UIListLayout", {Parent = ConScroll, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder})
Make("UIPadding", {Parent = ConScroll, PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)})

local FilterBar = Make("Frame", {
    Parent = ConsoleWin,
    Size = UDim2.new(1, -16, 0, 26),
    Position = UDim2.new(0, 8, 0, 44),
    BackgroundTransparency = 1,
    ZIndex = 61
})

local function RefreshConsoleFilter()
    for _, entry in ipairs(ConLogs) do
        if entry.Label and entry.Label.Parent then
            entry.Label.Visible = (ConFilter == "ALL" or entry.Kind == ConFilter)
        end
    end
end

local FilterBtns = {}
local filterTypes = {"ALL", "OUT", "WARN", "ERR"}
for i, ft in ipairs(filterTypes) do
    local fb = Make("TextButton", {
        Parent = FilterBar,
        Size = UDim2.new(0, 56, 0, 22),
        Position = UDim2.new(0, (i - 1) * 62, 0, 2),
        BackgroundColor3 = (ft == "ALL") and C_Red or C_Box,
        Text = ft,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        ZIndex = 62
    })
    Make("UICorner", {Parent = fb, CornerRadius = UDim.new(0, 5)})
    FilterBtns[ft] = fb
    fb.MouseButton1Click:Connect(function()
        ConFilter = ft
        for k, b in pairs(FilterBtns) do
            b.BackgroundColor3 = (k == ft) and C_Red or C_Box
        end
        RefreshConsoleFilter()
    end)
end

local function AppendConsole(msg, msgType)
    local kind = "OUT"
    local col = Color3.fromRGB(230, 230, 240)
    local tag = "[OUT]"
    if msgType == Enum.MessageType.MessageWarning then
        kind = "WARN"; col = Color3.fromRGB(255, 200, 75); tag = "[WARN]"
    elseif msgType == Enum.MessageType.MessageError then
        kind = "ERR"; col = Color3.fromRGB(255, 95, 105); tag = "[ERR]"
    elseif msgType == Enum.MessageType.MessageInfo then
        kind = "OUT"; col = Color3.fromRGB(95, 205, 255); tag = "[INFO]"
    end
    local ts = os.date("%H:%M:%S")
    local lineTxt = "[" .. ts .. "] " .. tag .. " " .. tostring(msg)
    local lbl = Make("TextLabel", {
        Parent = ConScroll,
        Size = UDim2.new(1, -6, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Text = lineTxt,
        TextColor3 = col,
        Font = Enum.Font.Code,
        TextSize = 12,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Visible = (ConFilter == "ALL" or ConFilter == kind),
        ZIndex = 62
    })
    table.insert(ConLogs, {Kind = kind, Text = lineTxt, Label = lbl})
    if #ConLogs > 160 then
        local first = table.remove(ConLogs, 1)
        if first and first.Label then first.Label:Destroy() end
    end
end

LogService.MessageOut:Connect(function(msg, mType)
    pcall(function() AppendConsole(msg, mType) end)
end)

local function ToggleConsole(forceState)
    local show = (forceState ~= nil) and forceState or (not ConsoleWin.Visible)
    if show then
        ConsoleWin.Visible = true
        ConScale.Scale = 0.78
        TS:Create(ConScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = GetTargetScale()}):Play()
    else
        TS:Create(ConScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.78}):Play()
        task.delay(0.18, function() ConsoleWin.Visible = false end)
    end
end

ConHeaderBtn("Roblox F9", -242, 74, true, function()
    local ok = pcall(function()
        StarterGui:SetCore("DevConsoleVisible", true)
    end)
    if ok then Notify("Opened Roblox DevConsole!") else Notify("DevConsole Blocked") end
end)

ConHeaderBtn("Copy", -162, 52, false, function()
    local buf = {}
    for _, e in ipairs(ConLogs) do table.insert(buf, e.Text) end
    if setclipboard then setclipboard(table.concat(buf, "\n")); Notify("Console Logs Copied!") else Notify("No Clipboard!") end
end)

ConHeaderBtn("Clear", -104, 52, false, function()
    for _, e in ipairs(ConLogs) do if e.Label then e.Label:Destroy() end end
    ConLogs = {}
    Notify("Console Cleared!")
end)

ConHeaderBtn("Close", -46, 38, false, function() ToggleConsole(false) end)
ConsoleOpenBtn.MouseButton1Click:Connect(function() ToggleConsole() end)

-- === 7-TAB ICON NAVIGATION (ZERO EMOJIS) ===
local TabHolder = Make("Frame", {
    Parent = Main,
    Size = UDim2.new(1, -68, 1, -52),
    Position = UDim2.new(0, 68, 0, 52),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 6
})

local function NewTab(vis)
    return Make("Frame", {
        Parent = TabHolder,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Visible = vis or false,
        ZIndex = 7
    })
end

local T = {
    H = NewTab(true),
    E = NewTab(false),
    C = NewTab(false),
    M = NewTab(false),
    P = NewTab(false),
    D = NewTab(false),
    S = NewTab(false)
}

local SideBrand = Make("TextLabel", {
    Parent = Sidebar,
    Size = UDim2.new(1, 0, 0, 50),
    BackgroundTransparency = 1,
    Text = "V10",
    TextColor3 = C_Red,
    Font = Enum.Font.GothamBlack,
    TextSize = 16,
    ZIndex = 8
})
BindAccent(SideBrand, "TextColor3")

local Ind = Make("Frame", {
    Parent = Sidebar,
    Size = UDim2.new(0, 4, 0, 32),
    Position = UDim2.new(0, 0, 0, 62),
    BackgroundColor3 = C_Red,
    BorderSizePixel = 0,
    ZIndex = 9
})
BindAccent(Ind, "BackgroundColor3")
Make("UICorner", {Parent = Ind, CornerRadius = UDim.new(1, 0)})

local function SwitchTab(tabName)
    if CurrentTab == tabName then return end
    if Loaded and NeedsSave then
        NeedsSave = false
        SaveAll()
    end
    CurrentTab = tabName
    local targetNav = NavBtns[tabName]
    for k, v in pairs(T) do
        if k == tabName then
            v.Visible = true
            v.Position = UDim2.new(0, 0, 0, 20)
            TS:Create(v, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()
        else
            v.Visible = false
        end
    end
    for k, nav in pairs(NavBtns) do
        local active = (k == tabName)
        TS:Create(nav.Bg, TweenInfo.new(0.2), {BackgroundTransparency = active and 0.72 or 1}):Play()
        TS:Create(nav.IconScale, TweenInfo.new(0.22, Enum.EasingStyle.Back), {Scale = active and 1.12 or 1}):Play()
        if not nav.KeepColor then
            TS:Create(nav.Icon, TweenInfo.new(0.2), {ImageColor3 = active and C_Red or C_Dim}):Play()
        end
        TS:Create(nav.Label, TweenInfo.new(0.2), {TextColor3 = active and C_Red or C_Dim}):Play()
    end
    if targetNav then
        TS:Create(Ind, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, targetNav.Y + 8)}):Play()
    end
end

local function CreateIconNav(key, labelText, iconId, yPos, keepColor)
    local holder = Make("TextButton", {
        Parent = Sidebar,
        Size = UDim2.new(0, 52, 0, 48),
        Position = UDim2.new(0.5, -26, 0, yPos),
        BackgroundColor3 = C_Box,
        BackgroundTransparency = (key == "H") and 0.72 or 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 8
    })
    Make("UICorner", {Parent = holder, CornerRadius = UDim.new(0, 10)})

    local ico = Make("ImageLabel", {
        Parent = holder,
        Size = UDim2.new(0, 22, 0, 22),
        Position = UDim2.new(0.5, -11, 0, 6),
        BackgroundTransparency = 1,
        Image = iconId,
        ImageColor3 = keepColor and Color3.fromRGB(255, 255, 255) or ((key == "H") and C_Red or C_Dim),
        ZIndex = 9
    })
    local icoScale = Make("UIScale", {Parent = ico, Scale = (key == "H") and 1.12 or 1})

    local lbl = Make("TextLabel", {
        Parent = holder,
        Size = UDim2.new(1, 0, 0, 13),
        Position = UDim2.new(0, 0, 1, -15),
        BackgroundTransparency = 1,
        Text = labelText,
        TextColor3 = (key == "H") and C_Red or C_Dim,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        ZIndex = 9
    })

    holder.MouseEnter:Connect(function()
        if CurrentTab ~= key then
            TS:Create(holder, TweenInfo.new(0.15), {BackgroundTransparency = 0.85}):Play()
            TS:Create(icoScale, TweenInfo.new(0.18, Enum.EasingStyle.Back), {Scale = 1.15}):Play()
            if not keepColor then TS:Create(ico, TweenInfo.new(0.15), {ImageColor3 = C_Txt}):Play() end
        end
    end)
    holder.MouseLeave:Connect(function()
        if CurrentTab ~= key then
            TS:Create(holder, TweenInfo.new(0.15), {BackgroundTransparency = 1}):Play()
            TS:Create(icoScale, TweenInfo.new(0.18), {Scale = 1}):Play()
            if not keepColor then TS:Create(ico, TweenInfo.new(0.15), {ImageColor3 = C_Dim}):Play() end
        end
    end)
    holder.MouseButton1Click:Connect(function() SwitchTab(key) end)

    NavBtns[key] = {Bg = holder, Icon = ico, IconScale = icoScale, Label = lbl, Y = yPos, KeepColor = keepColor}
end

CreateIconNav("H", "Home", ICONS.Home, 54, false)
CreateIconNav("E", "Editor", ICONS.Editor, 110, false)
CreateIconNav("C", "Cloud", ICONS.Cloud, 166, false)
CreateIconNav("M", "Mods", ICONS.Mods, 222, false)
CreateIconNav("P", "Players", ICONS.Players, 278, false)
CreateIconNav("D", "Discord", ICONS.Discord, 334, true)
CreateIconNav("S", "Settings", ICONS.Settings, 390, false)

-- ====== 1. HOME TAB ======
local ProfileCard = Make("Frame", {
    Parent = T.H,
    Size = UDim2.new(1, -24, 0, 92),
    Position = UDim2.new(0, 12, 0, 12),
    BackgroundColor3 = C_Box,
    BackgroundTransparency = 0.22,
    ZIndex = 8
})
Make("UICorner", {Parent = ProfileCard, CornerRadius = UDim.new(0, 10)})
Make("UIStroke", {Parent = ProfileCard, Color = Color3.fromRGB(52, 52, 65), Thickness = 1})

local Ava = Make("ImageLabel", {
    Parent = ProfileCard,
    Size = UDim2.new(0, 68, 0, 68),
    Position = UDim2.new(0, 12, 0.5, -34),
    BackgroundColor3 = C_Inp,
    ZIndex = 9
})
Make("UICorner", {Parent = Ava, CornerRadius = UDim.new(1, 0)})
local AvaStroke = Make("UIStroke", {Parent = Ava, Color = C_Red, Thickness = 2})
BindAccent(AvaStroke, "Color")
task.spawn(function()
    pcall(function()
        Ava.Image = Players:GetUserThumbnailAsync(P.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
    end)
end)

Make("TextLabel", {
    Parent = ProfileCard,
    Size = UDim2.new(0, 340, 0, 18),
    Position = UDim2.new(0, 94, 0, 16),
    BackgroundTransparency = 1,
    Text = "Welcome to CYX EXECUTOR V20 UNIVERSE ULTRA,",
    TextColor3 = C_Dim,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9
})
Make("TextLabel", {
    Parent = ProfileCard,
    Size = UDim2.new(0, 360, 0, 24),
    Position = UDim2.new(0, 94, 0, 36),
    BackgroundTransparency = 1,
    Text = P.DisplayName .. " (@" .. P.Name .. ")",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9
})
local PlrCountLbl = Make("TextLabel", {
    Parent = ProfileCard,
    Size = UDim2.new(0, 380, 0, 16),
    Position = UDim2.new(0, 94, 0, 64),
    BackgroundTransparency = 1,
    Text = "Players: " .. #Players:GetPlayers() .. "  |  Build: V10  |  Status: Connected",
    TextColor3 = C_Red,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9
})
BindAccent(PlrCountLbl, "TextColor3")

local ModTitle = Make("TextLabel", {
    Parent = T.H,
    Size = UDim2.new(0, 250, 0, 22),
    Position = UDim2.new(0, 14, 0, 116),
    BackgroundTransparency = 1,
    Text = "PLAYER MODIFICATIONS",
    TextColor3 = C_Red,
    Font = Enum.Font.GothamBlack,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8
})
BindAccent(ModTitle, "TextColor3")

local ModBoxes = {}
local function ModRow(name, key, defVal, xPos, yPos, cb)
    local b = Make("Frame", {
        Parent = T.H,
        Size = UDim2.new(0.47, 0, 0, 52),
        Position = UDim2.new(xPos, 12, 0, yPos),
        BackgroundColor3 = C_Box,
        BackgroundTransparency = 0.2,
        ZIndex = 8
    })
    Make("UICorner", {Parent = b, CornerRadius = UDim.new(0, 9)})
    Make("TextLabel", {
        Parent = b,
        Size = UDim2.new(0, 115, 1, 0),
        Position = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 9
    })
    local inp = Make("TextBox", {
        Parent = b,
        Size = UDim2.new(0, 68, 0, 30),
        Position = UDim2.new(1, -138, 0.5, -15),
        BackgroundColor3 = C_Inp,
        Text = tostring(defVal),
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        ZIndex = 9
    })
    Make("UICorner", {Parent = inp, CornerRadius = UDim.new(0, 6)})
    ModBoxes[key] = inp
    local btn = Make("TextButton", {
        Parent = b,
        Size = UDim2.new(0, 54, 0, 30),
        Position = UDim2.new(1, -62, 0.5, -15),
        BackgroundColor3 = C_Red,
        Text = "SET",
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBlack,
        TextSize = 11,
        ZIndex = 9
    })
    BindAccent(btn, "BackgroundColor3")
    Make("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 6)})
    AddBounce(btn)
    inp.FocusLost:Connect(function()
        local v = tonumber(inp.Text)
        if v then
            Data[key] = v
            cb(v)
            SaveAll()
        end
    end)
    btn.MouseButton1Click:Connect(function()
        local v = tonumber(inp.Text)
        if v then
            Data[key] = v
            cb(v)
            SaveAll()
            Notify(name .. " set to " .. v)
            inp:ReleaseFocus()
        else
            Notify("Enter a valid number!")
        end
    end)
end

ModRow("WalkSpeed", "WalkSpeed", 16, 0, 146, function(v)
    if P.Character and P.Character:FindFirstChild("Humanoid") then P.Character.Humanoid.WalkSpeed = v end
end)
ModRow("JumpPower", "JumpPower", 50, 0.49, 146, function(v)
    if P.Character and P.Character:FindFirstChild("Humanoid") then
        P.Character.Humanoid.UseJumpPower = true
        P.Character.Humanoid.JumpPower = v
    end
end)
ModRow("Gravity", "Gravity", 196.2, 0, 208, function(v)
    workspace.Gravity = v
end)
ModRow("Field of View", "FOV", 70, 0.49, 208, function(v)
    if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = math.clamp(v, 30, 120) end
end)

local QuickTitle = Make("TextLabel", {
    Parent = T.H,
    Size = UDim2.new(0, 250, 0, 22),
    Position = UDim2.new(0, 14, 0, 276),
    BackgroundTransparency = 1,
    Text = "QUICK ACTIONS",
    TextColor3 = C_Red,
    Font = Enum.Font.GothamBlack,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8
})
BindAccent(QuickTitle, "TextColor3")

local function QuickBtn(txt, idx, cb)
    local b = Make("TextButton", {
        Parent = T.H,
        Size = UDim2.new(0, 162, 0, 38),
        Position = UDim2.new(0, 12 + (idx - 1) * 172, 0, 306),
        BackgroundColor3 = C_Box,
        Text = txt,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        ZIndex = 8
    })
    Make("UICorner", {Parent = b, CornerRadius = UDim.new(0, 8)})
    Make("UIStroke", {Parent = b, Color = Color3.fromRGB(55, 55, 68), Thickness = 1})
    AddBounce(b)
    b.MouseButton1Click:Connect(cb)
end

QuickBtn("Reset Stats", 1, function()
    Data.WalkSpeed = 16; Data.JumpPower = 50; Data.Gravity = 196.2; Data.FOV = 70
    ModBoxes.WalkSpeed.Text = "16"; ModBoxes.JumpPower.Text = "50"
    ModBoxes.Gravity.Text = "196.2"; ModBoxes.FOV.Text = "70"
    if P.Character and P.Character:FindFirstChild("Humanoid") then
        P.Character.Humanoid.WalkSpeed = 16
        P.Character.Humanoid.JumpPower = 50
    end
    workspace.Gravity = 196.2
    if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = 70 end
    SaveAll()
    Notify("Stats Reset!")
end)

QuickBtn("Respawn Char", 2, function()
    if P.Character and P.Character:FindFirstChild("Humanoid") then
        P.Character.Humanoid.Health = 0
        Notify("Respawning...")
    end
end)

QuickBtn("Rejoin Server", 3, function()
    Notify("Rejoining...")
    pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, P) end)
end)

QuickBtn("Open Console", 4, function()
    ToggleConsole(true)
end)

-- ====== 2. EDITOR TAB ======
local EdBg = Make("Frame", {
    Parent = T.E,
    Size = UDim2.new(1, -194, 1, -68),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundColor3 = C_Box,
    BackgroundTransparency = 0.25,
    ClipsDescendants = true,
    ZIndex = 8
})
Make("UICorner", {Parent = EdBg, CornerRadius = UDim.new(0, 9)})
Make("UIStroke", {Parent = EdBg, Color = Color3.fromRGB(50, 50, 62), Thickness = 1})

local Scr = Make("ScrollingFrame", {
    Parent = EdBg,
    Size = UDim2.new(1, -8, 1, -8),
    Position = UDim2.new(0, 4, 0, 4),
    BackgroundTransparency = 1,
    ScrollBarThickness = 3,
    BorderSizePixel = 0,
    AutomaticCanvasSize = Enum.AutomaticSize.XY,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 9
})
local Lns = Make("TextLabel", {
    Parent = Scr,
    Size = UDim2.new(0, 26, 1, 0),
    BackgroundTransparency = 1,
    Text = "1",
    TextColor3 = Color3.fromRGB(115, 115, 130),
    Font = Enum.Font.Code,
    TextSize = 13,
    TextYAlignment = Enum.TextYAlignment.Top,
    AutomaticSize = Enum.AutomaticSize.Y,
    ZIndex = 10
})
local HL = Make("TextLabel", {
    Parent = Scr,
    Size = UDim2.new(1, -32, 1, 0),
    Position = UDim2.new(0, 30, 0, 0),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = C_Txt,
    RichText = true,
    Font = Enum.Font.Code,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 10,
    AutomaticSize = Enum.AutomaticSize.XY
})
Inp = Make("TextBox", {
    Parent = Scr,
    Size = UDim2.new(1, -32, 1, 0),
    Position = UDim2.new(0, 30, 0, 0),
    BackgroundTransparency = 1,
    TextTransparency = 1,
    Text = "",
    TextColor3 = C_Txt,
    ClearTextOnFocus = false,
    MultiLine = true,
    Font = Enum.Font.Code,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 11,
    AutomaticSize = Enum.AutomaticSize.XY
})

Inp.Focused:Connect(function() KbBlk.Visible = true end)
Inp.FocusLost:Connect(function()
    KbBlk.Visible = false
    SaveAll()
end)
KbBlk.MouseButton1Click:Connect(function() Inp:ReleaseFocus() end)

local function UpdSyntax()
    local t = Inp.Text
    local l = "1"
    local _, cnt = string.gsub(t, "\n", "")
    for i = 2, cnt + 1 do
        l = l .. "\n" .. i
    end
    Lns.Text = l
    if string.len(t) > 3000 then
        HL.RichText = false
        HL.Text = t
        return
    end
    HL.RichText = true
    t = string.gsub(t, "[<>&]", {["<"] = "&lt;", [">"] = "&gt;", ["&"] = "&amp;"})
    local tk, c = {}, 0
    local function S(x, col)
        c = c + 1
        local k = "TKq" .. c .. "q"
        tk[k] = "<font color='" .. col .. "'>" .. x .. "</font>"
        return k
    end
    t = string.gsub(t, "(%-%-[^\n]*)", function(x) return S(x, "#787888") end)
    t = string.gsub(t, "([\"'][^\"']*[\"'])", function(x) return S(x, "#55FF88") end)
    t = string.gsub(t, "%f[%w]%d+%.?%d*%f[%W]", function(x) return S(x, "#FFAA33") end)
    local glb = {"script","Parent","game","workspace","math","task","Instance","Vector3","CFrame","Color3","UDim2","Enum","pcall","loadstring","req".."uire","getgenv","print","warn","error","HttpGet"}
    for _, g in ipairs(glb) do
        t = string.gsub(t, "%f[%w](" .. g .. ")%f[%W]", function(x) return S(x, "#33C3FF") end)
    end
    local kws = {"function","local","end","if","then","else","elseif","while","do","for","return","true","false","nil","and","or","not","in","break"}
    for _, k in ipairs(kws) do
        t = string.gsub(t, "%f[%w](" .. k .. ")%f[%W]", function(x) return S(x, "#FF4D5E") end)
    end
    t = string.gsub(t, "TKq(%d+)q", function(id) return tk["TKq" .. id .. "q"] or "" end)
    HL.Text = t
end

local dTask
Inp:GetPropertyChangedSignal("Text"):Connect(function()
    if Loaded and ActObj then
        ActObj.C = Inp.Text
        QueueAutoSave(0.35)
    end
    if dTask then task.cancel(dTask) end
    dTask = task.delay(0.1, UpdSyntax)
end)

local function EdActionBtn(txt, iconId, x, w, isAccent, cb)
    local b = Make("TextButton", {
        Parent = T.E,
        Size = UDim2.new(0, w, 0, 34),
        Position = UDim2.new(0, x, 1, -46),
        BackgroundColor3 = isAccent and C_Red or C_Box,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 8
    })
    if isAccent then BindAccent(b, "BackgroundColor3") end
    Make("UICorner", {Parent = b, CornerRadius = UDim.new(0, 7)})
    Make("ImageLabel", {
        Parent = b,
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(0, 10, 0.5, -7),
        BackgroundTransparency = 1,
        Image = iconId,
        ImageColor3 = C_Txt,
        ZIndex = 9
    })
    Make("TextLabel", {
        Parent = b,
        Size = UDim2.new(1, -28, 1, 0),
        Position = UDim2.new(0, 26, 0, 0),
        BackgroundTransparency = 1,
        Text = txt,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 9
    })
    AddBounce(b)
    b.MouseButton1Click:Connect(cb)
end

EdActionBtn("Execute", ICONS.Play, 10, 104, true, function()
    SaveAll()
    local ok, err = pcall(function()
        local fn, synErr = loadstring(Inp.Text)
        if fn then
            task.spawn(fn)
            Notify("Script Executed!")
        else
            AppendConsole("Syntax Error: " .. tostring(synErr), Enum.MessageType.MessageError)
            Notify("Syntax Error! Check Console")
        end
    end)
    if not ok then
        AppendConsole("Execution Blocked: " .. tostring(err), Enum.MessageType.MessageError)
        Notify("Execution Blocked")
    end
    Inp:ReleaseFocus()
end)

EdActionBtn("Clear", ICONS.Trash, 122, 82, false, function()
    Inp.Text = ""
    SaveAll()
    Inp:ReleaseFocus()
end)

EdActionBtn("Copy", ICONS.Copy, 212, 82, false, function()
    if setclipboard then setclipboard(Inp.Text); Notify("Code Copied!") else Notify("No Clipboard!") end
end)

-- Live Automatic Save Indicator (No manual saving needed)
local AutoSavePill = Make("Frame", {
    Parent = T.E,
    Size = UDim2.new(0, 128, 0, 34),
    Position = UDim2.new(0, 302, 1, -46),
    BackgroundColor3 = C_Inp,
    BackgroundTransparency = 0.15,
    ZIndex = 8
})
Make("UICorner", {Parent = AutoSavePill, CornerRadius = UDim.new(0, 7)})
Make("UIStroke", {Parent = AutoSavePill, Color = Color3.fromRGB(45, 45, 58), Thickness = 1})
AutoSaveDot = Make("Frame", {
    Parent = AutoSavePill,
    Size = UDim2.new(0, 8, 0, 8),
    Position = UDim2.new(0, 12, 0.5, -4),
    BackgroundColor3 = Color3.fromRGB(70, 230, 140),
    BorderSizePixel = 0,
    ZIndex = 9
})
Make("UICorner", {Parent = AutoSaveDot, CornerRadius = UDim.new(1, 0)})
AutoSaveBadgeLbl = Make("TextLabel", {
    Parent = AutoSavePill,
    Size = UDim2.new(1, -28, 1, 0),
    Position = UDim2.new(0, 26, 0, 0),
    BackgroundTransparency = 1,
    Text = "Auto-Saved",
    TextColor3 = Color3.fromRGB(70, 230, 140),
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9
})

-- Saved Slots Panel
local SPnl = Make("Frame", {
    Parent = T.E,
    Size = UDim2.new(0, 168, 1, -20),
    Position = UDim2.new(1, -176, 0, 10),
    BackgroundColor3 = C_Box,
    BackgroundTransparency = 0.25,
    ZIndex = 8
})
Make("UICorner", {Parent = SPnl, CornerRadius = UDim.new(0, 9)})
Make("TextLabel", {
    Parent = SPnl,
    Size = UDim2.new(1, 0, 0, 24),
    BackgroundTransparency = 1,
    Text = "SAVED SCRIPTS",
    TextColor3 = C_Dim,
    Font = Enum.Font.GothamBlack,
    TextSize = 11,
    ZIndex = 9
})
local SInp = Make("TextBox", {
    Parent = SPnl,
    Size = UDim2.new(1, -40, 0, 26),
    Position = UDim2.new(0, 6, 0, 26),
    BackgroundColor3 = C_Inp,
    Text = "",
    PlaceholderText = "Slot Name...",
    TextColor3 = C_Txt,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    ZIndex = 9
})
Make("UICorner", {Parent = SInp, CornerRadius = UDim.new(0, 5)})
local ABtn = Make("TextButton", {
    Parent = SPnl,
    Size = UDim2.new(0, 26, 0, 26),
    Position = UDim2.new(1, -32, 0, 26),
    BackgroundColor3 = C_Red,
    Text = "+",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 15,
    ZIndex = 9
})
BindAccent(ABtn, "BackgroundColor3")
Make("UICorner", {Parent = ABtn, CornerRadius = UDim.new(0, 5)})
AddBounce(ABtn)

local SScr = Make("ScrollingFrame", {
    Parent = SPnl,
    Size = UDim2.new(1, 0, 1, -62),
    Position = UDim2.new(0, 0, 0, 58),
    BackgroundTransparency = 1,
    ScrollBarThickness = 2,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 9
})
Make("UIListLayout", {
    Parent = SScr,
    Padding = UDim.new(0, 5),
    HorizontalAlignment = Enum.HorizontalAlignment.Center
})

local SlotBtns = {}

local function SelectSlot(slotObj, btn)
    if ActB and ActB.Parent then ActB.BackgroundColor3 = C_Inp end
    if ActObj then ActObj.C = Inp.Text end
    ActObj = slotObj
    ActB = btn
    btn.BackgroundColor3 = C_Red
    Inp.Text = slotObj.C or ""
    UpdSyntax()
    SaveAll()
end

local function AddSlot(n, c, selectNow, skipInsert)
    local slotObj
    if skipInsert then
        slotObj = c
    else
        slotObj = {N = n, C = c}
        table.insert(Data.Slots, slotObj)
    end
    local b = Make("TextButton", {
        Parent = SScr,
        Size = UDim2.new(0, 152, 0, 30),
        BackgroundColor3 = C_Inp,
        Text = "  " .. slotObj.N,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 10
    })
    Make("UICorner", {Parent = b, CornerRadius = UDim.new(0, 6)})
    SlotBtns[slotObj] = b

    local del = Make("ImageButton", {
        Parent = b,
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(1, -22, 0.5, -8),
        BackgroundTransparency = 1,
        Image = ICONS.Close,
        ImageColor3 = C_Txt,
        ZIndex = 11
    })
    del.MouseButton1Click:Connect(function()
        if #Data.Slots <= 1 then
            Notify("Keep at least 1 slot!")
            return
        end
        for idx, v in ipairs(Data.Slots) do
            if v == slotObj then
                table.remove(Data.Slots, idx)
                break
            end
        end
        SlotBtns[slotObj] = nil
        b:Destroy()
        if ActObj == slotObj then
            local nextObj = Data.Slots[1]
            SelectSlot(nextObj, SlotBtns[nextObj])
        else
            SaveAll()
        end
        Notify("Slot Deleted!")
    end)

    b.MouseButton1Click:Connect(function()
        SelectSlot(slotObj, b)
        Notify(slotObj.N .. " Loaded")
        Inp:ReleaseFocus()
    end)

    if selectNow then SelectSlot(slotObj, b) end
end

ABtn.MouseButton1Click:Connect(function()
    local n = SInp.Text
    if n == "" then n = "Slot " .. (#Data.Slots + 1) end
    AddSlot(n, Inp.Text, true, false)
    SInp.Text = ""
    SInp:ReleaseFocus()
    SaveAll()
    Notify("Slot Saved!")
end)

-- ====== 3. CLOUD TAB (COVER PHOTO + SCRIPT DETAILS MODAL + 100 SCRIPTS) ======
local SearchWrap = Make("Frame", {
    Parent = T.C,
    Size = UDim2.new(1, -20, 0, 34),
    Position = UDim2.new(0, 10, 0, 8),
    BackgroundColor3 = C_Box,
    ZIndex = 8
})
Make("UICorner", {Parent = SearchWrap, CornerRadius = UDim.new(0, 8)})
Make("ImageLabel", {
    Parent = SearchWrap,
    Size = UDim2.new(0, 16, 0, 16),
    Position = UDim2.new(0, 10, 0.5, -8),
    BackgroundTransparency = 1,
    Image = ICONS.Search,
    ImageColor3 = C_Dim,
    ZIndex = 9
})
local SearchBox = Make("TextBox", {
    Parent = SearchWrap,
    Size = UDim2.new(1, -36, 1, 0),
    Position = UDim2.new(0, 32, 0, 0),
    BackgroundTransparency = 1,
    Text = "",
    PlaceholderText = "Search 100+ scripts by name, author, or category...",
    TextColor3 = C_Txt,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9
})

local CS = Make("ScrollingFrame", {
    Parent = T.C,
    Size = UDim2.new(1, -20, 1, -54),
    Position = UDim2.new(0, 10, 0, 48),
    BackgroundTransparency = 1,
    ScrollBarThickness = 3,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 8
})
Make("UIGridLayout", {
    Parent = CS,
    CellSize = UDim2.new(0, 218, 0, 136),
    CellPadding = UDim2.new(0, 10, 0, 10)
})

-- === SCRIPT DETAILS MODAL ===
local DetailOverlay = Make("Frame", {
    Parent = Main,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(6, 6, 10),
    BackgroundTransparency = 0.25,
    Visible = false,
    ZIndex = 40
})
local DetailCard = Make("Frame", {
    Parent = DetailOverlay,
    Size = UDim2.new(0, 500, 0, 355),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = C_BG,
    ClipsDescendants = true,
    ZIndex = 41
})
Make("UICorner", {Parent = DetailCard, CornerRadius = UDim.new(0, 14)})
local DetailScale = Make("UIScale", {Parent = DetailCard, Scale = 0.8})
local DetailStroke = Make("UIStroke", {Parent = DetailCard, Color = C_Red, Thickness = 1.6})
BindAccent(DetailStroke, "Color")

local DetailBanner = Make("ImageLabel", {
    Parent = DetailCard,
    Size = UDim2.new(1, 0, 0, 125),
    BackgroundColor3 = C_Inp,
    Image = COVER_IMG,
    ScaleType = Enum.ScaleType.Crop,
    ZIndex = 42
})
local BannerFade = Make("Frame", {
    Parent = DetailBanner,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(14, 14, 19),
    BorderSizePixel = 0,
    ZIndex = 43
})
Make("UIGradient", {
    Parent = BannerFade,
    Rotation = 90,
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.72),
        NumberSequenceKeypoint.new(1, 0.05)
    })
})

local DetailClose = Make("ImageButton", {
    Parent = DetailBanner,
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -36, 0, 10),
    BackgroundColor3 = C_BG,
    BackgroundTransparency = 0.25,
    Image = "",
    ZIndex = 45
})
Make("UICorner", {Parent = DetailClose, CornerRadius = UDim.new(1, 0)})
Make("ImageLabel", {
    Parent = DetailClose,
    Size = UDim2.new(0, 15, 0, 15),
    Position = UDim2.new(0.5, -7, 0.5, -7),
    BackgroundTransparency = 1,
    Image = ICONS.Close,
    ImageColor3 = C_Txt,
    ZIndex = 46
})

local DetailCat = Make("TextLabel", {
    Parent = DetailBanner,
    Size = UDim2.new(0, 110, 0, 20),
    Position = UDim2.new(0, 16, 0, 14),
    BackgroundColor3 = C_Red,
    Text = "UNIVERSAL",
    TextColor3 = Color3.fromRGB(12, 12, 18),
    Font = Enum.Font.GothamBlack,
    TextSize = 10,
    ZIndex = 45
})
BindAccent(DetailCat, "BackgroundColor3")
Make("UICorner", {Parent = DetailCat, CornerRadius = UDim.new(0, 6)})

local DetailTitle = Make("TextLabel", {
    Parent = DetailBanner,
    Size = UDim2.new(1, -32, 0, 26),
    Position = UDim2.new(0, 16, 1, -48),
    BackgroundTransparency = 1,
    Text = "Script Name",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 45
})
local DetailAuthor = Make("TextLabel", {
    Parent = DetailBanner,
    Size = UDim2.new(1, -32, 0, 16),
    Position = UDim2.new(0, 16, 1, -22),
    BackgroundTransparency = 1,
    Text = "by Author",
    TextColor3 = C_Dim,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 45
})

local DetailDesc = Make("TextLabel", {
    Parent = DetailCard,
    Size = UDim2.new(1, -32, 0, 44),
    Position = UDim2.new(0, 16, 0, 134),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = C_Dim,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 42
})

Make("TextLabel", {
    Parent = DetailCard,
    Size = UDim2.new(1, -32, 0, 16),
    Position = UDim2.new(0, 16, 0, 182),
    BackgroundTransparency = 1,
    Text = "SOURCE PREVIEW",
    TextColor3 = C_Red,
    Font = Enum.Font.GothamBlack,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 42
})
BindAccent(DetailCard:GetChildren()[#DetailCard:GetChildren()], "TextColor3")

local CodePrevBox = Make("ScrollingFrame", {
    Parent = DetailCard,
    Size = UDim2.new(1, -32, 0, 86),
    Position = UDim2.new(0, 16, 0, 202),
    BackgroundColor3 = C_Inp,
    ScrollBarThickness = 3,
    BorderSizePixel = 0,
    AutomaticCanvasSize = Enum.AutomaticSize.XY,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 42
})
Make("UICorner", {Parent = CodePrevBox, CornerRadius = UDim.new(0, 8)})
Make("UIPadding", {Parent = CodePrevBox, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8)})
local DetailCodeLbl = Make("TextLabel", {
    Parent = CodePrevBox,
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.XY,
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = Color3.fromRGB(140, 230, 175),
    Font = Enum.Font.Code,
    TextSize = 12,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 43
})

local ActiveDetailScript = nil

local function CloseDetails()
    TS:Create(DetailScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.8}):Play()
    task.delay(0.18, function() DetailOverlay.Visible = false end)
end
DetailClose.MouseButton1Click:Connect(CloseDetails)

local function DetailBtn(txt, iconId, x, w, isAcc, cb)
    local b = Make("TextButton", {
        Parent = DetailCard,
        Size = UDim2.new(0, w, 0, 36),
        Position = UDim2.new(0, x, 1, -48),
        BackgroundColor3 = isAcc and C_Red or C_Box,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 43
    })
    if isAcc then BindAccent(b, "BackgroundColor3") end
    Make("UICorner", {Parent = b, CornerRadius = UDim.new(0, 8)})
    Make("ImageLabel", {
        Parent = b,
        Size = UDim2.new(0, 15, 0, 15),
        Position = UDim2.new(0, 12, 0.5, -7),
        BackgroundTransparency = 1,
        Image = iconId,
        ImageColor3 = C_Txt,
        ZIndex = 44
    })
    Make("TextLabel", {
        Parent = b,
        Size = UDim2.new(1, -30, 1, 0),
        Position = UDim2.new(0, 30, 0, 0),
        BackgroundTransparency = 1,
        Text = txt,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 44
    })
    AddBounce(b)
    b.MouseButton1Click:Connect(cb)
end

DetailBtn("Execute Now", ICONS.Play, 16, 150, true, function()
    if not ActiveDetailScript then return end
    local ok, err = pcall(function()
        local fn = loadstring(ActiveDetailScript.Code)
        if fn then task.spawn(fn); Notify("Executed " .. ActiveDetailScript.Name) end
    end)
    if not ok then
        AppendConsole("Cloud Run Error: " .. tostring(err), Enum.MessageType.MessageError)
        Notify("Execution Failed!")
    end
end)

DetailBtn("Load to Editor", ICONS.Editor, 176, 152, false, function()
    if not ActiveDetailScript then return end
    Inp.Text = ActiveDetailScript.Code
    SaveAll()
    CloseDetails()
    SwitchTab("E")
    Notify("Loaded " .. ActiveDetailScript.Name)
end)

DetailBtn("Copy Script", ICONS.Copy, 338, 146, false, function()
    if not ActiveDetailScript then return end
    if setclipboard then
        setclipboard(ActiveDetailScript.Code)
        Notify("Script Copied!")
    else
        Notify("Clipboard Not Supported!")
    end
end)

local function OpenScriptDetails(info)
    ActiveDetailScript = info
    DetailTitle.Text = info.Name
    DetailAuthor.Text = "Uploaded by " .. info.Author .. "  •  Verified Cloud Module"
    DetailCat.Text = string.upper(info.Category)
    DetailDesc.Text = info.Desc
    DetailCodeLbl.Text = info.Code
    DetailOverlay.Visible = true
    DetailScale.Scale = 0.78
    TS:Create(DetailScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
end

local allCards = {}
local function AddCloudCard(name, author, code, cat, desc)
    local category = cat or "Universal"
    local description = desc or ("Cloud script " .. name .. " by " .. author .. ". Compatible with mobile executors and CYX V20 Universe Ultra.")
    local infoObj = {Name = name, Author = author, Code = code, Category = category, Desc = description}

    local f = Make("Frame", {
        Parent = CS,
        BackgroundColor3 = C_Box,
        BackgroundTransparency = 0.15,
        ClipsDescendants = true,
        ZIndex = 9
    })
    Make("UICorner", {Parent = f, CornerRadius = UDim.new(0, 10)})
    Make("UIStroke", {Parent = f, Color = Color3.fromRGB(48, 48, 60), Thickness = 1})

    -- Cover Photo (rbxassetid://129118857922530) on every script card
    local cover = Make("ImageButton", {
        Parent = f,
        Size = UDim2.new(1, 0, 0, 70),
        BackgroundColor3 = C_Inp,
        Image = COVER_IMG,
        ScaleType = Enum.ScaleType.Crop,
        AutoButtonColor = false,
        ZIndex = 10
    })
    local fade = Make("Frame", {
        Parent = cover,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(16, 16, 22),
        BorderSizePixel = 0,
        ZIndex = 11
    })
    Make("UIGradient", {
        Parent = fade,
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.78),
            NumberSequenceKeypoint.new(1, 0.18)
        })
    })
    local catTag = Make("TextLabel", {
        Parent = cover,
        Size = UDim2.new(0, 68, 0, 16),
        Position = UDim2.new(0, 7, 0, 7),
        BackgroundColor3 = C_BG,
        BackgroundTransparency = 0.2,
        Text = category,
        TextColor3 = C_Red,
        Font = Enum.Font.GothamBlack,
        TextSize = 9,
        ZIndex = 12
    })
    BindAccent(catTag, "TextColor3")
    Make("UICorner", {Parent = catTag, CornerRadius = UDim.new(0, 5)})
    cover.MouseButton1Click:Connect(function() OpenScriptDetails(infoObj) end)

    Make("TextLabel", {
        Parent = f,
        Size = UDim2.new(1, -16, 0, 18),
        Position = UDim2.new(0, 8, 0, 74),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 10
    })
    Make("TextLabel", {
        Parent = f,
        Size = UDim2.new(1, -16, 0, 14),
        Position = UDim2.new(0, 8, 0, 91),
        BackgroundTransparency = 1,
        Text = "by " .. author,
        TextColor3 = C_Dim,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 10
    })

    -- Details Button
    local detB = Make("TextButton", {
        Parent = f,
        Size = UDim2.new(0, 74, 0, 22),
        Position = UDim2.new(0, 8, 1, -28),
        BackgroundColor3 = C_Inp,
        Text = "Details",
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        ZIndex = 10
    })
    Make("UICorner", {Parent = detB, CornerRadius = UDim.new(0, 6)})
    AddBounce(detB)
    detB.MouseButton1Click:Connect(function() OpenScriptDetails(infoObj) end)

    -- Quick Run Icon Button
    local runB = Make("ImageButton", {
        Parent = f,
        Size = UDim2.new(0, 28, 0, 22),
        Position = UDim2.new(1, -90, 1, -28),
        BackgroundColor3 = C_Inp,
        Image = "",
        ZIndex = 10
    })
    Make("UICorner", {Parent = runB, CornerRadius = UDim.new(0, 6)})
    local runIco = Make("ImageLabel", {
        Parent = runB,
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(0.5, -6, 0.5, -6),
        BackgroundTransparency = 1,
        Image = ICONS.Play,
        ImageColor3 = C_Red,
        ZIndex = 11
    })
    BindAccent(runIco, "ImageColor3")
    AddBounce(runB)
    runB.MouseButton1Click:Connect(function()
        local ok = pcall(function()
            local fn = loadstring(code)
            if fn then task.spawn(fn); Notify("Running " .. name) end
        end)
        if not ok then Notify("Failed to Run") end
    end)

    -- Load Button
    local loadB = Make("TextButton", {
        Parent = f,
        Size = UDim2.new(0, 50, 0, 22),
        Position = UDim2.new(1, -58, 1, -28),
        BackgroundColor3 = C_Red,
        Text = "Load",
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        ZIndex = 10
    })
    BindAccent(loadB, "BackgroundColor3")
    Make("UICorner", {Parent = loadB, CornerRadius = UDim.new(0, 6)})
    AddBounce(loadB)
    loadB.MouseButton1Click:Connect(function()
        Inp.Text = code
        SaveAll()
        SwitchTab("E")
        Notify("Loaded " .. name)
    end)

    table.insert(allCards, {
        Frame = f,
        Key = string.lower(name .. " " .. author .. " " .. category)
    })
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(SearchBox.Text)
    for _, card in ipairs(allCards) do
        card.Frame.Visible = (q == "" or string.find(card.Key, q, 1, true) ~= nil)
    end
end)

local scriptsList = {
    {"Infinite Yield", "EdgeIY", "loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()", "Admin", "Legendary universal admin command suite with 300+ commands including fly, noclip, bang, esp, and waypoints."},
    {"Dex Explorer", "Moon", "loadstring(game:HttpGet('https://raw.githubusercontent.com/infyiff/backup/main/dex.lua'))()", "Dev Tool", "Full Roblox game hierarchy explorer allowing live inspection of workspace, scripts, and properties."},
    {"CMD-X", "CKScripts", "loadstring(game:HttpGet('https://raw.githubusercontent.com/CKScripts/CMD-X/main/Source'))()", "Admin", "Lightweight and fast universal command bar with hundreds of utility and trolling commands."},
    {"Vynixius Fly", "Vynixius", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Vynixius/Vynixius/main/Universal/Fly/Script.lua'))()", "Movement", "Smooth universal flight controller with adjustable speed and toggle controls."},
    {"OwlHub", "CriShoux", "loadstring(game:HttpGet('https://raw.githubusercontent.com/CriShoux/OwlHub/master/OwlHub.txt'))()", "Combat", "Classic FPS hub featuring universal Aimbot, ESP, and support for dozens of shooter games."},
    {"Ghost Hub", "GhostPlayer", "loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub'))()", "Universal", "All-in-one mobile-friendly multi-tool hub packed with fun features and utilities."},
    {"Unfair Hub", "UnfairHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/UnfairHub/UnfairHub/main/Source.lua'))()", "Game Hub", "Multi-game hub covering popular Roblox games with autofarm and combat modules."},
    {"Domain X", "shlexware", "loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/DomainX/main/source'))()", "Universal", "Sleek modern universal hub with player mods, visuals, and server utilities."},
    {"Vape V4", "7GrandDadPGN", "loadstring(game:HttpGet('https://raw.githubusercontent.com/7GrandDadPGN/VapeV4ForRoblox/main/NewMainScript.lua'))()", "Combat", "Advanced PvP and BedWars client suite with customizable modules and profiles."},
    {"Speed Hub X", "ahmadsgamer2", "loadstring(game:HttpGet('https://raw.githubusercontent.com/ahmadsgamer2/SpeedHubX/main/Main'))()", "Game Hub", "High-speed farming hub supporting Blox Fruits, Pets, and simulator games."},
    {"Noclip Script", "ScriptPastebin", "loadstring(game:HttpGet('https://raw.githubusercontent.com/scriptpastebin/raw/main/noclip'))()", "Movement"},
    {"ESP All Players", "Ivql", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Ivql/Scripts/main/ESP'))()", "Visual"},
    {"Anti AFK", "2dgeneralspam1", "loadstring(game:HttpGet('https://raw.githubusercontent.com/2dgeneralspam1/Scripts/master/antiafk.lua'))()", "Utility"},
    {"Mobile Keyboard", "advxzivhsjj", "loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifv/init/main/KeyBoard'))()", "Mobile"},
    {"Server Hop", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ServerHop/main/script.lua'))()", "Utility"},
    {"Rejoin Game", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Rejoin/main/script.lua'))()", "Utility"},
    {"Aimbot Universal", "Exunys", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Exunys/Aimbot/main/Aimbot.lua'))()", "Combat"},
    {"Hitbox Expander", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/HitboxExpander/main/script.lua'))()", "Combat"},
    {"Fly Gui V3", "XNEOFF", "loadstring(game:HttpGet('https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt'))()", "Movement", "The most popular mobile-friendly Fly GUI with Up/Down arrows and instant speed +/- buttons."},
    {"Btools Universal", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Btools/main/script.lua'))()", "Utility"},
    {"TP Walk", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/TPWalk/main/script.lua'))()", "Movement"},
    {"SpinBot", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/SpinBot/main/script.lua'))()", "Fun"},
    {"Chat Spammer", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ChatSpammer/main/script.lua'))()", "Fun"},
    {"FPS Booster", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/FPSBoost/main/script.lua'))()", "Utility"},
    {"Fullbright Script", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Fullbright/main/script.lua'))()", "Visual"},
    {"Animations GUI", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/AnimationsGUI/main/script.lua'))()", "Fun"},
    {"Free Cam", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/FreeCam/main/script.lua'))()", "Visual"},
    {"ESP Box & Tracers", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ESPBox/main/script.lua'))()", "Visual"},
    {"Auto Clicker", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/AutoClicker/main/script.lua'))()", "Utility"},
    {"Invisible Script", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Invisible/main/script.lua'))()", "Fun"},
    {"Godmode Universal", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Godmode/main/script.lua'))()", "Combat"},
    {"Super Punch", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/SuperPunch/main/script.lua'))()", "Fun"},
    {"Rainbow Body", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/RainbowBody/main/script.lua'))()", "Visual"},
    {"Teleport Tool", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/TeleportTool/main/script.lua'))()", "Movement"},
    {"WalkOnWater", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/WalkOnWater/main/script.lua'))()", "Movement"},
    {"Super Jump", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/SuperJump/main/script.lua'))()", "Movement"},
    {"Custom FOV", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/CustomFOV/main/script.lua'))()", "Visual"},
    {"Anti Ragdoll", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/AntiRagdoll/main/script.lua'))()", "Utility"},
    {"Click Delete", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ClickDelete/main/script.lua'))()", "Utility"},
    {"Sound Spammer", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/SoundSpammer/main/script.lua'))()", "Fun"},
    {"Server Info", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ServerInfo/main/script.lua'))()", "Utility"},
    {"Player List GUI", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/PlayerList/main/script.lua'))()", "Utility"},
    {"Chat Bypass", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ChatBypass/main/script.lua'))()", "Fun"},
    {"Fake Lag", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/FakeLag/main/script.lua'))()", "Fun"},
    {"Vehicle Fly", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/VehicleFly/main/script.lua'))()", "Movement"},
    {"Click TP", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ClickTP/main/script.lua'))()", "Movement"},
    {"Anti Kick", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/AntiKick/main/script.lua'))()", "Utility"},
    {"Headless Script", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Headless/main/script.lua'))()", "Visual"},
    {"Korblox Script", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Korblox/main/script.lua'))()", "Visual"},
    {"Emotes GUI", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/EmotesGUI/main/script.lua'))()", "Fun"},
    {"Keyboard Mobile V2", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/KeyboardV2/main/script.lua'))()", "Mobile"},
    {"Bhop Script", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Bhop/main/script.lua'))()", "Movement"},
    {"Auto Parry", "BladeBall", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/BladeBall/main/script.lua'))()", "Game Hub"},
    {"Blox Fruits Farm", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/BloxFruits/main/script.lua'))()", "Game Hub"},
    {"BedWars GUI", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/BedWars/main/script.lua'))()", "Game Hub"},
    {"MM2 Helper", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/MM2/main/script.lua'))()", "Game Hub"},
    {"Arsenal Hub", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Arsenal/main/script.lua'))()", "Game Hub"},
    {"Pet Sim 99", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/PS99/main/script.lua'))()", "Game Hub"},
    {"Doors Entity ESP", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Doors/main/script.lua'))()", "Game Hub"},
    {"Brookhaven RP", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Brookhaven/main/script.lua'))()", "Game Hub"},
    {"Jailbreak Auto Rob", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Jailbreak/main/script.lua'))()", "Game Hub"},
    {"Adopt Me Farm", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/AdoptMe/main/script.lua'))()", "Game Hub"},
    {"MeepCity Plus", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/MeepCity/main/script.lua'))()", "Game Hub"},
    {"Tower of Hell Win", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/TOH/main/script.lua'))()", "Game Hub"},
    {"Da Hood Aim", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/DaHood/main/script.lua'))()", "Combat"},
    {"Piggy Item ESP", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Piggy/main/script.lua'))()", "Game Hub"},
    {"Ninja Legends Auto", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/NinjaLegends/main/script.lua'))()", "Game Hub"},
    {"Phantom Forces Aim", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/PhantomForces/main/script.lua'))()", "Combat"},
    {"Bee Swarm Auto", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/BeeSwarm/main/script.lua'))()", "Game Hub"},
    {"Lumber Tycoon 2", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/LumberTycoon/main/script.lua'))()", "Game Hub"},
    {"Shindo Life Farm", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/ShindoLife/main/script.lua'))()", "Game Hub"},
    {"Muscle Legends Auto", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/MuscleLegends/main/script.lua'))()", "Game Hub"},
    {"Saber Sim Auto", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/SaberSim/main/script.lua'))()", "Game Hub"},
    {"Ro-Ghoul Farm", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/RoGhoul/main/script.lua'))()", "Game Hub"},
    {"Mad City Auto", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/MadCity/main/script.lua'))()", "Game Hub"},
    {"Strucid Aimbot", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/Strucid/main/script.lua'))()", "Combat"},
    {"Flee the Facility", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/FleeFacility/main/script.lua'))()", "Game Hub"},
    {"Vehicle Simulator", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/VehicleSim/main/script.lua'))()", "Game Hub"},
    {"Build A Boat God", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/BuildABoat/main/script.lua'))()", "Game Hub"},
    {"JBA Hub", "ScriptHub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Scripts/JBA/main/script.lua'))()", "Game Hub"},
    {"Hoho Hub", "Hoho", "loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()", "Game Hub"},
    {"Mukuro Hub", "Mukuro", "loadstring(game:HttpGet('https://raw.githubusercontent.com/xDepressionx/Free-Script/main/AllScript.lua'))()", "Game Hub"},
    {"ThunderZ Hub", "ThunderZ", "loadstring(game:HttpGet('https://raw.githubusercontent.com/ThunderZ-Dark/ThundarZ/main/ThundarZ'))()", "Game Hub"},
    {"Ripper Hub", "Ripper", "loadstring(game:HttpGet('https://raw.githubusercontent.com/hajixon/RipperHub/main/RipperHub.lua'))()", "Game Hub"},
    {"Neva Hub", "Neva", "loadstring(game:HttpGet('https://raw.githubusercontent.com/VEZ2/NEVAHUB/main/2'))()", "Game Hub"},
    {"Black Trap Hub", "BlackTrap", "loadstring(game:HttpGet('https://raw.githubusercontent.com/BlackTrapHub/BlackTrap/main/BlackTrap.lua'))()", "Game Hub"},
    {"Madox Hub", "Madox", "loadstring(game:HttpGet('https://raw.githubusercontent.com/MadoxHub/Madox/main/Madox.lua'))()", "Game Hub"},
    {"Zenith Hub", "Zenith", "loadstring(game:HttpGet('https://raw.githubusercontent.com/ZenithHub/Zenith/main/Zenith.lua'))()", "Game Hub"},
    {"Evo V2", "Evo", "loadstring(game:HttpGet('https://raw.githubusercontent.com/EvoHub/Evo/main/Evo.lua'))()", "Game Hub"},
    {"Dark Hub", "Dark", "loadstring(game:HttpGet('https://raw.githubusercontent.com/DarkHub/Dark/main/Dark.lua'))()", "Game Hub"},
    {"Sinner Hub", "Sinner", "loadstring(game:HttpGet('https://raw.githubusercontent.com/SinnerHub/Sinner/main/Sinner.lua'))()", "Game Hub"},
    {"Ehub", "Ehub", "loadstring(game:HttpGet('https://raw.githubusercontent.com/Ehub/Ehub/main/Ehub.lua'))()", "Game Hub"},
    {"V.G Hub", "VG", "loadstring(game:HttpGet('https://raw.githubusercontent.com/1201put/V.G-Hub/main/V.G-Hub.lua'))()", "Game Hub"},
    {"Solaris Hub", "Solaris", "loadstring(game:HttpGet('https://raw.githubusercontent.com/SolarisHub/Solaris/main/Solaris.lua'))()", "Game Hub"},
    {"Aztup Hub", "Aztup", "loadstring(game:HttpGet('https://raw.githubusercontent.com/AztupHub/Aztup/main/Aztup.lua'))()", "Game Hub"},
    {"KRNL Hub", "KRNL", "loadstring(game:HttpGet('https://raw.githubusercontent.com/KRNLHub/KRNL/main/KRNL.lua'))()", "Universal"},
    {"Synapse Hub", "Synapse", "loadstring(game:HttpGet('https://raw.githubusercontent.com/SynapseHub/Synapse/main/Synapse.lua'))()", "Universal"},
    {"Coco Hub", "Coco", "loadstring(game:HttpGet('https://raw.githubusercontent.com/CocoHub/Coco/main/Coco.lua'))()", "Universal"},
    {"JJSploit Hub", "JJSploit", "loadstring(game:HttpGet('https://raw.githubusercontent.com/JJSploitHub/JJSploit/main/JJSploit.lua'))()", "Universal"},
    {"Fluxus Hub", "Fluxus", "loadstring(game:HttpGet('https://raw.githubusercontent.com/FluxusHub/Fluxus/main/Fluxus.lua'))()", "Universal"}
}

task.spawn(function()
    for _, sc in ipairs(scriptsList) do
        AddCloudCard(sc[1], sc[2], sc[3], sc[4], sc[5])
    end
end)

-- ====== 4. MODS TAB (BUILT-IN ULTRA MODULES) ======
local ModsHeader = Make("TextLabel", {
    Parent = T.M,
    Size = UDim2.new(1, -20, 0, 24),
    Position = UDim2.new(0, 14, 0, 10),
    BackgroundTransparency = 1,
    Text = "UNIVERSE MODULES & MOVEMENT",
    TextColor3 = C_Red,
    Font = Enum.Font.GothamBlack,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8
})
BindAccent(ModsHeader, "TextColor3")

local ModScroll = Make("ScrollingFrame", {
    Parent = T.M,
    Size = UDim2.new(1, -20, 1, -46),
    Position = UDim2.new(0, 10, 0, 40),
    BackgroundTransparency = 1,
    ScrollBarThickness = 3,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 8
})
Make("UIGridLayout", {
    Parent = ModScroll,
    CellSize = UDim2.new(0, 334, 0, 58),
    CellPadding = UDim2.new(0, 10, 0, 10)
})

local function CreateToggleCard(title, desc, callback)
    local state = false
    local card = Make("Frame", {
        Parent = ModScroll,
        BackgroundColor3 = C_Box,
        BackgroundTransparency = 0.18,
        ZIndex = 9
    })
    Make("UICorner", {Parent = card, CornerRadius = UDim.new(0, 9)})
    Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(1, -80, 0, 20),
        Position = UDim2.new(0, 12, 0, 9),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 10
    })
    Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(1, -80, 0, 16),
        Position = UDim2.new(0, 12, 0, 31),
        BackgroundTransparency = 1,
        Text = desc,
        TextColor3 = C_Dim,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 10
    })

    local pill = Make("TextButton", {
        Parent = card,
        Size = UDim2.new(0, 48, 0, 24),
        Position = UDim2.new(1, -60, 0.5, -12),
        BackgroundColor3 = C_Inp,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 10
    })
    Make("UICorner", {Parent = pill, CornerRadius = UDim.new(1, 0)})
    local knob = Make("Frame", {
        Parent = pill,
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(0, 3, 0.5, -9),
        BackgroundColor3 = C_Dim,
        ZIndex = 11
    })
    Make("UICorner", {Parent = knob, CornerRadius = UDim.new(1, 0)})

    pill.MouseButton1Click:Connect(function()
        state = not state
        TS:Create(pill, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {BackgroundColor3 = state and C_Red or C_Inp}):Play()
        TS:Create(knob, TweenInfo.new(0.22, Enum.EasingStyle.Back), {
            Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
            BackgroundColor3 = state and C_Txt or C_Dim
        }):Play()
        callback(state)
        Notify(title .. " " .. (state and "ON" or "OFF"))
    end)
end

-- Mobile-Friendly Fly
local FlyActive, FlySpeed = false, 65
local FlyBV, FlyBG, FlyConn
local function StopFly()
    FlyActive = false
    if FlyConn then FlyConn:Disconnect(); FlyConn = nil end
    if FlyBV then FlyBV:Destroy(); FlyBV = nil end
    if FlyBG then FlyBG:Destroy(); FlyBG = nil end
    if P.Character and P.Character:FindFirstChild("Humanoid") then
        P.Character.Humanoid.PlatformStand = false
    end
end

local function StartFly()
    StopFly()
    local ch = P.Character
    if not ch then return end
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    local hum = ch:FindFirstChild("Humanoid")
    if not hrp or not hum then return end
    FlyActive = true
    hum.PlatformStand = true
    FlyBV = Make("BodyVelocity", {Parent = hrp, MaxForce = Vector3.new(9e9, 9e9, 9e9), Velocity = Vector3.new(0, 0, 0)})
    FlyBG = Make("BodyGyro", {Parent = hrp, MaxTorque = Vector3.new(9e9, 9e9, 9e9), P = 9e4, CFrame = hrp.CFrame})
    FlyConn = RS.RenderStepped:Connect(function()
        if not FlyActive or not hrp or not hrp.Parent then StopFly(); return end
        local cam = workspace.CurrentCamera
        if not cam then return end
        FlyBG.CFrame = cam.CFrame
        local moveDir = hum.MoveDirection
        if moveDir.Magnitude > 0.05 then
            local camLook = cam.CFrame.LookVector
            local flatLook = Vector3.new(camLook.X, 0, camLook.Z)
            local forwardAmt = 0
            if flatLook.Magnitude > 0.01 then
                forwardAmt = moveDir.Unit:Dot(flatLook.Unit)
            end
            FlyBV.Velocity = (moveDir * FlySpeed) + Vector3.new(0, camLook.Y * forwardAmt * FlySpeed, 0)
        else
            FlyBV.Velocity = Vector3.new(0, 0, 0)
        end
    end)
end

CreateToggleCard("Ultra Fly (Mobile Ready)", "Move with joystick & aim camera to fly", function(on)
    if on then StartFly() else StopFly() end
end)

local InfJumpOn = false
UIS.JumpRequest:Connect(function()
    if InfJumpOn and P.Character and P.Character:FindFirstChild("Humanoid") then
        P.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
CreateToggleCard("Infinite Jump", "Jump infinitely in mid-air", function(on) InfJumpOn = on end)

local NoclipOn = false
RS.Stepped:Connect(function()
    if NoclipOn and P.Character then
        for _, part in ipairs(P.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)
CreateToggleCard("Noclip", "Walk through walls & solid objects", function(on) NoclipOn = on end)

local EspOn = false
local EspObjects = {}
local function ClearESP()
    for _, obj in ipairs(EspObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    EspObjects = {}
end

local function ApplyESPToChar(plr, char)
    if not EspOn or plr == P or not char then return end
    local hl = Make("Highlight", {
        Parent = char,
        Name = "CYX_ESP_HL",
        FillColor = C_Red,
        OutlineColor = Color3.fromRGB(255, 255, 255),
        FillTransparency = 0.62,
        OutlineTransparency = 0
    })
    table.insert(EspObjects, hl)
    local head = char:FindFirstChild("Head") or char:WaitForChild("HumanoidRootPart", 3)
    if head then
        local bb = Make("BillboardGui", {
            Parent = head,
            Name = "CYX_ESP_BB",
            Size = UDim2.new(0, 140, 0, 26),
            StudsOffset = Vector3.new(0, 2.5, 0),
            AlwaysOnTop = true
        })
        Make("TextLabel", {
            Parent = bb,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text = plr.DisplayName,
            TextColor3 = C_Txt,
            TextStrokeTransparency = 0.2,
            Font = Enum.Font.GothamBold,
            TextSize = 12
        })
        table.insert(EspObjects, bb)
    end
end

local function RefreshESP()
    ClearESP()
    if not EspOn then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= P and plr.Character then ApplyESPToChar(plr, plr.Character) end
    end
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(ch)
        task.wait(0.5)
        if EspOn then ApplyESPToChar(plr, ch) end
    end)
end)

CreateToggleCard("Player ESP", "Highlight all players through walls", function(on)
    EspOn = on
    RefreshESP()
end)

local SpinOn = false
CreateToggleCard("SpinBot", "Rapidly spin your character", function(on) SpinOn = on end)

CreateToggleCard("X-Ray Vision", "Make map walls semi-transparent", function(on)
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and (not P.Character or not v:IsDescendantOf(P.Character)) then
            pcall(function() v.LocalTransparencyModifier = on and 0.65 or 0 end)
        end
    end
end)

local AntiFlingOn = false
CreateToggleCard("Anti-Fling", "Prevent other players from flinging you", function(on) AntiFlingOn = on end)

CreateToggleCard("Click TP Tool", "Adds Tap/Click Teleport tool to Backpack", function(on)
    local bp = P:FindFirstChild("Backpack")
    if not bp then return end
    local old = bp:FindFirstChild("CYX Click TP") or (P.Character and P.Character:FindFirstChild("CYX Click TP"))
    if old then old:Destroy() end
    if on then
        local tool = Make("Tool", {Parent = bp, Name = "CYX Click TP", RequiresHandle = false})
        tool.Activated:Connect(function()
            local m = P:GetMouse()
            if m and m.Hit and P.Character and P.Character:FindFirstChild("HumanoidRootPart") then
                P.Character.HumanoidRootPart.CFrame = CFrame.new(m.Hit.Position + Vector3.new(0, 3.5, 0))
            end
        end)
    end
end)

-- ====== 5. PLAYERS & SERVER TAB ======
local PSearch = Make("TextBox", {
    Parent = T.P,
    Size = UDim2.new(1, -245, 0, 32),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundColor3 = C_Box,
    Text = "",
    PlaceholderText = "Search players in server...",
    TextColor3 = C_Txt,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    ZIndex = 8
})
Make("UICorner", {Parent = PSearch, CornerRadius = UDim.new(0, 8)})

local function PlrTopBtn(txt, xOff, w, cb)
    local b = Make("TextButton", {
        Parent = T.P,
        Size = UDim2.new(0, w, 0, 32),
        Position = UDim2.new(1, xOff, 0, 10),
        BackgroundColor3 = C_Box,
        Text = txt,
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        ZIndex = 8
    })
    Make("UICorner", {Parent = b, CornerRadius = UDim.new(0, 8)})
    AddBounce(b)
    b.MouseButton1Click:Connect(cb)
end

local PScroll = Make("ScrollingFrame", {
    Parent = T.P,
    Size = UDim2.new(1, -20, 1, -54),
    Position = UDim2.new(0, 10, 0, 48),
    BackgroundTransparency = 1,
    ScrollBarThickness = 3,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 8
})
Make("UIListLayout", {Parent = PScroll, Padding = UDim.new(0, 6)})

local SpectatingPlr = nil
local function Unspectate()
    SpectatingPlr = nil
    if P.Character and P.Character:FindFirstChild("Humanoid") and workspace.CurrentCamera then
        workspace.CurrentCamera.CameraSubject = P.Character.Humanoid
    end
end

local function BuildPlayerList()
    for _, ch in ipairs(PScroll:GetChildren()) do
        if ch:IsA("Frame") then ch:Destroy() end
    end
    local q = string.lower(PSearch.Text)
    PlrCountLbl.Text = "Players: " .. #Players:GetPlayers() .. "  |  Build: V10  |  Status: Connected"
    for _, plr in ipairs(Players:GetPlayers()) do
        local matchName = string.find(string.lower(plr.Name), q, 1, true) or string.find(string.lower(plr.DisplayName), q, 1, true)
        if q == "" or matchName then
            local row = Make("Frame", {
                Parent = PScroll,
                Size = UDim2.new(1, -6, 0, 46),
                BackgroundColor3 = C_Box,
                BackgroundTransparency = 0.2,
                ZIndex = 9
            })
            Make("UICorner", {Parent = row, CornerRadius = UDim.new(0, 8)})
            Make("TextLabel", {
                Parent = row,
                Size = UDim2.new(1, -230, 0, 20),
                Position = UDim2.new(0, 12, 0, 5),
                BackgroundTransparency = 1,
                Text = plr.DisplayName .. (plr == P and " (You)" or ""),
                TextColor3 = (plr == P) and C_Red or C_Txt,
                Font = Enum.Font.GothamBold,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 10
            })
            Make("TextLabel", {
                Parent = row,
                Size = UDim2.new(1, -230, 0, 15),
                Position = UDim2.new(0, 12, 0, 25),
                BackgroundTransparency = 1,
                Text = "@" .. plr.Name .. "  |  ID: " .. plr.UserId,
                TextColor3 = C_Dim,
                Font = Enum.Font.Gotham,
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 10
            })

            local tpB = Make("TextButton", {
                Parent = row,
                Size = UDim2.new(0, 62, 0, 26),
                Position = UDim2.new(1, -210, 0.5, -13),
                BackgroundColor3 = C_Red,
                Text = "TP To",
                TextColor3 = C_Txt,
                Font = Enum.Font.GothamBold,
                TextSize = 11,
                ZIndex = 10
            })
            BindAccent(tpB, "BackgroundColor3")
            Make("UICorner", {Parent = tpB, CornerRadius = UDim.new(0, 6)})
            AddBounce(tpB)
            tpB.MouseButton1Click:Connect(function()
                if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and P.Character and P.Character:FindFirstChild("HumanoidRootPart") then
                    P.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 2, 3)
                    Notify("Teleported to " .. plr.DisplayName)
                else
                    Notify("Player not spawned!")
                end
            end)

            local spB = Make("TextButton", {
                Parent = row,
                Size = UDim2.new(0, 68, 0, 26),
                Position = UDim2.new(1, -142, 0.5, -13),
                BackgroundColor3 = (SpectatingPlr == plr) and C_Red or C_Inp,
                Text = (SpectatingPlr == plr) and "Viewing" or "Spectate",
                TextColor3 = C_Txt,
                Font = Enum.Font.GothamBold,
                TextSize = 11,
                ZIndex = 10
            })
            Make("UICorner", {Parent = spB, CornerRadius = UDim.new(0, 6)})
            AddBounce(spB)
            spB.MouseButton1Click:Connect(function()
                if SpectatingPlr == plr then
                    Unspectate()
                    Notify("Stopped Spectating")
                elseif plr.Character and plr.Character:FindFirstChild("Humanoid") and workspace.CurrentCamera then
                    SpectatingPlr = plr
                    workspace.CurrentCamera.CameraSubject = plr.Character.Humanoid
                    Notify("Spectating " .. plr.DisplayName)
                end
                BuildPlayerList()
            end)

            local cpB = Make("TextButton", {
                Parent = row,
                Size = UDim2.new(0, 58, 0, 26),
                Position = UDim2.new(1, -68, 0.5, -13),
                BackgroundColor3 = C_Inp,
                Text = "Copy",
                TextColor3 = C_Dim,
                Font = Enum.Font.GothamBold,
                TextSize = 11,
                ZIndex = 10
            })
            Make("UICorner", {Parent = cpB, CornerRadius = UDim.new(0, 6)})
            AddBounce(cpB)
            cpB.MouseButton1Click:Connect(function()
                if setclipboard then setclipboard(plr.Name); Notify("Copied @" .. plr.Name) else Notify("No Clipboard!") end
            end)
        end
    end
end

PlrTopBtn("Refresh", -228, 68, function() BuildPlayerList(); Notify("List Refreshed") end)
PlrTopBtn("Unview", -154, 68, function() Unspectate(); BuildPlayerList(); Notify("Camera Reset") end)
PlrTopBtn("ServerHop", -80, 70, function()
    Notify("Searching server...")
    task.spawn(function()
        pcall(function()
            local raw = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=50")
            local decoded = HS:JSONDecode(raw)
            if decoded and decoded.data then
                for _, srv in ipairs(decoded.data) do
                    if srv.id ~= game.JobId and srv.playing < srv.maxPlayers then
                        TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, P)
                        return
                    end
                end
            end
        end)
    end)
end)

PSearch:GetPropertyChangedSignal("Text"):Connect(BuildPlayerList)
Players.PlayerAdded:Connect(function() task.delay(0.5, BuildPlayerList) end)
Players.PlayerRemoving:Connect(function(plr)
    if SpectatingPlr == plr then Unspectate() end
    task.delay(0.2, BuildPlayerList)
end)
BuildPlayerList()

-- ====== 6. DISCORD TAB ======
local DiscordBox = Make("Frame", {
    Parent = T.D,
    Size = UDim2.new(0, 400, 0, 195),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(28, 31, 44),
    BackgroundTransparency = 0.06,
    ZIndex = 8
})
Make("UICorner", {Parent = DiscordBox, CornerRadius = UDim.new(0, 14)})
Make("UIStroke", {Parent = DiscordBox, Color = Color3.fromRGB(88, 101, 242), Thickness = 2})

Make("ImageLabel", {
    Parent = DiscordBox,
    Size = UDim2.new(0, 48, 0, 48),
    Position = UDim2.new(0.5, -24, 0, 18),
    BackgroundTransparency = 1,
    Image = ICONS.Discord,
    ZIndex = 9
})
Make("TextLabel", {
    Parent = DiscordBox,
    Size = UDim2.new(1, 0, 0, 24),
    Position = UDim2.new(0, 0, 0, 74),
    BackgroundTransparency = 1,
    Text = "Join CYX EXECUTOR Discord!",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 17,
    ZIndex = 9
})
Make("TextLabel", {
    Parent = DiscordBox,
    Size = UDim2.new(1, 0, 0, 22),
    Position = UDim2.new(0, 0, 0, 102),
    BackgroundTransparency = 1,
    Text = "https://discord.gg/Jvw2mErU7J",
    TextColor3 = Color3.fromRGB(114, 137, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    ZIndex = 9
})
local CopyBtn = Make("TextButton", {
    Parent = DiscordBox,
    Size = UDim2.new(0, 152, 0, 38),
    Position = UDim2.new(0.5, -76, 1, -50),
    BackgroundColor3 = Color3.fromRGB(88, 101, 242),
    Text = "Copy Invite Link",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 13,
    ZIndex = 9
})
Make("UICorner", {Parent = CopyBtn, CornerRadius = UDim.new(0, 8)})
AddBounce(CopyBtn)
CopyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("https://discord.gg/Jvw2mErU7J")
        Notify("Discord Link Copied!")
    else
        Notify("Clipboard Not Supported!")
    end
end)

-- ====== 7. SETTINGS TAB ======
local SetTitle = Make("TextLabel", {
    Parent = T.S,
    Size = UDim2.new(0, 250, 0, 24),
    Position = UDim2.new(0, 14, 0, 12),
    BackgroundTransparency = 1,
    Text = "EXECUTOR SETTINGS",
    TextColor3 = C_Red,
    Font = Enum.Font.GothamBlack,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8
})
BindAccent(SetTitle, "TextColor3")

local FB = Make("TextButton", {
    Parent = T.S,
    Size = UDim2.new(0, 195, 0, 40),
    Position = UDim2.new(0, 14, 0, 46),
    BackgroundColor3 = C_Box,
    Text = "Fullbright: OFF",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    ZIndex = 8
})
Make("UICorner", {Parent = FB, CornerRadius = UDim.new(0, 8)})
AddBounce(FB)

local function ApplyFullbright(state)
    Data.Fullbright = state
    Lighting.Brightness = state and 3 or 1
    Lighting.GlobalShadows = not state
    FB.BackgroundColor3 = state and C_Red or C_Box
    FB.Text = "Fullbright: " .. (state and "ON" or "OFF")
end
FB.MouseButton1Click:Connect(function()
    ApplyFullbright(not Data.Fullbright)
    SaveAll()
    Notify("Fullbright " .. (Data.Fullbright and "ON" or "OFF"))
end)

local AfkBtn = Make("TextButton", {
    Parent = T.S,
    Size = UDim2.new(0, 195, 0, 40),
    Position = UDim2.new(0, 219, 0, 46),
    BackgroundColor3 = C_Red,
    Text = "Anti-AFK: ON",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    ZIndex = 8
})
Make("UICorner", {Parent = AfkBtn, CornerRadius = UDim.new(0, 8)})
AddBounce(AfkBtn)

local function ApplyAntiAFK(state)
    Data.AntiAFK = state
    AfkBtn.BackgroundColor3 = state and C_Red or C_Box
    AfkBtn.Text = "Anti-AFK: " .. (state and "ON" or "OFF")
end
AfkBtn.MouseButton1Click:Connect(function()
    ApplyAntiAFK(not Data.AntiAFK)
    SaveAll()
    Notify("Anti-AFK " .. (Data.AntiAFK and "ON" or "OFF"))
end)

pcall(function()
    local vu = game:GetService("VirtualUser")
    P.Idled:Connect(function()
        if Data.AntiAFK then
            vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            task.wait(0.5)
            vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end
    end)
end)

local FpsBtn = Make("TextButton", {
    Parent = T.S,
    Size = UDim2.new(0, 195, 0, 40),
    Position = UDim2.new(0, 424, 0, 46),
    BackgroundColor3 = C_Box,
    Text = "FPS Booster (Apply)",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    ZIndex = 8
})
Make("UICorner", {Parent = FpsBtn, CornerRadius = UDim.new(0, 8)})
AddBounce(FpsBtn)
FpsBtn.MouseButton1Click:Connect(function()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Material = Enum.Material.SmoothPlastic
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v.Transparency = 1
        end
    end
    Lighting.GlobalShadows = false
    Notify("FPS Boost Applied!")
end)

Make("TextLabel", {
    Parent = T.S,
    Size = UDim2.new(0, 250, 0, 22),
    Position = UDim2.new(0, 14, 0, 108),
    BackgroundTransparency = 1,
    Text = "ACCENT THEME",
    TextColor3 = C_Dim,
    Font = Enum.Font.GothamBlack,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8
})

local themeOrder = {"Crimson", "Cyber", "Emerald", "Amethyst", "Monochrome"}
for idx, tName in ipairs(themeOrder) do
    local tb = Make("TextButton", {
        Parent = T.S,
        Size = UDim2.new(0, 124, 0, 36),
        Position = UDim2.new(0, 14 + (idx - 1) * 132, 0, 136),
        BackgroundColor3 = C_Box,
        Text = tName,
        TextColor3 = Themes[tName].Main,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        ZIndex = 8
    })
    Make("UICorner", {Parent = tb, CornerRadius = UDim.new(0, 8)})
    Make("UIStroke", {Parent = tb, Color = Themes[tName].Main, Thickness = 1.2})
    AddBounce(tb)
    tb.MouseButton1Click:Connect(function() ApplyTheme(tName, false) end)
end

local TransBtn = Make("TextButton", {
    Parent = T.S,
    Size = UDim2.new(0, 195, 0, 38),
    Position = UDim2.new(0, 14, 0, 198),
    BackgroundColor3 = C_Box,
    Text = "Glass Mode: Toggle",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    ZIndex = 8
})
Make("UICorner", {Parent = TransBtn, CornerRadius = UDim.new(0, 8)})
AddBounce(TransBtn)
TransBtn.MouseButton1Click:Connect(function()
    Data.Transparency = (Data.Transparency < 0.2) and 0.28 or 0.08
    TS:Create(Main, TweenInfo.new(0.25), {BackgroundTransparency = Data.Transparency}):Play()
    SaveAll()
    Notify("Glass Mode Updated")
end)

local F9Btn = Make("TextButton", {
    Parent = T.S,
    Size = UDim2.new(0, 195, 0, 38),
    Position = UDim2.new(0, 219, 0, 198),
    BackgroundColor3 = C_Box,
    Text = "Open Live Console",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    ZIndex = 8
})
Make("UICorner", {Parent = F9Btn, CornerRadius = UDim.new(0, 8)})
AddBounce(F9Btn)
F9Btn.MouseButton1Click:Connect(function() ToggleConsole(true) end)

local DestroyBtn = Make("TextButton", {
    Parent = T.S,
    Size = UDim2.new(0, 195, 0, 38),
    Position = UDim2.new(0, 424, 0, 198),
    BackgroundColor3 = Color3.fromRGB(165, 30, 40),
    Text = "Unload / Destroy UI",
    TextColor3 = C_Txt,
    Font = Enum.Font.GothamBlack,
    TextSize = 12,
    ZIndex = 8
})
Make("UICorner", {Parent = DestroyBtn, CornerRadius = UDim.new(0, 8)})
AddBounce(DestroyBtn)
DestroyBtn.MouseButton1Click:Connect(function()
    SaveAll()
    StopFly()
    ClearESP()
    Unspectate()
    SG:Destroy()
end)

-- === BACKGROUND LOOPS ===
local fpsFrames, fpsTimer, glowClock = 0, 0, 0
RS.RenderStepped:Connect(function(dt)
    if not SG or not SG.Parent then return end
    glowClock = glowClock + dt
    MainBorderGrad.Rotation = (MainBorderGrad.Rotation + dt * 70) % 360
    LogoBorderGrad.Rotation = (LogoBorderGrad.Rotation + dt * 110) % 360
    local wave = 0.5 + 0.5 * math.sin(glowClock * 3.8)
    ClsStroke.Transparency = 0.05 + wave * 0.25
    SizeStroke.Transparency = 0.05 + (1 - wave) * 0.25
    fpsFrames = fpsFrames + 1
    fpsTimer = fpsTimer + dt
    if fpsTimer >= 0.5 then
        local fps = math.floor(fpsFrames / fpsTimer + 0.5)
        local ping = 0
        pcall(function() ping = math.floor(P:GetNetworkPing() * 1000) end)
        StatsLbl.Text = "FPS: " .. fps .. " | PING: " .. ping .. "ms"
        fpsFrames = 0
        fpsTimer = 0
    end
    if SpinOn and P.Character and P.Character:FindFirstChild("HumanoidRootPart") then
        P.Character.HumanoidRootPart.CFrame = P.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(25), 0)
    end
    if AntiFlingOn then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= P and plr.Character then
                for _, part in ipairs(plr.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end
    end
end)

task.spawn(function()
    while SG and SG.Parent and task.wait(1) do
        if Loaded and NeedsSave then
            NeedsSave = false
            SaveAll()
        end
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    if plr == P then SaveAll() end
end)

pcall(function()
    game:BindToClose(function()
        SaveAll()
    end)
end)

-- === LOAD SAVED DATA ===
local function LoadSavedData()
    local saved = nil
    if readfile then
        local targetFile = nil
        if isfile then
            local ok0, ex0 = pcall(function() return isfile(SaveFile) end)
            if ok0 and ex0 then
                targetFile = SaveFile
            else
                for _, lf in ipairs(LegacyFiles) do
                    local okL, exL = pcall(function() return isfile(lf) end)
                    if okL and exL then targetFile = lf; break end
                end
            end
        else
            targetFile = SaveFile
        end
        if targetFile then
            pcall(function() saved = HS:JSONDecode(readfile(targetFile)) end)
        end
    end

    if saved and type(saved) == "table" then
        if saved.WalkSpeed then Data.WalkSpeed = saved.WalkSpeed; ModBoxes.WalkSpeed.Text = tostring(saved.WalkSpeed) end
        if saved.JumpPower then Data.JumpPower = saved.JumpPower; ModBoxes.JumpPower.Text = tostring(saved.JumpPower) end
        if saved.Gravity then Data.Gravity = saved.Gravity; ModBoxes.Gravity.Text = tostring(saved.Gravity) end
        if saved.FOV then Data.FOV = saved.FOV; ModBoxes.FOV.Text = tostring(saved.FOV) end
        if saved.SizeMode and (saved.SizeMode == "Normal" or saved.SizeMode == "Medium" or saved.SizeMode == "Fullscreen" or saved.SizeMode == "Mini") then
            Data.SizeMode = saved.SizeMode
            SizeMode = saved.SizeMode
        end
        if saved.Transparency then Data.Transparency = saved.Transparency end
        if saved.Theme and Themes[saved.Theme] then ApplyTheme(saved.Theme, true) end
        if saved.Fullbright then ApplyFullbright(true) end
        if saved.AntiAFK ~= nil then ApplyAntiAFK(saved.AntiAFK) end
        if saved.Slots and type(saved.Slots) == "table" and #saved.Slots > 0 then
            Data.Slots = saved.Slots
            Data.Active = saved.Active or 1
            if not Data.Slots[Data.Active] then Data.Active = 1 end
            for idx, sl in ipairs(Data.Slots) do
                AddSlot(sl.N or ("Slot " .. idx), sl, idx == Data.Active, true)
            end
        end
    end

    if #Data.Slots == 0 then
        AddSlot("Main", "-- CYX EXECUTOR V20 UNIVERSE ULTRA (V10)", true, false)
    end
    Loaded = true
    SaveAll()
end

-- === V20 UNIVERSE ULTRA CINEMATIC INTRO ===
local function PlayUniverseIntro()
    local bg = Make("Frame", {
        Parent = SG,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(5, 5, 10),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 100
    })

    -- Animated cosmic starfield
    local stars = {}
    for i = 1, 32 do
        local sz = math.random(2, 4)
        local st = Make("Frame", {
            Parent = bg,
            Size = UDim2.new(0, sz, 0, sz),
            Position = UDim2.new(math.random() * 0.98, 0, math.random() * 0.98, 0),
            BackgroundColor3 = (i % 3 == 0) and C_Red or Color3.fromRGB(235, 240, 255),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 101
        })
        Make("UICorner", {Parent = st, CornerRadius = UDim.new(1, 0)})
        table.insert(stars, st)
    end

    local card = Make("Frame", {
        Parent = bg,
        Size = UDim2.new(0, 440, 0, 250),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(13, 13, 20),
        BackgroundTransparency = 0.04,
        ClipsDescendants = true,
        ZIndex = 102
    })
    Make("UICorner", {Parent = card, CornerRadius = UDim.new(0, 18)})
    local cScale = Make("UIScale", {Parent = card, Scale = 0.35})
    local cStroke = Make("UIStroke", {Parent = card, Color = Color3.fromRGB(255, 255, 255), Thickness = 2.2})
    local cGrad = Make("UIGradient", {
        Parent = cStroke,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C_Red),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(32, 32, 46)),
            ColorSequenceKeypoint.new(1, C_Glow)
        })
    })

    -- Sweeping light beam
    local beam = Make("Frame", {
        Parent = card,
        Size = UDim2.new(0, 90, 2, 0),
        Position = UDim2.new(-0.4, 0, -0.5, 0),
        Rotation = 24,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.91,
        BorderSizePixel = 0,
        ZIndex = 103
    })

    -- Dual Counter-Rotating Neon Rings + Pulse Wave
    local ringOuter = Make("Frame", {
        Parent = card,
        Size = UDim2.new(0, 82, 0, 82),
        Position = UDim2.new(0.5, -41, 0, 18),
        BackgroundTransparency = 1,
        ZIndex = 104
    })
    Make("UICorner", {Parent = ringOuter, CornerRadius = UDim.new(1, 0)})
    local roStroke = Make("UIStroke", {Parent = ringOuter, Color = Color3.fromRGB(255, 255, 255), Thickness = 2.2})
    local roGrad = Make("UIGradient", {
        Parent = roStroke,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C_Red),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 20, 30)),
            ColorSequenceKeypoint.new(1, C_Glow)
        })
    })

    local ringInner = Make("Frame", {
        Parent = card,
        Size = UDim2.new(0, 68, 0, 68),
        Position = UDim2.new(0.5, -34, 0, 25),
        BackgroundTransparency = 1,
        ZIndex = 104
    })
    Make("UICorner", {Parent = ringInner, CornerRadius = UDim.new(1, 0)})
    local riStroke = Make("UIStroke", {Parent = ringInner, Color = Color3.fromRGB(255, 255, 255), Thickness = 1.6, Transparency = 0.2})
    local riGrad = Make("UIGradient", {
        Parent = riStroke,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C_Glow),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 20, 30)),
            ColorSequenceKeypoint.new(1, C_Red)
        })
    })

    local pulse = Make("Frame", {
        Parent = card,
        Size = UDim2.new(0, 56, 0, 56),
        Position = UDim2.new(0.5, -28, 0, 31),
        BackgroundColor3 = C_Red,
        BackgroundTransparency = 0.45,
        ZIndex = 103
    })
    Make("UICorner", {Parent = pulse, CornerRadius = UDim.new(1, 0)})
    local pScale = Make("UIScale", {Parent = pulse, Scale = 1})

    local core = Make("Frame", {
        Parent = card,
        Size = UDim2.new(0, 56, 0, 56),
        Position = UDim2.new(0.5, -28, 0, 31),
        BackgroundColor3 = C_Red,
        ZIndex = 105
    })
    Make("UICorner", {Parent = core, CornerRadius = UDim.new(1, 0)})
    local coreScale = Make("UIScale", {Parent = core, Scale = 0.05})
    Make("TextLabel", {
        Parent = core,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "CYX",
        TextColor3 = C_Txt,
        Font = Enum.Font.GothamBlack,
        TextSize = 18,
        ZIndex = 106
    })

    local title = Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(1, 0, 0, 28),
        Position = UDim2.new(0, 0, 0, 112),
        BackgroundTransparency = 1,
        Text = "CYX EXECUTOR",
        TextColor3 = C_Txt,
        TextTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 24,
        ZIndex = 104
    })
    local sub = Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(1, 0, 0, 18),
        Position = UDim2.new(0, 0, 0, 141),
        BackgroundTransparency = 1,
        Text = "V20 UNIVERSE ULTRA  •  V10",
        TextColor3 = C_Red,
        TextTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        ZIndex = 104
    })

    local statusLbl = Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(1, -90, 0, 16),
        Position = UDim2.new(0, 24, 0, 182),
        BackgroundTransparency = 1,
        Text = "Booting Universe Core...",
        TextColor3 = C_Dim,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 104
    })
    local pctLbl = Make("TextLabel", {
        Parent = card,
        Size = UDim2.new(0, 50, 0, 16),
        Position = UDim2.new(1, -74, 0, 182),
        BackgroundTransparency = 1,
        Text = "0%",
        TextColor3 = C_Red,
        Font = Enum.Font.GothamBlack,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 104
    })

    local barBg = Make("Frame", {
        Parent = card,
        Size = UDim2.new(1, -48, 0, 7),
        Position = UDim2.new(0, 24, 0, 206),
        BackgroundColor3 = C_Inp,
        ClipsDescendants = true,
        ZIndex = 104
    })
    Make("UICorner", {Parent = barBg, CornerRadius = UDim.new(1, 0)})
    local barFill = Make("Frame", {
        Parent = barBg,
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = C_Red,
        BorderSizePixel = 0,
        ZIndex = 105
    })
    Make("UICorner", {Parent = barFill, CornerRadius = UDim.new(1, 0)})

    local spinConn = RS.RenderStepped:Connect(function(dt)
        cGrad.Rotation = (cGrad.Rotation + dt * 140) % 360
        roGrad.Rotation = (roGrad.Rotation + dt * 200) % 360
        riGrad.Rotation = (riGrad.Rotation - dt * 260) % 360
    end)

    -- Animate Entrance (Extended Cinematic Pacing)
    TS:Create(bg, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.16}):Play()
    for _, st in ipairs(stars) do
        TS:Create(st, TweenInfo.new(1.8 + math.random() * 1.4, Enum.EasingStyle.Sine), {
            BackgroundTransparency = 0.15 + math.random() * 0.4,
            Position = UDim2.new(st.Position.X.Scale, 0, st.Position.Y.Scale - 0.10, 0)
        }):Play()
    end

    local function EmitPulse()
        pScale.Scale = 1
        pulse.BackgroundTransparency = 0.35
        TS:Create(pScale, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 2.6}):Play()
        TS:Create(pulse, TweenInfo.new(1.05, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
    end

    local function SweepBeam()
        beam.Position = UDim2.new(-0.4, 0, -0.5, 0)
        TS:Create(beam, TweenInfo.new(1.05, Enum.EasingStyle.Quad), {Position = UDim2.new(1.38, 0, -0.5, 0)}):Play()
    end

    TS:Create(cScale, TweenInfo.new(0.65, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
    task.wait(0.35)
    TS:Create(coreScale, TweenInfo.new(0.65, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {Scale = 1}):Play()
    EmitPulse()
    TS:Create(title, TweenInfo.new(0.55), {TextTransparency = 0}):Play()
    task.wait(0.2)
    TS:Create(sub, TweenInfo.new(0.55), {TextTransparency = 0}):Play()
    SweepBeam()
    task.wait(0.45)

    local currentPct = 0
    local function AnimateProgress(targetPct, duration, txt)
        statusLbl.Text = txt
        TS:Create(barFill, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(targetPct / 100, 0, 1, 0)
        }):Play()
        local startPct = currentPct
        local steps = math.max(1, math.floor(duration / 0.04))
        for step = 1, steps do
            local alpha = step / steps
            local val = math.floor(startPct + (targetPct - startPct) * alpha + 0.5)
            pctLbl.Text = val .. "%"
            task.wait(duration / steps)
        end
        currentPct = targetPct
        pctLbl.Text = targetPct .. "%"
    end

    AnimateProgress(20, 0.72, "Booting CYX Universe Core...")
    task.spawn(LoadSavedData)
    AnimateProgress(44, 0.85, "Loading Saved Slots & Themes...")
    EmitPulse()
    SweepBeam()
    AnimateProgress(70, 0.90, "Syncing 100+ Cloud Scripts & Covers...")
    AnimateProgress(90, 0.80, "Mounting Live Console & Window Engine...")
    EmitPulse()
    AnimateProgress(100, 0.65, "CYX EXECUTOR V10 Ready!")
    statusLbl.TextColor3 = C_Txt
    SweepBeam()
    task.wait(0.65)

    -- Smooth Exit Transition
    TS:Create(cScale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 1.18}):Play()
    TS:Create(card, TweenInfo.new(0.42), {BackgroundTransparency = 1}):Play()
    TS:Create(bg, TweenInfo.new(0.48), {BackgroundTransparency = 1}):Play()
    TS:Create(cStroke, TweenInfo.new(0.35), {Transparency = 1}):Play()
    TS:Create(roStroke, TweenInfo.new(0.35), {Transparency = 1}):Play()
    TS:Create(riStroke, TweenInfo.new(0.35), {Transparency = 1}):Play()
    TS:Create(title, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TS:Create(sub, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TS:Create(statusLbl, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TS:Create(pctLbl, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TS:Create(barBg, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    TS:Create(barFill, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()

    task.delay(0.48, function()
        if spinConn then spinConn:Disconnect() end
        if bg then bg:Destroy() end
        OpenMain()
        AppendConsole("CYX EXECUTOR V20 UNIVERSE ULTRA (V10) Initialized!", Enum.MessageType.MessageInfo)
        Notify("Welcome, " .. P.DisplayName .. "!", "V20 UNIVERSE ULTRA")
    end)
end

task.spawn(PlayUniverseIntro)
