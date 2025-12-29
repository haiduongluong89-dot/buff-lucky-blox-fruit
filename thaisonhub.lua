-- [[ THAI SON HUB - NO BOSS - FULL SEA 1 (1-700) ]] --
-- [[ MADE BY CEO PHU LAM - IPAD GEN 9 OPTIMIZED ]] --

_G.ThaiSonFarm = true
_G.SelectWeapon = "Melee"

-- 1. DATA TOA DO QUAI THUONG (DA LOC BOSS)
local QuestData = {
    [0] = {NPC = CFrame.new(-1598, 35, 153), M_Name = "Bandit", Q_Name = "BanditQuest1", Q_ID = 1, M_Pos = CFrame.new(-1523, 38, 120)},
    [10] = {NPC = CFrame.new(-1339, 28, 132), M_Name = "Monkey", Q_Name = "MonkeyQuest1", Q_ID = 1, M_Pos = CFrame.new(-1350, 25, 180)},
    [15] = {NPC = CFrame.new(-1339, 28, 132), M_Name = "Gorilla", Q_Name = "GorillaQuest1", Q_ID = 2, M_Pos = CFrame.new(-1150, 25, -500)},
    [30] = {NPC = CFrame.new(-1140, 4, 3828), M_Name = "Pirate", Q_Name = "PirateQuest1", Q_ID = 1, M_Pos = CFrame.new(-1200, 4, 3900)},
    [45] = {NPC = CFrame.new(-1140, 4, 3828), M_Name = "Brute", Q_Name = "PirateQuest1", Q_ID = 2, M_Pos = CFrame.new(-1150, 4, 4400)},
    [60] = {NPC = CFrame.new(944, 15, 1415), M_Name = "Desert Bandit", Q_Name = "DesertQuest", Q_ID = 1, M_Pos = CFrame.new(900, 15, 1500)},
    [75] = {NPC = CFrame.new(944, 15, 1415), M_Name = "Desert Officer", Q_Name = "DesertQuest", Q_ID = 2, M_Pos = CFrame.new(900, 15, 1650)},
    [90] = {NPC = CFrame.new(1312, 19, -4631), M_Name = "Snow Bandit", Q_Name = "SnowQuest", Q_ID = 1, M_Pos = CFrame.new(1350, 25, -4500)},
    [120] = {NPC = CFrame.new(1312, 19, -4631), M_Name = "Snowman", Q_Name = "SnowQuest", Q_ID = 2, M_Pos = CFrame.new(1250, 30, -4550)},
    [150] = {NPC = CFrame.new(-5030, 27, 4317), M_Name = "Chief Petty Officer", Q_Name = "MarineQuest2", Q_ID = 1, M_Pos = CFrame.new(-4950, 30, 4400)},
    [210] = {NPC = CFrame.new(-4840, 71, 712), M_Name = "Warden", Q_Name = "PrisonQuest", Q_ID = 1, M_Pos = CFrame.new(-4800, 75, 800)},
    [250] = {NPC = CFrame.new(-4840, 71, 712), M_Name = "Chief Warden", Q_Name = "PrisonQuest", Q_ID = 2, M_Pos = CFrame.new(-4800, 75, 850)},
    [325] = {NPC = CFrame.new(-5424, 8, -2639), M_Name = "Chef Pirate", Q_Name = "MagmaQuest", Q_ID = 1, M_Pos = CFrame.new(-5400, 10, -2700)},
    [350] = {NPC = CFrame.new(-5424, 8, -2639), M_Name = "Magma Ninja", Q_Name = "MagmaQuest", Q_ID = 2, M_Pos = CFrame.new(-5300, 10, -2800)},
    [375] = {NPC = CFrame.new(61122, 18, 1569), M_Name = "Fishman Warrior", Q_Name = "FishmanQuest", Q_ID = 1, M_Pos = CFrame.new(61000, 20, 1500)},
    [400] = {NPC = CFrame.new(61122, 18, 1569), M_Name = "Fishman Commando", Q_Name = "FishmanQuest", Q_ID = 2, M_Pos = CFrame.new(61200, 20, 1400)},
    [450] = {NPC = CFrame.new(-4607, 853, -1913), M_Name = "God's Guard", Q_Name = "SkyQuest", Q_ID = 1, M_Pos = CFrame.new(-4650, 855, -2000)},
    [525] = {NPC = CFrame.new(-7903, 5545, -579), M_Name = "Shanda", Q_Name = "SkyQuest2", Q_ID = 1, M_Pos = CFrame.new(-7850, 5550, -500)},
    [625] = {NPC = CFrame.new(5227, 4, 4851), M_Name = "Royal Guard", Q_Name = "FountainQuest", Q_ID = 1, M_Pos = CFrame.new(5300, 10, 4800)},
    [650] = {NPC = CFrame.new(5227, 4, 4851), M_Name = "Shanda", Q_Name = "FountainQuest", Q_ID = 2, M_Pos = CFrame.new(5400, 10, 4900)}
}

