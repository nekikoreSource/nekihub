
--!nolint OptionalValue
--Copyright 2026. nekikoreSource. All rights reserved
local Players = game:GetService('Players')
local Player = Players.LocalPlayer
local char = Player.Character
local N = loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-simple-notifications-243967"))()
local gamename
if not isfolder('nekihub/PrisonLife') then
    makefolder('nekihub/PrisonLife')
end
if not isfile('nekihub/PrisonLife/MainGui') then
    local File = game:HttpGet('https://github.com/nekikoreSource/nekihub/blob/main/PrisonLife/nekihub_PrisonLife.png?raw=true')
    writefile('nekihub/PrisonLife/MainGui', File)
end
if not isfile('nekihub/PrisonLife/ButtonTemplate') then
    local File2 = game:HttpGet('https://github.com/nekikoreSource/nekihub/blob/main/PrisonLife/ButtonTemplate.png?raw=true')
    writefile('nekihub/PrisonLife/ButtonTemplate', File2)
end
if game.PlaceId == 155615604 then
    gamename = 'Prison Life'
end
if game.PlaceId == 18687417158 then
    gamename = 'Forsaken'
end
if gamename == 'Prison Life' then
    N.SendNotification(1, 0, 0, 0, 5, 'Made by nekikore!', 'Loading nekihub for PrisonLife')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/nekikoreSource/nekihub/refs/heads/main/PrisonLife/Script.luau'))()
end
if gamename == 'Forsaken' then
    N.SendNotification(1, 0, 0, 0, 5, 'made by nekikore!', 'loading nekihub for Forsaken!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/nekikoreSource/nekihub/refs/heads/main/forsaken/script.luau'))()
end
