-- [[ OKVIP SCRIPT TEMPLATE ]]
-- Creates a basic GUI directly via Luau Code

-- 1. Initialize ScreenGui
local CoreGui = game:GetService("CoreGui")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OkvipHub"
ScreenGui.Parent = CoreGui -- Runs directly within the game's core memory

-- 2. Create Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 250)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30) -- Modern dark theme
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true -- Allows the user to drag the menu around the screen
MainFrame.Parent = ScreenGui

-- Round corners for the Main Frame
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- 3. Title Bar
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Title.Text = "  OKVIP HUB (No Key Needed)"
Title.TextColor3 = Color3.fromRGB(255, 165, 0) -- Vibrant orange color
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

-- 4. Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 40, 0, 40)
CloseButton.Position = UDim2.new(1, -40, 0, 0)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 85, 85)
CloseButton.TextSize = 20
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.Parent = MainFrame

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy() -- Closes and destroys the GUI when clicked
end)

-- 5. Feature Button (Example)
local FeatureButton = Instance.new("TextButton")
FeatureButton.Name = "FeatureButton"
FeatureButton.Size = UDim2.new(0, 200, 0, 50)
FeatureButton.Position = UDim2.new(0.5, -100, 0.5, 0)
FeatureButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
FeatureButton.Text = "Activate Feature"
FeatureButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FeatureButton.TextSize = 16
FeatureButton.Font = Enum.Font.SourceSans

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = FeatureButton
FeatureButton.Parent = MainFrame

-- [[ SCRIPT FEATURES SECTION ]]
-- This is where you write the code for game functionalities (e.g., WalkSpeed Hack)
FeatureButton.MouseButton1Click:Connect(function()
    local player = game.Players.LocalPlayer
    if player and player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = 50 -- Increases walk speed to 50
        print("OKVIP speed feature activated successfully!")
    end
end)
