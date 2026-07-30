-- Desso's Visuals v2.0 (Delta Injector)
-- Стиль: Minecraft Cheat Client (Delta X / Pulse / Nursultan / Releon)
-- Для Murder Mystery 2 (Roblox)
-- Особенности: плоский UI, неон, анимации, RGB-тоггл, сворачивание

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- === НАСТРОЙКИ ===
local MenuVisible = true
local RGBEnabled = false   -- по умолчанию выключен (вкл через меню)
local RainbowSpeed = 1.5

-- === RGB ФУНКЦИЯ ===
local function Rainbow(offset)
    if not RGBEnabled then return Color3.fromRGB(255, 255, 255) end
    local t = tick() * RainbowSpeed + offset
    return Color3.fromHSV((t % 1), 1, 1)
end

-- === ГЛАВНОЕ МЕНЮ (СТИЛЬ PULSE VISUAL) ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.Name = "DessoGUI"

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
-- Закругление (как в Nursultan)
local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = MainFrame

-- Обводка (как в Delta X)
local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(80, 80, 255)
Stroke.Thickness = 1.5
Stroke.Transparency = 0.5
Stroke.Parent = MainFrame

-- === ВЕРХНЯЯ ПАНЕЛЬ (ЗАГОЛОВОК) ===
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 32)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
TitleBar.BackgroundTransparency = 0.2
TitleBar.Parent = MainFrame
local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -35, 1, 0)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Desso's Visuals"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Parent = TitleBar

-- Кнопка "свернуть" (как в Releon)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 26, 0, 26)
ToggleButton.Position = UDim2.new(1, -32, 0, 3)
ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
ToggleButton.Text = "➖"
ToggleButton.TextColor3 = Color3.fromRGB(200, 200, 255)
ToggleButton.TextSize = 18
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Parent = TitleBar
local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleButton

-- Контентная область
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -10, 1, -40)
ContentFrame.Position = UDim2.new(0, 5, 0, 36)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- === ПЕРЕКЛЮЧАТЕЛЬ RGB ===
local RGBToggle = Instance.new("TextButton")
RGBToggle.Size = UDim2.new(0, 140, 0, 30)
RGBToggle.Position = UDim2.new(0.5, -70, 0, 10)
RGBToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
RGBToggle.Text = "🌈 RGB: OFF"
RGBToggle.TextColor3 = Color3.fromRGB(220, 220, 255)
RGBToggle.TextSize = 14
RGBToggle.Font = Enum.Font.GothamBold
RGBToggle.Parent = ContentFrame
local RGBToggleCorner = Instance.new("UICorner")
RGBToggleCorner.CornerRadius = UDim.new(0, 6)
RGBToggleCorner.Parent = RGBToggle

RGBToggle.MouseButton1Click:Connect(function()
    RGBEnabled = not RGBEnabled
    RGBToggle.Text = RGBEnabled and "🌈 RGB: ON" or "🌈 RGB: OFF"
    RGBToggle.BackgroundColor3 = RGBEnabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(40, 40, 60)
end)

-- === 1. CHINESE HAT (НЕОН, АНИМАЦИЯ ВРАЩЕНИЯ, FLAT STYLE) ===
local Hat = Instance.new("Part")
Hat.Name = "ChineseHat"
Hat.Size = Vector3.new(2.2, 0.4, 2.2)
Hat.Shape = Enum.PartType.Cylinder
Hat.Material = Enum.Material.Neon
Hat.CanCollide = false
Hat.Anchored = false
Hat.Parent = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

-- Анимация: вращение + парение
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        Hat.Position = char.HumanoidRootPart.Position + Vector3.new(0, 3.8, 0)
        Hat.Orientation = Vector3.new(0, Hat.Orientation.Y + 2.5, 0)
        Hat.Color = Rainbow(0)
    end
end)

