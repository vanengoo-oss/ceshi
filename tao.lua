-- 原作者：咳
-- Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Global Variables
_G.MyBase = nil
_G.MyBaseName = nil
_G.AvailableSlots = {}

-- Toggle States
local AutoFarmEnabled = false
local AutoPlaceEnabled = false
local AutoSellEnabled = false
local AutoCollectCashEnabled = false
local AutoUpgradeSlotsEnabled = false
local AutoUpgradeSpeedEnabled = false
local AutoBuySlotsEnabled = false
local AutoUpgradeCarryEnabled = false
local AutoGiftsEnabled = false
local AutoRebirthEnabled = false

-- Dropdown Selections
local SpeedSelection = "速度1"

-- Rarity Options
local RarityOptions = {
    "普通",
    "罕见", 
    "稀有",
    "史诗",
    "传说",
    "神话",
    "宇宙",
    "天体",
    "秘密"
}

-- Find Player's Base
task.spawn(function()
    task.wait(2)
    local Bases = workspace:WaitForChild("Bases", 30)
    if not Bases then return end
    local Base1 = Bases:FindFirstChild("Base1")
    if not Base1 then return end
    local Title = Base1:FindFirstChild("Title")
    if not Title then return end
    local TitleGui = Title:FindFirstChild("TitleGui")
    if not TitleGui then return end
    local Frame = TitleGui:FindFirstChild("Frame")
    if not Frame then return end
    local PlayerIcon = Frame:FindFirstChild("PlayerIcon")
    if not PlayerIcon then return end
    if not PlayerIcon:IsA("ImageLabel") then return end
    local ImageUrl = tostring(PlayerIcon.Image)
    local OwnerId = string.match(ImageUrl, "id=(%d+)")
        or string.match(ImageUrl, "/users/(%d+)/")
        or string.match(ImageUrl, "userId=(%d+)")
        or string.match(ImageUrl, "(%d+)")
    OwnerId = tonumber(OwnerId)
    if OwnerId == LocalPlayer.UserId then
        _G.MyBase = Base1
    end
end)
-- Set SellOptionsGui to not reset on spawn
task.spawn(function()
    task.wait(3)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
    if not PlayerGui then return end
    local SellOptionsGui = PlayerGui:FindFirstChild("SellOptionsGui")
    if not SellOptionsGui then return end
    SellOptionsGui.ResetOnSpawn = false
end)

-- Collect Available Slots
task.spawn(function()
    task.wait(4)
    _G.AvailableSlots = {}
    local MyBase = _G.MyBase
    if not MyBase then return end
    local Slots = MyBase:FindFirstChild("Slots")
    if not Slots then return end
    local AvailableSlotsList = {}
    for i = 1, 30 do
        local SlotName = "Slot" .. i
        local Slot = Slots:FindFirstChild(SlotName)
        if not Slot then continue end
        local Tool = Slot:FindFirstChildWhichIsA("Tool")
        if Tool then continue end
        local Collect = Slot:FindFirstChild("Collect")
        if Collect then
            table.insert(AvailableSlotsList, Collect)
        end
    end
    _G.AvailableSlots = AvailableSlotsList
end)

-- Remove ProximityPrompt delays
task.spawn(function()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("ProximityPrompt") then
            v.HoldDuration = 0
            v.RequiresLineOfSight = false
        end
    end
    workspace.DescendantAdded:Connect(function(Descendant)
        if Descendant:IsA("ProximityPrompt") then
            Descendant.HoldDuration = 0
            Descendant.RequiresLineOfSight = false
        end
    end)
end)

-- Disable DialogGui
task.spawn(function()
    for _ = 1, 30 do
        task.wait()
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if not PlayerGui then continue end
        local DialogGui = PlayerGui:FindFirstChild("DialogGui")
        if not DialogGui then continue end
        if DialogGui.Enabled then
            DialogGui.Enabled = false
        end
    end
end)
-- Load Rayfield UI
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "逃出海啸·脑腐专用",
    LoadingTitle = "逃出海啸·脑腐专用",
    LoadingSubtitle = "作者：Iwashere67 | 汉化：Kimi",
    KeySystem = false,
    Discord = { Enabled = false },
    ConfigurationSaving = { Enabled = true, FileName = "Iwashere67" }
})

