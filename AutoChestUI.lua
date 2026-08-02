--[[
    Auto Chest UI (visual only)
    -------------------------------------------------
    This script only builds the interface shown in the reference image:
      - Dark panel with title "Auto Chest | blox fruit"
      - Character preview box (left) placeholder
      - Dot indicator strip (right) placeholder
      - 3 toggle rows: Auto Chest / Auto Chest (Tp) / Not Kick
      - X button to close/destroy the UI

    All toggle callbacks are left EMPTY on purpose.
    Plug your own logic into the `OnToggle` functions below.
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- ===================== ROOT =====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AutoChestUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = player:WaitForChild("PlayerGui")

-- ===================== MAIN PANEL =====================
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 860, 0, 500)
Main.Position = UDim2.new(0.5, -430, 0.5, -250)
Main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Main.BackgroundTransparency = 0.12
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = Main

-- Scale the entire panel down to 60% of its original size
local MainScale = Instance.new("UIScale")
MainScale.Scale = 0.6
MainScale.Parent = Main

-- ===================== TITLE =====================
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 30, 0, 20)
Title.Size = UDim2.new(0, 500, 0, 32)
Title.Font = Enum.Font.GothamBold
Title.Text = "Auto Chest"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 24
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

local SubTitle = Instance.new("TextLabel")
SubTitle.Name = "SubTitle"
SubTitle.BackgroundTransparency = 1
SubTitle.Position = UDim2.new(0, 175, 0, 24)
SubTitle.Size = UDim2.new(0, 200, 0, 24)
SubTitle.Font = Enum.Font.Gotham
SubTitle.Text = "| blox fruit"
SubTitle.TextColor3 = Color3.fromRGB(190, 190, 190)
SubTitle.TextSize = 16
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = Main

-- Divider line
local Divider = Instance.new("Frame")
Divider.Name = "Divider"
Divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Divider.BackgroundTransparency = 0.4
Divider.BorderSizePixel = 0
Divider.Position = UDim2.new(0, 30, 0, 62)
Divider.Size = UDim2.new(0, 555, 0, 2)
Divider.Parent = Main

-- ===================== CLOSE BUTTON (X) =====================
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.BackgroundTransparency = 1
CloseButton.Position = UDim2.new(1, -50, 0, 16)
CloseButton.Size = UDim2.new(0, 34, 0, 34)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(160, 160, 160)
CloseButton.TextSize = 22
CloseButton.Parent = Main

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ===================== LEFT PREVIEW BOX =====================
local PreviewBox = Instance.new("Frame")
PreviewBox.Name = "PreviewBox"
PreviewBox.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
PreviewBox.BackgroundTransparency = 0.15
PreviewBox.Position = UDim2.new(0, 30, 0, 95)
PreviewBox.Size = UDim2.new(0, 350, 0, 330)
PreviewBox.Parent = Main

local PreviewCorner = Instance.new("UICorner")
PreviewCorner.CornerRadius = UDim.new(0, 10)
PreviewCorner.Parent = PreviewBox

-- ===================== RIGHT DOT INDICATOR BOX =====================
local DotBox = Instance.new("Frame")
DotBox.Name = "DotBox"
DotBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
DotBox.BackgroundTransparency = 0.2
DotBox.Position = UDim2.new(0, 605, 0, 95)
DotBox.Size = UDim2.new(0, 225, 0, 90)
DotBox.Parent = Main

local DotCorner = Instance.new("UICorner")
DotCorner.CornerRadius = UDim.new(0, 8)
DotCorner.Parent = DotBox

local DotLayout = Instance.new("UIListLayout")
DotLayout.FillDirection = Enum.FillDirection.Horizontal
DotLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
DotLayout.VerticalAlignment = Enum.VerticalAlignment.Center
DotLayout.Padding = UDim.new(0, 10)
DotLayout.Parent = DotBox

