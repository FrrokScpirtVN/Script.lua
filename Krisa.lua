-- Dành cho môi trường Executor (Synapse, Krnl, Fluxus, Delta, v.v.)
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

-- Xóa UI cũ nếu đã chạy trước đó để tránh trùng lặp
if CoreGui:FindFirstChild("ProKeySystem") then
    CoreGui.ProKeySystem:Destroy()
end

local ValidKey = "SCRIPTPROONETOP"

-- [ KHỞI TẠO GIAO DIỆN ] --
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ProKeySystem"
ScreenGui.Parent = CoreGui

-- Frame chính
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 250)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(60, 60, 60)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- Tiêu đề (Title)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "PREMIUM SCRIPT HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.Parent = MainFrame

-- Ô nhập Key (TextBox)
local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0, 320, 0, 40)
KeyInput.Position = UDim2.new(0.5, -160, 0, 70)
KeyInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyInput.Text = ""
KeyInput.PlaceholderText = "Enter your key here..."
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 14
KeyInput.Parent = MainFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 6)
InputCorner.Parent = KeyInput

local InputStroke = Instance.new("UIStroke")
InputStroke.Color = Color3.fromRGB(80, 80, 80)
InputStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
InputStroke.Parent = KeyInput

-- Dòng trạng thái (Status Label)
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0, 20)
StatusLabel.Position = UDim2.new(0, 0, 0, 120)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Waiting for key..."
StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = 13
StatusLabel.Parent = MainFrame

-- Nút Get Key
local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Size = UDim2.new(0, 150, 0, 40)
GetKeyBtn.Position = UDim2.new(0, 40, 0, 160)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
GetKeyBtn.Text = "Get Key"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.TextSize = 14
GetKeyBtn.Parent = MainFrame

local GetKeyCorner = Instance.new("UICorner")
GetKeyCorner.CornerRadius = UDim.new(0, 6)
GetKeyCorner.Parent = GetKeyBtn

-- Nút Check Key
local CheckKeyBtn = Instance.new("TextButton")
CheckKeyBtn.Size = UDim2.new(0, 150, 0, 40)
CheckKeyBtn.Position = UDim2.new(0, 210, 0, 160)
CheckKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 215) -- Màu xanh dương nổi bật
CheckKeyBtn.Text = "Check Key"
CheckKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckKeyBtn.Font = Enum.Font.GothamBold
CheckKeyBtn.TextSize = 14
CheckKeyBtn.Parent = MainFrame

local CheckKeyCorner = Instance.new("UICorner")
CheckKeyCorner.CornerRadius = UDim.new(0, 6)
CheckKeyCorner.Parent = CheckKeyBtn

-- [ HIỆU ỨNG DI CHUỘT (HOVER) ] --
local function addHoverEffect(button, normalColor, hoverColor)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor}):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = normalColor}):Play()
    end)
end

addHoverEffect(GetKeyBtn, Color3.fromRGB(40, 40, 40), Color3.fromRGB(60, 60, 60))
addHoverEffect(CheckKeyBtn, Color3.fromRGB(0, 120, 215), Color3.fromRGB(0, 150, 255))

-- [ XỬ LÝ LOGIC ] --

-- Sự kiện khi bấm Get Key
GetKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(ValidKey)
        StatusLabel.Text = "Key copied to clipboard!"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 200, 0) -- Màu vàng
    else
        StatusLabel.Text = "Your executor doesn't support clipboard."
        StatusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)

-- Sự kiện khi bấm Check Key
CheckKeyBtn.MouseButton1Click:Connect(function()
    local input = KeyInput.Text
    
    if input == ValidKey then
        StatusLabel.Text = "Correct key!"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 0) -- Chữ màu xanh lá
        
        -- Hiệu ứng tắt UI khi đúng Key
        task.wait(1)
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.5), {Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1})
        tween:Play()
        tween.Completed:Wait()
        ScreenGui:Destroy()
        
        -- -- ✅ MENU TRỢ NĂNG: ĐÃ PHÂN LOẠI CHỨC NĂNG & THÊM TAB FUNCTION (AUTO COLLECT)

repeat task.wait() until game:IsLoaded()

-- 🟢 Nút mở menu chính (Kích thước lớn 60x60)
local ScreenGui = Instance.new("ScreenGui")
local ImageButton = Instance.new("ImageButton")
local UICorner = Instance.new("UICorner")

ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

