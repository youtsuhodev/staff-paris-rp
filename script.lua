local repo = "https://raw.githubusercontent.com/mstudio45/LinoriaLib/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

local Options = Library.Options
local Toggles = Library.Toggles

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local Window = Library:CreateWindow({
    Title = "PRISON LIFE v2",
    Center = true,
    AutoShow = true,
    Resizable = true,
    ShowCustomCursor = true,
    UnlockMouseWhileOpen = true,
    NotifySide = "Right",
    TabPadding = 8,
    MenuFadeTime = 0.2
})

local Tabs = {
    PrisonLife = Window:AddTab("Prison Life"),
    ESP = Window:AddTab("ESP"),
    Combat = Window:AddTab("Combat"),
    Mouvement = Window:AddTab("Mouvement"),
    ["UI Settings"] = Window:AddTab("UI Settings"),
}

--- Utility
local function GetCharacter()
    return LocalPlayer.Character
end

local function GetHRP()
    local char = GetCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid()
    local char = GetCharacter()
    return char and char:FindFirstChildOfClass("Humanoid")
end

--- ==================== PRISON LIFE TAB ====================
local PLLeft = Tabs.PrisonLife:AddLeftGroupbox("Teleport")
local PLRight = Tabs.PrisonLife:AddRightGroupbox("Armes")
local PLLeft2 = Tabs.PrisonLife:AddLeftGroupbox("Combat")
local PLRight2 = Tabs.PrisonLife:AddRightGroupbox("Équipe")
local PLLeft3 = Tabs.PrisonLife:AddLeftGroupbox("Divers")

--- Teleport Locations
local TeleportLocations = {
    {Name = "Yard", CFrame = CFrame.new(887, -22, 1564)},
    {Name = "Prison Cell", CFrame = CFrame.new(918, -22, 1588)},
    {Name = "Police Station", CFrame = CFrame.new(769, -22, 1512)},
    {Name = "Sewer", CFrame = CFrame.new(875, -44, 1650)},
    {Name = "Roof", CFrame = CFrame.new(918, 8, 1588)},
    {Name = "Outside Gate", CFrame = CFrame.new(875, -22, 1480)},
    {Name = "Criminal Base", CFrame = CFrame.new(-923, 95, 2128)},
    {Name = "Gun Shop", CFrame = CFrame.new(-932, 95, 2128)},
    {Name = "Gas Station", CFrame = CFrame.new(638, 20, 2478)},
    {Name = "Airport", CFrame = CFrame.new(-1470, 20, -500)},
    {Name = "School", CFrame = CFrame.new(1220, -22, 1540)},
    {Name = "Cafeteria", CFrame = CFrame.new(918, -22, 1560)},
}

local function GetLocationNames()
    local names = {}
    for _, loc in pairs(TeleportLocations) do
        table.insert(names, loc.Name)
    end
    return names
end

PLLeft:AddDropdown("TPLocation", {
    Values = GetLocationNames(),
    Default = 1,
    Multi = false,
    Text = "Destination",
    Callback = function(Value)
        -- store selection
    end
})

PLLeft:AddButton({
    Text = "Teleporter",
    Func = function()
        local hrp = GetHRP()
        if not hrp then Library:Notify("Pas de character") return end
        local selected = Options.TPLocation.Value
        for _, loc in pairs(TeleportLocations) do
            if loc.Name == selected then
                hrp.CFrame = loc.CFrame
                Library:Notify("TP vers " .. loc.Name)
                break
            end
        end
    end
})

PLLeft:AddButton({
    Text = "TP vers joueur (/goto)",
    Func = function()
        Library:Notify("Utilise /goto [nom] dans le chat")
    end
})

