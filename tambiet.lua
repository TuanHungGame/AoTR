local Players = game:GetService("Players")
local player = Players.LocalPlayer or Players:GetPlayers()[1] or Players.PlayerAdded:Wait()

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false

local label = Instance.new("TextLabel")
label.Size = UDim2.new(0, 300, 0, 60)
label.Position = UDim2.new(0.5, -150, 0.35, 0)
label.Text = "Tạm biệt!"
label.TextScaled = true
label.Parent = gui

gui.Parent = player:WaitForChild("PlayerGui")