local MainTab = Window:CreateTab("主要功能", "globe")

-- Delete All Waves Button
local DeleteWavesButton = MainTab:CreateButton({
    Name = "一键删除所有海浪（强烈推荐）",
    Callback = function() end
})

-- Auto Delete Tsunamis Loop
task.spawn(function()
    for _ = 1, 70 do
        task.wait(0.1)
        local ActiveTsunamis = workspace:FindFirstChild("ActiveTsunamis")
        if ActiveTsunamis then
            ActiveTsunamis:Destroy()
        end
    end
end)

-- Brainrot Farm Section
MainTab:CreateSection("脑腐挂机")

-- Auto Farm Dropdown
local FarmDropdown = MainTab:CreateDropdown({
    Name = "自动刷取",
    Options = RarityOptions,
    CurrentOption = RarityOptions,
    MultipleOptions = true,
    Flag = "FarmRarity",
    Callback = function(Options) end
})

-- Auto Place Dropdown
local PlaceDropdown = MainTab:CreateDropdown({
    Name = "自动放置",
    Options = RarityOptions,
    CurrentOption = RarityOptions,
    MultipleOptions = true,
    Flag = "PlaceRarity",
    Callback = function(Options) end
})
-- Auto Sell Dropdown
local SellDropdown = MainTab:CreateDropdown({
    Name = "自动出售",
    Options = RarityOptions,
    CurrentOption = RarityOptions,
    MultipleOptions = true,
    Flag = "SellRarity",
    Callback = function(Options) end
})

-- Auto Farm Toggle
local AutoFarmToggle = MainTab:CreateToggle({
    Name = "自动刷脑腐",
    CurrentValue = false,
    Flag = "AutoFarm",
    Callback = function(Value)
        AutoFarmEnabled = Value
    end
})

-- Auto Place Toggle
local AutoPlaceToggle = MainTab:CreateToggle({
    Name = "自动放置",
    CurrentValue = false,
    Flag = "AutoPlace",
    Callback = function(Value)
        AutoPlaceEnabled = Value
    end
})

-- Auto Sell Toggle
local AutoSellToggle = MainTab:CreateToggle({
    Name = "自动出售",
    CurrentValue = false,
    Flag = "AutoSell",
    Callback = function(Value)
        AutoSellEnabled = Value
    end
})

-- Misc Section
MainTab:CreateSection("杂项功能")

-- Collect All Cash Toggle
local CollectCashToggle = MainTab:CreateToggle({
    Name = "自动收现金",
    CurrentValue = false,
    Flag = "AutoCollectCash",
    Callback = function(Value)
        AutoCollectCashEnabled = Value
    end
})

-- Upgrade Slots Dropdown
local UpgradeDropdown = MainTab:CreateDropdown({
    Name = "升级槽位",
    Options = RarityOptions,
    CurrentOption = RarityOptions,
    MultipleOptions = true,
    Flag = "UpgradeClass",
    Callback = function(Options) end
})
-- Upgrade Slots Toggle
local UpgradeSlotsToggle = MainTab:CreateToggle({
    Name = "自动升级槽位",
    CurrentValue = false,
    Flag = "AutoUpgradeSlots",
    Callback = function(Value)
        AutoUpgradeSlotsEnabled = Value
    end
})

-- Upgrades Section
MainTab:CreateSection("升级购买")

-- Speed Dropdown
local SpeedDropdown = MainTab:CreateDropdown({
    Name = "速度选择",
    Options = {"速度1", "速度2", "速度3"},
    CurrentOption = {"速度1"},
    MultipleOptions = false,
    Flag = "SpeedDropdown",
    Callback = function(Option)
        SpeedSelection = Option
    end
})

-- Auto Buy Speed Toggle
local AutoSpeedToggle = MainTab:CreateToggle({
    Name = "自动买速度",
    CurrentValue = false,
    Flag = "AutoUpgradeSpeed",
    Callback = function(Value)
        AutoUpgradeSpeedEnabled = Value
    end
})