ImageButton.Parent = ScreenGui
ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ImageButton.BorderSizePixel = 0
ImageButton.Position = UDim2.new(0.1, 0, 0.1, 0)
ImageButton.Size = UDim2.new(0, 60, 0, 60)
ImageButton.Draggable = true
ImageButton.Image = "http://www.roblox.com/asset/?id=91347148253026"

UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = ImageButton

-- 🟣 Giao diện Fluent
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- 🪟 Cửa sổ chính
local Window = Fluent:CreateWindow({
    Title = "Trợ Năng",               
    SubTitle = "Mobile Features",              
    TabWidth = 157,
    Size = UDim2.fromOffset(580, 340), 
    Acrylic = true,
    Theme = "Dark",                    
    MinimizeKey = Enum.KeyCode.End
})

-- 🛠 Logic Bật/Tắt Menu khi bấm nút hình tròn
ImageButton.MouseButton1Click:Connect(function()
    Window:Minimize()
end)

-- 📑 Các Tabs
local Tabs = {
    TroNang = Window:AddTab({ Title = "Tính Năng" }),
    Function = Window:AddTab({ Title = "Function" }), -- Đã thêm tab mới
    Setting = Window:AddTab({ Title = "Cài Đặt" })
}
Window:SelectTab(1)

-- ⚙️ BIẾN CẤU HÌNH HỆ THỐNG
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local FlyEnabled = false
local FlySpeed = 50
local SpeedEnabled = false
local WalkSpeedValue = 16

local ESPEnabled = false
local ESPColor = Color3.fromRGB(255, 0, 0)

local AimEnabled = false
local NoClipEnabled = false
local AutoFollowEnabled = false
local AutoCollectEnabled = false

-- ==========================================
-- 📂 TAB TÍNH NĂNG (ĐÃ PHÂN LOẠI)
-- ==========================================

-- 🏃 PHÂN LOẠI: DI CHUYỂN
Tabs.TroNang:AddSection("Di Chuyển (Movement)")

Tabs.TroNang:AddToggle("SpeedToggle", {
    Title = "Bật/Tắt Chạy Nhanh (Speed)",
    Default = false,
    Callback = function(Value) SpeedEnabled = Value end
})

Tabs.TroNang:AddInput("SpeedInput", {
    Title = "Nhập tốc độ chạy",
    Default = "16",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then WalkSpeedValue = num end
    end
})

Tabs.TroNang:AddToggle("FlyToggle", {
    Title = "Bật/Tắt Bay (Fly)",
    Default = false,
    Callback = function(Value)
        FlyEnabled = Value
        if FlyEnabled then
            task.spawn(function()
                local Character = LocalPlayer.Character
                local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                
                if not RootPart or not Humanoid then return end
                
                local BodyVelocity = Instance.new("BodyVelocity")
                BodyVelocity.Velocity = Vector3.new(0, 0, 0)
                BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                BodyVelocity.Parent = RootPart
                local ControlModule = require(LocalPlayer.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
                
                while FlyEnabled and Character and RootPart and Humanoid.Parent do
                    local MoveDirection = ControlModule:GetMoveVector()
                    local CameraDirection = Camera.CFrame
                    local NewVelocity = Vector3.new(0, 0, 0)
                    
                    if MoveDirection.Z ~= 0 then NewVelocity = NewVelocity + (CameraDirection.LookVector * -MoveDirection.Z) end
                    if MoveDirection.X ~= 0 then NewVelocity = NewVelocity + (CameraDirection.RightVector * MoveDirection.X) end
                    
                    BodyVelocity.Velocity = NewVelocity * FlySpeed
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Space) then
                        BodyVelocity.Velocity = BodyVelocity.Velocity + Vector3.new(0, FlySpeed, 0)
                    end
                    task.wait()
                end
                if BodyVelocity then BodyVelocity:Destroy() end
            end)
        end
    end
})

Tabs.TroNang:AddInput("FlyInput", {
    Title = "Nhập tốc độ bay",
    Default = "50",
    Numeric = true,
    Finished = false,
    Callback = function(Value)
        local num = tonumber(Value)
        if num then FlySpeed = num end
    end
})

Tabs.TroNang:AddToggle("NoClipToggle", {
    Title = "Bật/Tắt NoClip (Đi xuyên tường)",
    Default = false,
    Callback = function(Value) NoClipEnabled = Value end
})


-- ⚔️ PHÂN LOẠI: HỖ TRỢ / COMBAT
Tabs.TroNang:AddSection("Hỗ Trợ (Combat & Target)")