--- Armes
PLRight:AddButton({
    Text = "Grab All Guns",
    Func = function()
        pcall(function()
            local hrp = GetHRP()
            if not hrp then return end
            local gunNames = {"Remington 870", "M4A1", "AK-47", "M9", "RPG"}
            local found = 0
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") then
                    for _, gun in pairs(gunNames) do
                        if obj.Name == gun then
                            hrp.CFrame = obj.Handle.CFrame
                            task.wait(0.3)
                            firetouchinterest(hrp, obj.Handle, 0)
                            task.wait(0.1)
                            firetouchinterest(hrp, obj.Handle, 1)
                            found = found + 1
                        end
                    end
                end
            end
            Library:Notify(found .. " armes récupérées")
        end)
    end
})

PLRight:AddButton({
    Text = "Grab Shotgun",
    Func = function()
        pcall(function()
            local hrp = GetHRP()
            if not hrp then return end
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") and obj.Name == "Remington 870" then
                    hrp.CFrame = obj.Handle.CFrame
                    task.wait(0.3)
                    firetouchinterest(hrp, obj.Handle, 0)
                    task.wait(0.1)
                    firetouchinterest(hrp, obj.Handle, 1)
                    break
                end
            end
        end)
    end
})

PLRight:AddButton({
    Text = "Grab AK-47",
    Func = function()
        pcall(function()
            local hrp = GetHRP()
            if not hrp then return end
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") and obj.Name == "AK-47" then
                    hrp.CFrame = obj.Handle.CFrame
                    task.wait(0.3)
                    firetouchinterest(hrp, obj.Handle, 0)
                    task.wait(0.1)
                    firetouchinterest(hrp, obj.Handle, 1)
                    break
                end
            end
        end)
    end
})

PLRight:AddButton({
    Text = "Grab M4A1",
    Func = function()
        pcall(function()
            local hrp = GetHRP()
            if not hrp then return end
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") and obj.Name == "M4A1" then
                    hrp.CFrame = obj.Handle.CFrame
                    task.wait(0.3)
                    firetouchinterest(hrp, obj.Handle, 0)
                    task.wait(0.1)
                    firetouchinterest(hrp, obj.Handle, 1)
                    break
                end
            end
        end)
    end
})

PLRight:AddButton({
    Text = "Grab Pistol (M9)",
    Func = function()
        pcall(function()
            local hrp = GetHRP()
            if not hrp then return end
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") and obj.Name == "M9" then
                    hrp.CFrame = obj.Handle.CFrame
                    task.wait(0.3)
                    firetouchinterest(hrp, obj.Handle, 0)
                    task.wait(0.1)
                    firetouchinterest(hrp, obj.Handle, 1)
                    break
                end
            end
        end)
    end
})

--- Combat (Prison Life)
PLLeft2:AddToggle("KillAura", {
    Text = "Kill Aura",
    Default = false,
    Callback = function(state)
        if state then
            _G.KillAuraConn = RunService.Heartbeat:Connect(function()
                if not Toggles.KillAura.Value then return end
                pcall(function()
                    local hrp = GetHRP()
                    if not hrp then return end
                    local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                    if not tool then return end
                    for _, player in pairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer and player.Character then
                            local targetHRP = player.Character:FindFirstChild("HumanoidRootPart")
                            local targetHum = player.Character:FindFirstChildOfClass("Humanoid")
                            if targetHRP and targetHum and targetHum.Health > 0 then
                                local dist = (hrp.Position - targetHRP.Position).Magnitude
                                if dist < 15 then
                                    tool:Activate()
                                end
                            end
                        end
                    end
                end)
            end)
        else
            if _G.KillAuraConn then _G.KillAuraConn:Disconnect() _G.KillAuraConn = nil end
        end
    end
})

PLLeft2:AddToggle("AutoArrest", {
    Text = "Auto Arrest",
    Default = false,
    Callback = function(state)
        if state then
            _G.AutoArrestConn = RunService.Heartbeat:Connect(function()
                if not Toggles.AutoArrest.Value then return end
                pcall(function()
                    local char = GetCharacter()
                    if not char then return end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if not hrp then return end
                    local tool = char:FindFirstChildOfClass("Tool")
                    if not tool or tool.Name ~= "Handcuffs" then return end
                    for _, player in pairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer and player.Character then
                            local targetHRP = player.Character:FindFirstChild("HumanoidRootPart")
                            local targetHum = player.Character:FindFirstChildOfClass("Humanoid")
                            if targetHRP and targetHum and targetHum.Health > 0 then
                                local dist = (hrp.Position - targetHRP.Position).Magnitude
                                if dist < 8 then
                                    tool:Activate()
                                end
                            end
                        end
                    end
                end)
            end)
        else
            if _G.AutoArrestConn then _G.AutoArrestConn:Disconnect() _G.AutoArrestConn = nil end
        end
    end
})

