local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local function Tween(obj, props, duration, style, dir)
    local info = TweenInfo.new(duration or 0.25, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out)
    local t = TweenService:Create(obj, info, props)
    t:Play()
    return t
end

local function HoverEffect(btn, hoverColor, normalColor)
    btn.MouseEnter:Connect(function()
        Tween(btn, {BackgroundColor3 = hoverColor}, 0.15)
    end)
    btn.MouseLeave:Connect(function()
        Tween(btn, {BackgroundColor3 = normalColor}, 0.15)
    end)
end

--- Orion UI
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/jensonhirst/Orion/main/source"))()
local Window = OrionLib:MakeWindow({
    Name = "EH Tools",
    ConfigFolder = "EH_Tools",
    SaveConfig = true,
    IntroEnabled = true,
    IntroText = "EH Tools",
    HidePremium = true
})

--- Cleanup system
local AllConns = {}
local AllDrawings = {}

local function AddConn(c)
    table.insert(AllConns, c)
    return c
end

local function AddDrawing(d)
    table.insert(AllDrawings, d)
    return d
end

local function FullCleanup()
    for _, c in pairs(AllConns) do
        pcall(function() c:Disconnect() end)
    end
    AllConns = {}
    for _, d in pairs(AllDrawings) do
        pcall(function() d:Remove() end)
    end
    AllDrawings = {}
end

--- ESP Tab
local ESPtab = Window:MakeTab({Name = "ESP", Icon = "rbxassetid://4483345998"})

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
    local box = AddDrawing(Drawing.new("Square"))
    box.Color = Color3.fromRGB(100, 120, 255)
    box.Filled = false
    box.Transparency = 0
    box.Visible = false

    local text = AddDrawing(Drawing.new("Text"))
    text.Color = Color3.fromRGB(255, 255, 255)
    text.Size = 13
    text.Center = true
    text.Outline = true
    text.OutlineColor = Color3.fromRGB(0, 0, 0)
    text.Visible = false

    local distText = AddDrawing(Drawing.new("Text"))
    distText.Color = Color3.fromRGB(140, 160, 255)
    distText.Size = 11
    distText.Center = true
    distText.Outline = true
    distText.Visible = false

    local healthBg = AddDrawing(Drawing.new("Square"))
    healthBg.Color = Color3.fromRGB(30, 30, 30)
    healthBg.Filled = true
    healthBg.Transparency = 0
    healthBg.Visible = false

    local healthBar = AddDrawing(Drawing.new("Square"))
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

local ESPtoggleObj = ESPtab:AddToggle({
    Name = "Player ESP",
    Default = false,
    Flag = "ESPEnabled",
    Save = true,
    Callback = function(state)
        ESPtoggled = state
        if state then
            ClearESP()
            for _, player in pairs(game.Players:GetPlayers()) do
                if player ~= game.Players.LocalPlayer then
                    CreateESP(player)
                end
            end
            PlayerAddedConn = AddConn(game.Players.PlayerAdded:Connect(function(player)
                if ESPtoggled then
                    CreateESP(player)
                end
            end))
            ESPloop = AddConn(game:GetService("RunService").RenderStepped:Connect(SafeUpdateESP))
        else
            if ESPloop then ESPloop:Disconnect() end
            if PlayerAddedConn then PlayerAddedConn:Disconnect() end
            ClearESP()
        end
    end
})

--- Chams (Highlight à travers les murs)
local ChamsEnabled = false
local ChamsHighlight = {}

local function ClearChams()
    for _, hl in pairs(ChamsHighlight or {}) do
        pcall(function() hl:Destroy() end)
    end
    ChamsHighlight = {}
end

local function CreateChams(player)
    if player.Character then
        local hl = Instance.new("Highlight")
        hl.Name = "EHChams"
        hl.Adornee = player.Character
        hl.FillColor = Color3.fromRGB(100, 120, 255)
        hl.FillTransparency = 0.4
        hl.OutlineColor = Color3.fromRGB(60, 80, 220)
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = player.Character
        ChamsHighlight[player] = hl
    end
end

local function RefreshChams()
    ClearChams()
    if not ChamsEnabled then return end
    ChamsHighlight = {}
    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= game.Players.LocalPlayer then
            CreateChams(player)
        end
    end
end

local ChamsPlayerAddedConn = AddConn(game.Players.PlayerAdded:Connect(function(player)
    if player ~= game.Players.LocalPlayer then
        local conn = AddConn(player.CharacterAdded:Connect(function()
            if ChamsEnabled then
                task.wait(0.5)
                CreateChams(player)
            end
        end))
    end
end))

ESPtab:AddToggle({
    Name = "Chams (Wallhack)",
    Default = false,
    Flag = "ChamsEnabled",
    Save = true,
    Callback = function(state)
        ChamsEnabled = state
        if state then
            RefreshChams()
        else
            ClearChams()
        end
    end
})

--- Combat tab
local CombatTab = Window:MakeTab({Name = "Combat", Icon = "rbxassetid://4483345998"})

local AimbotEnabled = false
local AimbotConn = nil
local AimFOV = 200

local function GetTarget()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local center = cam.ViewportSize and Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2) or Vector2.new(0, 0)
    local best, bestDist = nil, math.huge
    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= game.Players.LocalPlayer and player.Character then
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
    local mouse = game.Players.LocalPlayer:GetMouse()
    if not mouse then return end
    local dx, dy = pos.X - mouse.X, pos.Y - mouse.Y
    local ok = pcall(function() mousemoverel(dx * 0.6, dy * 0.6) end)
    if not ok then
        pcall(function() game:GetService("VirtualInputManager"):SendMouseMoveEvent(pos.X, pos.Y, false) end)
    end
