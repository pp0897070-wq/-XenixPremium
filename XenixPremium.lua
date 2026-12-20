-- XENIX PREMIUM v1 | Grow a Garden
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- Hapus UI lama biar gak numpuk
if player.PlayerGui:FindFirstChild("XenixPremium") then
    player.PlayerGui.XenixPremium:Destroy()
end

local Gui = Instance.new("ScreenGui", player.PlayerGui)
Gui.Name = "XenixPremium"
Gui.ResetOnSpawn = false

local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 230, 0, 290)
Main.Position = UDim2.new(0.5, -115, 0.3, 0)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "✦ XENIX PREMIUM ✦"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16

local Sub = Instance.new("TextLabel", Main)
Sub.Size = UDim2.new(1, 0, 0, 20)
Sub.Position = UDim2.new(0, 0, 0, 32)
Sub.Text = "Grow a Garden | v1 Premium"
Sub.TextColor3 = Color3.fromRGB(150,150,150)
Sub.BackgroundTransparency = 1
Sub.Font = Enum.Font.Gotham
Sub.TextSize = 11

local function makeToggle(name, y, color, callback)
    local btn = Instance.new("TextButton", Main)
    btn.Size = UDim2.new(0.88, 0, 0, 38)
    btn.Position = UDim2.new(0.06, 0, 0, y)
    btn.Text = name.." : OFF"
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.TextColor3 = Color3.new(1,1,1)
    btn.BackgroundColor3 = Color3.fromRGB(45,45,45)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    local on = false
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.Text = name.." : "..(on and "ON" or "OFF")
        btn.BackgroundColor3 = on and color or Color3.fromRGB(45,45,45)
        callback(on)
    end)
    return btn
end

local savedPos = nil
local autoWalk = false
local autoSpin = false
local autoJump = false

-- 1. AUTO WALK MIDDLE - Karakter lu jalan ke tengah kebun, pet ngikutin
makeToggle("Auto Walk Middle", 60, Color3.fromRGB(0,170,255), function(v)
    autoWalk = v
    if v then
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") and not savedPos then
            savedPos = char.HumanoidRootPart.Position
        end
        task.spawn(function()
            while autoWalk do
                local char = player.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum and savedPos then
                    hum:MoveTo(savedPos)
                end
                task.wait(0.5)
            end
        end)
    end
end)

-- 2. SET MIDDLE - Simpen posisi tengah kebun lu sekarang
local setBtn = Instance.new("TextButton", Main)
setBtn.Size = UDim2.new(0.88, 0, 0, 32)
setBtn.Position = UDim2.new(0.06, 0, 0, 105)
setBtn.Text = "📍 SET TENGAH DI SINI"
setBtn.Font = Enum.Font.GothamBold
setBtn.TextSize = 12
setBtn.TextColor3 = Color3.new(1,1,1)
setBtn.BackgroundColor3 = Color3.fromRGB(255,170,0)
Instance.new("UICorner", setBtn).CornerRadius = UDim.new(0, 8)
setBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        savedPos = char.HumanoidRootPart.Position
        setBtn.Text = "✅ TENGAH DISIMPAN!"
        task.wait(1)
        setBtn.Text = "📍 SET TENGAH DI SINI"
    end
end)

-- 3. PET MAGNET / SPIN - Muter-muter dikit biar pet nempel terus
makeToggle("Pet Magnet Spin", 145, Color3.fromRGB(170,0,255), function(v)
    autoSpin = v
    task.spawn(function()
        while autoSpin do
            local char = player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp and savedPos then
                -- Jalan muter kecil di tengah biar pet ngumpul
                local angle = tick() * 1.5
                local circlePos = savedPos + Vector3.new(math.cos(angle)*4, 0, math.sin(angle)*4)
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:MoveTo(circlePos) end
            end
            task.wait(0.3)
        end
    end)
end)

-- 4. AUTO JUMP - Biar keliatan aktif + pet ke-trigger jalan
makeToggle("Auto Jump", 190, Color3.fromRGB(0,200,100), function(v)
    autoJump = v
    task.spawn(function()
        while autoJump do
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.Jump = true end
            task.wait(2)
        end
    end)
end)

-- 5. SPEED BOOST
makeToggle("Speed x2", 235, Color3.fromRGB(255,50,80), function(v)
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v and 32 or 16 end
end)

print("XENIX PREMIUM Loaded!")