--- Équipe
PLRight2:AddButton({
    Text = "Rejoindre Prisonniers",
    Func = function()
        pcall(function()
            local team = Workspace:FindFirstChild("Prisoners")
            if team then
                LocalPlayer.Team = team
                Library:Notify("Équipe: Prisonniers")
            end
        end)
    end
})

PLRight2:AddButton({
    Text = "Rejoindre Police",
    Func = function()
        pcall(function()
            local team = Workspace:FindFirstChild("Guards")
            if team then
                LocalPlayer.Team = team
                Library:Notify("Équipe: Police")
            end
        end)
    end
})

PLRight2:AddButton({
    Text = "Rejoindre Criminels",
    Func = function()
        pcall(function()
            local team = Workspace:FindFirstChild("Criminals")
            if team then
                LocalPlayer.Team = team
                Library:Notify("Équipe: Criminels")
            end
        end)
    end
})

--- Divers
PLLeft3:AddToggle("GodMode", {
    Text = "God Mode",
    Default = false,
    Callback = function(state)
        pcall(function()
            local hum = GetHumanoid()
            if hum then
                if state then
                    hum.MaxHealth = math.huge
                    hum.Health = math.huge
                else
                    hum.MaxHealth = 100
                    hum.Health = 100
                end
            end
        end)
    end
})

PLLeft3:AddToggle("AntiAFK", {
    Text = "Anti-AFK",
    Default = true,
    Callback = function(state)
        if state then
            pcall(function()
                local VirtualUser = game:GetService("VirtualUser")
                LocalPlayer.Idled:Connect(function()
                    VirtualUser:Button2Down(Vector2.new(0, 0), Workspace.CurrentCamera.CFrame)
                    task.wait(0.1)
                    VirtualUser:Button2Up(Vector2.new(0, 0), Workspace.CurrentCamera.CFrame)
                end)
            end)
        end
    end
})

--- ==================== ESP TAB ====================
local ESPLeft = Tabs.ESP:AddLeftGroupbox("ESP")
local ESPRight = Tabs.ESP:AddRightGroupbox("Options")

local ESPtoggled = false
local ESPobjects = {}
local PlayerAddedConn = nil
local ESPloop = nil

local function ClearESP()
    for _, obj in pairs(ESPobjects) do
        if obj.Box then obj.Box:Remove() end
        if obj.Text then obj.Text:Remove() end
        if obj.Distance then obj.Distance:Remove() end
        if obj.HealthBar then obj.HealthBar:Remove() end
        if obj.HealthBg then obj.HealthBg:Remove() end
    end
    ESPobjects = {}
end

local function CreateESP(player)
    local box = Drawing.new("Square")
    box.Color = Color3.fromRGB(100, 120, 255)
    box.Filled = false
    box.Transparency = 0
    box.Visible = false

    local text = Drawing.new("Text")
    text.Color = Color3.fromRGB(255, 255, 255)
    text.Size = 13
    text.Center = true
    text.Outline = true
    text.OutlineColor = Color3.fromRGB(0, 0, 0)
    text.Visible = false

    local distText = Drawing.new("Text")
    distText.Color = Color3.fromRGB(140, 160, 255)
    distText.Size = 11
    distText.Center = true
    distText.Outline = true
    distText.Visible = false

    local healthBg = Drawing.new("Square")
    healthBg.Color = Color3.fromRGB(30, 30, 30)
    healthBg.Filled = true
    healthBg.Transparency = 0
    healthBg.Visible = false

    local healthBar = Drawing.new("Square")
    healthBar.Color = Color3.fromRGB(60, 200, 60)
    healthBar.Filled = true
    healthBar.Transparency = 0
    healthBar.Visible = false

    ESPobjects[player] = {Box = box, Text = text, Distance = distText, HealthBar = healthBar, HealthBg = healthBg}
