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

--- Splash screen
local splash = Instance.new("ScreenGui")
splash.Name = "SplashScreen"
splash.ResetOnSpawn = false
splash.DisplayOrder = 999
splash.IgnoreGuiInset = true
local _, splErr = pcall(function() splash.Parent = game:GetService("CoreGui") end)
if splErr then
    local plr = game:GetService("Players").LocalPlayer
    if plr then
        local pg = plr:FindFirstChild("PlayerGui")
        if pg then splash.Parent = pg end
    end
end

local splashBg = Instance.new("Frame")
splashBg.Size = UDim2.new(1, 0, 1, 0)
splashBg.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
splashBg.BackgroundTransparency = 1
splashBg.BorderSizePixel = 0
splashBg.Parent = splash

local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 15, 20)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 15, 30)),
})
grad.Rotation = 135
grad.Parent = splashBg

Tween(splashBg, {BackgroundTransparency = 0}, 0.4)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 80)
titleLabel.Position = UDim2.new(0, 0, 0.5, -90)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "PARIS RP"
titleLabel.TextColor3 = Color3.fromRGB(100, 120, 255)
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextSize = 72
titleLabel.TextTransparency = 1
titleLabel.Parent = splashBg

local subLabel = Instance.new("TextLabel")
subLabel.Size = UDim2.new(1, 0, 0, 50)
subLabel.Position = UDim2.new(0, 0, 0.5, -15)
subLabel.BackgroundTransparency = 1
subLabel.Text = "S T A F F"
subLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
subLabel.Font = Enum.Font.GothamMedium
subLabel.TextSize = 36
subLabel.TextTransparency = 1
subLabel.TextXAlignment = Enum.TextXAlignment.Center
subLabel.Parent = splashBg

local playerName = "Joueur"
local plr = game:GetService("Players").LocalPlayer
if plr then playerName = plr.Name end

local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.new(1, 0, 0, 40)
nameLabel.Position = UDim2.new(0, 0, 0.5, 80)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = "Bienvenue " .. playerName
nameLabel.TextColor3 = Color3.fromRGB(140, 140, 160)
nameLabel.Font = Enum.Font.Gotham
nameLabel.TextSize = 24
nameLabel.TextTransparency = 1
nameLabel.Parent = splashBg

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 220, 0, 4)
barBg.Position = UDim2.new(0.5, -110, 0.5, 70)
barBg.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
barBg.BorderSizePixel = 0
barBg.Parent = splashBg
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
barFill.BorderSizePixel = 0
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

local fadeIn = TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
Tween(titleLabel, {TextTransparency = 0}, 0.6, Enum.EasingStyle.Quint)
task.wait(0.25)
Tween(subLabel, {TextTransparency = 0}, 0.6, Enum.EasingStyle.Quint)
task.wait(0.25)
Tween(nameLabel, {TextTransparency = 0}, 0.5, Enum.EasingStyle.Quint)
Tween(barFill, {Size = UDim2.new(1, 0, 1, 0)}, 1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
task.wait(1.6)

Tween(splashBg, {BackgroundTransparency = 1}, 0.4)
Tween(titleLabel, {TextTransparency = 1}, 0.35)
Tween(subLabel, {TextTransparency = 1}, 0.35)
Tween(nameLabel, {TextTransparency = 1}, 0.35)
task.wait(0.45)
splash:Destroy()

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("Paris RP STAFF", "Midnight")

--- Configuration persistante
local ConfigFile = "ParisRP_Staff.json"
local Config = {}

local function SaveConfig()
    pcall(function()
        writefile(ConfigFile, game:GetService("HttpService"):JSONEncode(Config))
    end)
end

local function LoadConfig()
    local ok = pcall(function()
        local data = readfile(ConfigFile)
        if data then Config = game:GetService("HttpService"):JSONDecode(data) end
    end)
    if not ok then Config = {} end
    if Config.theme == nil then Config.theme = "dark" end
    if Config.esp == nil then Config.esp = false end
    if Config.tickets == nil then Config.tickets = false end
end

LoadConfig()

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
    TicketConns = {}
    TicketDetailConns = {}
end

---ESP

local ESPtab = Window:NewTab("ESP")
local ESPsection = ESPtab:NewSection("Player ESP")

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

local ESPtoggleObj = ESPsection:NewToggle("ESP", "Toggle Player ESP", function(state)
    ESPtoggled = state
    Config.esp = state
    SaveConfig()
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
end)

--- Tickets (chat "///" system)

local TicketsTab = Window:NewTab("Tickets")
local TicketsSection = TicketsTab:NewSection("Help Tickets")

local TicketsEnabled = false
local TicketGui = nil
local TicketFrame = nil
local TicketConns = {}

local function CreateTicketUI()
    if TicketGui then return end
    TicketGui = Instance.new("ScreenGui")
    TicketGui.Name = "StaffTicketGUI"
    TicketGui.ResetOnSpawn = false
    TicketGui.DisplayOrder = 99
    TicketGui.IgnoreGuiInset = true
    local ok = pcall(function() TicketGui.Parent = game:GetService("CoreGui") end)
    if not ok then
        local p = game:GetService("Players").LocalPlayer
        if p then
            local pg = p:FindFirstChild("PlayerGui")
            if pg then TicketGui.Parent = pg end
        end
    end

    TicketFrame = Instance.new("Frame")
    TicketFrame.Name = "TicketFrame"
    TicketFrame.Size = UDim2.new(0, 280, 0, 30)
    TicketFrame.Position = UDim2.new(1, -290, 0, 10)
    TicketFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    TicketFrame.BackgroundTransparency = 0.05
    TicketFrame.BorderSizePixel = 0
    TicketFrame.Parent = TicketGui

    local uc = Instance.new("UICorner")
    uc.CornerRadius = UDim.new(0, 8)
    uc.Parent = TicketFrame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(50, 50, 70)
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Parent = TicketFrame

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0, 28)
    title.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
    title.BorderSizePixel = 0
    title.Text = "  Tickets d'aide"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 13
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = TicketFrame

    local ucTitle = Instance.new("UICorner")
    ucTitle.CornerRadius = UDim.new(0, 8)
    ucTitle.Parent = title

    local list = Instance.new("ScrollingFrame")
    list.Name = "List"
    list.Size = UDim2.new(1, 0, 1, -28)
    list.Position = UDim2.new(0, 0, 0, 28)
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 3
    list.ScrollBarImageColor3 = Color3.fromRGB(100, 120, 255)
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.Parent = TicketFrame

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 3)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = list

    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 4)
    padding.PaddingRight = UDim.new(0, 4)
    padding.PaddingTop = UDim.new(0, 3)
    padding.PaddingBottom = UDim.new(0, 3)
    padding.Parent = list