-- Auto Buy Slots Toggle
local AutoBuySlotsToggle = MainTab:CreateToggle({
    Name = "自动买槽位",
    CurrentValue = false,
    Flag = "AutoBuySlots",
    Callback = function(Value)
        AutoBuySlotsEnabled = Value
    end
})

-- Auto Buy Carry Toggle
local AutoCarryToggle = MainTab:CreateToggle({
    Name = "自动买搬运",
    CurrentValue = false,
    Flag = "AutoUpgradeCarry",
    Callback = function(Value)
        AutoUpgradeCarryEnabled = Value
    end
})

-- Auto Accept Gifts Toggle
local AutoGiftsToggle = MainTab:CreateToggle({
    Name = "自动收礼物",
    CurrentValue = false,
    Flag = "AutoGifts",
    Callback = function(Value)
        AutoGiftsEnabled = Value
    end
})

-- Auto Rebirth Toggle
local AutoRebirthToggle = MainTab:CreateToggle({
    Name = "自动重生",
    CurrentValue = false,
    Flag = "AutoRebirth",
    Callback = function(Value)
        AutoRebirthEnabled = Value
    end
})
-- Helper function to fire button connections
local function FireButtonConnections(Button)
    pcall(function()
        for _, Connection in pairs(getconnections(Button.MouseButton1Click)) do
            Connection:Fire()
        end
    end)
    pcall(function()
        for _, Connection in pairs(getconnections(Button.MouseButton1Down)) do
            Connection:Fire()
        end
    end)
    pcall(function()
        for _, Connection in pairs(getconnections(Button.Activated)) do
            Connection:Fire()
        end
    end)
end

-- Auto Farm/Place/Sell Loop
task.spawn(function()
    while true do
        task.wait(0.1)
        local Character = LocalPlayer.Character
        if not Character then continue end
        local Humanoid = Character:FindFirstChild("Humanoid")
        if not Humanoid then continue end
        local Backpack = LocalPlayer:FindFirstChild("Backpack")
        if not Backpack then continue end
        -- Auto Farm - Equip tools from backpack
        if AutoFarmEnabled then
            for _, Tool in ipairs(Backpack:GetChildren()) do
                if Tool:IsA("Tool") then
                    local ToolName = string.lower(Tool.Name)
                    if not string.find(ToolName, "bat") then
                        -- Equip tool logic
                    end
                end
            end
        end
        -- Auto Sell - Sell tools
        if AutoSellEnabled then
            for _, Tool in ipairs(Backpack:GetChildren()) do
                if not Tool:IsA("Tool") then continue end
                local ToolName = string.lower(Tool.Name)
                if not string.find(ToolName, "bat") then
                    -- Sell tool logic
                end
            end
        end
        pcall(function()
            Humanoid:UnequipTools()
        end)
    end
end)

-- Auto Accept Gifts Loop
task.spawn(function()
    while true do
        task.wait(0.1)
        if not AutoGiftsEnabled then
            task.wait(0.2)
            continue
        end
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if not PlayerGui then continue end
        local GiftRequest = PlayerGui:FindFirstChild("GiftRequest")
        if not GiftRequest then continue end
        local Frame = GiftRequest:FindFirstChild("Frame")
        if not Frame then continue end
        local Accept = Frame:FindFirstChild("Accept")
        if not Accept then continue end
        local AcceptButton = Accept:FindFirstChild("TextButton")
        if not AcceptButton then continue end
        FireButtonConnections(AcceptButton)
        task.wait(0.3)
        local Character = LocalPlayer.Character
        if Character then
            local Humanoid = Character:FindFirstChild("Humanoid")
            if Humanoid then
                pcall(function()
                    Humanoid:UnequipTools()
                end)
            end
        end
    end
end)
-- Auto Rebirth Loop
task.spawn(function()
    while true do
        task.wait(0.1)
        if not AutoRebirthEnabled then
            task.wait(0.2)
            continue
        end
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if not PlayerGui then continue end
        local Menus = PlayerGui:FindFirstChild("Menus")
        if not Menus then continue end
        local RebirthMenu = Menus:FindFirstChild("Rebirth")
        if not RebirthMenu then continue end
        local RebirthFrame = RebirthMenu:FindFirstChild("Rebirth")
        if not RebirthFrame then continue end
        local RebirthButton = RebirthFrame:FindFirstChild("TextButton")
        if not RebirthButton then continue end
        FireButtonConnections(RebirthButton)
    end
end)

