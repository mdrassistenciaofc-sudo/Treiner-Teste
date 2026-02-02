-- Script Asteroide Vip

-- Services
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- LocalScript
local Script = script.Parent

-- GUI
local Frame = Instance.new("Frame")
Frame.Name = "Frame"
Frame.Parent = Script
Frame.BackgroundColor3 = Color3.new(1, 1, 1)
Frame.BackgroundTransparency = 0.5
Frame.Size = UDim2.new(0, 200, 0, 200)

local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "TextLabel"
TextLabel.Parent = Frame
TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
TextLabel.BackgroundTransparency = 1
TextLabel.Size = UDim2.new(0, 200, 0, 50)
TextLabel.Font = Enum.Font.SourceSansBold
TextLabel.Text = "Asteroide Vip"
TextLabel.TextColor3 = Color3.new(0, 0, 0)
TextLabel.TextSize = 14

local TextLabel2 = Instance.new("TextLabel")
TextLabel2.Name = "TextLabel2"
TextLabel2.Parent = Frame
TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
TextLabel2.BackgroundTransparency = 1
TextLabel2.Size = UDim2.new(0, 200, 0, 150)
TextLabel2.Font = Enum.Font.SourceSans
TextLabel2.Text = "Dobro de XP, aumentar nível, teletransportar, derrotar boos, localizar players, localizar frutas, gerar as melhores frutas"
TextLabel2.TextColor3 = Color3.new(0, 0, 0)
TextLabel2.TextSize = 12

-- Variables
local player = Players.LocalPlayer
local character = player.Character
local humanoid = character:WaitForChild("Humanoid")
local boos = {}
local players = {}
local fruits = {}
local bestFruits = {}

-- Functions
local function getBoos()
    for _, child in pairs(game.Workspace:GetDescendants()) do
        if child.Name:match("Boo") then
            table.insert(boos, child)
        end
    end
end

local function getPlayers()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= player.Name then
            table.insert(players, player)
        end
    end
end

local function getFruits()
    for _, child in pairs(game.Workspace:GetDescendants()) do
        if child.Name:match("Fruit") then
            table.insert(fruits, child)
        end
    end
end

local function getBestFruits()
    for _, fruit in pairs(fruits) do
        if fruit.Name:match("Best") then
            table.insert(bestFruits, fruit)
        end
    end
end

local function teleport()
    if character then
        local tweenInfo = TweenInfo.new(1)
        local tween = TweenService:Create(character, tweenInfo, {CFrame = CFrame.new(0, 0, 0)})
        tween:Play()
    end
end

local function killBoos()
    for _, boo in pairs(boos) do
        if boo then
            boo:Destroy()
        end
    end
end

local function findPlayers()
    for _, player in pairs(players) do
        if player.Character then
            local humanoid = player.Character:WaitForChild("Humanoid")
            if humanoid then
                print(player.Name .. " está no jogo")
            end
        end
    end
end

local function findFruits()
    for _, fruit in pairs(fruits) do
        if fruit then
            print(fruit.Name .. " está no jogo")
        end
    end
end

local function generateBestFruits()
    for _, fruit in pairs(bestFruits) do
        if fruit then
            fruit:Destroy()
        end
    end
    for _, fruit in pairs(fruits) do
        if fruit then
            local bestFruit = fruit:Clone()
            bestFruit.Name = "Best " .. fruit.Name
            bestFruit.Parent = game.Workspace
        end
    end
end

-- Event handlers
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.E then
        teleport()
    elseif input.KeyCode == Enum.KeyCode.R then
        killBoos()
    elseif input.KeyCode == Enum.KeyCode.T then
        findPlayers()
    elseif input.KeyCode == Enum.KeyCode.Y then
        findFruits()
    elseif input.KeyCode == Enum.KeyCode.U then
        generateBestFruits()
    end
end)

-- Initialize
getBoos()
getPlayers()
getFruits()
getBestFruits()