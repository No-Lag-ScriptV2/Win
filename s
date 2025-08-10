local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create UI container
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FreezeTradeUI"
screenGui.Parent = playerGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 150, 0, 150)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainFrame.BorderSizePixel = 0
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Parent = screenGui
mainFrame.Active = true
mainFrame.Draggable = true


local corner = Instance.new("UICorner", mainFrame)
corner.CornerRadius = UDim.new(0, 10)

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.Text = "Freeze Trade"
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundTransparency = 1
title.Parent = mainFrame

-- Status Label
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 50)
statusLabel.Position = UDim2.new(0, 10, 0, 50)
statusLabel.Text = "Waiting for player to freeze..."
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 10
statusLabel.TextColor3 = Color3.new(1, 1, 1)
statusLabel.BackgroundTransparency = 1
statusLabel.TextWrapped = true
statusLabel.Parent = mainFrame

-- Freeze Button
local freezeButton = Instance.new("TextButton")
freezeButton.Size = UDim2.new(0, 140, 0, 30)
freezeButton.Position = UDim2.new(0.5, -70, 1, -60)
freezeButton.Text = "Freeze Trade 🍅"
freezeButton.Font = Enum.Font.GothamBold
freezeButton.TextSize = 18
freezeButton.TextColor3 = Color3.new(1, 1, 1)
freezeButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
freezeButton.Parent = mainFrame

local buttonCorner = Instance.new("UICorner", freezeButton)
buttonCorner.CornerRadius = UDim.new(0, 8)

-- Frozen State
local isFrozen = false

freezeButton.MouseButton1Click:Connect(function()
	if isFrozen then return end
	isFrozen = true

	freezeButton.Text = "Frozen 🍅"
	freezeButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
	freezeButton.AutoButtonColor = false
	freezeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
	statusLabel.Text = "You have frozen your trade offer."

	-- Here you would fire a RemoteEvent to tell the server/player you're frozen
	-- Example: game.ReplicatedStorage.TradeFreezeEvent:FireServer()

	-- For demo, simulate other player freezing too after a short delay
	wait(2)
	statusLabel.Text = "Both players have frozen. Confirming trade..."
end)