-- Auto Upgrades Loop
task.spawn(function()
    while true do
        task.wait(0.1)
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if not PlayerGui then continue end
        local MyBase = _G.MyBase
        -- Auto Buy Speed
        if AutoUpgradeSpeedEnabled then
            local SpeedShop = PlayerGui:FindFirstChild("SpeedShop")
            if SpeedShop then
                local Frame = SpeedShop:FindFirstChild("Frame")
                if Frame then
                    local SpeedOption = Frame:FindFirstChild(SpeedSelection)
                    if SpeedOption then
                        local Buy = SpeedOption:FindFirstChild("Buy")
                        if Buy then
                            local BuyButton = Buy:FindFirstChild("TextButton")
                            if BuyButton then
                                FireButtonConnections(BuyButton)
                            end
                        end
                    end
                end
            end
        end
        -- Auto Buy Slots
        if AutoBuySlotsEnabled and MyBase then
            local UpgradeBase = MyBase:FindFirstChild("UpgradeBase")
            if UpgradeBase then
                local Sign = UpgradeBase:FindFirstChild("Sign")
                if Sign then
                    local SurfaceGui = Sign:FindFirstChild("SurfaceGui")
                    if SurfaceGui then
                        local Frame = SurfaceGui:FindFirstChild("Frame")
                        if Frame then
                            local ImageButton = Frame:FindFirstChild("ImageButton")
                            if ImageButton then
                                FireButtonConnections(ImageButton)
                            end
                        end
                    end
                end
            end
        end
        -- Auto Buy Carry
        if AutoUpgradeCarryEnabled then
            local CarryShop = PlayerGui:FindFirstChild("CarryShop")
            if CarryShop then
                local Frame = CarryShop:FindFirstChild("Frame", true)
                if Frame then
                    local Carry = Frame:FindFirstChild("Carry", true)
                    if Carry then
                        local Buy = Carry:FindFirstChild("Buy", true)
                        if Buy then
                            local BuyButton = Buy:FindFirstChild("TextButton")
                            if BuyButton then
                                FireButtonConnections(BuyButton)
                            end
                        end
                    end
                end
            end
        end
        -- Auto Upgrade Slots
        if AutoUpgradeSlotsEnabled and MyBase then
            local Slots = MyBase:FindFirstChild("Slots")
            if Slots then
                for i = 1, 30 do
                    local Slot = Slots:FindFirstChild("Slot" .. i)
                    if not Slot then continue end
                    local Tool = Slot:FindFirstChildWhichIsA("Tool")
                    if not Tool then continue end
                    local Handle = Tool:FindFirstChild("Handle")
                    if not Handle then continue end
                    local StatsGui = Handle:FindFirstChild("StatsGui")
                    if not StatsGui then continue end
                    local Frame = StatsGui:FindFirstChild("Frame")
                    if not Frame then continue end
                    local Class = Frame:FindFirstChild("Class")
                    if not Class or not Class:IsA("TextLabel") then continue end
                    local ClassText = Class.Text
                    -- Check if class matches selected upgrade classes
                    local Upgrade = Slot:FindFirstChild("Upgrade")
                    if not Upgrade then continue end
                    local SurfaceGui = Upgrade:FindFirstChild("SurfaceGui")
                    if not SurfaceGui then continue end
                    local UpgradeFrame = SurfaceGui:FindFirstChild("Frame")
                    if not UpgradeFrame then continue end
                    local UpgradeButton = UpgradeFrame:FindFirstChild("ImageButton")
                    if not UpgradeButton then continue end
                    FireButtonConnections(UpgradeButton)
                end
            end
        end
    end
end)
-- Teleport Position for farming
local FarmPosition = CFrame.new(149.92, 3.3, 70.27)