end

local TicketDetailGui = nil
local TicketDetailConns = {}

local function CloseTicketDetail()
    for _, c in pairs(TicketDetailConns) do
        pcall(function() c:Disconnect() end)
    end
    TicketDetailConns = {}
    if TicketDetailGui then
        TicketDetailGui:Destroy()
        TicketDetailGui = nil
    end
end

local function CopyTPCommand(playerName)
    local cmd = "to player " .. playerName
    pcall(function() setclipboard(cmd) end)
end

local function OpenTicketDetail(playerName, reason)
    CloseTicketDetail()

    local gui = Instance.new("ScreenGui")
    gui.Name = "TD"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 200
    gui.IgnoreGuiInset = true
    gui.Enabled = true
    local ok = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not ok then
        local p = game:GetService("Players").LocalPlayer
        if p then
            local pg = p:FindFirstChild("PlayerGui")
            if pg then gui.Parent = pg end
        end
    end
    TicketDetailGui = gui

    local dragging = false
    local ds, wp

    local win = Instance.new("TextButton")
    win.Name = "Win"
    win.Size = UDim2.new(0, 260, 0, 148)
    win.Position = UDim2.new(0.5, -130, 0.5, -74)
    win.AnchorPoint = Vector2.new(0, 0)
    win.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
    win.BackgroundTransparency = 0.05
    win.BorderSizePixel = 0
    win.Text = ""
    win.AutoButtonColor = false
    win.Parent = gui
    win.ClipsDescendants = true

    local winUC = Instance.new("UICorner")
    winUC.CornerRadius = UDim.new(0, 10)
    winUC.Parent = win

    local winStroke = Instance.new("UIStroke")
    winStroke.Color = Color3.fromRGB(50, 50, 70)
    winStroke.Thickness = 1
    winStroke.Transparency = 0.4
    winStroke.Parent = win

    win.Size = UDim2.new(0, 0, 0, 0)
    win.Position = UDim2.new(0.5, 0, 0.5, 0)
    Tween(win, {
        Size = UDim2.new(0, 260, 0, 148),
        Position = UDim2.new(0.5, -130, 0.5, -74)
    }, 0.3, Enum.EasingStyle.Quint)

    local hdr = Instance.new("TextButton")
    hdr.Name = "Hdr"
    hdr.Size = UDim2.new(1, 0, 0, 30)
    hdr.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
    hdr.BorderSizePixel = 0
    hdr.Text = ""
    hdr.AutoButtonColor = false
    hdr.Parent = win
    hdr.Active = true
    hdr.Selectable = true

    local hdrUC = Instance.new("UICorner")
    hdrUC.CornerRadius = UDim.new(0, 10)
    hdrUC.Parent = hdr

    local hdrCover = Instance.new("Frame")
    hdrCover.Size = UDim2.new(1, 0, 0, 10)
    hdrCover.Position = UDim2.new(0, 0, 1, -10)
    hdrCover.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
    hdrCover.BorderSizePixel = 0
    hdrCover.Parent = hdr

    hdr.MouseButton1Down:Connect(function()
        dragging = true
        ds = UIS:GetMouseLocation()
        wp = win.Position
    end)
    local c1 = UIS.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
            local d = UIS:GetMouseLocation() - ds
            win.Position = UDim2.new(wp.X.Scale, wp.X.Offset + d.X, wp.Y.Scale, wp.Y.Offset + d.Y)
        end
    end)
    table.insert(TicketDetailConns, c1)
    local c2 = UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    table.insert(TicketDetailConns, c2)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -30, 1, 0)
    title.Position = UDim2.new(0, 8, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "Ticket"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextYAlignment = Enum.TextYAlignment.Center
    title.Parent = hdr

    local xBtn = Instance.new("TextButton")
    xBtn.Size = UDim2.new(0, 22, 0, 22)
    xBtn.Position = UDim2.new(1, -26, 0, 4)
    xBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
    xBtn.BorderSizePixel = 0
    xBtn.Text = "X"
    xBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    xBtn.Font = Enum.Font.GothamBold
    xBtn.TextSize = 12
    xBtn.Parent = hdr
    xBtn.MouseButton1Click:Connect(CloseTicketDetail)
    HoverEffect(xBtn, Color3.fromRGB(255, 80, 80), Color3.fromRGB(220, 60, 60))
    Instance.new("UICorner", xBtn).CornerRadius = UDim.new(0, 6)

    local tx1 = Instance.new("TextLabel")
    tx1.Size = UDim2.new(1, -16, 0, 20)
    tx1.Position = UDim2.new(0, 8, 0, 36)
    tx1.BackgroundTransparency = 1
    tx1.Text = "Joueur: " .. playerName
    tx1.TextColor3 = Color3.fromRGB(255, 255, 255)
    tx1.Font = Enum.Font.GothamBold
    tx1.TextSize = 13
    tx1.TextXAlignment = Enum.TextXAlignment.Left
    tx1.Parent = win

    local tx2 = Instance.new("TextLabel")
    tx2.Size = UDim2.new(1, -16, 0, 30)
    tx2.Position = UDim2.new(0, 8, 0, 56)
    tx2.BackgroundTransparency = 1
    tx2.Text = reason
    tx2.TextColor3 = Color3.fromRGB(140, 140, 160)
    tx2.Font = Enum.Font.Gotham
    tx2.TextSize = 12
    tx2.TextXAlignment = Enum.TextXAlignment.Left
    tx2.TextWrapped = true
    tx2.Parent = win

    local b1 = Instance.new("TextButton")
    b1.Size = UDim2.new(1, -16, 0, 30)
    b1.Position = UDim2.new(0, 8, 0, 90)
    b1.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
    b1.BorderSizePixel = 0
    b1.Text = "Copier la commande TP"
    b1.TextColor3 = Color3.fromRGB(255, 255, 255)
    b1.Font = Enum.Font.GothamBold
    b1.TextSize = 13
    b1.Parent = win
    b1.MouseButton1Click:Connect(function()
        CopyTPCommand(playerName)
        Tween(b1, {BackgroundColor3 = Color3.fromRGB(60, 200, 100)}, 0.2)
        b1.Text = "Copie !"
    end)
    HoverEffect(b1, Color3.fromRGB(120, 140, 255), Color3.fromRGB(100, 120, 255))
    Instance.new("UICorner", b1).CornerRadius = UDim.new(0, 6)

    local b2 = Instance.new("TextButton")
    b2.Size = UDim2.new(1, -16, 0, 26)
    b2.Position = UDim2.new(0, 8, 0, 124)
    b2.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
    b2.BorderSizePixel = 0
    b2.Text = "Fermer"
    b2.TextColor3 = Color3.fromRGB(120, 120, 140)
    b2.Font = Enum.Font.Gotham
    b2.TextSize = 12
    b2.Parent = win
    b2.MouseButton1Click:Connect(CloseTicketDetail)
    HoverEffect(b2, Color3.fromRGB(50, 50, 65), Color3.fromRGB(35, 35, 48))
    Instance.new("UICorner", b2).CornerRadius = UDim.new(0, 6)
end

local function AddTicket(playerName, reason)
    if not TicketFrame then return end
    local list = TicketFrame:FindFirstChild("List")
    if not list then return end

    local label = Instance.new("TextButton")
    label.Name = "Ticket_" .. playerName
    label.Size = UDim2.new(1, -8, 0, 28)
    label.BackgroundColor3 = Color3.fromRGB(30, 30, 42)
    label.BorderSizePixel = 0
    label.Text = ""
    label.AutoButtonColor = false
    label.Parent = list

    local lblUC = Instance.new("UICorner")
    lblUC.CornerRadius = UDim.new(0, 6)
    lblUC.Parent = label

    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 20, 1, 0)
    icon.BackgroundTransparency = 1
    icon.Text = "!"
    icon.TextColor3 = Color3.fromRGB(100, 120, 255)
    icon.Font = Enum.Font.GothamBold
    icon.TextSize = 15
    icon.Parent = label

    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(1, -44, 1, 0)
    msg.Position = UDim2.new(0, 22, 0, 0)
    msg.BackgroundTransparency = 1
    msg.Text = playerName .. " : " .. reason
    msg.TextColor3 = Color3.fromRGB(220, 220, 230)
    msg.Font = Enum.Font.Gotham
    msg.TextSize = 12
    msg.TextXAlignment = Enum.TextXAlignment.Left
    msg.TextTruncate = Enum.TextTruncate.AtEnd
    msg.Parent = label

    label.MouseButton1Click:Connect(function()
        OpenTicketDetail(playerName, reason)
    end)

    HoverEffect(label, Color3.fromRGB(40, 40, 55), Color3.fromRGB(30, 30, 42))

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 18, 0, 18)
    closeBtn.Position = UDim2.new(1, -22, 0, 5)
    closeBtn.BackgroundColor3 = Color3.fromRGB(80, 30, 30)
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 11
    closeBtn.Parent = label
    closeBtn.MouseButton1Click:Connect(function()
        Tween(label, {Size = UDim2.new(1, -8, 0, 0), BackgroundTransparency = 1}, 0.2)
        task.wait(0.2)
        label:Destroy()
        TicketFrame.Size = UDim2.new(0, 280, 0, math.min(30 + #list:GetChildren() * 31, 300))
    end)
    HoverEffect(closeBtn, Color3.fromRGB(120, 35, 35), Color3.fromRGB(80, 30, 30))
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)

    label.Size = UDim2.new(1, -8, 0, 0)
    label.BackgroundTransparency = 1
    Tween(label, {Size = UDim2.new(1, -8, 0, 28), BackgroundTransparency = 0}, 0.25, Enum.EasingStyle.Quint)

    TicketFrame.Size = UDim2.new(0, 280, 0, math.min(30 + #list:GetChildren() * 31, 300))
end

local function SetupChatListener()
    local TCS = game:GetService("TextChatService")
    if TCS.ChatVersion == Enum.ChatVersion.TextChatService then
        local conn = AddConn(TCS.MessageReceived:Connect(function(message)
            if not TicketsEnabled then return end
            local success, err = pcall(function()
                if message and message.TextSource then
                    local playerName = message.TextSource.Name
                    local msg = message.Text
                    if playerName ~= game.Players.LocalPlayer.Name and msg:sub(1, 3) == "///" then
                        local reason = msg:sub(4):match("^%s*(.-)%s*$")
                        if reason and reason ~= "" then
                            AddTicket(playerName, reason)
                        end
                    end
                end
            end)
            if not success then warn("Ticket error:", err) end
        end))
        table.insert(TicketConns, conn)
    else
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer then
                local conn = AddConn(player.Chatted:Connect(function(msg)
                    if not TicketsEnabled then return end
                    if msg:sub(1, 3) == "///" then
                        local reason = msg:sub(4):match("^%s*(.-)%s*$")
                        if reason and reason ~= "" then
                            AddTicket(player.Name, reason)
                        end
                    end
                end))
                table.insert(TicketConns, conn)
            end
        end
        local conn = AddConn(game.Players.PlayerAdded:Connect(function(player)
            if player ~= game.Players.LocalPlayer then
                local c = AddConn(player.Chatted:Connect(function(msg)
                    if not TicketsEnabled then return end
                    if msg:sub(1, 3) == "///" then
                        local reason = msg:sub(4):match("^%s*(.-)%s*$")
                        if reason and reason ~= "" then
                            AddTicket(player.Name, reason)
                        end
                    end
                end))
                table.insert(TicketConns, c)
            end
        end))
        table.insert(TicketConns, conn)
    end
end

local TicketstoggleObj = TicketsSection:NewToggle("Activer Tickets", "Ecouter les messages commencant par ///", function(state)
    TicketsEnabled = state
    Config.tickets = state
    SaveConfig()
    if state then
        CreateTicketUI()
        SetupChatListener()
    else
        for _, c in pairs(TicketConns) do
            pcall(function() c:Disconnect() end)
        end
        TicketConns = {}
        if TicketGui then
            TicketGui:Destroy()
            TicketGui = nil
            TicketFrame = nil
        end
    end
end)

--- Theme system
local IsLightTheme = false

local function GetTheme()
    if IsLightTheme then
        return {
            bg    = Color3.fromRGB(245, 245, 250),
            bg2   = Color3.fromRGB(235, 235, 242),
            text  = Color3.fromRGB(30, 30, 40),
            text2 = Color3.fromRGB(100, 100, 120),
            text3 = Color3.fromRGB(130, 130, 150),
            accent = Color3.fromRGB(60, 80, 220),
            stroke = Color3.fromRGB(180, 180, 200),
            ticketItem = Color3.fromRGB(230, 230, 238),
            ticketTitle = Color3.fromRGB(60, 80, 220),
            ticketText = Color3.fromRGB(40, 40, 50),
            notifBg = Color3.fromRGB(250, 250, 255),
            notifText2 = Color3.fromRGB(120, 120, 140),
            notifStroke = Color3.fromRGB(200, 200, 215),
            closeBtn = Color3.fromRGB(180, 50, 50),
        }
    else
        return {
            bg    = Color3.fromRGB(20, 20, 28),
            bg2   = Color3.fromRGB(18, 18, 26),
            text  = Color3.fromRGB(255, 255, 255),
            text2 = Color3.fromRGB(160, 160, 180),
            text3 = Color3.fromRGB(140, 140, 160),
            accent = Color3.fromRGB(100, 120, 255),
            stroke = Color3.fromRGB(50, 50, 70),
            ticketItem = Color3.fromRGB(30, 30, 42),
            ticketTitle = Color3.fromRGB(100, 120, 255),
            ticketText = Color3.fromRGB(220, 220, 230),
            notifBg = Color3.fromRGB(20, 20, 30),
            notifText2 = Color3.fromRGB(160, 160, 180),
            notifStroke = Color3.fromRGB(50, 50, 70),
            closeBtn = Color3.fromRGB(80, 30, 30),
        }
    end
end

local function RefreshTicketTheme()
    local th = GetTheme()
    if TicketFrame then
        TicketFrame.BackgroundColor3 = th.bg
        local title = TicketFrame:FindFirstChild("Title")
        if title then
            title.BackgroundColor3 = th.ticketTitle
            title.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        local stroke = TicketFrame:FindFirstChildOfClass("UIStroke")
        if stroke then stroke.Color = th.stroke end
        local list = TicketFrame:FindFirstChild("List")
        if list then
            list.ScrollBarImageColor3 = th.accent
            for _, btn in pairs(list:GetChildren()) do
                if btn:IsA("TextButton") and btn.Name:find("^Ticket_") then
                    btn.BackgroundColor3 = th.ticketItem
                    local msg = btn:FindFirstChild("TextLabel")
                    if msg and msg:IsA("TextLabel") then msg.TextColor3 = th.ticketText end
                    local close = btn:FindFirstChild("TextButton")
                    if close and close ~= msg then
                        close.BackgroundColor3 = th.closeBtn
                    end
                end
            end
        end
    end
    if TicketDetailGui then
        local win = TicketDetailGui:FindFirstChild("Win")
        if win then
            win.BackgroundColor3 = th.bg2
            local stroke = win:FindFirstChildOfClass("UIStroke")
            if stroke then stroke.Color = th.stroke end
            local hdr = win:FindFirstChild("Hdr")
            if hdr then
                hdr.BackgroundColor3 = th.accent
                local cover = hdr:FindFirstChildOfClass("Frame")
                if cover then cover.BackgroundColor3 = th.accent end
            end
            for _, lbl in pairs(win:GetChildren()) do
                if lbl:IsA("TextLabel") and lbl ~= hdr then
                    local c = lbl.TextColor3
                    local ref = {Color3.fromRGB(255, 255, 255), Color3.fromRGB(220, 220, 230), Color3.fromRGB(140, 140, 160), Color3.fromRGB(180, 180, 180)}
                    for _, r in pairs(ref) do
                        if c == r then
                            lbl.TextColor3 = (r == Color3.fromRGB(140, 140, 160) or r == Color3.fromRGB(180, 180, 180)) and th.text2 or th.text
                            break
                        end
                    end
                end
            end
        end
    end
end

local function ApplyTheme(name)
    IsLightTheme = (name == "light")
    local th = GetTheme()
    NotifColors.info[1] = th.accent
    NotifColors.success[1] = (IsLightTheme and Color3.fromRGB(40, 160, 70) or Color3.fromRGB(60, 200, 100))
    NotifColors.warning[1] = (IsLightTheme and Color3.fromRGB(200, 140, 20) or Color3.fromRGB(255, 180, 40))
    NotifColors.error[1] = (IsLightTheme and Color3.fromRGB(200, 40, 40) or Color3.fromRGB(220, 60, 60))
    NotifColors.ticket[1] = (IsLightTheme and Color3.fromRGB(120, 60, 200) or Color3.fromRGB(160, 100, 255))
    RefreshTicketTheme()
end

--- Notification system
local NotifContainer = nil
local NotifQueue = {}
local NotifActive = 0
local NotifMaxVisible = 5
local NotifGui = nil

local NotifColors = {
    info    = { Color3.fromRGB(60, 140, 255), "i" },
    success = { Color3.fromRGB(60, 200, 100), "✓" },
    warning = { Color3.fromRGB(255, 180, 40),  "!" },
    error   = { Color3.fromRGB(220, 60, 60),   "✗" },
    ticket  = { Color3.fromRGB(160, 100, 255), "●" },
}

local function Notify(ntype, title, desc, duration)
    duration = duration or 5
    local col, icon = unpack(NotifColors[ntype] or NotifColors.info)

    if not NotifGui then
        NotifGui = Instance.new("ScreenGui")
        NotifGui.Name = "NotifGui"
        NotifGui.ResetOnSpawn = false
        NotifGui.DisplayOrder = 500
        NotifGui.IgnoreGuiInset = true
        local ok = pcall(function() NotifGui.Parent = game:GetService("CoreGui") end)
        if not ok then
            local p = game.Players.LocalPlayer
            if p then
                local pg = p:FindFirstChild("PlayerGui")
                if pg then NotifGui.Parent = pg end
            end
        end

        NotifContainer = Instance.new("Frame")
        NotifContainer.Name = "NotifContainer"
        NotifContainer.Size = UDim2.new(0, 340, 1, -10)
        NotifContainer.Position = UDim2.new(1, -350, 0, 0)
        NotifContainer.BackgroundTransparency = 1
        NotifContainer.BorderSizePixel = 0
        NotifContainer.Parent = NotifGui
        NotifContainer.ClipsDescendants = true

        local layout = Instance.new("UIListLayout")
        layout.Padding = UDim.new(0, 6)
        layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Parent = NotifContainer
    end

    local th = GetTheme()
    local toast = Instance.new("Frame")
    toast.Size = UDim2.new(1, 0, 0, 0)
    toast.BackgroundColor3 = th.notifBg
    toast.BackgroundTransparency = 0.08
    toast.BorderSizePixel = 0
    toast.ClipsDescendants = true
    toast.Parent = NotifContainer

    local uc = Instance.new("UICorner")
    uc.CornerRadius = UDim.new(0, 8)
    uc.Parent = toast

    local stroke = Instance.new("UIStroke")
    stroke.Color = th.notifStroke
    stroke.Thickness = 1
    stroke.Transparency = 0.4
    stroke.Parent = toast

    local colorStrip = Instance.new("Frame")
    colorStrip.Size = UDim2.new(0, 4, 1, 0)
    colorStrip.BackgroundColor3 = col
    colorStrip.BorderSizePixel = 0
    colorStrip.Parent = toast
    Instance.new("UICorner", colorStrip).CornerRadius = UDim.new(0, 4)

    local iconLabel = Instance.new("TextLabel")
    iconLabel.Size = UDim2.new(0, 28, 1, 0)
    iconLabel.Position = UDim2.new(0, 8, 0, 0)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Text = icon
    iconLabel.TextColor3 = col
    iconLabel.Font = Enum.Font.GothamBold
    iconLabel.TextSize = 16
    iconLabel.Parent = toast

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -90, 0, 18)
    titleLabel.Position = UDim2.new(0, 40, 0, 6)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 13
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = toast

    local descLabel = Instance.new("TextLabel")
    descLabel.Size = UDim2.new(1, -90, 0, 16)
    descLabel.Position = UDim2.new(0, 40, 0, 24)
    descLabel.BackgroundTransparency = 1
    descLabel.Text = desc or ""
    descLabel.TextColor3 = th.notifText2
    descLabel.Font = Enum.Font.Gotham
    descLabel.TextSize = 12
    descLabel.TextXAlignment = Enum.TextXAlignment.Left
    descLabel.TextTruncate = Enum.TextTruncate.AtEnd
    descLabel.Parent = toast

    local xBtn = Instance.new("TextButton")
    xBtn.Size = UDim2.new(0, 20, 0, 20)
    xBtn.Position = UDim2.new(1, -26, 0, 6)
    xBtn.BackgroundTransparency = 1
    xBtn.Text = "✕"
    xBtn.TextColor3 = th.text2
    xBtn.Font = Enum.Font.Gotham
    xBtn.TextSize = 14
    xBtn.Parent = toast
    xBtn.MouseButton1Click:Connect(function()
        Tween(toast, {Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1}, 0.2)
        for _, v in pairs(toast:GetChildren()) do
            pcall(function() Tween(v, {BackgroundTransparency = 1}, 0.15) end)
            pcall(function() Tween(v, {TextTransparency = 1}, 0.15) end)
        end
        task.wait(0.2)
        toast:Destroy()
        NotifActive = math.max(0, NotifActive - 1)
        ProcessNotifQueue()
    end)

    toast.Size = UDim2.new(1, 0, 0, 0)
    toast.BackgroundTransparency = 1
    toast.Parent = NotifContainer
    Tween(toast, {Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 0.08}, 0.25, Enum.EasingStyle.Quint)
    toast.Position = UDim2.new(0, 60, 0, 0)
    Tween(toast, {Position = UDim2.new(0, 0, 0, 0)}, 0.3, Enum.EasingStyle.Quint)
    task.wait(0.05)
    Tween(colorStrip, {Size = UDim2.new(0, 4, 1, 0)}, 0.3)

    NotifActive = NotifActive + 1

    task.delay(duration, function()
        if toast and toast.Parent then
            Tween(toast, {Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1}, 0.2)
            for _, v in pairs(toast:GetChildren()) do
                pcall(function() Tween(v, {BackgroundTransparency = 1}, 0.15) end)
                pcall(function() Tween(v, {TextTransparency = 1}, 0.15) end)
            end
            task.wait(0.2)
            toast:Destroy()
            NotifActive = math.max(0, NotifActive - 1)
            ProcessNotifQueue()
        end
    end)
end

local function ProcessNotifQueue()
    while #NotifQueue > 0 and NotifActive < NotifMaxVisible do
        local n = table.remove(NotifQueue, 1)
        Notify(n.ntype, n.title, n.desc, n.duration)
    end
end

--- Hook: player join/leave
local NotifPlayerConns = {}
local function SetupPlayerNotifs()
    local function onJoin(player)
        if player ~= game.Players.LocalPlayer then
            Notify("success", "Joueur rejoint", player.Name)
        end
    end
    local function onLeave(player)
        if player ~= game.Players.LocalPlayer then
            Notify("warning", "Joueur quitte", player.Name)
        end
    end
    table.insert(NotifPlayerConns, game.Players.PlayerAdded:Connect(onJoin))
    table.insert(NotifPlayerConns, game.Players.PlayerRemoving:Connect(onLeave))
end
SetupPlayerNotifs()

--- Patch AddTicket to notify
local OrigAddTicket = AddTicket
AddTicket = function(playerName, reason)
    OrigAddTicket(playerName, reason)
    Notify("ticket", "Nouveau ticket", playerName .. " : " .. reason)
end

--- Sound system
local function PlayNotifSound()
    local ok = pcall(function()
        local s = Instance.new("Sound")
        s.SoundId = "rbxassetid://9120383807"
        s.Volume = 0.4
        s.Parent = game:GetService("SoundService")
        s:Play()
        game:GetService("Debris"):AddItem(s, 2)
    end)
    if not ok then
        pcall(function()
            local s = Instance.new("Sound")
            s.SoundId = "rbxassetid://138110033"
            s.Volume = 0.3
            s.Parent = game:GetService("SoundService")
            s:Play()
            game:GetService("Debris"):AddItem(s, 2)
        end)
    end
end

-- Hook sound into ticket notifications
local OrigNotify = Notify
Notify = function(ntype, title, desc, duration)
    if ntype == "ticket" then PlayNotifSound() end
    return OrigNotify(ntype, title, desc, duration)
end

--- Paramètres tab
local SettingsTab = Window:NewTab("Paramètres")
local SettingsSection = SettingsTab:NewSection("Préférences")

SettingsSection:NewDropdown("Thème", "Changer le thème d'affichage", {"Sombre", "Clair"}, function(selected)
    local name = (selected == "Clair") and "light" or "dark"
    ApplyTheme(name)
    Config.theme = name
    SaveConfig()
end)

SettingsSection:NewButton("Tester notification", "Afficher une notification de test", function()
    Notify("info", "Test notification", "Ceci est une notification de test")
    task.wait(1)
    Notify("success", "Succès", "Opération réussie")
    task.wait(1)
    Notify("warning", "Attention", "Ceci est un avertissement")
    task.wait(1)
    Notify("error", "Erreur", "Une erreur est survenue")
    task.wait(1)
    Notify("ticket", "Nouveau ticket", "Joueur: test")
end)

--- Info tab
local InfoTab = Window:NewTab("Infos")
local InfoSection = InfoTab:NewSection("Développeur")

local InfoGui = Instance.new("ScreenGui")
InfoGui.Name = "InfoDevGui"
InfoGui.ResetOnSpawn = false
InfoGui.DisplayOrder = 600
InfoGui.IgnoreGuiInset = true
InfoGui.Enabled = false
local ok = pcall(function() InfoGui.Parent = game:GetService("CoreGui") end)
if not ok then
    local p = game.Players.LocalPlayer
    if p then
        local pg = p:FindFirstChild("PlayerGui")
        if pg then InfoGui.Parent = pg end
    end
end

local InfoBg = Instance.new("Frame")
InfoBg.Size = UDim2.new(0, 300, 0, 160)
InfoBg.Position = UDim2.new(0.5, -150, 0.5, -80)
InfoBg.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
InfoBg.BackgroundTransparency = 0.05
InfoBg.BorderSizePixel = 0
InfoBg.Parent = InfoGui
local bgUC = Instance.new("UICorner")
bgUC.CornerRadius = UDim.new(0, 12)
bgUC.Parent = InfoBg
local bgStroke = Instance.new("UIStroke")
bgStroke.Color = Color3.fromRGB(50, 50, 70)
bgStroke.Thickness = 1
bgStroke.Transparency = 0.4
bgStroke.Parent = InfoBg

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.new(0, 80, 0, 80)
avatar.Position = UDim2.new(0, 15, 0, 15)
avatar.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
avatar.BorderSizePixel = 0
avatar.Image = "https://avatars.githubusercontent.com/u/110821381?s=400&u=139df03082efc0268f735e276c13ae09c25677d2&v=4"
avatar.ScaleType = Enum.ScaleType.Fit
avatar.Parent = InfoBg
local avatarUC = Instance.new("UICorner")
avatarUC.CornerRadius = UDim.new(1, 0)
avatarUC.Parent = avatar
local avatarStroke = Instance.new("UIStroke")
avatarStroke.Color = Color3.fromRGB(100, 120, 255)
avatarStroke.Thickness = 2.5
avatarStroke.Parent = avatar

local devName = Instance.new("TextLabel")
devName.Size = UDim2.new(1, -115, 0, 28)
devName.Position = UDim2.new(0, 110, 0, 18)
devName.BackgroundTransparency = 1
devName.Text = "youtsuhodev"
devName.TextColor3 = Color3.fromRGB(100, 120, 255)
devName.Font = Enum.Font.GothamBlack
devName.TextSize = 24
devName.TextXAlignment = Enum.TextXAlignment.Left
devName.Parent = InfoBg

local devRole = Instance.new("TextLabel")
devRole.Size = UDim2.new(1, -115, 0, 18)
devRole.Position = UDim2.new(0, 110, 0, 48)
devRole.BackgroundTransparency = 1
devRole.Text = "Développeur Roblox"
devRole.TextColor3 = Color3.fromRGB(160, 160, 180)
devRole.Font = Enum.Font.Gotham
devRole.TextSize = 14
devRole.TextXAlignment = Enum.TextXAlignment.Left
devRole.Parent = InfoBg

local devDesc = Instance.new("TextLabel")
devDesc.Size = UDim2.new(1, -30, 0, 16)
devDesc.Position = UDim2.new(0, 15, 0, 105)
devDesc.BackgroundTransparency = 1
devDesc.Text = "Script Paris RP STAFF — fait par youtsuhodev"
devDesc.TextColor3 = Color3.fromRGB(120, 120, 140)
devDesc.Font = Enum.Font.Gotham
devDesc.TextSize = 12
devDesc.TextXAlignment = Enum.TextXAlignment.Left
devDesc.Parent = InfoBg

local gitBtn = Instance.new("TextButton")
gitBtn.Size = UDim2.new(1, -30, 0, 34)
gitBtn.Position = UDim2.new(0, 15, 0, 120)
gitBtn.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
gitBtn.BorderSizePixel = 0
gitBtn.Text = "Ouvrir GitHub"
gitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
gitBtn.Font = Enum.Font.GothamBold
gitBtn.TextSize = 14
gitBtn.Parent = InfoBg
local gitBtnUC = Instance.new("UICorner")
gitBtnUC.CornerRadius = UDim.new(0, 8)
gitBtnUC.Parent = gitBtn
gitBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard("https://github.com/youtsuhodev/") end)
    gitBtn.Text = "Copié !"
    gitBtn.BackgroundColor3 = Color3.fromRGB(60, 200, 100)
    Notify("success", "GitHub copié", "https://github.com/youtsuhodev/")
    task.wait(1.5)
    gitBtn.Text = "Ouvrir GitHub"
    gitBtn.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
end)

