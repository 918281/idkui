-- Simple Modern UI Library (Snippet Version)
-- StarterGui > ScreenGui > LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local Library = {}
Library.Theme = {
	Background = Color3.fromRGB(28, 28, 28),
	Panel = Color3.fromRGB(35, 35, 35),
	Accent = Color3.fromRGB(0, 170, 255),
	Text = Color3.fromRGB(235, 235, 235)
}

-- Utility
local function round(obj, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = obj
end

-- Window
function Library:CreateWindow(title)
	local gui = Instance.new("ScreenGui")
	gui.ResetOnSpawn = false
	gui.Parent = PlayerGui

	local main = Instance.new("Frame")
	main.Size = UDim2.fromOffset(420, 300)
	main.Position = UDim2.fromScale(0.5, 0.5)
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.BackgroundColor3 = self.Theme.Background
	main.Parent = gui
	round(main, 12)

	local top = Instance.new("Frame")
	top.Size = UDim2.new(1, 0, 0, 36)
	top.BackgroundColor3 = self.Theme.Panel
	top.Parent = main
	round(top, 12)

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Text = title
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 14
	titleLabel.TextColor3 = self.Theme.Text
	titleLabel.BackgroundTransparency = 1
	titleLabel.Size = UDim2.new(1, -40, 1, 0)
	titleLabel.Position = UDim2.fromOffset(12, 0)
	titleLabel.TextXAlignment = Left
	titleLabel.Parent = top

	local collapse = Instance.new("TextButton")
	collapse.Text = "▾"
	collapse.Font = Enum.Font.GothamBold
	collapse.TextSize = 16
	collapse.BackgroundTransparency = 1
	collapse.Size = UDim2.fromOffset(36, 36)
	collapse.Position = UDim2.fromScale(1, 0)
	collapse.AnchorPoint = Vector2.new(1, 0)
	collapse.TextColor3 = self.Theme.Text
	collapse.Parent = top

	local body = Instance.new("Frame")
	body.Position = UDim2.fromOffset(0, 36)
	body.Size = UDim2.new(1, 0, 1, -36)
	body.BackgroundTransparency = 1
	body.Parent = main

	local layout = Instance.new("UIListLayout", body)
	layout.Padding = UDim.new(0, 8)

	local open = true
	collapse.MouseButton1Click:Connect(function()
		open = not open
		body.Visible = open
	end)

	local Window = {}

	-- Section
	function Window:AddSection(name)
		local section = Instance.new("Frame")
		section.Size = UDim2.new(1, -16, 0, 40)
		section.BackgroundColor3 = Library.Theme.Panel
		section.Parent = body
		round(section, 10)

		local label = Instance.new("TextLabel")
		label.Text = name
		label.Font = Enum.Font.GothamBold
		label.TextSize = 13
		label.TextColor3 = Library.Theme.Text
		label.BackgroundTransparency = 1
		label.Position = UDim2.fromOffset(10, 8)
		label.Size = UDim2.new(1, -20, 0, 20)
		label.TextXAlignment = Left
		label.Parent = section

		local content = Instance.new("Frame")
		content.Position = UDim2.fromOffset(0, 32)
		content.Size = UDim2.new(1, 0, 0, 0)
		content.AutomaticSize = Y
		content.BackgroundTransparency = 1
		content.Parent = section

		local list = Instance.new("UIListLayout", content)
		list.Padding = UDim.new(0, 6)

		local Section = {}

		-- Button
		function Section:AddButton(text, callback)
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, -20, 0, 32)
			btn.Position = UDim2.fromOffset(10, 0)
			btn.BackgroundColor3 = Library.Theme.Background
			btn.Text = text
			btn.Font = Enum.Font.Gotham
			btn.TextSize = 12
			btn.TextColor3 = Library.Theme.Text
			btn.Parent = content
			round(btn, 8)

			btn.MouseButton1Click:Connect(function()
				if callback then callback() end
			end)
		end

		-- Toggle
		function Section:AddToggle(text, default, callback)
			local state = default or false

			local toggle = Instance.new("Frame")
			toggle.Size = UDim2.new(1, -20, 0, 32)
			toggle.Position = UDim2.fromOffset(10, 0)
			toggle.BackgroundColor3 = Library.Theme.Background
			toggle.Parent = content
			round(toggle, 8)

			local lbl = Instance.new("TextLabel")
			lbl.Text = text
			lbl.Font = Enum.Font.Gotham
			lbl.TextSize = 12
			lbl.TextColor3 = Library.Theme.Text
			lbl.BackgroundTransparency = 1
			lbl.Position = UDim2.fromOffset(10, 0)
			lbl.Size = UDim2.new(1, -60, 1, 0)
			lbl.TextXAlignment = Left
			lbl.Parent = toggle

			local box = Instance.new("Frame")
			box.Size = UDim2.fromOffset(18, 18)
			box.Position = UDim2.fromScale(1, 0.5)
			box.AnchorPoint = Vector2.new(1, 0.5)
			box.BackgroundColor3 = state and Library.Theme.Accent or Color3.fromRGB(60, 60, 60)
			box.Parent = toggle
			round(box, 4)

			toggle.InputBegan:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 then
					state = not state
					box.BackgroundColor3 = state and Library.Theme.Accent or Color3.fromRGB(60,60,60)
					if callback then callback(state) end
				end
			end)
		end

		-- Slider
		function Section:AddSlider(text, min, max, default, callback)
			local val = default or min

			local holder = Instance.new("Frame")
			holder.Size = UDim2.new(1, -20, 0, 40)
			holder.Position = UDim2.fromOffset(10, 0)
			holder.BackgroundColor3 = Library.Theme.Background
			holder.Parent = content
			round(holder, 8)

			local lbl = Instance.new("TextLabel")
			lbl.Text = text .. ": " .. val
			lbl.Font = Enum.Font.Gotham
			lbl.TextSize = 12
			lbl.TextColor3 = Library.Theme.Text
			lbl.BackgroundTransparency = 1
			lbl.Position = UDim2.fromOffset(10, 4)
			lbl.Size = UDim2.new(1, -20, 0, 16)
			lbl.TextXAlignment = Left
			lbl.Parent = holder

			local bar = Instance.new("Frame")
			bar.Size = UDim2.new(1, -20, 0, 6)
			bar.Position = UDim2.fromOffset(10, 26)
			bar.BackgroundColor3 = Color3.fromRGB(60,60,60)
			bar.Parent = holder
			round(bar, 6)

			local fill = Instance.new("Frame")
			fill.Size = UDim2.fromScale((val-min)/(max-min),1)
			fill.BackgroundColor3 = Library.Theme.Accent
			fill.Parent = bar
			round(fill, 6)

			bar.InputBegan:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 then
					local x = (i.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X
					val = math.floor(min + (max - min) * math.clamp(x,0,1))
					fill.Size = UDim2.fromScale((val-min)/(max-min),1)
					lbl.Text = text .. ": " .. val
					if callback then callback(val) end
				end
			end)
		end

		return Section
	end

	return Window
end

return Library
