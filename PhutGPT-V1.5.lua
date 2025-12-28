--[[
    PHUTGPT 1.5 - AI ASSISTANT FOR ROBLOX
    Theme: Aurora Borealis (Cực Quang)
    Created by: Gemini (Theo yêu cầu của bạn)
]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- 1. TẠO SCREEN GUI (Lớp bảo vệ để không bị game xóa)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PhutGPT_1.5_UI"
pcall(function()
    ScreenGui.Parent = CoreGui
end)
if not ScreenGui.Parent then ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui") end

-- MÀU CỰC QUANG (Aurora Palette)
local Colors = {
    Background = Color3.fromRGB(20, 20, 35), -- Tím đen
    Text = Color3.fromRGB(240, 240, 255),
    Aurora1 = Color3.fromRGB(0, 255, 170), -- Xanh ngọc
    Aurora2 = Color3.fromRGB(130, 0, 255), -- Tím neon
    Aurora3 = Color3.fromRGB(0, 150, 255)  -- Xanh dương
}

-- 2. KHUNG CHÍNH (Main Frame)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 500, 0, 350)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -175)
MainFrame.BackgroundColor3 = Colors.Background
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
MainFrame.ClipsDescendants = true

-- Bo tròn góc (Rounded Corners)
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- Hiệu ứng viền Cực Quang (Gradient Stroke)
local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 3
UIStroke.Parent = MainFrame
local StrokeGradient = Instance.new("UIGradient")
StrokeGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Colors.Aurora1),
    ColorSequenceKeypoint.new(0.5, Colors.Aurora2),
    ColorSequenceKeypoint.new(1, Colors.Aurora3)
}
StrokeGradient.Rotation = 45
StrokeGradient.Parent = UIStroke

-- Animation cho viền cực quang
spawn(function()
    while true do
        local tweenInfo = TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
        local tween = TweenService:Create(StrokeGradient, tweenInfo, {Rotation = StrokeGradient.Rotation + 180})
        tween:Play()
        tween.Completed:Wait()
    end
end)

-- 3. TIÊU ĐỀ (Header)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -40, 0, 40)
TitleLabel.Position = UDim2.new(0, 20, 0, 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "✨ PhutGPT 1.5"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 24
TitleLabel.TextColor3 = Colors.Text
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

-- Nút đóng/mở (Minimize Button)
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -40, 0, 10)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.new(1,1,1)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 20
MinimizeBtn.Parent = MainFrame

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 8)
MinCorner.Parent = MinimizeBtn

-- 4. KHUNG CHAT (Chat Scrolling Frame)
local ChatList = Instance.new("ScrollingFrame")
ChatList.Size = UDim2.new(1, -40, 1, -110)
ChatList.Position = UDim2.new(0, 20, 0, 60)
ChatList.BackgroundTransparency = 1
ChatList.BorderSizePixel = 0
ChatList.ScrollBarThickness = 4
ChatList.AutomaticCanvasSize = Enum.AutomaticSize.Y
ChatList.CanvasSize = UDim2.new(0,0,0,0)
ChatList.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ChatList

-- 5. KHUNG NHẬP LIỆU (Input Bar)
local InputBox = Instance.new("TextBox")
InputBox.Size = UDim2.new(0.8, -10, 0, 40)
InputBox.Position = UDim2.new(0, 20, 1, -50)
InputBox.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
InputBox.Text = ""
InputBox.PlaceholderText = "Nhập lệnh (VD: tạo script bay)..."
InputBox.TextColor3 = Colors.Text
InputBox.Font = Enum.Font.Gotham
InputBox.TextSize = 14
InputBox.TextXAlignment = Enum.TextXAlignment.Left
InputBox.Parent = MainFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 10)
InputCorner.Parent = InputBox

local InputPadding = Instance.new("UIPadding")
InputPadding.PaddingLeft = UDim.new(0, 10)
InputPadding.Parent = InputBox

-- NÚT GỬI (Send Button)
local SendBtn = Instance.new("TextButton")
SendBtn.Size = UDim2.new(0.2, -10, 0, 40)
SendBtn.Position = UDim2.new(0.8, 10, 1, -50)
SendBtn.BackgroundColor3 = Colors.Aurora2
SendBtn.Text = "Gửi"
SendBtn.TextColor3 = Color3.new(1,1,1)
SendBtn.Font = Enum.Font.GothamBold
SendBtn.TextSize = 14
SendBtn.Parent = MainFrame

local SendCorner = Instance.new("UICorner")
SendCorner.CornerRadius = UDim.new(0, 10)
SendCorner.Parent = SendBtn

-- Gradient cho nút gửi
local BtnGradient = Instance.new("UIGradient")
BtnGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Colors.Aurora2),
    ColorSequenceKeypoint.new(1, Colors.Aurora3)
}
BtnGradient.Parent = SendBtn

