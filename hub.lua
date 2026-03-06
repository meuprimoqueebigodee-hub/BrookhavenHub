-- Mukage Yami Hub

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local Root = Character:WaitForChild("HumanoidRootPart")

-- INTRO

local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1,0,1,0)
frame.BackgroundColor3 = Color3.fromRGB(60,0,90)
frame.Parent = gui

for i = 1,80 do
	local star = Instance.new("Frame")
	star.Size = UDim2.new(0,3,0,3)
	star.BackgroundColor3 = Color3.new(1,1,1)
	star.BorderSizePixel = 0
	star.Position = UDim2.new(math.random(),0,math.random(),0)
	star.Parent = frame
end

local text = Instance.new("TextLabel")
text.Size = UDim2.new(1,0,0.2,0)
text.Position = UDim2.new(0,0,0.4,0)
text.BackgroundTransparency = 1
text.TextScaled = true
text.TextColor3 = Color3.new(1,1,1)
text.Font = Enum.Font.GothamBold
text.Text = "Loading Hub..."
text.Parent = frame

task.wait(2)
text.Text = "Initializing Systems..."
task.wait(2)
text.Text = "Mukage yami hub"
task.wait(3)

gui:Destroy()

local Config = {
WalkSpeed = 30,
JumpPower = 80,
FlySpeed = 60
}

function SetSpeed(v)
Humanoid.WalkSpeed = v
end

function SetJump(v)
Humanoid.JumpPower = v
end

local flying = false
local BV

function Fly()

flying = not flying

if flying then

BV = Instance.new("BodyVelocity")
BV.MaxForce = Vector3.new(100000,100000,100000)
BV.Parent = Root

RunService.RenderStepped:Connect(function()
if flying and BV then
BV.Velocity = workspace.CurrentCamera.CFrame.LookVector * Config.FlySpeed
end
end)

else

if BV then
BV:Destroy()
end

end

end

print("Mukage Yami Hub carregado!")