InfoSection:NewLabel("Développé par youtsuhodev")
InfoSection:NewLabel("GitHub : https://github.com/youtsuhodev/")

-- Show/hide overlay when tab is selected
local InfoTabBtn = nil
spawn(function()
    task.wait(1)
    for _, v in pairs(game:GetService("CoreGui"):GetDescendants()) do
        if v:IsA("TextButton") and v.Text == "Infos" and v:FindFirstAncestorOfClass("ScreenGui") then
            InfoTabBtn = v
            InfoTabBtn.MouseButton1Click:Connect(function()
                task.wait(0.1)
                InfoGui.Enabled = true
            end)
            break
        end
    end
    if not InfoTabBtn then
        for _, v in pairs(game:GetService("Players").LocalPlayer.PlayerGui:GetDescendants()) do
            if v:IsA("TextButton") and v.Text == "Infos" then
                InfoTabBtn = v
                InfoTabBtn.MouseButton1Click:Connect(function()
                    task.wait(0.1)
                    InfoGui.Enabled = true
                end)
                break
            end
        end
    end
    -- Hide overlay when clicking outside
    local uis = game:GetService("UserInputService")
    uis.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 and InfoGui.Enabled then
            local pos = uis:GetMouseLocation()
            local absPos = InfoBg.AbsolutePosition
            local absSize = InfoBg.AbsoluteSize
            if pos.X < absPos.X or pos.X > absPos.X + absSize.X or pos.Y < absPos.Y or pos.Y > absPos.Y + absSize.Y then
                InfoGui.Enabled = false
            end
        end
    end)
