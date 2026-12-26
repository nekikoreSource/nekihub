-- Copyright 2026. nekikoreSource. All rights resolved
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
infstam.Size = UDim2.new(0, 194, 0, 51)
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
