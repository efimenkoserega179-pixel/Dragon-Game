local function show2DHint(boardGui, fromSquareName, toSquareName)
	-- Удаляем старые подсветки
	for _, tile in ipairs(boardGui:GetChildren()) do
		if tile:IsA("GuiObject") then
			local oldHint = tile:FindFirstChild("HintOverlay")
			if oldHint then
				oldHint:Destroy()
			end
		end
	end

	-- Функция создания полупрозрачного маркера на клетке
	local function createMarker(squareName, color)
		local tile = boardGui:FindFirstChild(squareName)
		if tile then
			local overlay = Instance.new("Frame")
			overlay.Name = "HintOverlay"
			overlay.Size = UDim2.fromScale(1, 1)
			overlay.BackgroundColor3 = color
			overlay.BackgroundTransparency = 0.5
			overlay.BorderSizePixel = 0
			overlay.ZIndex = tile.ZIndex + 1
			overlay.Parent = tile
		end
	end

	createMarker(fromSquareName, Color3.fromRGB(255, 221, 0)) -- Откуда ходить
	createMarker(toSquareName, Color3.fromRGB(0, 255, 100))   -- Куда ставить
end
return show2DHint
