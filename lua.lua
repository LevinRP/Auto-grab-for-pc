local Players = game:GetService("Players")

-- GUI erstellen wenn Spieler joint
Players.PlayerAdded:Connect(function(player)

	local gui = Instance.new("ScreenGui")
	gui.Name = "NexusGUI"
	gui.ResetOnSpawn = false

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0,300,0,120)
	frame.Position = UDim2.new(0.5,-150,0.1,0)
	frame.BackgroundColor3 = Color3.fromRGB(120,0,200)
	frame.Parent = gui

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1,0,0,40)
	title.BackgroundTransparency = 1
	title.Text = "NEXUS"
	title.TextScaled = true
	title.Font = Enum.Font.GothamBold
	title.TextColor3 = Color3.fromRGB(255,255,255)
	title.Parent = frame

	local info = Instance.new("TextLabel")
	info.Size = UDim2.new(1,0,0,30)
	info.Position = UDim2.new(0,0,0.5,-15)
	info.BackgroundTransparency = 1
	info.Text = "Click pets to collect!"
	info.TextScaled = true
	info.Font = Enum.Font.Gotham
	info.TextColor3 = Color3.fromRGB(255,255,255)
	info.Parent = frame

	gui.Parent = player:WaitForChild("PlayerGui")

end)


-- Pet Collect System
local petsFolder = workspace:WaitForChild("Pets")

for _, pet in pairs(petsFolder:GetChildren()) do

	local clickDetector = Instance.new("ClickDetector")
	clickDetector.Parent = pet
	clickDetector.MaxActivationDistance = 15

	clickDetector.MouseClick:Connect(function(player)

		print(player.Name.." collected "..pet.Name)

		pet:Destroy()

	end)

end