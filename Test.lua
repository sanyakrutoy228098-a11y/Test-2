local player = game.Players.LocalPlayer
local screenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local button = Instance.new("TextButton", screenGui)

button.Size = UDim2.new(0, 200, 0, 50)
button.Position = UDim2.new(0.5, -100, 0.1, 0)
button.Text = "Включить отталкивание"
button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
button.Active = true
button.Draggable = true

local enabled = false

button.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        button.Text = "Отталкивание: ВКЛ"
        button.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    else
        button.Text = "Включить отталкивание"
        button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    end
end)

game:GetService("RunService").Heartbeat:Connect(function()
    if enabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local myRoot = player.Character.HumanoidRootPart
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local otherRoot = otherPlayer.Character.HumanoidRootPart
                
                if (myRoot.Position - otherRoot.Position).Magnitude < 7 then
                    otherRoot.AssemblyLinearVelocity = Vector3.new(0, 500, 0)
                    otherRoot.RotVelocity = Vector3.new(1000, 1000, 1000)
                end
            end
        end
    end
end)
