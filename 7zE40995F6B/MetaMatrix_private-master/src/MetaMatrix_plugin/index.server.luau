local toolbar = plugin:CreateToolbar("MetaMatrix")
local button = toolbar:CreateButton("MetaMatrix", "Opens the MetaMatrix menu.", "rbxassetid://107431373856231", "MetaMatrix")
local isOpen = false
local folder = script.Parent
local interface = folder.Interface


local Effects = require(interface.Effects)
local widgetInfo = DockWidgetPluginGuiInfo.new(
	Enum.InitialDockState.Float,
	false,
	false,
	700, 500, 
	150, 150
)

local widget = plugin:CreateDockWidgetPluginGuiAsync("MetaMatrixWidget", widgetInfo)
widget.Title = "MetaMatrix"
local mainFrame = interface:WaitForChild("MainFrame"):Clone()
mainFrame.Size = UDim2.new(1, 0, 1, 0)
mainFrame.Position = UDim2.new(0, 0, 0, 0)
mainFrame.Parent = widget

local HomePage = mainFrame.HomePage
local tutorialPage = mainFrame.TutorialPage
local returnHome = tutorialPage.rHome
local goTutorial = HomePage.tPage
local insertMM = HomePage.insertMM
local goChangelog = HomePage.goChangelog
local linkBox = tutorialPage.TextBox

linkBox.TextEditable = false 
linkBox.ClearTextOnFocus = false 
linkBox.Focused:Connect(function()
	linkBox.SelectionStart = 1
	linkBox.CursorPosition = #linkBox.Text + 1
end)

button.Click:Connect(function()
	isOpen = not isOpen
	widget.Enabled = isOpen
end)

returnHome.Activated:Connect(function()
	tutorialPage.Visible = false
	HomePage.Visible = true
end)

goTutorial.Activated:Connect(function()
	HomePage.Visible = false
	tutorialPage.Visible = true
end)
insertMM.Activated:Connect(function()
	if game.ReplicatedStorage:FindFirstChild("MetaMatrix") then
		warn("MetaMatrix already inserted!")
		return
	end

	local clone = folder.MetaMatrix:Clone()
	clone.Parent = game.ReplicatedStorage
	print('Inserted MetaMatrix!')
end)

Effects.standardInit(returnHome)
Effects.standardInit(goTutorial)
Effects.standardInit(insertMM)
Effects.standardInit(goChangelog)