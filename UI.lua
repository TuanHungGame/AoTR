local UIS = game:GetService("UserInputService")
local player = game:GetService("Players").LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local cu = playerGui:FindFirstChild("TuanHungUI")
if cu then cu:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TuanHungUI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local TRANG = Color3.new(1, 1, 1)
local DAM = Color3.fromRGB(20, 20, 25)
local NEN = Color3.fromRGB(35, 35, 40)
local CHON = Color3.fromRGB(0, 120, 215)
local ketNoi = {}

local function tao(loai, cha, thuocTinh)
    local o = Instance.new(loai)
    for k, v in pairs(thuocTinh) do o[k] = v end
    o.Parent = cha
    return o
end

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

-- Bảng chính
local bang = tao("Frame", gui, {
    Size = UDim2.new(0.7, 0, 0.75, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = NEN,
    Active = true,
})

local thanh = tao("Frame", bang, {
    Size = UDim2.new(1, 0, 0, 36),
    BackgroundColor3 = DAM,
    BorderSizePixel = 0,
    Active = true,
})
tao("TextLabel", thanh, {
    Size = UDim2.new(1, -80, 1, 0),
    Position = UDim2.new(0, 10, 0, 0),
    BackgroundTransparency = 1,
    Text = "AoTR",
    TextColor3 = TRANG,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
})

local function nutGoc(chu, x)
    return tao("TextButton", thanh, {
        Size = UDim2.new(0, 36, 0, 36),
        Position = UDim2.new(1, x, 0, 0),
        BackgroundTransparency = 1,
        Text = chu,
        TextColor3 = TRANG,
        TextSize = 20,
    })
end
local nutAn = nutGoc("_", -72)
local nutTat = nutGoc("X", -36)

local tron = tao("TextButton", gui, {
    Size = UDim2.new(0, 55, 0, 55),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0, 60, 0.5, 0),
    BackgroundColor3 = DAM,
    Text = "UI",
    TextColor3 = TRANG,
    TextSize = 20,
    Visible = false,
})
tao("UICorner", tron, { CornerRadius = UDim.new(1, 0) })

local function danhSach(cha, thuocTinh, khoangCach)
    local ds = tao("ScrollingFrame", cha, thuocTinh)
    ds.BorderSizePixel = 0
    ds.CanvasSize = UDim2.new()
    ds.AutomaticCanvasSize = Enum.AutomaticSize.Y
    ds.ScrollBarThickness = 4
    tao("UIListLayout", ds, {
        Padding = UDim.new(0, khoangCach),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    return ds
end

-- Cột kênh bên trái (1/6)
local cotKenh = danhSach(bang, {
    Size = UDim2.new(1/6, 0, 1, -36),
    Position = UDim2.new(0, 0, 0, 36),
    BackgroundColor3 = DAM,
}, 4)

local cacKenh = {}

local function taoKenh(ten)
    local trang = danhSach(bang, {
        Size = UDim2.new(5/6, -16, 1, -52),
        Position = UDim2.new(1/6, 8, 0, 44),
        BackgroundTransparency = 1,
        Visible = false,
    }, 8)
    local nutKenh = tao("TextButton", cotKenh, {
        Size = UDim2.new(1, 0, 0, 40),
        Text = ten,
        TextScaled = true,
        TextColor3 = TRANG,
        BackgroundColor3 = NEN,
        BorderSizePixel = 0,
    })
    table.insert(cacKenh, { trang = trang, nut = nutKenh })

    local function chon()
        for _, k in ipairs(cacKenh) do
            k.trang.Visible = (k.trang == trang)
            k.nut.BackgroundColor3 = (k.trang == trang) and CHON or NEN
        end
    end
    nutKenh.Activated:Connect(chon)
    if #cacKenh == 1 then chon() end
    return trang
end

local function taoNut(trang, ten, hanhDong)
    local nut = tao("TextButton", trang, {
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
nutTat.Activated:Connect(function() gui:Destroy() end)
gui.Destroying:Connect(function()
    for _, k in ipairs(ketNoi) do k:Disconnect() end
end)

-- ===== KÊNH VÀ CHỨC NĂNG =====
local kenhChinh = taoKenh("Chính")
local kenhChu = taoKenh("Chữ")

local dangDem = false
taoNut(kenhChinh, "Đếm giây", function(nut)
    if dangDem then return end
    dangDem = true
    local giay = 0
    while gui.Parent do
        nut.Text = "Đã chạy " .. giay .. " giây"
        task.wait(1)
        giay = giay + 1
    end
end)

taoNut(kenhChu, "Chào", function(nut)
    nut.Text = "Xin chào!"
end)

gui.Parent = playerGui
