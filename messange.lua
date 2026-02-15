
local sg = Instance.new("ScreenGui")
local main = Instance.new("Frame")
local image = Instance.new("ImageLabel")
local txt = Instance.new("TextLabel")

sg.Parent = game:GetService("StarterGui")
main.Parent = sg
main.Size = UDim2.new(0, 400, 0, 100)
main.Position = UDim2.new(0.5, -200, 0, -100)
main.BackgroundTransparency = 1

image.Parent = main
image.Size = UDim2.new(0, 80, 0, 80)
image.Position = UDim2.new(0, 10, 0.5, -40)
image.BackgroundTransparency = 1
image.Image = avatar

txt.Parent = main
txt.Size = UDim2.new(0, 280, 0, 80)
txt.Position = UDim2.new(0, 100, 0.5, -40)
txt.BackgroundTransparency = 1
txt.TextStrokeTransparency = 0
txt.TextColor3 = Color3.new(1,1,1)
txt.TextScaled = true
txt.Text = Name.. ": ".. Messange

for i = 0, 1, 0.01 do
	main.Position = UDim2.new(0.5, -200, i * 0.3, -100)
	image.ImageTransparency = 1 - i
	txt.TextTransparency = 1 - i
	txt.TextStrokeTransparency = 1 - i
	task.wait()
end
task.wait(5)
for i = 1, 0, -0.01 do
	image.ImageTransparency = 1 - i
	txt.TextTransparency = 1 - i
	txt.TextStrokeTransparency = 1 - i
	task.wait()
end
sg:Destroy()
