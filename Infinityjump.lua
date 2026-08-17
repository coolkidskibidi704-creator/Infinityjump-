-- Infinite Speed & Jump Hack với Menu cảm ứng cho điện thoại (Android/iOS)
-- Hỗ trợ executor có touch events (Arceus X, Hydrogen, v.v.)
-- Phím ảo: F1 (nếu có bàn phím ngoài) hoặc chạm vào logo trên màn hình

local Player = game:GetService("Players").LocalPlayer
local Char = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Char:WaitForChild("Humanoid")
local RunService = game:GetService("RunService")
local UserInput = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- Trạng thái
local SpeedEnabled = false
local JumpEnabled = false
local MenuVisible = false
local SpeedValue = 50
local JumpPowerValue = 120

-- Tạo GUI toàn màn hình (responsive)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- Nút bật/tắt menu (hình tròn, góc phải trên)
local ToggleBtn = Instance.new("ImageButton")
ToggleBtn.Size = UDim2.new(0, 60, 0, 60)
ToggleBtn.Position = UDim2.new(1, -75, 0, 20)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.BackgroundTransparency = 0.8
ToggleBtn.Image = "rbxassetid://6031091074" -- icon bánh răng
ToggleBtn.Parent = ScreenGui

-- Frame Menu chính (chiếm 80% chiều rộng, giữa màn hình)
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0.8, 0, 0.5, 0)
Frame.Position = UDim2.new(0.1, 0, 0.25, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
Frame.BackgroundTransparency = 0.15
Frame.BorderSizePixel = 0
Frame.Visible = false
Frame.Parent = ScreenGui

-- Tiêu đề
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0.15, 0)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.Text = "⚡ SPEED/JUMP HACK ⚡"
Title.TextScaled = true
Title.TextColor3 = Color3.fromRGB(0, 200, 255)
Title.BackgroundTransparency = 1
Title.Parent = Frame

-- Nút Speed
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Size = UDim2.new(0.8, 0, 0.2, 0)
SpeedBtn.Position = UDim2.new(0.1, 0, 0.2, 0)
SpeedBtn.Text = "SPEED: OFF"
SpeedBtn.TextScaled = true
SpeedBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
SpeedBtn.BorderSizePixel = 0
SpeedBtn.Parent = Frame

-- Nút Jump
local JumpBtn = Instance.new("TextButton")
JumpBtn.Size = UDim2.new(0.8, 0, 0.2, 0)
JumpBtn.Position = UDim2.new(0.1, 0, 0.45, 0)
JumpBtn.Text = "JUMP: OFF"
JumpBtn.TextScaled = true
JumpBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
JumpBtn.BorderSizePixel = 0
JumpBtn.Parent = Frame

-- Thanh trượt Speed (giá trị)
local SpeedSlider = Instance.new("TextBox")
SpeedSlider.Size = UDim2.new(0.6, 0, 0.12, 0)
SpeedSlider.Position = UDim2.new(0.2, 0, 0.7, 0)
SpeedSlider.Text = "50"
SpeedSlider.TextScaled = true
SpeedSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
SpeedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedSlider.ClearTextOnFocus = false
SpeedSlider.Parent = Frame

-- Nút Close
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0.4, 0, 0.12, 0)
CloseBtn.Position = UDim2.new(0.3, 0, 0.85, 0)
CloseBtn.Text = "✖ CLOSE"
CloseBtn.TextScaled = true
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Frame

-- Hàm cập nhật Speed
local function ApplySpeed()
    if Humanoid then
        Humanoid.WalkSpeed = SpeedEnabled and SpeedValue or 16
    end
end

-- Hàm cập nhật Jump
local function ApplyJump()
    if Humanoid then
        Humanoid.JumpPower = JumpEnabled and JumpPowerValue or 50
    end
end

-- Vòng lặp giữ trạng thái
RunService.Heartbeat:Connect(function()
    if Char and Humanoid then
        ApplySpeed()
        ApplyJump()
    end
end)

-- Xử lý đổi nhân vật
Player.CharacterAdded:Connect(function(newChar)
    Char = newChar
    Humanoid = Char:WaitForChild("Humanoid")
end)

-- Sự kiện nút Speed
SpeedBtn.MouseButton1Click:Connect(function()
    SpeedEnabled = not SpeedEnabled
    SpeedBtn.Text = "SPEED: " .. (SpeedEnabled and "ON" or "OFF")
    ApplySpeed()
end)

-- Sự kiện nút Jump
JumpBtn.MouseButton1Click:Connect(function()
    JumpEnabled = not JumpEnabled
    JumpBtn.Text = "JUMP: " .. (JumpEnabled and "ON" or "OFF")
    ApplyJump()
end)

-- Sự kiện thanh trượt (nhập số)
SpeedSlider.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local num = tonumber(SpeedSlider.Text)
        if num and num > 0 and num < 500 then
            SpeedValue = num
            if SpeedEnabled then ApplySpeed() end
        else
            SpeedSlider.Text = tostring(SpeedValue)
        end
    end
end)

-- Sự kiện Close
CloseBtn.MouseButton1Click:Connect(function()
    Frame.Visible = false
    MenuVisible = false
end)

-- Bật/tắt menu bằng nút toggle (chạm)
ToggleBtn.MouseButton1Click:Connect(function()
    MenuVisible = not MenuVisible
    Frame.Visible = MenuVisible
end)

-- Hỗ trợ phím F1 nếu có bàn phím ngoài
UserInput.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F1 then
        MenuVisible = not MenuVisible
        Frame.Visible = MenuVisible
    end
end)

-- Reset khi rời game
game:GetService("Players").LocalPlayer.CharacterRemoving:Connect(function()
    if Humanoid then
        Humanoid.WalkSpeed = 16
        Humanoid.JumpPower = 50
    end
end)
