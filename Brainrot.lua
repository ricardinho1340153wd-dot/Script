--[[
    BRAINROT HUB V2.5
    - Auto Farm OG (Suporta nomes Rainbow)
    - Auto Farm Divino
    - Anti AFK & NoClip Automático
]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer

-- Variáveis de Controle
local Settings = {
    RemoveGuards = false,
    NoClip = false,
    SpeedOn = false,
    SpeedValue = 70,
    AutoFarmOG = false,
    AutoFarmDivino = false
}

-- Anti AFK
Player.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

-- Função de Busca e Teleporte (Lida com nomes Rainbow/Coloridos)
local function SmartTeleport(targetName)
    if not Player.Character or not Player.Character:FindFirstChild("HumanoidRootPart") then return end
    local hrp = Player.Character.HumanoidRootPart
    
    for _, v in pairs(workspace:GetDescendants()) do
        if (v:IsA("BasePart") or v:IsA("Model")) and string.find(string.lower(v.Name), string.lower(targetName)) then
            pcall(function()
                local pos = v:IsA("Model") and (v.PrimaryPart and v.PrimaryPart.CFrame or v:FindFirstChildWhichIsA("BasePart").CFrame) or v.CFrame
                hrp.CFrame = pos + Vector3.new(0, 3, 0)
            end)
            return true
        end
    end
end

-- Loops de Segundo Plano
RunService.Stepped:Connect(function()
    if (Settings.NoClip or Settings.AutoFarmOG or Settings.AutoFarmDivino) and Player.Character then
        for _, v in pairs(Player.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

task.spawn(function()
    while task.wait(0.3) do
        if Settings.AutoFarmOG then SmartTeleport("og") end
        if Settings.AutoFarmDivino then SmartTeleport("divino") end
        if Settings.SpeedOn and Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.WalkSpeed = Settings.SpeedValue
        end
    end
end)

-- Interface Simples (GUI)
local ScreenGui = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 260, 0, 380)
MainFrame.Position = UDim2.new(0.5, -130, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "BRAINROT HUB v2.5"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16

local function NewBtn(txt, pos, callback)
    local b = Instance.new("TextButton", MainFrame)
    b.Size = UDim2.new(0.9, 0, 0, 35)
    b.Position = UDim2.new(0.05, 0, 0, pos)
    b.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    b.Text = txt
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function() callback(b) end)
    return b
end

-- Botões
NewBtn("🌈 Auto Farm OG: OFF", 50, function(b)
    Settings.AutoFarmOG = not Settings.AutoFarmOG
    Settings.AutoFarmDivino = false
    b.Text = Settings.AutoFarmOG and "🌈 Auto Farm OG: ON" or "🌈 Auto Farm OG: OFF"
end)

NewBtn("✨ Auto Farm Divino: OFF", 95, function(b)
    Settings.AutoFarmDivino = not Settings.AutoFarmDivino
    Settings.AutoFarmOG = false
    b.Text = Settings.AutoFarmDivino and "✨ Auto Farm Divino: ON" or "✨ Auto Farm Divino: OFF"
end)

NewBtn("⚡ Speed Hack: OFF", 140, function(b)
    Settings.SpeedOn = not Settings.SpeedOn
    b.Text = Settings.SpeedOn and "⚡ Speed Hack: ON" or "⚡ Speed Hack: OFF"
end)

NewBtn("🚪 NoClip: OFF", 185, function(b)
    Settings.NoClip = not Settings.NoClip
    b.Text = Settings.NoClip and "🚪 NoClip: ON" or "🚪 NoClip: OFF"
end)

NewBtn("❌ Fechar Menu", 320, function() MainFrame.Visible = false end)

-- Abrir/Fechar Mobile
local Open = Instance.new("TextButton", ScreenGui)
Open.Size = UDim2.new(0, 50, 0, 50)
Open.Position = UDim2.new(0, 10, 0.4, 0)
Open.Text = "MENU"
Instance.new("UICorner", Open)
Open.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)