end

local function UpdateESP()
    local camera = workspace.CurrentCamera
    if not camera then return end

    for player, objects in pairs(ESPobjects) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local root = player.Character.HumanoidRootPart
            local pos, onScreen = camera:WorldToViewportPoint(root.Position)
            local dist = (root.Position - camera.CFrame.Position).Magnitude

            if onScreen then
                local scale = math.clamp(600 / dist, 0.5, 3)
                local size = Vector2.new(40 * scale, 60 * scale)
                local barW = 5 * scale
                local barX = pos.X - size.X / 2 - barW - 3

                objects.Box.Visible = true
                objects.Box.Position = Vector2.new(pos.X - size.X / 2, pos.Y - size.Y / 2)
                objects.Box.Size = size

                objects.Text.Visible = true
                objects.Text.Position = Vector2.new(pos.X, pos.Y - size.Y / 2 - 16)
                objects.Text.Text = player.Name

                objects.Distance.Visible = true
                objects.Distance.Position = Vector2.new(pos.X, pos.Y + size.Y / 2 + 4)
                objects.Distance.Text = math.floor(dist) .. "m"

                local hum = player.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    local hp = hum.Health / hum.MaxHealth
                    local hpColor = hp > 0.5 and Color3.fromRGB(60, 200, 60) or hp > 0.25 and Color3.fromRGB(220, 200, 40) or Color3.fromRGB(220, 50, 50)

                    objects.HealthBg.Visible = true
                    objects.HealthBg.Position = Vector2.new(barX, pos.Y - size.Y / 2)
                    objects.HealthBg.Size = Vector2.new(barW, size.Y)

                    objects.HealthBar.Visible = true
                    objects.HealthBar.Color = hpColor
                    objects.HealthBar.Position = Vector2.new(barX, pos.Y + size.Y / 2 * (1 - hp * 2))
                    objects.HealthBar.Size = Vector2.new(barW, size.Y * hp)
                else
                    objects.HealthBg.Visible = false
                    objects.HealthBar.Visible = false
                end
            else
                objects.Box.Visible = false
                objects.Text.Visible = false
                objects.Distance.Visible = false
                objects.HealthBg.Visible = false
                objects.HealthBar.Visible = false
            end
        else
            objects.Box.Visible = false
            objects.Text.Visible = false
            objects.Distance.Visible = false
            objects.HealthBg.Visible = false
            objects.HealthBar.Visible = false
        end
    end
end

local function SafeUpdateESP()
    local ok, err = pcall(UpdateESP)
    if not ok then warn("ESP error:", err) end
end

ESPLeft:AddToggle("PlayerESP", {
    Text = "Player ESP",
    Default = false,
    Callback = function(state)
        ESPtoggled = state
        if state then
            ClearESP()
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    CreateESP(player)
                end
            end
            PlayerAddedConn = Players.PlayerAdded:Connect(function(player)
                if ESPtoggled then CreateESP(player) end
            end)
            ESPloop = RunService.RenderStepped:Connect(SafeUpdateESP)
        else
            if ESPloop then ESPloop:Disconnect() end
            if PlayerAddedConn then PlayerAddedConn:Disconnect() end
            ClearESP()
        end
    end
})

ESPRight:AddToggle("ESPTeamColor", {
    Text = "ESP Team Color",
    Default = true,
    Callback = function(state)
        if state then
            for player, objects in pairs(ESPobjects) do
                if player.Team then
                    objects.Box.Color = player.Team.TeamColor.Color
                end
            end
        else
            for _, objects in pairs(ESPobjects) do
                objects.Box.Color = Color3.fromRGB(100, 120, 255)
            end
        end
    end
})

