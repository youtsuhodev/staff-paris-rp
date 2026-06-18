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
splashBg.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
splashBg.BorderSizePixel = 0
splashBg.Parent = splash

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 80)
titleLabel.Position = UDim2.new(0, 0, 0.5, -90)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "PARIS RP"
titleLabel.TextColor3 = Color3.fromRGB(200, 30, 30)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 72
titleLabel.TextTransparency = 1
titleLabel.Parent = splashBg

local subLabel = Instance.new("TextLabel")
subLabel.Size = UDim2.new(1, 0, 0, 50)
subLabel.Position = UDim2.new(0, 0, 0.5, -15)
subLabel.BackgroundTransparency = 1
subLabel.Text = "STAFF"
subLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
subLabel.Font = Enum.Font.Gotham
subLabel.TextSize = 40
subLabel.TextTransparency = 1
subLabel.Parent = splashBg

local playerName = "Joueur"
local plr = game:GetService("Players").LocalPlayer
if plr then playerName = plr.Name end

local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.new(1, 0, 0, 40)
nameLabel.Position = UDim2.new(0, 0, 0.5, 55)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = "Bienvenue " .. playerName
nameLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
nameLabel.Font = Enum.Font.Gotham
nameLabel.TextSize = 28
nameLabel.TextTransparency = 1
nameLabel.Parent = splashBg

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 200, 0, 3)
barBg.Position = UDim2.new(0.5, -100, 0.5, 65)
barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
barBg.BorderSizePixel = 0
barBg.Parent = splashBg

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
barFill.BorderSizePixel = 0
barFill.Parent = barBg

local TweenService = game:GetService("TweenService")

