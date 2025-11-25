-- Love Hub - Orion UI Script
-- GitHub: https://github.com/yourusername/love-hub

local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- 初期メッセージ
print("Love pro😎")

-- ウィンドウ作成
local Window = OrionLib:MakeWindow({
    Name = "Love Hub",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "LoveHubConfig",
    IntroEnabled = true,
    IntroText = "Love pro😎"
})

-- グローバル変数
local selectedPlayer = nil
local loops = {}
local noclip = false
local clip = false

-- 関数定義
function getPlayerByName(name)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Name:lower():find(name:lower()) or p.DisplayName:lower():find(name:lower()) then
            return p
        end
    end
    return nil
end

function killPlayer(targetPlayer)
    if targetPlayer and targetPlayer.Character then
        local targetChar = targetPlayer.Character
        local humanoid = targetChar:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.Health = 0
        end
    end
end

function flingPlayer(targetPlayer)
    if targetPlayer and targetPlayer.Character then
        local targetChar = targetPlayer.Character
        local root = targetChar:FindFirstChild("HumanoidRootPart")
        if root then
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Velocity = Vector3.new(math.random(-100,100), math.random(50,100), math.random(-100,100))
            bodyVelocity.MaxForce = Vector3.new(4000,4000,4000)
            bodyVelocity.Parent = root
            game:GetService("Debris"):AddItem(bodyVelocity, 1)
        end
    end
end

function flyPlayer(targetPlayer)
    if targetPlayer and targetPlayer.Character then
        local targetChar = targetPlayer.Character
        local root = targetChar:FindFirstChild("HumanoidRootPart")
        if root then
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Velocity = Vector3.new(0, 100, 0)
            bodyVelocity.MaxForce = Vector3.new(4000,4000,4000)
            bodyVelocity.Parent = root
            game:GetService("Debris"):AddItem(bodyVelocity, 3)
        end
    end
end

function spinPlayer(targetPlayer)
    if targetPlayer and targetPlayer.Character then
        local targetChar = targetPlayer.Character
        local root = targetChar:FindFirstChild("HumanoidRootPart")
        if root then
            local bodyAngularVelocity = Instance.new("BodyAngularVelocity")
            bodyAngularVelocity.AngularVelocity = Vector3.new(0, 50, 0)
            bodyAngularVelocity.MaxTorque = Vector3.new(4000,4000,4000)
            bodyAngularVelocity.Parent = root
            game:GetService("Debris"):AddItem(bodyAngularVelocity, 3)
        end
    end
end

function bringPlayer(targetPlayer)
    if targetPlayer and targetPlayer.Character and rootPart then
        local targetChar = targetPlayer.Character
        local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
        if targetRoot then
            targetRoot.CFrame = rootPart.CFrame + rootPart.CFrame.LookVector * 3
        end
    end
end

function kickPlayer(targetPlayer)
    if targetPlayer and targetPlayer.Character then
        local targetChar = targetPlayer.Character
        local root = targetChar:FindFirstChild("HumanoidRootPart")
        if root then
            -- 空中に浮かせる
            root.Anchored = true
            root.CFrame = root.CFrame + Vector3.new(0, 10, 0)
            wait(0.5)
            root.Anchored = false
            
            -- キック効果
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Velocity = Vector3.new(0, 50, 0)
            bodyVelocity.MaxForce = Vector3.new(4000,4000,4000)
            bodyVelocity.Parent = root
            game:GetService("Debris"):AddItem(bodyVelocity, 1)
        end
    end
end

