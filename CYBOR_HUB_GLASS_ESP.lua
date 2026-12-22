-- CYBOR HUB GLASS FAKE GLASS ESP SCRIPT
local env = getgenv()
if env.CyborGlassCleanup then pcall(env.CyborGlassCleanup) end
-- Remove CYBOR windows left behind by the first version.
local uiRoot = gethui()
for _, gui in ipairs(uiRoot:GetChildren()) do
    if gui:IsA("ScreenGui") and gui.Name == "WindUI" then
        local isCybor = false
        for _, item in ipairs(gui:GetDescendants()) do
            if (item:IsA("TextLabel") or item:IsA("TextButton")) and
                string.find(item.Text, "CYBOR HUB GLASS", 1, true) then
                isCybor = true; break
            end
        end
        if isCybor then gui:Destroy() end
    end
end
local beforeUI = {}
for _, gui in ipairs(uiRoot:GetChildren()) do beforeUI[gui] = true end
local WindUI = loadstring(game:HttpGet("https://cdn.rblxscripts.net/ui-libraries/windui/125b5dc3e5f02baf.lua"))()
WindUI:AddTheme({
    Name = "CYBOR Red Black",
    Accent = Color3.fromRGB(145, 12, 28),
    Background = Color3.fromRGB(10, 10, 13),
    Outline = Color3.fromRGB(230, 35, 55),
    Text = Color3.fromRGB(255, 245, 245),
    Placeholder = Color3.fromRGB(155, 135, 140),
    Button = Color3.fromRGB(100, 12, 24),
    Icon = Color3.fromRGB(255, 65, 85),
})
local Window = WindUI:CreateWindow({
    Title = "CYBOR HUB GLASS FAKE GLASS ESP SCRIPT",
    Icon = "scan-eye", Author = "CYBOR HUB",
    Folder = "CyborGlassESP", Theme = "CYBOR Red Black",
    ToggleKey = Enum.KeyCode.F8,
})
local ownedUI = {}
for _, gui in ipairs(uiRoot:GetChildren()) do
    if not beforeUI[gui] and gui:IsA("ScreenGui") and string.sub(gui.Name,1,6) == "WindUI" then
        table.insert(ownedUI, gui)
    end
end
env.CyborGlassWindow = Window
local Main = Window:Tab({Title = "Glass ESP", Icon = "scan-eye"})
local Settings = Window:Tab({Title = "Settings", Icon = "settings"})
local state = {safe = true, fake = false, labels = true, alive = true,
    safeColor = Color3.fromRGB(45,255,120), fakeColor = Color3.fromRGB(255,40,60)}
state.farm = false
env.CyborGlassState = state
local connections = {}
local panel = Instance.new("ScreenGui")
panel.Name = "CYBOR_REOPEN"
panel.ResetOnSpawn = false
panel.DisplayOrder = 10000
panel.Parent = uiRoot
local reopen = Instance.new("TextButton")
reopen.Name = "OpenMenu"
reopen.Size = UDim2.fromOffset(120,40)
reopen.Position = UDim2.new(0,12,0.5,-20)
reopen.BackgroundColor3 = Color3.fromRGB(130,10,25)
reopen.TextColor3 = Color3.new(1,1,1)
reopen.Font = Enum.Font.GothamBold
reopen.TextSize = 14
reopen.Text = "CYBOR | OPEN"
reopen.Parent = panel
local function toggleMenu()
    if not state.alive then return end
    if Window.Closed then Window:Open() else Window:Close() end
    print("[SN] Menu closed=" .. tostring(Window.Closed))
