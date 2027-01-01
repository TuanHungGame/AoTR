local player = game:GetService("Players").LocalPlayer

local gui = Instance.new("ScreenGui")      -- tạo tấm kính
gui.Parent = player:WaitForChild("PlayerGui")

local bang = Instance.new("Frame")         -- tạo bảng
bang.Size = UDim2.new(0, 200, 0, 100)      -- rộng 200, cao 100
bang.Parent = gui                          -- đặt lên tấm kính
bang.AnchorPoint = Vector2.new(0.5, 0.5)    -- lấy tâm bảng làm mốc
bang.Position = UDim2.new(0.5, 0, 0.5, 0)   -- đặt mốc vào giữa màn hình
