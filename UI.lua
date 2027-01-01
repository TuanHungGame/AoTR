local UIS = game:GetService("UserInputService")
local player = game:GetService("Players").LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Xoá UI cũ nếu chạy lại
local cu = playerGui:FindFirstChild("TuanHungUI")
if cu then cu:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TuanHungUI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local ketNoi = {}

local function tao(loai, cha, thuocTinh)
    local o = Instance.new(loai)
    for k, v in pairs(thuocTinh) do o[k] = v end
    o.Parent = cha
    return o
end

-- Kéo thả (chuột và cảm ứng)
local function keoDuoc(tayCam, khung, khiCham)
    local ngonTay, diemDau, viTriDau, daKeo
    tayCam.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            ngonTay, diemDau, viTriDau, daKeo = input, input.Position, khung.Position, false
        end
    end)
    table.insert(ketNoi, UIS.InputChanged:Connect(function(input)
        if not ngonTay then return end
        if input == ngonTay or input.UserInputType == Enum.UserInputType.MouseMovement then
            local d = input.Position - diemDau
            if d.Magnitude > 6 then daKeo = true end
            khung.Position = UDim2.new(
                viTriDau.X.Scale, viTriDau.X.Offset + d.X,
                viTriDau.Y.Scale, viTriDau.Y.Offset + d.Y)
        end
    end))
    table.insert(ketNoi, UIS.InputEnded:Connect(function(input)
        if not ngonTay then return end
        if input == ngonTay or input.UserInputType == Enum.UserInputType.MouseButton1 then
            ngonTay = nil
            if khiCham and not daKeo then khiCham() end
        end
    end))
end

-- Bảng chính, nằm giữa màn hình
local bang = tao("Frame", gui, {
    Size = UDim2.new(0, 360, 0, 240),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(35, 35, 40),
    Active = true,
})

-- Thanh tiêu đề để kéo
local thanh = tao("Frame", bang, {
    Size = UDim2.new(1, 0, 0, 36),
    BackgroundColor3 = Color3.fromRGB(20, 20, 25),
    Active = true,
})
tao("TextLabel", thanh, {
    Size = UDim2.new(1, -80, 1, 0),
    Position = UDim2.new(0, 10, 0, 0),
    BackgroundTransparency = 1,
    Text = "AoTR",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
})

local function nutGoc(chu, x)
    return tao("TextButton", thanh, {
        Size = UDim2.new(0, 36, 0, 36),
        Position = UDim2.new(1, x, 0, 0),
        BackgroundTransparency = 1,
        Text = chu,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 20,
    })
end
local nutAn = nutGoc("_", -72)
local nutTat = nutGoc("X", -36)

-- Hình tròn khi ẩn
local tron = tao("TextButton", gui, {
    Size = UDim2.new(0, 55, 0, 55),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0, 60, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(20, 20, 25),
    Text = "UI",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20,
    Visible = false,
})
tao("UICorner", tron, { CornerRadius = UDim.new(1, 0) })

-- Vùng chứa các nút chức năng
local noiDung = tao("ScrollingFrame", bang, {
    Size = UDim2.new(1, -16, 1, -52),
    Position = UDim2.new(0, 8, 0, 44),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
})
tao("UIListLayout", noiDung, { Padding = UDim.new(0, 8) })

local function taoNut(ten, hanhDong)
    local nut = tao("TextButton", noiDung, {
        Size = UDim2.new(1, -8, 0, 40),
        Text = ten,
        TextSize = 18,
    })
    nut.Activated:Connect(function() hanhDong(nut) end)
end

keoDuoc(thanh, bang)
keoDuoc(tron, tron, function()
    tron.Visible = false
    bang.Visible = true
end)

nutAn.Activated:Connect(function()
    bang.Visible = false
    tron.Visible = true
end)

nutTat.Activated:Connect(function()
    gui:Destroy()
end)

gui.Destroying:Connect(function()
    for _, k in ipairs(ketNoi) do k:Disconnect() end
end)

-- NÚT THỬ
local dangDem = false
taoNut("Đếm giây", function(nut)
    if dangDem then return end
    dangDem = true
    local giay = 0
    while gui.Parent do
        nut.Text = "Đã chạy " .. giay .. " giây"
        task.wait(1)
        giay = giay + 1
    end
end)

gui.Parent = playerGui