end
env.CyborGlassToggle = toggleMenu
table.insert(connections, reopen.Activated:Connect(toggleMenu))
table.insert(connections, game:GetService("UserInputService").InputBegan:Connect(function(input)
    if not state.alive or game:GetService("UserInputService"):GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.CapsLock or input.KeyCode == Enum.KeyCode.Tab then
        toggleMenu()
    end
end))
local holder
local tracked = {}
local function ensureHolder()
    local playerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
    if not playerGui then return false end
    if not holder or holder.Parent ~= playerGui then
        if holder then holder:Destroy() end
        table.clear(tracked)
        holder = Instance.new("ScreenGui")
        holder.Name = "CYBOR_GLASS_ESP"
        holder.ResetOnSpawn = false
        holder.Parent = playerGui
    end
    return true
end
ensureHolder()
local stopToken = env.SNStop
local function remove(part)
    local entry = tracked[part]
    if entry then entry.box:Destroy(); entry.label:Destroy(); tracked[part] = nil end
end
local function render(part, safe)
    local enabled = safe and state.safe or (not safe and state.fake)
    if not enabled then remove(part); return end
    local entry = tracked[part]
    if entry and (entry.box.Parent ~= holder or entry.label.Parent ~= holder) then
        remove(part)
        entry = nil
    end
    if not entry then
        local box = Instance.new("SelectionBox")
        box.Name = "GlassOutline"
        box.Adornee = part
        box.LineThickness = 0.045
        box.SurfaceTransparency = 0.72
        box.Parent = holder
        local label = Instance.new("BillboardGui")
        label.Name = "GlassLabel"
        label.Adornee = part
        label.AlwaysOnTop = true
        label.Size = UDim2.fromOffset(100,24)
        label.StudsOffset = Vector3.new(0,0.8,0)
        label.MaxDistance = 250
        label.Parent = holder
        local text = Instance.new("TextLabel")
        text.BackgroundTransparency = 1
        text.Size = UDim2.fromScale(1,1)
        text.Font = Enum.Font.GothamBold
        text.TextSize = 12
        text.TextStrokeTransparency = 0.25
        text.Parent = label
        entry = {box = box, label = label, text = text}
        tracked[part] = entry
    end
    local color = safe and state.safeColor or state.fakeColor
    entry.box.Color3 = color
    entry.box.SurfaceColor3 = color
    entry.label.Enabled = state.labels
    entry.text.Text = safe and "SAFE" or "FAKE"
    entry.text.TextColor3 = color
end
local function refresh()
    if not ensureHolder() then return end
    local glasses = workspace:FindFirstChild("Glasses")
    local seen = {}
    if glasses then
        for _, name in ipairs({"Correct","Wrong"}) do
            local group = glasses:FindFirstChild(name)
            if group then
                for _, part in ipairs(group:GetChildren()) do
                    if part:IsA("BasePart") and part.Name == "glass" then
                        seen[part] = true
                        render(part, name == "Correct")
                    end
                end
            end
        end
    end
    local stale = {}
    for part in pairs(tracked) do
        if not seen[part] then table.insert(stale,part) end
    end
    for _, part in ipairs(stale) do remove(part) end
end
local function cleanup()
    if not state.alive then return end
    state.alive = false
    if env.CyborRestoreTriggers then pcall(env.CyborRestoreTriggers) end
    for _, connection in ipairs(connections) do connection:Disconnect() end
    panel:Destroy()
    for _, gui in ipairs(ownedUI) do gui:Destroy() end
    if holder then holder:Destroy() end
    table.clear(tracked)
end
env.CyborGlassCleanup = cleanup
Main:Section({Title = "Glass Detection"})
Main:Paragraph({Title = "CAPS LOCK", Desc = "Caps Lock or Tab: show / hide. F8 is a backup. The red CYBOR button also opens the menu."})
Main:Toggle({Title = "Safe Glass ESP", Desc = "Show correct glass in green", Value = true,
    Callback = function(value) state.safe = value; refresh() end})
Main:Toggle({Title = "Fake Glass ESP", Desc = "Show wrong glass in red", Value = false,
    Callback = function(value) state.fake = value; refresh() end})
Main:Toggle({Title = "Glass Labels", Desc = "SAFE / FAKE labels", Value = true,
    Callback = function(value) state.labels = value; refresh() end})