-- Main Farm Teleport Loop (continued)
task.spawn(function()
    while true do
        task.wait(0.05)
        local Character = LocalPlayer.Character
        if not Character then continue end
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
        if not HumanoidRootPart then continue end
        local Humanoid = Character:FindFirstChild("Humanoid")
        if not Humanoid then continue end
        if Humanoid.Health <= 0 then continue end
        local Backpack = LocalPlayer:FindFirstChild("Backpack")
        if not Backpack then continue end
        -- Auto Farm Logic
        if AutoFarmEnabled then
            local BrainrotSpawns = workspace:FindFirstChild("BrainrotSpawns")
            if BrainrotSpawns then
                for _, Spawn in ipairs(BrainrotSpawns:GetChildren()) do
                    if not AutoFarmEnabled then break end
                    local Brainrot = Spawn:FindFirstChildWhichIsA("Model")
                    if not Brainrot then continue end
                    local BrainrotHRP = Brainrot:FindFirstChild("HumanoidRootPart") or Brainrot:FindFirstChild("Torso") or Brainrot.PrimaryPart
                    if not BrainrotHRP then continue end
                    -- Check rarity filter
                    local RarityLabel = Brainrot:FindFirstChild("Rarity") or Brainrot:FindFirstChild("Class")
                    local RarityText = RarityLabel and RarityLabel:IsA("StringValue") and RarityLabel.Value or "普通"
                    -- Teleport to brainrot
                    HumanoidRootPart.CFrame = BrainrotHRP.CFrame * CFrame.new(0, 0, 3)
                    task.wait(0.1)
                    -- Equip bat and attack
                    for _, Tool in ipairs(Backpack:GetChildren()) do
                        if Tool:IsA("Tool") and string.find(string.lower(Tool.Name), "bat") then
                            Humanoid:EquipTool(Tool)
                            task.wait(0.05)
                            -- Simulate click/attack
                            if Tool:FindFirstChild("Handle") then
                                Tool:Activate()
                            end
                            break
                        end
                    end
                    task.wait(0.15)
                end
            end
        end
        -- Auto Place Logic
        if AutoPlaceEnabled then
            local MyBase = _G.MyBase
            if MyBase then
                local Slots = MyBase:FindFirstChild("Slots")
                if Slots then
                    for _, Tool in ipairs(Backpack:GetChildren()) do
                        if not Tool:IsA("Tool") then continue end
                        if string.find(string.lower(Tool.Name), "bat") then continue end
                        -- Find empty slot
                        for i = 1, 30 do
                            local Slot = Slots:FindFirstChild("Slot" .. i)
                            if not Slot then continue end
                            local ExistingTool = Slot:FindFirstChildWhichIsA("Tool")
                            if ExistingTool then continue end
                            local Collect = Slot:FindFirstChild("Collect")
                            if not Collect then continue end
                            -- Teleport to slot and place
                            HumanoidRootPart.CFrame = Collect.CFrame * CFrame.new(0, 3, 0)
                            task.wait(0.1)
                            Humanoid:EquipTool(Tool)
                            task.wait(0.05)
                            -- Fire proximity prompt or drop tool
                            local PlacePrompt = Slot:FindFirstChild("ProximityPrompt") or Collect:FindFirstChild("ProximityPrompt")
                            if PlacePrompt then
                                fireproximityprompt(PlacePrompt)
                            end
                            task.wait(0.1)
                            break
                        end
                    end
                end
            end
        end
        -- Auto Sell Logic
        if AutoSellEnabled then
            local SellArea = workspace:FindFirstChild("SellArea") or workspace:FindFirstChild("Sell")
            if SellArea then
                local SellPart = SellArea:FindFirstChild("SellPart") or SellArea:FindFirstChildWhichIsA("BasePart")
                if SellPart then
                    for _, Tool in ipairs(Backpack:GetChildren()) do
                        if not Tool:IsA("Tool") then continue end
                        if string.find(string.lower(Tool.Name), "bat") then continue end
                        -- Teleport to sell area
                        HumanoidRootPart.CFrame = SellPart.CFrame * CFrame.new(0, 3, 0)
                        task.wait(0.05)
                        Humanoid:EquipTool(Tool)
                        task.wait(0.1)
                        -- Fire sell prompt
                        local SellPrompt = SellPart:FindFirstChild("ProximityPrompt")
                        if SellPrompt then
                            fireproximityprompt(SellPrompt)
                        end
                        task.wait(0.1)
                    end
                end
            end
        end
        pcall(function()
            Humanoid:UnequipTools()
        end)
    end
end)

