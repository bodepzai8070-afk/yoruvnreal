-- Animal Hospital Teleport Menu - Beta Version
-- Tạo bởi Yoru VN 🇻🇳

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer

print("Đang tải script Beta...")

local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- Loading
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
for i = 0, 100 do wait(0.05) end
LoadingGui:Destroy()

-- Main GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "YoruTeleport"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 460, 0, 480)
MainFrame.Position = UDim2.new(0.03, 0, 0.15, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Text = "ANIMAL HOSPITAL - TELEPORT"
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.Parent = MainFrame

local Credit = Instance.new("TextLabel")
Credit.Text = "Tạo bởi Yoru VN 🇻🇳 - Beta"
Credit.Size = UDim2.new(1, 0, 0, 25)
Credit.Position = UDim2.new(0, 0, 0, 50)
Credit.BackgroundTransparency = 1
Credit.TextColor3 = Color3.fromRGB(0, 200, 255)
Credit.Font = Enum.Font.GothamSemibold
Credit.TextSize = 13
Credit.Parent = MainFrame

-- Toggle & Drag
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.02, 0, 0.8, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
ToggleBtn.Text = "❌"
ToggleBtn.TextColor3 = Color3.new(1,1,1)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 20
ToggleBtn.Parent = ScreenGui

local visible = true
ToggleBtn.MouseButton1Click:Connect(function()
    visible = not visible
    MainFrame.Visible = visible
    ToggleBtn.Text = visible and "❌" or "▶"
end)

local dragging = false
local dragStart, startPos
Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
Title.InputEnded:Connect(function() dragging = false end)

-- Scrolling
local Scrolling = Instance.new("ScrollingFrame")
Scrolling.Size = UDim2.new(1, -20, 1, -140)
Scrolling.Position = UDim2.new(0, 10, 0, 120)
Scrolling.BackgroundTransparency = 1
Scrolling.ScrollBarThickness = 8
Scrolling.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)
Scrolling.Parent = MainFrame

local UIGrid = Instance.new("UIGridLayout")
UIGrid.SortOrder = Enum.SortOrder.LayoutOrder
UIGrid.CellSize = UDim2.new(0, 140, 0, 55)
UIGrid.CellPadding = UDim2.new(0, 8, 0, 8)
UIGrid.Parent = Scrolling

-- Nhạc nền (Chỉ còn Đáy Biển)
local currentMusic = nil
local musicEnabled = true

local function playMusic(soundId, songName)
    if currentMusic then currentMusic:Stop() currentMusic:Destroy() end
    local music = Instance.new("Sound")
    music.SoundId = "rbxassetid://" .. soundId
    music.Volume = 0.5
    music.Looped = true
    music.Parent = SoundService
    currentMusic = music
    if musicEnabled then 
        wait(0.3) 
        music:Play() 
    end
end

local musicBtn = Instance.new("TextButton")
musicBtn.Size = UDim2.new(1,0,0,50)
musicBtn.BackgroundColor3 = Color3.fromRGB(0,180,0)
musicBtn.Text = "🎵 Đáy Biển"
musicBtn.TextColor3 = Color3.new(1,1,1)
musicBtn.Font = Enum.Font.GothamSemibold
musicBtn.TextSize = 16
musicBtn.Parent = Scrolling

local musicToggleBtn = Instance.new("TextButton")
musicToggleBtn.Size = UDim2.new(1,0,0,50)
musicToggleBtn.BackgroundColor3 = Color3.fromRGB(0,180,0)
musicToggleBtn.Text = "🎵 Nhạc: BẬT"
musicToggleBtn.TextColor3 = Color3.new(1,1,1)
musicToggleBtn.Font = Enum.Font.GothamSemibold
musicToggleBtn.TextSize = 16
musicToggleBtn.Parent = Scrolling

musicBtn.MouseButton1Click:Connect(function()
    playMusic("117225633780122", "Đáy Biển")
end)