Main:Toggle({Title = "Auto Farm 0.1s", Desc = "Send claim every 0.1 seconds until turned off. Actual rewards depend on the server.", Value = false,
    Callback = function(value) state.farm = value end})
local player = game:GetService("Players").LocalPlayer
local protectedScripts = {}
state.protectGlass = true
state.autoDelete = false
state.autoDeletePasses = 0
local function protectCharacter(character)
    if not state.alive or not state.protectGlass then return end
    local trigger = character:FindFirstChild("WrongGlasses")
    if trigger and trigger:IsA("LocalScript") then
        if protectedScripts[trigger] == nil then protectedScripts[trigger] = trigger.Disabled end
        trigger.Disabled = true
    end
end
local function restoreTriggers()
    for trigger, disabled in pairs(protectedScripts) do
        if trigger.Parent then trigger.Disabled = disabled end
    end
    table.clear(protectedScripts)
end
local function bindCharacter(character)
    protectCharacter(character)
    table.insert(connections, character.ChildAdded:Connect(function(child)
        if child.Name == "WrongGlasses" then protectCharacter(character) end
    end))
end
if player.Character then bindCharacter(player.Character) end
table.insert(connections,player.CharacterAdded:Connect(bindCharacter))
Main:Toggle({Title = "Disable Local Glass Trigger", Value = true,
    Desc = "Stop this game's local WrongGlasses detection. Server-side damage is not controlled by this switch.",
    Callback = function(value)
        state.protectGlass = value
        if value then
            if player.Character then protectCharacter(player.Character) end
        else restoreTriggers() end
    end})
local function breakAll(silent)
    if not state.alive then return end
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end
    protectCharacter(character)
    local glasses = workspace:FindFirstChild("Glasses")
    local wrong = glasses and glasses:FindFirstChild("Wrong")
    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("BrokeGlassEvent_O")
    if not wrong or not remote then
        WindUI:Notify({Title = "CYBOR", Content = "Glass folder or break event not found.", Duration = 4})
        return
    end
    local sent = 0
    for _, glass in ipairs(wrong:GetChildren()) do
        if glass:IsA("BasePart") and glass.Name == "glass" and glass.Transparency < 1 then
            remote:FireServer(player,glass)
            sent += 1
        end
    end
    if sent > 0 then print("[SN] Delete All Fake Glass: requests="..sent) end
    if not silent then
        WindUI:Notify({Title = "Delete All Fake Glass", Content = tostring(sent).." break requests sent to server.", Duration = 4})
    end
    return sent
end
env.CyborBreakAll = breakAll
Main:Button({Title = "Delete All Fake Glass", Desc = "Request all currently visible fake glass to break at once.", Icon = "trash-2",
    Callback = function() breakAll(false) end})
Main:Toggle({Title = "Auto Delete Fake Glass", Desc = "Check and break visible fake glass every second until turned off.", Value = false,
    Callback = function(value)
        state.autoDelete = value
    end})
task.spawn(function()
    local errors = 0
    while state.alive and env.SNStop == stopToken do
        if state.autoDelete then
            local ok, err = pcall(breakAll, true)
            state.autoDeletePasses += 1
            if ok then errors = 0 else errors += 1 end
            if errors >= 5 then
                state.autoDelete = false
                errors = 0
                warn("[SN] Auto Delete stopped after 5 errors: "..tostring(err))
            end
        end
        task.wait(1)
    end
end)
env.CyborRestoreTriggers = restoreTriggers
Main:Button({Title = "Refresh Glass", Icon = "refresh-cw", Callback = refresh})
Main:Paragraph({Title = "Detection", Desc = "Uses this game's Correct / Wrong glass folders. New glass is checked every 0.5 seconds."})
Settings:Colorpicker({Title = "Safe Glass Color", Default = state.safeColor,
    Callback = function(color) state.safeColor = color; refresh() end})