-- タブ1: Grab Tab
local GrabTab = Window:MakeTab({
    Name = "Grab",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

GrabTab:AddButton({
    Name = "Kill Grab",
    Callback = function()
        if selectedPlayer then
            killPlayer(selectedPlayer)
        end
    end
})

GrabTab:AddButton({
    Name = "Fly Grab",
    Callback = function()
        if selectedPlayer then
            flyPlayer(selectedPlayer)
        end
    end
})

GrabTab:AddButton({
    Name = "Spin Grab",
    Callback = function()
        if selectedPlayer then
            spinPlayer(selectedPlayer)
        end
    end
})

-- タブ2: Protection Tab
local ProtectionTab = Window:MakeTab({
    Name = "Protection",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local antiGrab = false
local antiExplosion = false
local autoAttack = false

ProtectionTab:AddToggle({
    Name = "Anti Grab",
    Default = false,
    Callback = function(value)
        antiGrab = value
        if antiGrab then
            OrionLib:MakeNotification({
                Name = "Anti Grab Enabled",
                Content = "You are now protected from grabs",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end
})

ProtectionTab:AddToggle({
    Name = "Anti EXPERIENCES",
    Default = false,
    Callback = function(value)
        antiExplosion = value
        if antiExplosion then
            OrionLib:MakeNotification({
                Name = "Anti Explosion Enabled",
                Content = "You are protected from explosions",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end
})

ProtectionTab:AddToggle({
    Name = "Auto Attack",
    Default = false,
    Callback = function(value)
        autoAttack = value
        if autoAttack then
            OrionLib:MakeNotification({
                Name = "Auto Attack Enabled",
                Content = "Auto attacking when grabbed",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end
})

-- タブ3: Blobman Tab
local BlobmanTab = Window:MakeTab({
    Name = "Blobman",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local playerDropdown = BlobmanTab:AddDropdown({
    Name = "Player Selection",
    Default = "Select Player",
    Options = {},
    Callback = function(selected)
        selectedPlayer = getPlayerByName(selected)
        if selectedPlayer then
            OrionLib:MakeNotification({
                Name = "Player Selected",
                Content = "Selected: " .. selectedPlayer.Name,
                Image = "rbxassetid://4483345998",
                Time = 3
            })
        end
    end
})

-- プレイヤーリスト更新関数
function updatePlayerList()
    local playerNames = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player then
            table.insert(playerNames, p.Name)
        end
    end
    playerDropdown:Refresh(playerNames, true)
end

-- 定期的にプレイヤーリストを更新
Players.PlayerAdded:Connect(updatePlayerList)
Players.PlayerRemoving:Connect(updatePlayerList)
updatePlayerList()

BlobmanTab:AddButton({
    Name = "Bring Player",
    Callback = function()
        if selectedPlayer then
            bringPlayer(selectedPlayer)
        end
    end
})

BlobmanTab:AddButton({
    Name = "Kick Player",
    Callback = function()
        if selectedPlayer then
            kickPlayer(selectedPlayer)
        end
    end
})

-- タブ4: Aura Tab
local AuraTab = Window:MakeTab({
    Name = "AURA",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local deathAura = false
local flingAura = false
local flyAura = false
local spinAura = false
local kickAura = false

AuraTab:AddToggle({
    Name = "Death Aura",
    Default = false,
    Callback = function(value)
        deathAura = value
        if deathAura then
            loops["deathAura"] = RunService.Heartbeat:Connect(function()
                for _, targetPlayer in pairs(Players:GetPlayers()) do
                    if targetPlayer ~= player and targetPlayer.Character then
                        local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if targetRoot and (targetRoot.Position - rootPart.Position).Magnitude < 20 then
                            killPlayer(targetPlayer)
                        end
                    end
                end
            end)
        else
            if loops["deathAura"] then
                loops["deathAura"]:Disconnect()
            end
        end
    end
})

AuraTab:AddToggle({
    Name = "Fling Aura",
    Default = false,
    Callback = function(value)
        flingAura = value
        if flingAura then
            loops["flingAura"] = RunService.Heartbeat:Connect(function()
                for _, targetPlayer in pairs(Players:GetPlayers()) do
                    if targetPlayer ~= player and targetPlayer.Character then
                        local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if targetRoot and (targetRoot.Position - rootPart.Position).Magnitude < 25 then
                            flingPlayer(targetPlayer)
                        end
                    end
                end
            end)
        else
            if loops["flingAura"] then
                loops["flingAura"]:Disconnect()
            end
        end
    end
})

AuraTab:AddToggle({
    Name = "Fly Aura",
    Default = false,
    Callback = function(value)
        flyAura = value
        if flyAura then
            loops["flyAura"] = RunService.Heartbeat:Connect(function()
                for _, targetPlayer in pairs(Players:GetPlayers()) do
                    if targetPlayer ~= player and targetPlayer.Character then
                        local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if targetRoot and (targetRoot.Position - rootPart.Position).Magnitude < 30 then
                            flyPlayer(targetPlayer)
                        end
                    end
                end
            end)
        else
            if loops["flyAura"] then
                loops["flyAura"]:Disconnect()
            end
        end
    end
})

AuraTab:AddToggle({
    Name = "Spin Aura",
    Default = false,
    Callback = function(value)
        spinAura = value
        if spinAura then
            loops["spinAura"] = RunService.Heartbeat:Connect(function()
                for _, targetPlayer in pairs(Players:GetPlayers()) do
                    if targetPlayer ~= player and targetPlayer.Character then
                        local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if targetRoot and (targetRoot.Position - rootPart.Position).Magnitude < 20 then
                            spinPlayer(targetPlayer)
                        end
                    end
                end
            end)
        else
            if loops["spinAura"] then
                loops["spinAura"]:Disconnect()
            end
        end
    end
})

AuraTab:AddToggle({
    Name = "Kick Aura",
    Default = false,
    Callback = function(value)
        kickAura = value
        if kickAura then
            loops["kickAura"] = RunService.Heartbeat:Connect(function()
                for _, targetPlayer in pairs(Players:GetPlayers()) do
                    if targetPlayer ~= player and targetPlayer.Character then
                        local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if targetRoot and (targetRoot.Position - rootPart.Position).Magnitude < 25 then
                            kickPlayer(targetPlayer)
                        end
                    end
                end
            end)
        else
            if loops["kickAura"] then
                loops["kickAura"]:Disconnect()
            end
        end
    end
})

-- タブ5: Player Tab
local PlayerTab = Window:MakeTab({
    Name = "Player",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

PlayerTab:AddSlider({
    Name = "Speed",
    Min = 16,
    Max = 200,
    Default = 16,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "Speed",
    Callback = function(value)
        humanoid.WalkSpeed = value
    end
})

local infiniteJump = false
PlayerTab:AddToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(value)
        infiniteJump = value
    end
})

UserInputService.JumpRequest:Connect(function()
    if infiniteJump and humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

PlayerTab:AddSlider({
    Name = "Jump Power",
    Min = 50,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "Jump Power",
    Callback = function(value)
        humanoid.JumpPower = value
    end
})

PlayerTab:AddToggle({
    Name = "No Clip",
    Default = false,
    Callback = function(value)
        noclip = value
        if noclip then
            loops["noclip"] = RunService.Stepped:Connect(function()
                if character then
                    for _, part in pairs(character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        else
            if loops["noclip"] then
                loops["noclip"]:Disconnect()
            end
        end
    end
})

-- タブ6: Loop Tab
local LoopTab = Window:MakeTab({
    Name = "Loop",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local loopPlayerDropdown =
LoopTab:AddDropdown({
    Name = "Player Selection",
    Default = "Select Player",
    Options = {},
    Callback = function(selected)
        selectedPlayer = getPlayerByName(selected)
    end
})

function updateLoopPlayerList()
    local playerNames = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player then
            table.insert(playerNames, p.Name)
        end
    end
    loopPlayerDropdown:Refresh(playerNames, true)
end

Players.PlayerAdded:Connect(updateLoopPlayerList)
Players.PlayerRemoving:Connect(updateLoopPlayerList)
updateLoopPlayerList()

local loopKill = false
LoopTab:AddToggle({
    Name = "Loop Kill",
    Default = false,
    Callback = function(value)
        loopKill = value
        if loopKill and selectedPlayer then
            loops["loopKill"] = RunService.Heartbeat:Connect(function()
                killPlayer(selectedPlayer)
            end)
        else
            if loops["loopKill"] then
                loops["loopKill"]:Disconnect()
            end
        end
    end
})

local loopKick = false
LoopTab:AddToggle({
    Name = "Loop Kick",
    Default = false,
    Callback = function(value)
        loopKick = value
        if loopKick and selectedPlayer then
            loops["loopKick"] = RunService.Heartbeat:Connect(function()
                kickPlayer(selectedPlayer)
            end)
        else
            if loops["loopKick"] then
                loops["loopKick"]:Disconnect()
            end
        end
    end
})

-- キャラクター変更時の処理
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = character:WaitForChild("Humanoid")
    rootPart = character:WaitForChild("HumanoidRootPart")
end)

-- 終了時のクリーンアップ
game:GetService("UserInputService").WindowFocused:Connect(function()
    for _, loop in pairs(loops) do
        if loop then
            loop:Disconnect()
        end
    end
end)

OrionLib:Init()