--- ==================== COMBAT TAB ====================
local CombatLeft = Tabs.Combat:AddLeftGroupbox("Aimbot")

local AimbotEnabled = false
local AimbotConn = nil
local AimFOV = 200

local function GetTarget()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local best, bestDist = nil, math.huge
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local pos = cam:WorldToViewportPoint(hrp.Position)
                local sp = Vector2.new(pos.X, pos.Y)
                local d = (sp - center).Magnitude
                if d < bestDist and d < AimFOV then bestDist = d; best = player end
            end
        end
    end
    return best
end

local function AimAt(player)
    if not player or not player.Character then return end
    local head = player.Character:FindFirstChild("Head")
    local hrp = player.Character:FindFirstChild("HumanoidRootPart")
    if not head and not hrp then return end
    local part = head or hrp
    local pos = workspace.CurrentCamera:WorldToViewportPoint(part.Position)
    local mouse = LocalPlayer:GetMouse()
    if not mouse then return end
    local dx, dy = pos.X - mouse.X, pos.Y - mouse.Y
    local ok = pcall(function() mousemoverel(dx * 0.6, dy * 0.6) end)
    if not ok then
        pcall(function() game:GetService("VirtualInputManager"):SendMouseMoveEvent(pos.X, pos.Y, false) end)
    end
end

CombatLeft:AddToggle("Aimbot", {
    Text = "Aimbot",
    Default = false,
    Callback = function(state)
        AimbotEnabled = state
        if state then
            AimbotConn = RunService.Heartbeat:Connect(function()
                if not AimbotEnabled then return end
                local target = GetTarget()
                if target then AimAt(target) end
            end)
        else
            if AimbotConn then AimbotConn:Disconnect() AimbotConn = nil end
        end
    end
})

CombatLeft:AddSlider("AimFOV", {
    Text = "FOV",
    Default = 200,
    Min = 50,
    Max = 400,
    Rounding = 0,
    Callback = function(val)
        AimFOV = val
    end
})

--- ==================== MOUVEMENT TAB ====================
local MoveLeft = Tabs.Mouvement:AddLeftGroupbox("Vitesse")
local MoveRight = Tabs.Mouvement:AddRightGroupbox("Position")
local MoveLeft2 = Tabs.Mouvement:AddLeftGroupbox("Saut")

--- Fly
local FlyEnabled = false
local FlyConn = nil

local function StopFly()
    FlyEnabled = false
    if FlyConn then FlyConn:Disconnect() FlyConn = nil end
    local hrp = GetHRP()
    if hrp then
        for _, v in pairs(hrp:GetChildren()) do
            if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then v:Destroy() end
        end
    end
    local hum = GetHumanoid()
    if hum then hum.PlatformStand = false end
end

local function StartFly()
    StopFly()
    local hrp = GetHRP()
    local hum = GetHumanoid()
    if not hrp or not hum then return end
    FlyEnabled = true
    hum.PlatformStand = true
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(10000, 10000, 10000)
    bv.Velocity = Vector3.new(0, 0, 0)
    bv.Parent = hrp
    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(10000, 10000, 10000)
    bg.Parent = hrp
    local cam = workspace.CurrentCamera
    FlyConn = RunService.RenderStepped:Connect(function()
        if not FlyEnabled or not hrp or not hrp.Parent then StopFly() return end
        local move = Vector3.new(0, 0, 0)
        if UIS:IsKeyDown(Enum.KeyCode.W) then move = move + cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then move = move - cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then move = move - cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then move = move + cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then move = move + Vector3.new(0, -1, 0) end
        bv.Velocity = move ~= Vector3.new(0, 0, 0) and move * 50 or Vector3.new(0, 0, 0)
        bg.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
    end)
end

MoveRight:AddToggle("Fly", {
    Text = "Fly",
    Default = false,
    Callback = function(state)
        if state then StartFly() else StopFly() end
    end
})

--- Noclip
local NoclipEnabled = false
local NoclipConn = nil

local function ApplyNoclip(char, state)
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part.CanCollide = not state end
    end
end

