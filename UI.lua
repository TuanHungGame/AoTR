local base = "https://raw.githubusercontent.com/TuanHungGame/AoTR/refs/heads/main/"
local player = game:GetService("Players").LocalPlayer

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false

local bang = Instance.new("Frame")
bang.Size = UDim2.new(0, 200, 0, 110)
bang.Position = UDim2.new(0, 20, 0.5, -55)
bang.Parent = gui

local function taoNut(ten, y, file)
    local nut = Instance.new("TextButton")
    nut.Size = UDim2.new(1, -20, 0, 40)
    nut.Position = UDim2.new(0, 10, 0, y)
    nut.Text = ten
    nut.TextScaled = true
    nut.Parent = bang

    nut.Activated:Connect(function()
        loadstring(game:HttpGet(base .. file))()
    end)
end

taoNut("Chào", 10, "chao.lua")
taoNut("Tạm biệt", 60, "tambiet.lua")

gui.Parent = player:WaitForChild("PlayerGui")
