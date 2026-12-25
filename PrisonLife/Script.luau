-- copyright 2026. nekikoreSource. All rights reserved
local Players = game:GetService('Players')
local Player = Players.LocalPlayer
local char = Player.Character
local PlayerGui = Player.PlayerGui
local gui = Instance.new('ScreenGui')
gui.Parent = Player.PlayerGui
local Frame = Instance.new('ImageLabel')
Frame.Parent = gui
Frame.Size = UDim2.new(0, 332, 0, 500)
Frame.BackgroundTransparency = 0
Frame.Image = getcustomasset('nekihub/PrisonLife/MainGui')
local drag = Instance.new('UIDragDetector')
drag.Parent = Frame
local TPtoMP5btn = Instance.new('ImageButton')
TPtoMP5btn.Parent = Frame
TPtoMP5btn.Size = UDim2.new(0, 256, 0, 64)
TPtoMP5btn.Image = getcustomasset('nekihub/PrisonLife/ButtonTemplate')
TPtoMP5btn.Position = UDim2.new(.1, 0, 0.2, 0)
TPtoMP5btn.MouseButton1Click:Connect(function(a)
    local previous = Player.Character.HumanoidRootPart.Position
    Player.Character:PivotTo(CFrame.new(813.6613159179688, 97, 2229.585693359375))
    task.wait(0.1)
    Player.Character:PivotTo(CFrame.new(previous))
end)
local TPtoMP5btntext = Instance.new('TextLabel')
TPtoMP5btntext.Text = 'get MP5'
TPtoMP5btntext.Position = UDim2.new(0.5, 0, 0.5)
TPtoMP5btntext.TextColor3 = Color3.fromRGB(0, 0, 255)
TPtoMP5btntext.Parent = TPtoMP5btn
local TPtoremmingtonbtn = Instance.new('ImageButton')
TPtoremmingtonbtn.Parent = Frame
TPtoremmingtonbtn.Size = UDim2.new(0, 256, 0, 64)
TPtoremmingtonbtn.Image = getcustomasset('nekihub/PrisonLife/ButtonTemplate')
TPtoremmingtonbtn.Position = UDim2.new(.1, 0, 0.4, 0)
TPtoremmingtonbtn.MouseButton1Click:Connect(function(a)
    local previous = Player.Character.HumanoidRootPart.Position
    Player.Character:PivotTo(CFrame.new(819.8946533203125, 97, 2229.2353515625))
    task.wait(0.1)
    Player.Character:PivotTo(CFrame.new(previous))
end)
local TPtoremmingtonbtntext = Instance.new('TextLabel')
TPtoremmingtonbtntext.Text = 'get remmington'
TPtoremmingtonbtntext.Position = UDim2.new(0.5, 0, 0.5, 0)
TPtoremmingtonbtntext.TextColor3 = Color3.fromRGB(255, 0, 0)
TPtoremmingtonbtntext.Parent = TPtoremmingtonbtn
local escape = Instance.new('ImageButton')
escape.Parent = Frame
escape.Size = UDim2.new(0, 256, 0, 64)
escape.Image = getcustomasset('nekihub/PrisonLife/ButtonTemplate')
escape.Position = UDim2.new(.1, 0, 0.6, 0)
escape.MouseButton1Click:Connect(function(a)
    local previous = Player.Character.HumanoidRootPart.Position
    Player.Character:PivotTo(CFrame.new(828.2517700195312, 107.58727264404297, 2656.27197265625))
    task.wait(0.1)
    Player.Character:PivotTo(CFrame.new(previous))
end)
local escapebtntext = Instance.new('TextLabel')
escapebtntext.Text = 'escape'
escapebtntext.Position = UDim2.new(0.5, 0, 0.5, 0)
escapebtntext.TextColor3 = Color3.fromRGB(0, 255, 0)
escapebtntext.Parent = escape
local getAK47 = Instance.new('ImageButton')
getAK47.Parent = Frame
getAK47.Size = UDim2.new(0, 256, 0, 64)
getAK47.Image = getcustomasset('nekihub/PrisonLife/ButtonTemplate')
getAK47.Position = UDim2.new(.1, 0, 0.8, 0)
getAK47.MouseButton1Click:Connect(function(a)
    local previous = Player.Character.HumanoidRootPart.Position
    Player.Character:PivotTo(CFrame.new(-931.7460327148438, 92.42830657958984, 2039.181396484375))
    task.wait(0.1)
    Player.Character:PivotTo(CFrame.new(previous))

end)
local getAK47text = Instance.new('TextLabel')
getAK47text.Text = 'get AK47'
getAK47text.Position = UDim2.new(0.5, 0, 0.5, 0)
getAK47text.TextColor3 = Color3.fromRGB(255, 0, 255)
getAK47text.Parent = getAK47
local warningtext = Instance.new('TextLabel')
warningtext.Text = 'you MAY need to press these twice or more, do not spam it.'
warningtext.Parent = Frame
warningtext.Position = UDim2.new(.5, 0, 0.99, 0)
warningtext.TextColor3 = Color3.new(255, 0, 0)
