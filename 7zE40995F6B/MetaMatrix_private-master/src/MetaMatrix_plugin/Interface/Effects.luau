local Effects = {}
local ts = game:GetService('TweenService')

function Effects.standardInit(b)
	local shadow = b:WaitForChild('UIShadow')
	local info = TweenInfo.new(.1, Enum.EasingStyle.Sine)
	local cInfo = TweenInfo.new(.2, Enum.EasingStyle.Exponential)
	
	local stroke = b:WaitForChild('UIStroke')
	
	local shadowOn = ts:Create(shadow, info, {Color = Color3.fromRGB(255, 255, 255)})
	local shadowOff = ts:Create(shadow, info, {Color = Color3.fromRGB(0, 0, 0)})
	local strokeOn = ts:Create(stroke, info, {Color = Color3.fromRGB(255, 255, 255)})
	local strokeOff = ts:Create(stroke, info, {Color = Color3.fromRGB(0, 0, 0)})
	local shadowReveal = ts:Create(shadow, cInfo, {Transparency = 0.65})
	local shadowHide = ts:Create(shadow, cInfo, {Transparency = 1})
	
	b.MouseEnter:Connect(function() 
		shadowOn:Play() strokeOn:Play()
	end)
	b.MouseLeave:Connect(function()
		shadowOff:Play() strokeOff:Play()
	end)
	b.MouseButton1Down:Connect(function()
		shadowHide:Play()
	end)
	b.MouseButton1Up:Connect(function()
		shadowReveal:Play()
	end)
end

return Effects