Tabs.TroNang:AddToggle("AimToggle", {
    Title = "Bật/Tắt Aim (Nhắm đầu)",
    Description = "Tự động khóa góc nhìn vào đầu mục tiêu gần nhất",
    Default = false,
    Callback = function(Value) AimEnabled = Value end
})

Tabs.TroNang:AddToggle("AutoFollowToggle", {
    Title = "Bật/Tắt Bám Đuôi Mục Tiêu (TP Theo)",
    Description = "Liên tục TP bám theo sau lưng người gần nhất",
    Default = false,
    Callback = function(Value) AutoFollowEnabled = Value end
})


-- 👁️ PHÂN LOẠI: HIỂN THỊ
Tabs.TroNang:AddSection("Hiển Thị (Visuals)")

Tabs.TroNang:AddToggle("ESPToggle", {
    Title = "Bật/Tắt ESP (Nhìn Xuyên Tường)",
    Default = false,
    Callback = function(Value) ESPEnabled = Value end
})


-- ✈️ PHÂN LOẠI: DỊCH CHUYỂN
Tabs.TroNang:AddSection("Dịch Chuyển (Teleport)")

local SelectedTargetPlayer = nil
local function GetPlayerNames()
    local list = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(list, p.Name) end
    end
    return list
end

local PlayerDropdown = Tabs.TroNang:AddDropdown("PlayerDropdown", {
    Title = "Chọn người chơi để Teleport",
    Values = GetPlayerNames(),
    Multi = false,
    Default = 1,
})

PlayerDropdown:OnChanged(function(Value) SelectedTargetPlayer = Value end)
Players.PlayerAdded:Connect(function() PlayerDropdown:SetValues(GetPlayerNames()) end)
Players.PlayerRemoving:Connect(function() PlayerDropdown:SetValues(GetPlayerNames()) end)

Tabs.TroNang:AddButton({
    Title = "Dịch Chuyển Ngay (TP)",
    Callback = function()
        if SelectedTargetPlayer then
            local targetPlayer = Players:FindFirstChild(SelectedTargetPlayer)
            if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local localChar = LocalPlayer.Character
                if localChar and localChar:FindFirstChild("HumanoidRootPart") then
                    localChar.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 3, 0)
                end
            end
        end
    end
})


-- ==========================================
-- 📂 TAB FUNCTION (CHỨC NĂNG CÀY CUỐC/FARM)
-- ==========================================
Tabs.Function:AddSection("Tự Động (Auto Farm/Collect)")

Tabs.Function:AddToggle("AutoCollect", {
    Title = "Auto Collectibles (Nhặt đồ liên tục)",
    Description = "Tự động gọi Remote Collectibles",
    Default = false,
    Callback = function(Value)
        AutoCollectEnabled = Value
        
        if AutoCollectEnabled then
            task.spawn(function()
                while AutoCollectEnabled do
                    pcall(function()
                        local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Events", true)
                        if remote and remote:FindFirstChild("Collectibles") then
                            local collectibles = remote.Collectibles
                            -- Kiểm tra xem nó là Invoke (RemoteFunction) hay Fire (RemoteEvent)
                            if collectibles:IsA("RemoteFunction") then
                                collectibles:InvokeServer()
                            elseif collectibles:IsA("RemoteEvent") then
                                collectibles:FireServer()
                            end
                        end
                    end)
                    -- Thời gian chờ tránh bị văng game vì spam quá nhanh (có thể chỉnh nhỏ hơn nếu game cho phép)
                    task.wait(0.2) 
                end
            end)
        end
    end
})


-- ==========================================
-- 🎨 TAB CÀI ĐẶT
-- ==========================================
Tabs.Setting:AddColorpicker("ESPColorPicker", {
    Title = "Đổi Màu ESP",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(Value) ESPColor = Value end
})


-- ==========================================
-- 🖥️ XỬ LÝ BACKGROUND LOGIC (RunService & RenderStepped)
-- ==========================================

