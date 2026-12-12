-- TABORADA HUB - INK GAME
-- Safe UI demo for a Roblox Studio project you own.
-- This file creates a draggable black-and-red menu.
-- It does NOT automate or exploit another player's Roblox game.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("TaboradaHub")
if oldGui then
    oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "TaboradaHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(310, 390)
main.Position = UDim2.new(0.5, -155, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(220, 35, 45)
stroke.Thickness = 2
stroke.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = Color3.fromRGB(120, 15, 25)
top.BorderSizePixel = 0
top.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = top

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -55, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "TABORADA HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local hide = Instance.new("TextButton")
hide.Size = UDim2.fromOffset(34, 30)
hide.Position = UDim2.new(1, -42, 0, 9)
hide.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
hide.Text = "—"
hide.TextColor3 = Color3.new(1, 1, 1)
hide.TextSize = 20
hide.Font = Enum.Font.GothamBold
hide.Parent = top
Instance.new("UICorner", hide).CornerRadius = UDim.new(0, 7)

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 28)
subtitle.Position = UDim2.fromOffset(12, 58)
subtitle.BackgroundTransparency = 1
subtitle.Text = "INK GAME  •  FEATURE MENU"
subtitle.TextColor3 = Color3.fromRGB(230, 90, 95)
subtitle.TextSize = 13
subtitle.Font = Enum.Font.GothamBold
subtitle.Parent = main

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -24, 1, -105)
list.Position = UDim2.fromOffset(12, 91)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 4
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local sections = {
    {"RED LIGHT, GREEN LIGHT", "Teleport-to-finish practice placeholder"},
    {"DALGONA", "Dalgona practice placeholder"},
    {"LADDER / QTE", "QTE and climbing practice placeholders"},
    {"HIDE AND SEEK", "Hider / seeker practice placeholders"},
    {"TUG OF WAR", "Pull and QTE practice placeholders"},
    {"REBEL", "Guard practice placeholders"},
    {"GLASS BRIDGE", "Safe / unsafe glass practice placeholders"},
    {"PLAYER", "Local UI settings placeholder"},
    {"MINGLE", "QTE and room practice placeholders"},
    {"SQUID GAME", "Practice mode placeholder"},
    {"SKY SQUID", "Climbing and QTE practice placeholders"},
}

for index, item in ipairs(sections) do
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -4, 0, 54)
    card.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
    card.BorderSizePixel = 0
    card.LayoutOrder = index
    card.Parent = list
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, -16, 0, 23)
    name.Position = UDim2.fromOffset(9, 5)
    name.BackgroundTransparency = 1
    name.Text = item[1]
    name.TextColor3 = Color3.fromRGB(255, 90, 95)
    name.TextSize = 13
    name.Font = Enum.Font.GothamBold
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = card

    local detail = Instance.new("TextLabel")
    detail.Size = UDim2.new(1, -16, 0, 18)
    detail.Position = UDim2.fromOffset(9, 28)
    detail.BackgroundTransparency = 1
    detail.Text = item[2]
    detail.TextColor3 = Color3.fromRGB(190, 190, 195)
    detail.TextSize = 10
    detail.Font = Enum.Font.Gotham
    detail.TextXAlignment = Enum.TextXAlignment.Left
    detail.Parent = card
end

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    list.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 4)
end)

hide.MouseButton1Click:Connect(function()
    main.Visible = false
end)

local reopen = Instance.new("TextButton")
reopen.Name = "ShowHub"
reopen.Size = UDim2.fromOffset(120, 38)
reopen.Position = UDim2.new(0, 14, 0.5, -19)
reopen.BackgroundColor3 = Color3.fromRGB(120, 15, 25)
reopen.Text = "SHOW HUB"
reopen.TextColor3 = Color3.new(1, 1, 1)
reopen.TextSize = 14
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.Parent = gui
Instance.new("UICorner", reopen).CornerRadius = UDim.new(0, 9)

hide.MouseButton1Click:Connect(function()
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

-- Drag the menu using its title bar (mouse or touch).
local dragging = false
local dragStart
local startPosition

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
