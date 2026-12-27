--!nolint OptionalValue
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local SprintingModule = require(ReplicatedStorage.Systems.Character.Game.Sprinting)

if not isfolder('nekihub') then
    makefolder('nekihub')
end
if not isfolder('nekihub/forsaken') then
    makefolder('nekihub/forsaken')
end

local host = "https://" .. "github" .. ".com"
local repo = "/nekikoreSource/nekihub/blob/main/forsaken/"

local mainGuiPath = 'nekihub/forsaken/MainGui.png'
if isfile(mainGuiPath) then
    delfile(mainGuiPath)
end
local mainData = game:HttpGet(host .. repo .. "maingui.png?raw=true")
writefile(mainGuiPath, mainData)

local btnPath = 'nekihub/forsaken/ButtonTemplate.png'
if isfile(btnPath) then
    delfile(btnPath)
end
local btnData = game:HttpGet(host .. repo .. "ButtonTemplate.png?raw=true")
writefile(btnPath, btnData)

local entryPath = 'nekihub/forsaken/Entry.png'
if isfile(entryPath) then
    delfile(entryPath)
end
local entryData = game:HttpGet(host .. repo .. "Entry.png?raw=true")
writefile(entryPath, entryData)

task.wait(0.2)

local gui = Instance.new('ScreenGui')
gui.Name = "NekihubForsaken"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = (gethui and gethui()) or CoreGui

local Frame = Instance.new('ImageLabel')
if isfile(mainGuiPath) and #readfile(mainGuiPath) > 100 then
    Frame.Image = getcustomasset(mainGuiPath)
end
Frame.Size = UDim2.new(0.411, 0, 0.489, 0)
Frame.Position = UDim2.new(0.3, 0, 0.25, 0)
Frame.BackgroundColor3 = Color3.new(0, 0, 0)
Frame.BackgroundTransparency = 0
Frame.BorderColor3 = Color3.new(1, 1, 1)
Frame.BorderSizePixel = 2
Frame.ZIndex = 1
Frame.Parent = gui

local drag = Instance.new('UIDragDetector')
drag.Parent = Frame

local infstam = Instance.new('ImageButton')
infstam.Size = UDim2.new(0, 100, 0, 25)
if isfile(btnPath) and #readfile(btnPath) > 100 then
    infstam.Image = getcustomasset(btnPath)
end
infstam.Position = UDim2.new(0.05, 0, 0.2, 0)
infstam.BackgroundColor3 = Color3.new(0, 0, 0)
infstam.BackgroundTransparency = 0
infstam.BorderColor3 = Color3.new(1, 1, 1)
infstam.BorderSizePixel = 2
infstam.ZIndex = 2
infstam.Parent = Frame

local T = Instance.new('TextLabel')
T.Size = UDim2.new(1, 0, 1, 0)
T.Position = UDim2.new(0, 0, 0, 0)
T.BackgroundTransparency = 1
T.TextColor3 = Color3.new(1, 1, 1)
T.TextSize = 16
T.Font = Enum.Font.SourceSansBold
T.ZIndex = 3
T.Text = 'Inf stamina toggle'
T.Parent = infstam

local on = false
infstam.MouseButton1Click:Connect(function()
    on = not on
    SprintingModule.StaminaLossDisabled = on
    T.Text = on and 'on' or 'off'
end)

local WSinput = Instance.new('ImageLabel')
if isfile(entryPath) and #readfile(entryPath) > 100 then
    WSinput.Image = getcustomasset(entryPath)
end
WSinput.Size = UDim2.new(0, 120, 0, 30)
WSinput.Position = UDim2.new(0.05, 0, 0.3, 0)
WSinput.BackgroundColor3 = Color3.new(0, 0, 0)
WSinput.BackgroundTransparency = 0
WSinput.ZIndex = 2
WSinput.Parent = Frame

local WSTI = Instance.new('TextBox')
WSTI.Parent = WSinput
WSTI.Size = UDim2.new(1, 0, 0.72, 0)
WSTI.Position = UDim2.new(0, 0, 0, 0)
WSTI.BackgroundTransparency = 1
WSTI.TextColor3 = Color3.new(0, 0, 0)
WSTI.Text = ''
WSTI.ZIndex = 3

local WST = Instance.new('ImageButton')
if isfile(btnPath) and #readfile(btnPath) > 100 then
    WST.Image = getcustomasset(btnPath)
end
WST.Size = UDim2.new(0.25, 0, 0.1, 0)
WST.Position = UDim2.new(0.5, 0, 0.3, 0)
WST.BackgroundColor3 = Color3.new(0, 0, 0)
WST.BackgroundTransparency = 0
WST.ZIndex = 2
WST.Parent = Frame
WST.MouseButton1Click:Connect(function()
    local SPEED = tonumber(WSTI.Text)
    if SPEED then
        SprintingModule.MinStamina = SPEED
        print("clicked, set to", SPEED)
    end
end)

local WSTT = Instance.new('TextLabel')
WSTT.Parent = WST
WSTT.Size = UDim2.new(1, 0, 1, 0)
WSTT.Text = '<- Set MinStamina'
WSTT.BackgroundTransparency = 1
WSTT.TextColor3 = Color3.new(0, 0, 1)
WSTT.ZIndex = 3
