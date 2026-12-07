-- hxkanisbest | Sena Hub Loader + HX Logo
loadstring(game:HttpGet("https://raw.githubusercontent.com/LSSOPS/OpenSource/refs/heads/main/Senav6.2Hub_Steal_An_Egg.lua"))()

task.wait(3)

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

if CoreGui:FindFirstChild("hxkanisbest_Logo") then
    CoreGui.hxkanisbest_Logo:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "hxkanisbest_Logo"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 9999
ScreenGui.Parent = CoreGui

local HX = Instance.new("TextButton")
HX.Size = UDim2.new(0, 55, 0, 55)
HX.Position = UDim2.new(0, 20, 1, -75)
HX.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
HX.Text = "HX"
HX.TextColor3 = Color3.fromRGB(255, 30, 30)
HX.TextSize = 22
HX.Font = Enum.Font.GothamBold
HX.AutoButtonColor = false
HX.Parent = ScreenGui

local corner = Instance.new("UICorner", HX)
corner.CornerRadius = UDim.new(1, 0)

local stroke = Instance.new("UIStroke", HX)
stroke.Color = Color3.fromRGB(200, 20, 20)
stroke.Thickness = 2.5

task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(stroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 5}):Play()
        task.wait(0.8)
        TweenService:Create(stroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 2.5}):Play()
        task.wait(0.8)
    end
end)

HX.MouseButton1Click:Connect(function()
    for _, gui in pairs(CoreGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "hxkanisbest_Logo" then
            pcall(function()
                gui.Enabled = not gui.Enabled
            end)
        end
    end
end)