end

local function ToggleAimbot(state)
    AimbotEnabled = state
    if state then
        AimbotConn = AddConn(game:GetService("RunService").Heartbeat:Connect(function()
            if not AimbotEnabled then return end
            local target = GetTarget()
            if target then AimAt(target) end
        end))
    else
        if AimbotConn then AimbotConn:Disconnect() AimbotConn = nil end
    end
end

CombatTab:AddToggle({
    Name = "Aimbot",
    Default = false,
    Flag = "AimbotEnabled",
    Save = true,
    Callback = function(state)
        ToggleAimbot(state)
    end
})

CombatTab:AddSlider({
    Name = "FOV",
    Min = 50,
    Max = 400,
    Default = 200,
    Color = Color3.fromRGB(9, 149, 98),
    Flag = "AimFOV",
    Save = true,
    ValueName = "pixels",
    Callback = function(val)
        AimFOV = val
    end
})

--- Mouvement tab
local MoveTab = Window:MakeTab({Name = "Mouvement", Icon = "rbxassetid://4483345998"})

--- Fly
local FlyEnabled = false
local FlyConn = nil

local function StopFly()
    FlyEnabled = false
    if FlyConn then FlyConn:Disconnect() FlyConn = nil end
    local player = game.Players.LocalPlayer
    if player and player.Character then
        local hrp = player.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            for _, v in pairs(hrp:GetChildren()) do
                if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then v:Destroy() end
            end
        end
        local hum = player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end
end

local function StartFly()
    StopFly()
    local player = game.Players.LocalPlayer
    if not player.Character then return end
    local hrp = player.Character:FindFirstChild("HumanoidRootPart")
    local hum = player.Character:FindFirstChildOfClass("Humanoid")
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
    FlyConn = AddConn(game:GetService("RunService").RenderStepped:Connect(function()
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
    end))
end

MoveTab:AddToggle({
    Name = "Fly",
    Default = false,
    Flag = "FlyEnabled",
    Save = true,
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
    local player = game.Players.LocalPlayer
    if not player.Character then return end
    if state then
        ApplyNoclip(player.Character, true)
        NoclipConn = AddConn(player.Character.DescendantAdded:Connect(function(desc)
            if desc:IsA("BasePart") and NoclipEnabled then desc.CanCollide = false end
        end))
    else
        if NoclipConn then NoclipConn:Disconnect() NoclipConn = nil end
        ApplyNoclip(player.Character, false)
    end
end

MoveTab:AddToggle({
    Name = "Noclip",
    Default = false,
    Flag = "NoclipEnabled",
    Save = true,
    Callback = function(state)
        ToggleNoclip(state)
    end
})

--- Infinite Jump
local InfJumpEnabled = false
local InfJumpConn = nil

local function ToggleInfJump(state)
    InfJumpEnabled = state
    if state then
        local UIS = game:GetService("UserInputService")
        InfJumpConn = AddConn(UIS.JumpRequest:Connect(function()
            if not InfJumpEnabled then return end
            local player = game.Players.LocalPlayer
            if player and player.Character then
                local hum = player.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    task.wait(0.05)
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end))
    else
        if InfJumpConn then InfJumpConn:Disconnect() InfJumpConn = nil end
    end
end

MoveTab:AddToggle({
    Name = "Saut Infini",
    Default = false,
    Flag = "InfJumpEnabled",
    Save = true,
    Callback = function(state)
        ToggleInfJump(state)
    end
})

--- Speed (Walkspeed)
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

local function ToggleSpeed(state)
    SpeedEnabled = state
    local player = game.Players.LocalPlayer
    if player and player.Character then ApplySpeed(player.Character, state) end
end

MoveTab:AddToggle({
    Name = "Speed",
    Default = false,
    Flag = "SpeedEnabled",
    Save = true,
    Callback = function(state)
        ToggleSpeed(state)
    end
})

--- Reconnect les toggles movement au respawn
local MoveCharConn = AddConn(game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if SpeedEnabled then ApplySpeed(char, true) end
    if NoclipEnabled then ApplyNoclip(char, true) end
end))

--- Hook: player join/leave
local NotifPlayerConns = {}
local function SetupPlayerNotifs()
    local function onJoin(player)
        if player ~= game.Players.LocalPlayer then
            OrionLib:MakeNotification({
                Name = "Joueur rejoint",
                Content = player.Name,
                Time = 5
            })
        end
    end
    local function onLeave(player)
        if player ~= game.Players.LocalPlayer then
            OrionLib:MakeNotification({
                Name = "Joueur quitte",
                Content = player.Name,
                Time = 5
            })
        end
    end
    table.insert(NotifPlayerConns, game.Players.PlayerAdded:Connect(onJoin))
    table.insert(NotifPlayerConns, game.Players.PlayerRemoving:Connect(onLeave))
end
SetupPlayerNotifs()

--- Paramètres tab
local SettingsTab = Window:MakeTab({Name = "Paramètres", Icon = "rbxassetid://4483345998"})

SettingsTab:AddButton({
    Name = "Tester notification",
    Callback = function()
        OrionLib:MakeNotification({
            Name = "Test notification",
            Content = "Ceci est une notification de test",
            Time = 5
        })
        task.wait(1)
        OrionLib:MakeNotification({
            Name = "Succès",
            Content = "Opération réussie",
            Time = 5
        })
        task.wait(1)
        OrionLib:MakeNotification({
            Name = "Attention",
            Content = "Ceci est un avertissement",
            Time = 5
        })
    end
})

--- Init Orion (load config)
OrionLib:Init()