end)

--- Applique la config sauvegardée au démarrage
task.spawn(function()
    task.wait(1.5)
    ApplyTheme(Config.theme)
    if Config.esp and not ESPtoggled and ESPtoggleObj then
        pcall(function() ESPtoggleObj:Set(true) end)
    end
    if Config.tickets and not TicketsEnabled and TicketstoggleObj then
        pcall(function() TicketstoggleObj:Set(true) end)
    end
end)

--- Auto cleanup on GUI close
spawn(function()
    wait(0.5)
    for _, child in pairs(game:GetService("CoreGui"):GetChildren()) do
        if child:IsA("ScreenGui") and child:FindFirstChild("Main", true) then
            child.Destroying:Connect(function()
                if ESPloop then ESPloop:Disconnect() end
                if PlayerAddedConn then PlayerAddedConn:Disconnect() end
                for _, c in pairs(TicketConns) do
                    pcall(function() c:Disconnect() end)
                end
                if TicketGui then
                    pcall(function() TicketGui:Destroy() end)
                end
                if TicketDetailGui then
                    pcall(function() TicketDetailGui:Destroy() end)
                end
                for _, c in pairs(TicketDetailConns) do
                    pcall(function() c:Disconnect() end)
                end
                for _, c in pairs(NotifPlayerConns) do
                    pcall(function() c:Disconnect() end)
                end
                NotifPlayerConns = {}
                if NotifGui then pcall(function() NotifGui:Destroy() end) NotifGui = nil end
                NotifContainer = nil
                NotifQueue = {}
                if InfoGui then pcall(function() InfoGui:Destroy() end) InfoGui = nil end
                FullCleanup()
            end)
            break
        end
    end
end)