Settings:Colorpicker({Title = "Fake Glass Color", Default = state.fakeColor,
    Callback = function(color) state.fakeColor = color; refresh() end})
Settings:Button({Title = "Stop ESP", Icon = "square", Callback = function()
    state.safe = false; state.fake = false; refresh()
    WindUI:Notify({Title = "CYBOR HUB", Content = "ESP stopped. Use the toggles to enable it again.", Duration = 3})
end})

-- Kill All Auto uses the same product-signal attempt previously tested.
state.killAllAuto=false
state.killAllAttempts=0
local marketService=game:GetService("MarketplaceService")
Main:Toggle({
    Title="Kill All Auto",
    Desc="Attempt Kill All every second. Previous live test had no effect; server decides the result.",
    Value=false,
    Callback=function(on)
        if not state.alive then return end
        state.killAllAuto=on
        print("[SN] Kill All Auto: "..(on and "ON; effect unverified" or "OFF"))
    end
})
task.spawn(function()
    local failures=0
    while state.alive and env.SNStop==stopToken do
        if state.killAllAuto then
            local ok,err=pcall(function()
                marketService:SignalPromptProductPurchaseFinished(player.UserId,2661318063,true)
            end)
            state.killAllAttempts+=1
            if ok then failures=0 else failures+=1 end
            if state.killAllAttempts==1 or failures==1 then
                print("[SN] Kill All Auto: "..(ok and "signal attempted; deaths not confirmed" or tostring(err)))
            end
            if failures>=5 then
                state.killAllAuto=false
                warn("[SN] Kill All Auto stopped after five errors: "..tostring(err))
                WindUI:Notify({Title="Kill All Auto",Content="Stopped after repeated call errors.",Duration=4})
            end
        end
        task.wait(1)
    end
    state.killAllAuto=false
end)
env.CyborProductRecords=nil
env.CyborProductAttempt=nil
env.CyborProductStopAll=nil
env.CyborProductPromptListeners=nil
print("[SN] CYBOR V10: Gamepass tab removed; Kill All Auto added to Glass ESP; default OFF")

Main:Select()
refresh()
local count = 0
for _ in pairs(tracked) do count += 1 end
print("[SN] CYBOR V10 loaded; CapsLock/Tab custom listener; F8 backup; safe glass markers: " .. count)
WindUI:Notify({Title = "CYBOR HUB", Content = tostring(count) .. " safe glass markers ready.", Duration = 4})
task.spawn(function()
    while state.alive and env.SNStop == stopToken do
        task.wait(0.5)
        if not state.alive or env.SNStop ~= stopToken then break end
        local ok, err = pcall(refresh)
        if not ok then warn("[SN] Glass ESP: " .. tostring(err)); break end
    end
    cleanup()
end)

task.spawn(function()
    local errors = 0
    local lastLog = os.clock()
    local stats = player:FindFirstChild("leaderstats")
    local money = stats and stats:FindFirstChild("Money")
    local previous = money and money.Value or 0
    local requests = 0
    while state.alive and env.SNStop == stopToken do
        if state.farm then
            local remote = game:GetService("ReplicatedStorage"):FindFirstChild("GiveClaimMoney")
            local ok, err = pcall(function()
                if not remote then error("GiveClaimMoney missing") end
                remote:FireServer(player)
            end)
            if ok then errors = 0; requests += 1 else errors += 1 end
            if errors >= 5 then
                state.farm = false
                warn("[SN] Auto Farm stopped after 5 errors: "..tostring(err))
            end
            if os.clock()-lastLog >= 1 then
                local current = money and money.Value or previous
                print("[SN] Farm 0.1s: requests="..requests.."; actual gain="..(current-previous))
                previous=current; requests=0; lastLog=os.clock()
            end
        else
            lastLog=os.clock()
            previous=money and money.Value or previous
            requests=0
        end
        task.wait(0.1)
    end
end)

-- powered by scriptnow.net