-- 6. NÚT MỞ LẠI (Open Button - Icon)
local OpenBtn = Instance.new("TextButton")
OpenBtn.Name = "OpenButton"
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 20, 0.5, 0)
OpenBtn.BackgroundColor3 = Colors.Background
OpenBtn.Text = "AI"
OpenBtn.TextColor3 = Colors.Aurora1
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 20
OpenBtn.Visible = false -- Ban đầu ẩn
OpenBtn.Parent = ScreenGui

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(1, 0) -- Hình tròn
OpenCorner.Parent = OpenBtn

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Color = Colors.Aurora1
OpenStroke.Thickness = 2
OpenStroke.Parent = OpenBtn

-- ---------------------------------------------------------
-- LOGIC XỬ LÝ (THE BRAIN)
-- ---------------------------------------------------------

-- Kéo thả bảng (Draggable)
local dragging, dragInput, dragStart, startPos
local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragging then update(input) end
    end
end)

-- Chức năng đóng/mở
MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    OpenBtn.Visible = false
    MainFrame.Visible = true
end)

-- Hàm tạo tin nhắn Chat
local function createMessage(text, isUser)
    local Label = Instance.new("TextLabel")
    Label.Text = text
    Label.TextColor3 = isUser and Color3.fromRGB(200, 200, 200) or Colors.Aurora1
    Label.BackgroundTransparency = 0.8
    Label.BackgroundColor3 = isUser and Color3.fromRGB(0,0,0) or Color3.fromRGB(40, 20, 60)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 14
    Label.TextWrapped = true
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Tính toán kích thước tự động
    Label.Size = UDim2.new(1, 0, 0, 0) -- Chiều cao sẽ set sau
    Label.Parent = ChatList
    
    -- Tự động chỉnh chiều cao
    local TextSize = game:GetService("TextService"):GetTextSize(text, 14, Enum.Font.Gotham, Vector2.new(ChatList.AbsoluteSize.X - 20, 10000))
    Label.Size = UDim2.new(1, 0, 0, TextSize.Y + 20)
    
    local Pad = Instance.new("UIPadding")
    Pad.PaddingLeft = UDim.new(0,10)
    Pad.PaddingRight = UDim.new(0,10)
    Pad.PaddingTop = UDim.new(0,10)
    Pad.PaddingBottom = UDim.new(0,10)
    Pad.Parent = Label
    
    local LC = Instance.new("UICorner")
    LC.CornerRadius = UDim.new(0, 8)
    LC.Parent = Label
    
    ChatList.CanvasPosition = Vector2.new(0, 9999) -- Auto scroll xuống dưới
end

-- DATABASE CÁC SCRIPT (GIẢ LẬP AI)
local function generateCode(request)
    local req = string.lower(request)
    
    -- Logic nhận diện từ khóa đơn giản
    if string.find(req, "fly") or string.find(req, "bay") then
        return [[
-- PhutGPT: Script Bay
loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
print("Đã kích hoạt Infinite Yield (có Fly)!")
]]
    elseif string.find(req, "speed") or string.find(req, "tốc độ") or string.find(req, "nhanh") then
        return [[
-- PhutGPT: Script Tốc độ
game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
print("Đã chỉnh tốc độ lên 100")
]]
    elseif string.find(req, "jump") or string.find(req, "nhảy") then
        return [[
-- PhutGPT: Script Nhảy cao
game.Players.LocalPlayer.Character.Humanoid.JumpPower = 100
print("Đã chỉnh nhảy cao lên 100")
]]
    elseif string.find(req, "esp") or string.find(req, "nhìn xuyên") then
         return [[
-- PhutGPT: ESP Đơn giản
for _,p in pairs(game.Players:GetPlayers()) do
    if p ~= game.Players.LocalPlayer and p.Character then
        local h = Instance.new("Highlight", p.Character)
        h.FillColor = Color3.fromRGB(255,0,0)
    end
end
]]
    else
        return [[
-- PhutGPT: Không hiểu lệnh cụ thể, tạo script mẫu:
print("Xin chào! Tôi là PhutGPT 1.5. Lệnh của bạn là: ]] .. request .. [[")
warn("Vui lòng nhập: fly, speed, jump, hoặc esp")
]]
    end
end

-- Xử lý khi bấm Gửi
local function handleChat()
    local text = InputBox.Text
    if text == "" then return end
    
    -- 1. Hiện tin nhắn người dùng
    createMessage("Bạn: " .. text, true)
    InputBox.Text = ""
    
    -- 2. Giả vờ AI đang suy nghĩ (delay)
    wait(0.5)
    createMessage("PhutGPT: Đang phân tích...", false)
    wait(1)
    
    -- 3. Tạo code và chạy
    local code = generateCode(text)
    createMessage("PhutGPT: Đã tạo script xong! Đang thực thi...", false)
    
    -- Thực thi Code (Loadstring)
    local success, err = pcall(function()
        loadstring(code)()
    end)
    
    if success then
        createMessage(">> Code Output:\n" .. code, false)
    else
        createMessage("Lỗi thực thi: Executor của bạn không hỗ trợ loadstring hoặc code lỗi.", false)
    end
end

SendBtn.MouseButton1Click:Connect(handleChat)
InputBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then handleChat() end
end)

-- Lời chào đầu tiên
createMessage("PhutGPT 1.5: Xin chào! Mình có thể giúp gì cho bạn? (Thử gõ: fly, speed, esp)", false)