-- === 2. КРЫЛЬЯ (6 ПАРТОВ, АНИМИРОВАННЫЙ ВЗМАХ) ===
local Wings = {}
local WingAngles = {0, 0.5, 1, 1.5, 2, 2.5}
for i = 1, 6 do
    local wing = Instance.new("Part")
    wing.Size = Vector3.new(0.3, 2.2, 0.3)
    wing.Material = Enum.Material.Neon
    wing.CanCollide = false
    wing.Anchored = false
    wing.Parent = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    table.insert(Wings, wing)
end

-- Анимация крыльев (взмах + RGB)
local WingTime = 0
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    WingTime = WingTime + 0.05
    local flap = math.sin(WingTime) * 0.8

    for i, wing in ipairs(Wings) do
        local side = (i % 2 == 0) and 1 or -1
        local angle = WingAngles[i] or 0
        local offset = Vector3.new(side * (1.5 + math.abs(flap)*0.3), flap * 0.6 + 0.5, angle * 0.3)
        wing.Position = root.Position + offset
        wing.Color = Rainbow(angle)
    end
end)

-- === 3. ПЛАЩ (ЧЕЙН-ПАРТЫ С АНИМАЦИЕЙ ВОЛНЫ) ===
local Cloak = {}
for i = 1, 8 do
    local part = Instance.new("Part")
    part.Size = Vector3.new(0.3, 0.3, 0.3)
    part.Material = Enum.Material.Neon
    part.CanCollide = false
    part.Anchored = false
    part.Parent = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    table.insert(Cloak, part)
end

-- Анимация плаща (волна)
local CloakTime = 0
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    CloakTime = CloakTime + 0.04

    for i, part in ipairs(Cloak) do
        local wave = math.sin(CloakTime + i * 1.2) * 0.6
        local pos = root.Position + Vector3.new(-0.4 * i + 0.3, -0.3 * i + 0.2, wave * 0.5)
        part.Position = pos
        part.Color = Rainbow(i * 0.3)
    end
end)

-- === ДОПОЛНИТЕЛЬНО: ГЛОУ НА РУКИ (как в Releon) ===
local GlowParts = {}
for i = 1, 4 do
    local g = Instance.new("Part")
    g.Size = Vector3.new(0.2, 0.8, 0.2)
    g.Material = Enum.Material.Neon
    g.CanCollide = false
    g.Anchored = false
    g.Parent = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    table.insert(GlowParts, g)
end

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    for i, g in ipairs(GlowParts) do
        local offset = Vector3.new(0.8 * (i % 2 == 0 and 1 or -1), 0.5 + i*0.1, 0)
        g.Position = root.Position + offset
        g.Color = Rainbow(i * 0.5)
    end
end)

-- === СВОРАЧИВАНИЕ МЕНЮ ===
ToggleButton.MouseButton1Click:Connect(function()
    Collapsed = not Collapsed
    if Collapsed then
        ContentFrame.Visible = false
        MainFrame:TweenSize(UDim2.new(0, 320, 0, 32), "Out", "Quad", 0.2, true)
        ToggleButton.Text = "➕"
    else
        ContentFrame.Visible = true
        MainFrame:TweenSize(UDim2.new(0, 320, 0, 420), "Out", "Quad", 0.2, true)
        ToggleButton.Text = "➖"
    end
end)

-- === ПЕРЕМЕЩЕНИЕ МЕНЮ (DRAG) ===
local Dragging = false
local DragInput, DragStart, StartPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
        DragStart = input.Position
        StartPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                Dragging = false
            end
        end)
    end
end)

TitleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and Dragging then
        local delta = input.Position - DragStart
        MainFrame.Position = UDim2.new(
            StartPos.X.Scale,
            StartPos.X.Offset + delta.X,
            StartPos.Y.Scale,
            StartPos.Y.Offset + delta.Y
        )
    end
end)

print("✅ Desso's Visuals v2.0 загружен! Стиль: Delta X / Pulse / Nursultan / Releon")