-- 2. GIAO DIEN GUI DON GIAN
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Main = Instance.new("Frame", ScreenGui)
Main.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
Main.Size = UDim2.new(0, 200, 0, 100)
Main.Position = UDim2.new(0.4, 0, 0.4, 0)
Main.Active, Main.Draggable = true, true

local Title = Instance.new("TextLabel", Main)
Title.Text = "THAI SON HUB NO-BOSS"
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
Title.TextColor3 = Color3.new(1,1,1)

local Btn = Instance.new("TextButton", Main)
Btn.Text = "FARM: ON"
Btn.Size = UDim2.new(0.9, 0, 0, 40)
Btn.Position = UDim2.new(0.05, 0, 0.4, 0)
Btn.BackgroundColor3 = Color3.new(0, 0.4, 0)

Btn.MouseButton1Click:Connect(function()
    _G.ThaiSonFarm = not _G.ThaiSonFarm
    Btn.Text = _G.ThaiSonFarm and "FARM: ON" or "FARM: OFF"
    Btn.BackgroundColor3 = _G.ThaiSonFarm and Color3.new(0, 0.4, 0) or Color3.new(0.4, 0, 0)
end)

-- 3. LOGIC THUC THI (TWEEN, ATTACK, QUEST, BRING MOB)
function Tween(target)
    local p = game.Players.LocalPlayer.Character.HumanoidRootPart
    game:GetService("TweenService"):Create(p, TweenInfo.new((target.p - p.Position).Magnitude/200), {CFrame = target}):Play()
end

spawn(function() -- Auto Click
    while wait() do
        if _G.ThaiSonFarm then
            local tool = game.Players.LocalPlayer.Backpack:FindFirstChild(_G.SelectWeapon) or game.Players.LocalPlayer.Character:FindFirstChild(_G.SelectWeapon)
            if tool then 
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
            end
        end
    end
end)

spawn(function() -- Main Loop
    while wait(1) do
        if _G.ThaiSonFarm then
            local lvl = game.Players.LocalPlayer.Data.Level.Value
            local data = QuestData[0]
            for l, v in pairs(QuestData) do if lvl >= l then data = v end end
            
            if not game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible then
                Tween(data.NPC)
                wait(2)
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StartQuest", data.Q_Name, data.Q_ID)
            else
                Tween(data.M_Pos * CFrame.new(0, 20, 0))
                for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                    if v.Name == data.M_Name and v:FindFirstChild("HumanoidRootPart") then
                        v.HumanoidRootPart.CFrame = data.M_Pos
                        v.HumanoidRootPart.CanCollide = false
                    end
                end
            end
        end
    end
end)

spawn(function() -- Auto Stats
    while wait(5) do
        local p = game.Players.LocalPlayer.Data.StatsPoints.Value
        if p > 0 then game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AddPoint", "Melee", p) end
    end
end)
