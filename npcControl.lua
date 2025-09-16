local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- NPC que você quer controlar
local npc = workspace:WaitForChild("NPC")
local humanoid = npc:WaitForChild("Humanoid")
local hrp = npc:WaitForChild("HumanoidRootPart")

-- Ativar "possessão"
local camera = workspace.CurrentCamera
camera.CameraSubject = humanoid -- câmera segue o NPC

-- Função para mover NPC com WASD
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.KeyCode == Enum.KeyCode.W then
		humanoid:Move(Vector3.new(0,0,-1), false)
	elseif input.KeyCode == Enum.KeyCode.S then
		humanoid:Move(Vector3.new(0,0,1), false)
	elseif input.KeyCode == Enum.KeyCode.A then
		humanoid:Move(Vector3.new(-1,0,0), false)
	elseif input.KeyCode == Enum.KeyCode.D then
		humanoid:Move(Vector3.new(1,0,0), false)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.W or input.KeyCode == Enum.KeyCode.S 
	or input.KeyCode == Enum.KeyCode.A or input.KeyCode == Enum.KeyCode.D then
		humanoid:Move(Vector3.new(0,0,0), false) -- parar movimento
	end
end)
for _, part in pairs(player.Character:GetDescendants()) do
	if part:IsA("BasePart") then
		part.Transparency = 1
		part.CanCollide = false
	end
end
