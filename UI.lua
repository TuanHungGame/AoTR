
--------------------
-- Tạo UI
--------------------
local player = game:GetService("Players").LocalPlayer

local gui = Instance.new("ScreenGui")      -- tạo tấm kính
gui.Parent = player:WaitForChild("PlayerGui")
gui.DisplayOrder = 800

--------------------
-- Xoá UI Cũ
--------------------
local ketNoi = {}      -- danh sách các sự kiện cần ngắt

gui.Destroying:Connect(function()
    for _, k in ipairs(ketNoi) do
        k:Disconnect()
    end
end)

local cu = gui.Parent:FindFirstChild("TuanHungUI")   -- tìm bảng cũ
if cu then cu:Destroy() end                          -- xoá nó
gui.Name = "TuanHungUI"                              -- đặt tên cho bảng mới

--------------------
-- Bảng UI
--------------------
local bang = Instance.new("Frame")         -- tạo bảng
bang.Size = UDim2.new(0, 400, 0, 250)      -- rộng tỉ lệ màn hình, rộng pixel, cao tỉ lệ màn hình, cao pixel
bang.Parent = gui                          -- đặt lên tấm kính
bang.AnchorPoint = Vector2.new(0.5, 0.5)    -- lấy tâm bảng làm mốc
bang.Position = UDim2.new(0.5, -20, 0.5, 0)   -- đặt mốc vào giữa màn hình
bang.BackgroundTransparency = 0.5    -- độ trong suốt của bảng

--------------------
-- Tên UI
--------------------
local ten = Instance.new("TextLabel")
ten.Size = UDim2.new(1, 0, 0, 20)   -- rộng bằng bảng, cao 30
ten.Text = "AoTR"                   -- chữ hiển thị
ten.TextSize = 12                   -- cỡ chữ
ten.Parent = bang                   -- cha là bảng
ten.BackgroundColor3 = Color3.fromRGB(0, 180, 180)    -- màu nền
ten.TextColor3 = Color3.fromRGB(255, 255, 255)        -- màu chữ
ten.TextXAlignment = Enum.TextXAlignment.Center   -- giữa theo chiều ngang
ten.TextYAlignment = Enum.TextYAlignment.Center   -- giữa theo chiều dọc

local le = Instance.new(UIPadding)
le.PaddingLeft = UDim.new(0, 20)
le.Parent = ten
--------------------
-- Nút X Đóng UI
--------------------
local nutX = Instance.new("TextButton")
nutX.Size = UDim2.new(0, 30, 0, 30)
nutX.Position = UDim2.new(1, -30, 0, 0)   -- góc trên bên phải
nutX.Text = "×"
nutX.TextSize = 24
nutX.Parent = ten

nutX.Activated:Connect(function()
    gui:Destroy()
end)

--------------------
-- Cảm Ứng
--------------------
local UIS = game:GetService("UserInputService")
local ngon, diemDau, viTriDau
ten.Active = true

 -- 1. Chạm vào thanh tên: ghi nhớ
ten.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        ngon = input
        diemDau = input.Position
        viTriDau = bang.Position
    end
end)

 -- 2. Đang kéo: dời bảng
table.insert(ketNoi, UIS.InputChanged:Connect(function(input)
    if ngon and (input == ngon or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = input.Position - diemDau
        bang.Position = UDim2.new(
            viTriDau.X.Scale, viTriDau.X.Offset + d.X,
            viTriDau.Y.Scale, viTriDau.Y.Offset + d.Y)
    end
end))

 -- 3. Nhấc tay: dừng
table.insert(ketNoi, UIS.InputEnded:Connect(function(input)
    if input == ngon or input.UserInputType == Enum.UserInputType.MouseButton1 then
        ngon = nil
    end
end))
