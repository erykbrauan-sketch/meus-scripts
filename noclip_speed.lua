-- NOCLIP + SPEED | Roblox

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local noclip = false
local NORMAL_SPEED = 16
local FAST_SPEED = 60

player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
end)

RunService.Stepped:Connect(function()
    if noclip and character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end

    if input.KeyCode == Enum.KeyCode.N then
        noclip = not noclip
    end

    if input.KeyCode == Enum.KeyCode.M then
        humanoid.WalkSpeed = FAST_SPEED
    end

    if input.KeyCode == Enum.KeyCode.B then
        humanoid.WalkSpeed = NORMAL_SPEED
    end
end)