local fadeIn = TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
TweenService:Create(titleLabel, fadeIn, {TextTransparency = 0}):Play()
task.wait(0.3)
TweenService:Create(subLabel, fadeIn, {TextTransparency = 0}):Play()
task.wait(0.3)
TweenService:Create(nameLabel, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
TweenService:Create(barFill, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Size = UDim2.new(1, 0, 1, 0)}):Play()
task.wait(1.8)
TweenService:Create(splashBg, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
TweenService:Create(titleLabel, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
TweenService:Create(subLabel, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
TweenService:Create(nameLabel, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
task.wait(0.5)
splash:Destroy()

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("Paris RP STAFF", "BloodTheme")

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
    end
    ESPobjects = {}
end

local function SafeUpdateESP()
    local ok, err = pcall(UpdateESP)
    if not ok then warn("ESP error:", err) end
end

local function CreateESP(player)
    local box = AddDrawing(Drawing.new("Square"))
    box.Color = Color3.fromRGB(255, 50, 50)
    box.Thickness = 2
    box.Filled = false
    box.Transparency = 0

    local text = AddDrawing(Drawing.new("Text"))
    text.Color = Color3.fromRGB(255, 255, 255)
    text.Size = 14
    text.Center = true
    text.Outline = true

    local distText = AddDrawing(Drawing.new("Text"))
    distText.Color = Color3.fromRGB(200, 200, 200)
    distText.Size = 12
    distText.Center = true
    distText.Outline = true

    ESPobjects[player] = {Box = box, Text = text, Distance = distText}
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

                objects.Box.Visible = true
                objects.Box.Position = Vector2.new(pos.X - size.X / 2, pos.Y - size.Y / 2)
                objects.Box.Size = size

                objects.Text.Visible = true
                objects.Text.Position = Vector2.new(pos.X, pos.Y - size.Y / 2 - 16)
                objects.Text.Text = player.Name

                objects.Distance.Visible = true
                objects.Distance.Position = Vector2.new(pos.X, pos.Y + size.Y / 2 + 2)
                objects.Distance.Text = math.floor(dist) .. "m"
            else
                objects.Box.Visible = false
                objects.Text.Visible = false
                objects.Distance.Visible = false
            end
        else
            objects.Box.Visible = false
            objects.Text.Visible = false
            objects.Distance.Visible = false
        end
    end
end

ESPsection:NewToggle("ESP", "Toggle Player ESP", function(state)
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
    TicketFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    TicketFrame.BackgroundTransparency = 0
    TicketFrame.BorderSizePixel = 0
    TicketFrame.Parent = TicketGui

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0, 24)
    title.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
    title.BorderSizePixel = 0
    title.Text = "  Tickets d'aide"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = TicketFrame

    local list = Instance.new("ScrollingFrame")
    list.Name = "List"
    list.Size = UDim2.new(1, 0, 1, -24)
    list.Position = UDim2.new(0, 0, 0, 24)
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 4
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.AutomaticCanvasSize = Enum.AutomaticSize.Y
    list.Parent = TicketFrame

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 2)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = list

    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 4)
    padding.PaddingRight = UDim.new(0, 4)
    padding.PaddingTop = UDim.new(0, 2)
    padding.PaddingBottom = UDim.new(0, 2)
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

    local UIS = game:GetService("UserInputService")
    local dragging = false
    local ds, wp

    local win = Instance.new("TextButton")
    win.Name = "Win"
    win.Size = UDim2.new(0, 260, 0, 140)
    win.Position = UDim2.new(0.5, -130, 0.5, -70)
    win.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    win.BorderSizePixel = 0
    win.Text = ""
    win.AutoButtonColor = false
    win.Parent = gui

    local hdr = Instance.new("TextButton")
    hdr.Name = "Hdr"
    hdr.Size = UDim2.new(1, 0, 0, 28)
    hdr.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
    hdr.BorderSizePixel = 0
    hdr.Text = ""
    hdr.AutoButtonColor = false
    hdr.Parent = win
    hdr.Active = true
    hdr.Selectable = true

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
    title.Size = UDim2.new(1, -28, 1, 0)
    title.Position = UDim2.new(0, 6, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "Ticket"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 15
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextYAlignment = Enum.TextYAlignment.Center
    title.Parent = hdr

    local xBtn = Instance.new("TextButton")
    xBtn.Size = UDim2.new(0, 20, 0, 20)
    xBtn.Position = UDim2.new(1, -24, 0, 4)
    xBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
    xBtn.BorderSizePixel = 0
    xBtn.Text = "X"
    xBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    xBtn.Font = Enum.Font.GothamBold
    xBtn.TextSize = 13
    xBtn.Parent = hdr
    xBtn.MouseButton1Click:Connect(CloseTicketDetail)

    local tx1 = Instance.new("TextLabel")
    tx1.Size = UDim2.new(1, -12, 0, 18)
    tx1.Position = UDim2.new(0, 6, 0, 34)
    tx1.BackgroundTransparency = 1
    tx1.Text = playerName
    tx1.TextColor3 = Color3.fromRGB(255, 255, 255)
    tx1.Font = Enum.Font.GothamBold
    tx1.TextSize = 14
    tx1.TextXAlignment = Enum.TextXAlignment.Left
    tx1.Parent = win

    local tx2 = Instance.new("TextLabel")
    tx2.Size = UDim2.new(1, -12, 0, 28)
    tx2.Position = UDim2.new(0, 6, 0, 52)
    tx2.BackgroundTransparency = 1
    tx2.Text = reason
    tx2.TextColor3 = Color3.fromRGB(180, 180, 180)
    tx2.Font = Enum.Font.Gotham
    tx2.TextSize = 13
    tx2.TextXAlignment = Enum.TextXAlignment.Left
    tx2.TextWrapped = true
    tx2.Parent = win

    local b1 = Instance.new("TextButton")
    b1.Size = UDim2.new(1, -12, 0, 28)
    b1.Position = UDim2.new(0, 6, 0, 84)
    b1.BackgroundColor3 = Color3.fromRGB(35, 120, 220)
    b1.BorderSizePixel = 0
    b1.Text = "Copier la commande TP"
    b1.TextColor3 = Color3.fromRGB(255, 255, 255)
    b1.Font = Enum.Font.GothamBold
    b1.TextSize = 14
    b1.Parent = win
    b1.MouseButton1Click:Connect(function()
        CopyTPCommand(playerName)
        b1.Text = "Copie !"
        b1.BackgroundColor3 = Color3.fromRGB(40, 150, 50)
    end)

    local b2 = Instance.new("TextButton")
    b2.Size = UDim2.new(1, -12, 0, 24)
    b2.Position = UDim2.new(0, 6, 0, 114)
    b2.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
    b2.BorderSizePixel = 0
    b2.Text = "Fermer"
    b2.TextColor3 = Color3.fromRGB(200, 200, 200)
    b2.Font = Enum.Font.Gotham
    b2.TextSize = 13
    b2.Parent = win
    b2.MouseButton1Click:Connect(CloseTicketDetail)
end

local function AddTicket(playerName, reason)
    if not TicketFrame then return end
    local list = TicketFrame:FindFirstChild("List")
    if not list then return end

    local label = Instance.new("TextButton")
    label.Name = "Ticket_" .. playerName
    label.Size = UDim2.new(1, -8, 0, 28)
    label.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
    label.BorderSizePixel = 0
    label.Text = ""
    label.AutoButtonColor = false
    label.Parent = list

    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 20, 1, 0)
    icon.BackgroundTransparency = 1
    icon.Text = "!"
    icon.TextColor3 = Color3.fromRGB(255, 220, 60)
    icon.Font = Enum.Font.SourceSansBold
    icon.TextSize = 16
    icon.Parent = label

    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(1, -44, 1, 0)
    msg.Position = UDim2.new(0, 22, 0, 0)
    msg.BackgroundTransparency = 1
    msg.Text = playerName .. " : " .. reason
    msg.TextColor3 = Color3.fromRGB(255, 255, 255)
    msg.Font = Enum.Font.SourceSans
    msg.TextSize = 13
    msg.TextXAlignment = Enum.TextXAlignment.Left
    msg.TextTruncate = Enum.TextTruncate.AtEnd
    msg.Parent = label

    label.MouseButton1Click:Connect(function()
        OpenTicketDetail(playerName, reason)
    end)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 18, 0, 18)
    closeBtn.Position = UDim2.new(1, -22, 0, 5)
    closeBtn.BackgroundColor3 = Color3.fromRGB(80, 25, 25)
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255, 120, 120)
    closeBtn.Font = Enum.Font.SourceSansBold
    closeBtn.TextSize = 12
    closeBtn.Parent = label
    closeBtn.MouseButton1Click:Connect(function()
        label:Destroy()
        TicketFrame.Size = UDim2.new(0, 280, 0, math.min(30 + #list:GetChildren() * 28, 300))
    end)

    TicketFrame.Size = UDim2.new(0, 280, 0, math.min(30 + #list:GetChildren() * 28, 300))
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

TicketsSection:NewToggle("Activer Tickets", "Ecouter les messages commencant par ///", function(state)
    TicketsEnabled = state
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
                FullCleanup()
            end)
            break
        end
    end
end)