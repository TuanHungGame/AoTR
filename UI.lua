local player = game:GetService("Players").LocalPlayer

local gui = Instance.new("ScreenGui")      -- tạo tấm kính
gui.Parent = player:WaitForChild("PlayerGui")
gui.DisplayOrder = 800

local bang = Instance.new("Frame")         -- tạo bảng
bang.Size = UDim2.new(0, 400, 0, 150)      -- rộng tỉ lệ màn hình, rộng pixel, cao tỉ lệ màn hình, cao pixel
bang.Parent = gui                          -- đặt lên tấm kính
bang.AnchorPoint = Vector2.new(0.5, 0.5)    -- lấy tâm bảng làm mốc
bang.Position = UDim2.new(0.5, 0, 0.5, 0)   -- đặt mốc vào giữa màn hình
bang.BackgroundTransparency = 0.6    -- độ trong suốt của bảng