-- Xử lý Speed & NoClip
RunService.Stepped:Connect(function()
    if LocalPlayer.Character then
        if SpeedEnabled and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
            LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = WalkSpeedValue
        end
        if NoClipEnabled then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Xử lý ESP
local ESP_Instances = {}

local function CreateESP(player)
    if ESP_Instances[player] then return end
    local box = Drawing.new("Square")
    box.Visible = false
    box.Color = ESPColor
    box.Thickness = 1.5
    box.Transparency = 1
    box.Filled = false

    local text = Drawing.new("Text")
    text.Visible = false
    text.Color = ESPColor
    text.Size = 16
    text.Center = true
    text.Outline = true

    ESP_Instances[player] = {Box = box, Text = text}
end

local function RemoveESP(player)
    if ESP_Instances[player] then
        ESP_Instances[player].Box:Remove()
        ESP_Instances[player].Text:Remove()
        ESP_Instances[player] = nil
    end
end

for _, p in pairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then CreateESP(p) end
end
Players.PlayerAdded:Connect(function(p) if p ~= LocalPlayer then CreateESP(p) end end)
Players.PlayerRemoving:Connect(function(p) RemoveESP(p) end)

-- Xử lý ESP, Aim, Auto Follow
RunService.RenderStepped:Connect(function()
    local localChar = LocalPlayer.Character
    local localRoot = localChar and localChar:FindFirstChild("HumanoidRootPart")
    
    -- Xử lý Aim & AutoFollow
    if (AimEnabled or AutoFollowEnabled) and localRoot then
        local closestPlayer = nil
        local shortestDistance = math.huge

        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local dist = (hrp.Position - localRoot.Position).Magnitude
                    if dist < shortestDistance then
                        shortestDistance = dist
                        closestPlayer = p
                    end
                end
            end
        end

        if closestPlayer and closestPlayer.Character then
            local targetHead = closestPlayer.Character:FindFirstChild("Head")
            local targetRoot = closestPlayer.Character:FindFirstChild("HumanoidRootPart")
            
            if AimEnabled and targetHead then Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetHead.Position) end
            if AutoFollowEnabled and targetRoot then localRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 3) end
        end
    end

    -- Hiển thị ESP
    for player, esp in pairs(ESP_Instances) do
        esp.Box.Color = ESPColor
        esp.Text.Color = ESPColor
        
        if ESPEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local hrp = player.Character.HumanoidRootPart
            local head = player.Character:FindFirstChild("Head")
            
            if head then
                local vector, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                
                if onScreen then
                    local headPos = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                    local legPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                    
                    local height = math.abs(legPos.Y - headPos.Y)
                    local width = height / 2
                    
                    esp.Box.Size = Vector2.new(width, height)
                    esp.Box.Position = Vector2.new(vector.X - width / 2, headPos.Y)
                    esp.Box.Visible = true
                    
                    esp.Text.Text = string.format("%s (@%s)", player.DisplayName, player.Name)
                    esp.Text.Position = Vector2.new(vector.X, headPos.Y - 20)
                    esp.Text.Visible = true
                else
                    esp.Box.Visible = false
                    esp.Text.Visible = false
                end
            else
                esp.Box.Visible = false
                esp.Text.Visible = false
            end
        else
            esp.Box.Visible = false
            esp.Text.Visible = false
        end
    end
end)

        print("Script executed successfully!")
        
    else
        StatusLabel.Text = "Invalid Key!"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 0, 0) -- Chữ màu đỏ
        
        -- Hiệu ứng rung nhẹ khi sai key
        local originalPos = MainFrame.Position
        for i = 1, 4 do
            MainFrame.Position = originalPos + UDim2.new(0, math.random(-5, 5), 0, 0)
            task.wait(0.05)
        end
        MainFrame.Position = originalPos
    end
end)

-- Hiệu ứng Fade-in lúc bật lên
MainFrame.BackgroundTransparency = 1
Title.TextTransparency = 1
KeyInput.BackgroundTransparency = 1
KeyInput.TextTransparency = 1
GetKeyBtn.BackgroundTransparency = 1
GetKeyBtn.TextTransparency = 1
CheckKeyBtn.BackgroundTransparency = 1
CheckKeyBtn.TextTransparency = 1
StatusLabel.TextTransparency = 1
MainStroke.Transparency = 1
InputStroke.Transparency = 1

TweenService:Create(MainFrame, TweenInfo.new(0.5), {BackgroundTransparency = 0}):Play()
TweenService:Create(Title, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
TweenService:Create(KeyInput, TweenInfo.new(0.5), {BackgroundTransparency = 0, TextTransparency = 0}):Play()
TweenService:Create(GetKeyBtn, TweenInfo.new(0.5), {BackgroundTransparency = 0, TextTransparency = 0}):Play()
TweenService:Create(CheckKeyBtn, TweenInfo.new(0.5), {BackgroundTransparency = 0, TextTransparency = 0}):Play()
TweenService:Create(StatusLabel, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
TweenService:Create(MainStroke, TweenInfo.new(0.5), {Transparency = 0}):Play()
TweenService:Create(InputStroke, TweenInfo.new(0.5), {Transparency = 0}):Play()
