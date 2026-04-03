local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local espEnabled = false

local function addESP(character)
	if not character then return end
	if character:FindFirstChild("ESP_Highlight") then return end

	local highlight = Instance.new("Highlight")
	highlight.Name = "ESP_Highlight"
	highlight.FillColor = Color3.fromRGB(255, 255, 255)
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	highlight.FillTransparency = 1
	highlight.OutlineTransparency = 0
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = character
end

local function removeESP(character)
	if not character then return end
	local h = character:FindFirstChild("ESP_Highlight")
	if h then
		h:Destroy()
	end
end

local function applyESP()
	for _, player in pairs(Players:GetPlayers()) do
		if player.Character then
			addESP(player.Character)
		end
	end
end

local function clearESP()
	for _, player in pairs(Players:GetPlayers()) do
		if player.Character then
			removeESP(player.Character)
		end
	end
end

UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.U then
		espEnabled = not espEnabled

		if espEnabled then
			applyESP()
		else
			clearESP()
		end
	end
end)

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(char)
		task.wait(0.5)
		if espEnabled then
			addESP(char)
		end
	end)
end)

for _, player in pairs(Players:GetPlayers()) do
	player.CharacterAdded:Connect(function(char)
		task.wait(0.5)
		if espEnabled then
			addESP(char)
		end
	end)
end
