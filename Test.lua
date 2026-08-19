-- God Mode + NoClip (your own Roblox game)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local function setupCharacter(character)
    local humanoid = character:WaitForChild("Humanoid")

    -- God Mode
    humanoid.MaxHealth = math.huge
    humanoid.Health = math.huge

    -- NoClip
    RunService.Stepped:Connect(function()
        if character.Parent then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end)
end

if player.Character then
    setupCharacter(player.Character)
end

player.CharacterAdded:Connect(setupCharacter)