musicToggleBtn.MouseButton1Click:Connect(function()
    musicEnabled = not musicEnabled
    if musicEnabled then 
        musicToggleBtn.Text = "🎵 Nhạc: BẬT" 
        musicToggleBtn.BackgroundColor3 = Color3.fromRGB(0,180,0)
        if currentMusic then currentMusic:Play() end
    else 
        musicToggleBtn.Text = "🎵 Nhạc: TẮT" 
        musicToggleBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
        if currentMusic then currentMusic:Stop() end
    end
end)

-- Tốc độ
local speedValue = 16
local speedBtn = Instance.new("TextButton")
speedBtn.BackgroundColor3 = Color3.fromRGB(0,120,215) 
speedBtn.Text = "🏃 Tốc Độ: "..speedValue
speedBtn.TextColor3 = Color3.new(1,1,1) 
speedBtn.Font = Enum.Font.GothamSemibold 
speedBtn.TextSize = 15 
speedBtn.Parent = Scrolling

speedBtn.MouseButton1Click:Connect(function()
    local input = Instance.new("TextBox") 
    input.Size = UDim2.new(0,200,0,40) 
    input.Position = UDim2.new(0.5,-100,0.4,0)
    input.BackgroundColor3 = Color3.fromRGB(30,30,30) 
    input.TextColor3 = Color3.new(1,1,1) 
    input.Text = tostring(speedValue)
    input.Parent = ScreenGui 
    input:CaptureFocus()
    input.FocusLost:Connect(function()
        local num = tonumber(input.Text) 
        if num then 
            speedValue = num 
            speedBtn.Text = "🏃 Tốc Độ: "..speedValue
            if Humanoid then Humanoid.WalkSpeed = speedValue end 
        end 
        input:Destroy()
    end)
end)

-- Noclip
local noclipEnabled = false 
local noclipConnections = {}
local noclipBtn = Instance.new("TextButton")
noclipBtn.BackgroundColor3 = Color3.fromRGB(70,70,70) 
noclipBtn.Text = "👻 Noclip: TẮT"
noclipBtn.TextColor3 = Color3.new(1,1,1) 
noclipBtn.Font = Enum.Font.GothamSemibold 
noclipBtn.TextSize = 16 
noclipBtn.Parent = Scrolling

noclipBtn.MouseButton1Click:Connect(function()
    noclipEnabled = not noclipEnabled
    if noclipEnabled then
        noclipBtn.BackgroundColor3 = Color3.fromRGB(0,180,0) 
        noclipBtn.Text = "👻 Noclip: BẬT"
        table.insert(noclipConnections, game:GetService("RunService").Stepped:Connect(function()
            if noclipEnabled and Character then
                for _,v in pairs(Character:GetDescendants()) do 
                    if v:IsA("BasePart") then v.CanCollide = false end 
                end
            end
        end))
    else
        noclipBtn.BackgroundColor3 = Color3.fromRGB(70,70,70) 
        noclipBtn.Text = "👻 Noclip: TẮT"
        for _,c in pairs(noclipConnections) do c:Disconnect() end 
        noclipConnections = {}
        if Character then 
            for _,v in pairs(Character:GetDescendants()) do 
                if v:IsA("BasePart") then v.CanCollide = true end 
            end 
        end
    end
end)

-- ESP (Bạn bè xanh - Người lạ đỏ)
local espEnabled = false
local espObjects = {}

local function createESP(plr)
    if plr == LocalPlayer or espObjects[plr] then return end
    local char = plr.Character
    if not char then return end

    local isFriend = LocalPlayer:IsFriendsWith(plr.UserId)

    local highlight = Instance.new("Highlight")
    highlight.Adornee = char
    if isFriend then
        highlight.FillColor = Color3.fromRGB(0, 255, 100)
        highlight.OutlineColor = Color3.fromRGB(255, 215, 0)
    else
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 100, 100)
    end
    highlight.FillTransparency = 0.4
    highlight.OutlineTransparency = 0
    highlight.Parent = char

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = char:FindFirstChild("Head")
    billboard.Size = UDim2.new(0, 200, 0, 60)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = char

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 1, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = (isFriend and "👥 " or "🔴 ") .. plr.Name
    nameLabel.TextColor3 = isFriend and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextScaled = true
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.Parent = billboard

    espObjects[plr] = {highlight, billboard}
