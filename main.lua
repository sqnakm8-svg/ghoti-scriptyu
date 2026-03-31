-- [[ Universal Modern Hub - يعمل في جميع المابات ]] --

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "UniversalHubV3"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

-- متغيرات التحكم
local noclip = false
local infJump = false
local autoClick = false

-- الإطار الرئيسي (تصميم عصري داكن)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 450, 0, 320)
Main.Position = UDim2.new(0.5, -225, 0.5, -160)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

-- إضافة خط علوي جمالي
local TopLine = Instance.new("Frame", Main)
TopLine.Size = UDim2.new(1, 0, 0, 3)
TopLine.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
Instance.new("UICorner", TopLine)

-- العنوان
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, -50, 0, 45)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Text = "UNIVERSAL HUB | سكربت شامل لجميع المابات"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left

-- حاوية الميزات (Scrolling)
local Scroll = Instance.new("ScrollingFrame", Main)
Scroll.Size = UDim2.new(1, -20, 1, -60)
Scroll.Position = UDim2.new(0, 10, 0, 50)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0, 0, 0, 600)
Scroll.ScrollBarThickness = 2
Scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 150, 255)

local List = Instance.new("UIListLayout", Scroll)
List.Padding = UDim.new(0, 8)

-- دالة إنشاء أزرار التبديل (Toggles)
function addToggle(text, callback)
    local Frame = Instance.new("Frame", Scroll)
    Frame.Size = UDim2.new(1, -5, 0, 45)
    Frame.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

    local Lab = Instance.new("TextLabel", Frame)
    Lab.Size = UDim2.new(1, -60, 1, 0)
    Lab.Position = UDim2.new(0, 15, 0, 0)
    Lab.Text = text
    Lab.TextColor3 = Color3.fromRGB(240, 240, 240)
    Lab.Font = Enum.Font.Gotham
    Lab.TextSize = 14
    Lab.BackgroundTransparency = 1
    Lab.TextXAlignment = Enum.TextXAlignment.Left

    local Btn = Instance.new("TextButton", Frame)
    Btn.Size = UDim2.new(0, 40, 0, 20)
    Btn.Position = UDim2.new(1, -50, 0.5, -10)
    Btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Btn.Text = ""
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(1, 0)

    local Circle = Instance.new("Frame", Btn)
    Circle.Size = UDim2.new(0, 16, 0, 16)
    Circle.Position = UDim2.new(0, 2, 0.5, -8)
    Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)

    local state = false
    Btn.MouseButton1Click:Connect(function()
        state = not state
        Btn.BackgroundColor3 = state and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(60, 60, 60)
        Circle:TweenPosition(state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8), "Out", "Quad", 0.2)
        callback(state)
    end)
end

-- --- إضافة المميزات الشاملة ---

addToggle("سرعة خارقة (Speed 100)", function(v)
    hum.WalkSpeed = v and 100 or 16
end)

addToggle("قفزة عالية (Jump 150)", function(v)
    hum.JumpPower = v and 150 or 50
end)

addToggle("قفز لا نهائي (Infinite Jump)", function(v)
    infJump = v
end)

addToggle("اختراق الجدران (Noclip)", function(v)
    noclip = v
end)

addToggle("كشف اللاعبين (ESP All Players)", function(v)
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player and p.Character then
            if v then
                local highlight = Instance.new("Highlight", p.Character)
                highlight.Name = "UniversalESP"
                highlight.FillColor = Color3.fromRGB(0, 255, 100)
            else
                if p.Character:FindFirstChild("UniversalESP") then p.Character.UniversalESP:Destroy() end
            end
        end
    end
end)

addToggle("أوتو كليكر (Auto Clicker)", function(v)
    autoClick = v
    spawn(function()
        while autoClick do
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then tool:Activate() end
            wait(0.01)
        end
    end)
end)

addToggle("إزالة الضباب والظلام (Full Bright)", function(v)
    if v then
        game.Lighting.Ambient = Color3.new(1, 1, 1)
        game.Lighting.Brightness = 2
        game.Lighting.FogEnd = 100000
    else
        game.Lighting.Ambient = Color3.new(0.5, 0.5, 0.5)
        game.Lighting.Brightness = 1
    end
end)

addToggle("مانع الطرد (Anti-AFK)", function(v)
    if v then
        player.Idled:Connect(function()
            game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            wait(1)
            game:GetService("VirtualUser"):Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        end)
    end
end)

-- نظام التشغيل الداخلي
game:GetService("RunService").Stepped:Connect(function()
    if noclip and char then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

game:GetService("UserInputService").JumpRequest:Connect(function()
    if infJump then hum:ChangeState("Jumping") end
end)

-- زر الإغلاق
local Close = Instance.new("TextButton", Main)
Close.Size = UDim2.new(0, 30, 0, 30)
Close.Position = UDim2.new(1, -35, 0, 7)
Close.Text = "×"
Close.TextColor3 = Color3.fromRGB(255, 80, 80)
Close.BackgroundTransparency = 1
Close.TextSize = 24
Close.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- تنبيه التحميل
game.StarterGui:SetCore("SendNotification", {
    Title = "Universal Hub",
    Text = "تم تفعيل السكربت بنجاح!",
    Duration = 5
})