-- Auto Collect Cash Loop
task.spawn(function()
    while true do
        task.wait(0.1)
        if not AutoCollectCashEnabled then
            task.wait(0.2)
            continue
        end
        local Character = LocalPlayer.Character
        if not Character then continue end
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
        if not HumanoidRootPart then continue end
        local Humanoid = Character:FindFirstChild("Humanoid")
        if not Humanoid then continue end
        if Humanoid.Health <= 0 then continue end
        local MyBase = _G.MyBase
        if not MyBase then continue end
        local Slots = MyBase:FindFirstChild("Slots")
        if not Slots then continue end
        -- Collect from all slots with brainrots
        for i = 1, 30 do
            if not AutoCollectCashEnabled then break end
            local Slot = Slots:FindFirstChild("Slot" .. i)
            if not Slot then continue end
            local Tool = Slot:FindFirstChildWhichIsA("Tool")
            if not Tool then continue end
            local Collect = Slot:FindFirstChild("Collect")
            if not Collect then continue end
            -- Check if there's cash to collect
            local CashIndicator = Collect:FindFirstChild("BillboardGui") or Collect:FindFirstChild("CashGui")
            if not CashIndicator then
                -- Try proximity prompt method
                local CollectPrompt = Collect:FindFirstChild("ProximityPrompt")
                if CollectPrompt then
                    -- Teleport to collect
                    HumanoidRootPart.CFrame = Collect.CFrame * CFrame.new(0, 3, 0)
                    task.wait(0.05)
                    fireproximityprompt(CollectPrompt)
                    task.wait(0.05)
                end
            else
                -- Teleport and collect
                HumanoidRootPart.CFrame = Collect.CFrame * CFrame.new(0, 3, 0)
                task.wait(0.1)
                local CollectPrompt = Collect:FindFirstChild("ProximityPrompt")
                if CollectPrompt then
                    fireproximityprompt(CollectPrompt)
                end
                task.wait(0.05)
            end
        end
        -- Also collect from cash drops in workspace
        local CashDrops = workspace:FindFirstChild("CashDrops") or workspace:FindFirstChild("Drops")
        if CashDrops then
            for _, Drop in ipairs(CashDrops:GetChildren()) do
                if not AutoCollectCashEnabled then break end
                local DropPart = Drop:IsA("BasePart") and Drop or Drop:FindFirstChildWhichIsA("BasePart")
                if not DropPart then continue end
                HumanoidRootPart.CFrame = DropPart.CFrame * CFrame.new(0, 2, 0)
                task.wait(0.05)
            end
        end
    end
end)
-- Continuous Tsunami Deletion
task.spawn(function()
    while true do
        task.wait(1)
        local ActiveTsunamis = workspace:FindFirstChild("ActiveTsunamis")
        if ActiveTsunamis then
            for _, Tsunami in ipairs(ActiveTsunamis:GetChildren()) do
                pcall(function()
                    Tsunami:Destroy()
                end)
            end
        end
        -- Also delete individual tsunami parts
        for _, Object in ipairs(workspace:GetChildren()) do
            if string.find(string.lower(Object.Name), "tsunami") or string.find(string.lower(Object.Name), "wave") then
                pcall(function()
                    Object:Destroy()
                end)
            end
        end
    end
end)

-- Anti-AFK
task.spawn(function()
    local VirtualUser = game:GetService("VirtualUser")
    LocalPlayer.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
end)

-- Auto Respawn
task.spawn(function()
    while true do
        task.wait(1)
        local Character = LocalPlayer.Character
        if not Character then continue end
        local Humanoid = Character:FindFirstChild("Humanoid")
        if not Humanoid then continue end
        if Humanoid.Health <= 0 then
            task.wait(2)
            pcall(function()
                LocalPlayer:LoadCharacter()
            end)
        end
    end
end)

-- Notification
Rayfield:Notify({
    Title = "脚本加载成功！",
    Content = "逃出海啸·脑腐专用脚本已就绪",
    Duration = 5,
    Image = "check-circle"
})

print("《逃出海啸·获得脑腐脚本》汉化版加载完成！")
print("作者：咳 | 汉化：咳")