local function ToggleNoclip(state)
    NoclipEnabled = state
    local char = GetCharacter()
    if not char then return end
    if state then
        ApplyNoclip(char, true)
        NoclipConn = char.DescendantAdded:Connect(function(desc)
            if desc:IsA("BasePart") and NoclipEnabled then desc.CanCollide = false end
        end)
    else
        if NoclipConn then NoclipConn:Disconnect() NoclipConn = nil end
        ApplyNoclip(char, false)
    end
end

MoveRight:AddToggle("Noclip", {
    Text = "Noclip",
    Default = false,
    Callback = function(state)
        ToggleNoclip(state)
    end
})

--- Speed
local SpeedEnabled = false
local SpeedValue = 50
local SpeedOrig = 16

local function ApplySpeed(char, state)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        if state then
            SpeedOrig = hum.WalkSpeed
            hum.WalkSpeed = SpeedValue
        else
            hum.WalkSpeed = SpeedOrig
        end
    end
end

MoveLeft:AddToggle("Speed", {
    Text = "Speed",
    Default = false,
    Callback = function(state)
        SpeedEnabled = state
        local char = GetCharacter()
        if char then ApplySpeed(char, state) end
    end
})

MoveLeft:AddSlider("SpeedValue", {
    Text = "Vitesse",
    Default = 50,
    Min = 16,
    Max = 200,
    Rounding = 0,
    Callback = function(val)
        SpeedValue = val
        if SpeedEnabled then
            local hum = GetHumanoid()
            if hum then hum.WalkSpeed = val end
        end
    end
})

--- Infinite Jump
local InfJumpEnabled = false
local InfJumpConn = nil

MoveLeft2:AddToggle("InfJump", {
    Text = "Saut Infini",
    Default = false,
    Callback = function(state)
        InfJumpEnabled = state
        if state then
            InfJumpConn = UIS.JumpRequest:Connect(function()
                if not InfJumpEnabled then return end
                local hum = GetHumanoid()
                if hum then
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    task.wait(0.05)
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        else
            if InfJumpConn then InfJumpConn:Disconnect() InfJumpConn = nil end
        end
    end
})

--- Respawn reconnect
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if SpeedEnabled then ApplySpeed(char, true) end
    if NoclipEnabled then ToggleNoclip(true) end
    if FlyEnabled then StartFly() end
end)

--- Player notifications
Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer then
        Library:Notify(player.Name .. " a rejoint")
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if player ~= LocalPlayer then
        Library:Notify(player.Name .. " a quitté")
    end
end)

--- Watermark
Library:SetWatermarkVisibility(true)
local FrameTimer = tick()
local FrameCounter = 0
local FPS = 60

RunService.RenderStepped:Connect(function()
    FrameCounter += 1
    if (tick() - FrameTimer) >= 1 then
        FPS = FrameCounter
        FrameTimer = tick()
        FrameCounter = 0
    end
    Library:SetWatermark(("PRISON LIFE v2 | %d fps"):format(math.floor(FPS)))
end)

--- UI Settings
local MenuGroup = Tabs["UI Settings"]:AddLeftGroupbox("Menu")
MenuGroup:AddToggle("KeybindMenuOpen", {Default = Library.KeybindFrame.Visible, Text = "Open Keybind Menu", Callback = function(value) Library.KeybindFrame.Visible = value end})
MenuGroup:AddToggle("ShowCustomCursor", {Text = "Custom Cursor", Default = true, Callback = function(Value) Library.ShowCustomCursor = Value end})
MenuGroup:AddDivider()
MenuGroup:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {Default = "RightShift", NoUI = true, Text = "Menu keybind"})
MenuGroup:AddButton("Unload", function() Library:Unload() end)
Library.ToggleKeybind = Options.MenuKeybind

SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({"MenuKeybind"})
SaveManager:SetFolder("PRISON_LIFE_v2")
SaveManager:BuildConfigSection(Tabs["UI Settings"])
SaveManager:LoadAutoloadConfig()

Library:Notify("PRISON LIFE v2 chargé !")
