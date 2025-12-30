-- Superman Flight Script (Command Bar)
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local flySpeed = 100 -- adjust speed
local flying = true

-- Optional: add a flying pose animation
local Animation = Instance.new("Animation")
Animation.AnimationId = "rbxassetid://507766666" -- Replace with hands-up flying animation if you have one
local animTrack = humanoid:LoadAnimation(Animation)
animTrack:Play()

-- Gravity off for flying
workspace.Gravity = 0

-- Flight loop
RunService.RenderStepped:Connect(function()
    if flying then
        local moveVector = Vector3.new(0,0,0)
        local cam = workspace.CurrentCamera
        local lookDir = cam.CFrame.LookVector

        -- WASD + Space/Shift controls
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveVector = moveVector + lookDir
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveVector = moveVector - lookDir
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveVector = moveVector - cam.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveVector = moveVector + cam.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            moveVector = moveVector + Vector3.new(0,1,0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveVector = moveVector - Vector3.new(0,1,0)
        end

        humanoidRootPart.Velocity = moveVector.Unit * flySpeed
        -- Face the direction of movement
        if moveVector.Magnitude > 0 then
            humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, humanoidRootPart.Position + moveVector)
        end
    end
end)

-- Toggle flying
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.G then
        flying = not flying
        if not flying then
            workspace.Gravity = 196.2
            humanoidRootPart.Velocity = Vector3.new(0,0,0)
            animTrack:Stop()
        else
            workspace.Gravity = 0
            animTrack:Play()
        end
    end
end)