end

local espBtn = Instance.new("TextButton")
espBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
espBtn.Text = "🔍 ESP Players: TẮT"
espBtn.TextColor3 = Color3.new(1,1,1)
espBtn.Font = Enum.Font.GothamSemibold
espBtn.TextSize = 15
espBtn.Parent = Scrolling

espBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    if espEnabled then
        espBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
        espBtn.Text = "🔍 ESP Players: BẬT"
        for _, plr in pairs(Players:GetPlayers()) do
            createESP(plr)
        end
    else
        espBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        espBtn.Text = "🔍 ESP Players: TẮT"
        for _, objs in pairs(espObjects) do
            for _, obj in pairs(objs) do obj:Destroy() end
        end
        espObjects = {}
    end
end)

Players.PlayerAdded:Connect(function(plr)
    if espEnabled then
        plr.CharacterAdded:Wait()
        createESP(plr)
    end
end)

-- TP Đến Player
local tpPlayerBtn = Instance.new("TextButton")
tpPlayerBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
tpPlayerBtn.Text = "📍 TP Đến Player"
tpPlayerBtn.TextColor3 = Color3.new(1,1,1)
tpPlayerBtn.Font = Enum.Font.GothamSemibold
tpPlayerBtn.TextSize = 15
tpPlayerBtn.Parent = Scrolling

tpPlayerBtn.MouseButton1Click:Connect(function()
    local input = Instance.new("TextBox")
    input.Size = UDim2.new(0, 250, 0, 40) 
    input.Position = UDim2.new(0.5, -125, 0.4, 0)
    input.BackgroundColor3 = Color3.fromRGB(30,30,30) 
    input.TextColor3 = Color3.new(1,1,1)
    input.PlaceholderText = "Nhập tên (viết tắt ok)"
    input.Parent = ScreenGui 
    input:CaptureFocus()

    input.FocusLost:Connect(function()
        local target = input.Text 
        input:Destroy()
        if target == "" then return end
        target = target:lower()
        for _, plr in pairs(Players:GetPlayers()) do
            if plr.Name:lower():find(target) then
                if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0)
                end
                return
            end
        end
    end)
end)

-- Teleport Locations
local positions = {
    {"Lễ Tân", -110.88, 3.46, 5.48}, {"Phòng 1", -168.07, 3.46, -51.66},
    {"Phòng 2", -118.59, 3.46, -47.92}, {"Phòng 3", -170.58, 3.46, -91.10},
    {"Phòng 4", -121.61, 3.46, -89.02}, {"Phòng 5", -144.64, 3.46, -117.12},
    {"Phòng 6", -166.27, 3.46, 44.08}, {"Phòng 7", -125.39, 3.46, 32.53},
    {"Phòng 8", -144.36, 3.46, 86.38}, {"Nhỏ Mắt & IV", -152.17, 3.46, 61.37},
    {"Bôi & Băng Gạt", -153.73, 3.48, 39.21}, {"Phòng & Ho", -138.02, 3.46, 40.51},
    {"Thuốc & Dược", -137.80, 3.46, 59.95}, {"Mekit & Nhiệt Kế", -152.07, 3.46, 49.64},
}

for _, data in ipairs(positions) do
    local btn = Instance.new("TextButton")
    btn.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
    btn.Text = "📍 " .. data[1]
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.Parent = Scrolling

    btn.MouseButton1Click:Connect(function()
        if HumanoidRootPart then
            HumanoidRootPart.CFrame = CFrame.new(data[2], data[3] + 4, data[4])
        end
    end)
end

Scrolling.CanvasSize = UDim2.new(0, 0, 0, UIGrid.AbsoluteContentSize.Y + 100)

print("✅ Script load xong! (Chỉ còn nhạc Đáy Biển + ESP bạn bè xanh - lạ đỏ)")
playMusic("117225633780122", "Đáy Biển")
