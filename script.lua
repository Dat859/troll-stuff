local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Window = Fluent:CreateWindow({
    Title = "ZenixHub | Private Admin",
    SubTitle = "Aimbot V36 (Super Smooth)",
    TabWidth = 160,
    Size = UDim2.fromOffset(450, 320),
    Acrylic = true,
    Theme = "Dark"
})

local Tabs = {
    Main = Window:AddTab({ Title = "Legit Aimbot", Icon = "target" })
}

local isTrolling = false

-- Hàm phát âm thanh (Loud Edition)
local function playFlingSound(soundId)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. tostring(soundId)
    sound.Parent = LocalPlayer.Character:FindFirstChild("HumanoidRootPart") or LocalPlayer.Character:FindFirstChild("Head")
    sound.Volume = 10 -- Mức âm lượng khá cao (Max thường là 10)
    sound.PlaybackSpeed = 1
    sound:Play()
    
    -- Tự xóa sau khi phát xong để tránh lag
    sound.Ended:Connect(function()
        sound:Destroy()
    end)
    return sound
end

-- Hàm tạo hiệu ứng Fling
local function startFling()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local hrp = char.HumanoidRootPart
    
    -- Phát âm thanh hỗn loạn khi bắt đầu fling
    -- ID 12222245 (Tiếng gió/Xoay cực mạnh) hoặc 4049033077 (Bass boost)
    local sfx = playFlingSound(12222245) 
    
    -- Tạo lực xoay ảo
    local bV = Instance.new("BodyAngularVelocity")
    bV.Name = "TrollFling"
    bV.Parent = hrp
    bV.AngularVelocity = Vector3.new(0, 99999, 0) 
    bV.MaxTorque = Vector3.new(0, math.huge, 0)
    bV.P = 1250
    
    char.Humanoid.PlatformStand = true
    
    task.wait(2) -- Quẩy trong 2 giây
    
    bV:Destroy()
    if sfx then sfx:Stop() sfx:Destroy() end
    char.Humanoid.PlatformStand = false
    
    -- Âm thanh kết thúc (Tùy chọn: Tiếng bùm)
    playFlingSound(142392842) 
end

Tabs.Main:AddToggle("FakeAimbot", {
    Title = "Enable Silent Aimbot",
    Default = false,
    Callback = function(Value)
        if Value then
            Fluent:Notify({Title = "Aimbot", Content = "Searching for targets...", Duration = 1})
            task.wait(1)
            
            -- Âm thanh cảnh báo trước khi "nổ"
            playFlingSound(5567506573) -- Cảnh báo Error
            
            isTrolling = true
            Fluent:Notify({Title = "Error", Content = "Critical Error: Anti-Cheat Detected Fling!", Duration = 3})
            
            startFling()
        else
            isTrolling = false
        end
    end
})

-- Vòng lặp giả vờ lock mục tiêu
RunService.RenderStepped:Connect(function()
    if isTrolling then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position, p.Character.Head.Position), 0.5)
                break
            end
        end
    end
end)

Fluent:Notify({
    Title = "ZenixHub",
    Content = "Script loaded yo",
    Duration = 5
})
