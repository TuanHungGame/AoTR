local player = game:GetService("Players").LocalPlayer

local gui = Instance.new("ScreenGui")      -- tạo tấm kính
gui.Parent = player:WaitForChild("PlayerGui")
gui.DisplayOrder = 800

local bang = Instance.new("Frame")         -- tạo bảng
bang.Size = UDim2.new(0, 400, 0, 150)      -- rộng tỉ lệ màn hình, rộng pixel, cao tỉ lệ màn hình, cao pixel
bang.Parent = gui                          -- đặt lên tấm kính
bang.AnchorPoint = Vector2.new(0.5, 0.5)    -- lấy tâm bảng làm mốc
bang.Position = UDim2.new(0.5, 0, 0.5, 0)   -- đặt mốc vào giữa màn hình
bang.BackgroundTransparency = 0.5    -- độ trong suốt của bảng

local ten = Instance.new("TextLabel")
ten.Size = UDim2.new(1, 0, 0, 30)   -- rộng bằng bảng, cao 30
ten.Text = "AoTR"                   -- chữ hiển thị
ten.TextSize = 18                   -- cỡ chữ
ten.Parent = bang                   -- cha là bảng
ten.BackgroundColor3 = Color3.fromRGB(0, 0, 120)    -- màu nền
ten.TextColor3 = Color3.fromRGB(255, 255, 255)        -- màu chữ
