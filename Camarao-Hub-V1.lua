-- Camarão-Hub V1 - Sem espaço sobrando + rodapé

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

repeat task.wait() until LocalPlayer:FindFirstChild("PlayerGui")

local sg = Instance.new("ScreenGui")
sg.Name = "CamaraoHubV1"
sg.ResetOnSpawn = false
sg.Parent = LocalPlayer.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 254) -- +18px EXATOS pro rodapé
frame.Position = UDim2.new(0.5, -125, 0.5, -127)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = sg

local stroke = Instance.new("UIStroke")
stroke.Thickness = 3
stroke.Color = Color3.fromRGB(255, 140, 0)
stroke.Transparency = 0.35
stroke.Parent = frame

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 42)
title.BackgroundTransparency = 1
title.Text = "Camarão-Hub V1"
title.TextColor3 = Color3.fromRGB(255, 160, 0)
title.Font = Enum.Font.FredokaOne
title.TextSize = 30
title.TextStrokeTransparency = 0.75
title.TextStrokeColor3 = Color3.fromRGB(140, 70, 0)
title.Parent = frame

-- Função Toggle
local function ToggleBtn(y, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -16, 0, 38)
    btn.Position = UDim2.new(0, 8, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)

    local ind = Instance.new("Frame")
    ind.Size = UDim2.new(0, 24, 0, 24)
    ind.Position = UDim2.new(1, -40, 0.5, -12)
    ind.BackgroundColor3 = Color3.fromRGB(180,60,60)
    ind.Parent = btn
    Instance.new("UICorner", ind).CornerRadius = UDim.new(1,0)

    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        ind.BackgroundColor3 = active and Color3.fromRGB(60,255,100) or Color3.fromRGB(180,60,60)
        callback(active)
    end)
end

-- Speed
local speedConn
local function Speed(on)
    if on then
        speedConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.MoveDirection.Magnitude > 0.05 then
                local d = hum.MoveDirection
                hrp.AssemblyLinearVelocity = Vector3.new(d.X * 29.9, hrp.AssemblyLinearVelocity.Y, d.Z * 29.9)
            end
        end)
    elseif speedConn then
        speedConn:Disconnect()
        speedConn = nil
    end
end

-- Jump Boost
local jumpConn
local function JumpBoost(on)
    if on then
        jumpConn = UserInputService.JumpRequest:Connect(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.FloorMaterial ~= Enum.Material.Air then
                hrp.Velocity = Vector3.new(hrp.Velocity.X, 67, hrp.Velocity.Z)
            end
        end)
    elseif jumpConn then
        jumpConn:Disconnect()
        jumpConn = nil
    end
end

-- ESP (mantido igual ao seu)
local ESP_ON = false
local function ESP(on)
    ESP_ON = on
    for _,p in Players:GetPlayers() do
        if p ~= LocalPlayer and p.Character then
            if on then
                local root = p.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local bb = Instance.new("BillboardGui", root)
                    bb.Name = "CESP"
                    bb.Adornee = root
                    bb.Size = UDim2.new(0,140,0,35)
                    bb.StudsOffset = Vector3.new(0,3.6,0)
                    bb.AlwaysOnTop = true

                    local txt = Instance.new("TextLabel", bb)
                    txt.Size = UDim2.new(1,0,1,0)
                    txt.BackgroundTransparency = 1
                    txt.Text = p.Name
                    txt.TextColor3 = Color3.new(1,1,1)
                    txt.TextStrokeTransparency = 0.7
                    txt.Font = Enum.Font.GothamBold
                    txt.TextSize = 15

                    local hl = Instance.new("Highlight", p.Character)
                    hl.FillTransparency = 0.45
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                end
            else
                local r = p.Character:FindFirstChild("HumanoidRootPart")
                if r and r:FindFirstChild("CESP") then r.CESP:Destroy() end
                if p.Character:FindFirstChild("Highlight") then p.Character.Highlight:Destroy() end
            end
        end
    end
end

-- Allow Friends
local function AllowFriends()
    local r = ReplicatedStorage:FindFirstChild("Packages", true)
        and ReplicatedStorage.Packages:FindFirstChild("Net", true)
        and ReplicatedStorage.Packages.Net:FindFirstChild("RE/PlotService/ToggleFriends")
    if r then r:FireServer() end
end

-- Botões
ToggleBtn(42,  "Speed",         Speed)
ToggleBtn(86,  "Jump Boost",    JumpBoost)
ToggleBtn(130, "Allow Friends", AllowFriends)
ToggleBtn(174, "ESP",           ESP)

-- Rodapé colado
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 18)
footer.Position = UDim2.new(0, 0, 1, -18)
footer.BackgroundTransparency = 1
footer.Text = "Boa sorte 🍀"
footer.TextColor3 = Color3.fromRGB(190, 190, 190)
footer.Font = Enum.Font.GothamMedium
footer.TextSize = 12
footer.TextTransparency = 0.2
footer.TextXAlignment = Enum.TextXAlignment.Center
footer.Parent = frame

print("Camarão-Hub V1 carregado - compacto absoluto 🍤")
