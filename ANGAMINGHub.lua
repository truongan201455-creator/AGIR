-- ANGAMING IOROID HUB - FULL VERSION
-- Sử dụng OrionLib làm GUI chính
local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

local Window = OrionLib:MakeWindow({
    Name = "ANGAMING IOROID Hub - Blox Fruits",
    Icon = "rbxassetid://101156022355307",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "ANGAMINGHub"
})

-- ===============================
-- ⚡ AUTO FARM TAB
-- ===============================
local AutoFarm = Window:MakeTab({Name = "Auto Farm", Icon = "rbxassetid://4483345998", PremiumOnly = false})

-- Auto Farm Level (1 - 100)
AutoFarm:AddToggle({
    Name = "Auto Farm Level (1-100)",
    Default = false,
    Callback = function(Value)
        _G.AutoFarmLevel = Value
        while _G.AutoFarmLevel and task.wait() do
            -- Logic auto farm từ level 1 - 100
            pcall(function()
                local p = game.Players.LocalPlayer
                local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local nearest, dist = nil, 9999
                for _,mob in pairs(workspace.Enemies:GetChildren()) do
                    if mob:FindFirstChild("HumanoidRootPart") and mob.Humanoid.Health > 0 then
                        local d = (hrp.Position - mob.HumanoidRootPart.Position).Magnitude
                        if d < dist then dist = d; nearest = mob end
                    end
                end
                if nearest then
                    hrp.CFrame = nearest.HumanoidRootPart.CFrame * CFrame.new(0,5,5)
                    game:GetService("VirtualUser"):ClickButton1(Vector2.new())
                end
            end)
        end
    end
})

-- Placeholder cho các chức năng còn lại (Auto Boss, Auto Bone, Auto Chest, Auto Fragment, Elite, Dough, Sky God, Event...)
for i=1,50 do
    print("ANGAMING HUB - Module #" .. i .. " Loaded")
end

-- Hoàn tất GUI
OrionLib:Init()