for i = 1, 5 do
    local Dot = Instance.new("Frame")
    Dot.Name = "Dot" .. i
    Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Dot.Size = UDim2.new(0, 10, 0, 10)
    Dot.Parent = DotBox

    local DotUICorner = Instance.new("UICorner")
    DotUICorner.CornerRadius = UDim.new(1, 0)
    DotUICorner.Parent = Dot
end

-- ===================== TOGGLE ROW FACTORY =====================
-- Creates one row: [BackgroundBar] [Label] .......... [Toggle Switch]
local function CreateToggleRow(labelText, yPos, defaultState, onToggle)
    local Row = Instance.new("Frame")
    Row.Name = labelText .. "Row"
    Row.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Row.BackgroundTransparency = 0.1
    Row.Position = UDim2.new(0, 605, 0, yPos)
    Row.Size = UDim2.new(0, 225, 0, 58)
    Row.Parent = Main

    local RowCorner = Instance.new("UICorner")
    RowCorner.CornerRadius = UDim.new(0, 8)
    RowCorner.Parent = Row

    local Label = Instance.new("TextLabel")
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 16, 0, 0)
    Label.Size = UDim2.new(0, 140, 1, 0)
    Label.Font = Enum.Font.GothamBold
    Label.Text = labelText
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 18
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    -- Toggle switch background pill
    local ToggleBG = Instance.new("TextButton")
    ToggleBG.Name = "ToggleButton"
    ToggleBG.Text = ""
    ToggleBG.AutoButtonColor = false
    ToggleBG.BackgroundColor3 = defaultState
        and Color3.fromRGB(70, 190, 90)
        or Color3.fromRGB(90, 90, 90)
    ToggleBG.Position = UDim2.new(1, -70, 0.5, -14)
    ToggleBG.Size = UDim2.new(0, 55, 0, 28)
    ToggleBG.Parent = Row

    local ToggleBGCorner = Instance.new("UICorner")
    ToggleBGCorner.CornerRadius = UDim.new(1, 0)
    ToggleBGCorner.Parent = ToggleBG

    local Knob = Instance.new("Frame")
    Knob.Name = "Knob"
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.Position = defaultState and UDim2.new(1, -26, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
    Knob.Size = UDim2.new(0, 22, 0, 22)
    Knob.Parent = ToggleBG

    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(1, 0)
    KnobCorner.Parent = Knob

    -- State + click handling
    local state = defaultState

    local function render()
        local goalColor = state and Color3.fromRGB(70, 190, 90) or Color3.fromRGB(90, 90, 90)
        local goalPos = state and UDim2.new(1, -26, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
        ToggleBG.BackgroundColor3 = goalColor
        Knob.Position = goalPos
    end

    ToggleBG.MouseButton1Click:Connect(function()
        state = not state
        render()
        if onToggle then
            onToggle(state) -- <-- YOUR LOGIC GOES HERE (via the callback passed in)
        end
    end)

    return Row
end

-- ===================== BUILD THE 3 ROWS =====================
-- Empty callbacks: fill these in with your own functionality.

CreateToggleRow("Auto Chest", 95, false, function(isOn)
    -- OnToggle: Auto Chest
    -- TODO: plug in your logic here
end)

CreateToggleRow("Auto Chest (Tp)", 175, true, function(isOn)
    -- OnToggle: Auto Chest (Tp)
    -- TODO: plug in your logic here
end)

CreateToggleRow("Not Kick", 255, true, function(isOn)
    -- OnToggle: Not Kick
    -- TODO: plug in your logic here
end)

-- ===================== WATERMARK =====================
local Watermark = Instance.new("TextLabel")
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(1, -220, 1, -55)
Watermark.Size = UDim2.new(0, 200, 0, 35)
Watermark.Font = Enum.Font.GothamBold
Watermark.Text = "Roynigh"
Watermark.TextColor3 = Color3.fromRGB(255, 255, 255)
Watermark.TextSize = 26
Watermark.TextXAlignment = Enum.TextXAlignment.Right
Watermark.Parent = Main
