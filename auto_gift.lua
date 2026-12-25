local Players = game:GetService("Players")
local player = Players.LocalPlayer
local parent = gethui and gethui() or player:WaitForChild("PlayerGui")

local eski = parent:FindFirstChild("AutoGift")
if eski then eski:Destroy() end

local function yap(sinif, ozellik, ust)
	local o = Instance.new(sinif)
	for k, v in pairs(ozellik) do o[k] = v end
	o.Parent = ust
	return o
end

local beyaz = Color3.new(1, 1, 1)
local kirmizi = Color3.fromRGB(180, 30, 45)
local yesil = Color3.fromRGB(30, 150, 70)
local altin = Color3.fromRGB(255, 205, 80)

local gui = yap("ScreenGui", {Name = "AutoGift", ResetOnSpawn = false}, parent)
local panel = yap("Frame", {Size = UDim2.fromOffset(250, 150), Position = UDim2.new(1, -270, 0.35, 0),
	BackgroundColor3 = beyaz, Active = true, Draggable = true, ClipsDescendants = true}, gui)
yap("UICorner", {CornerRadius = UDim.new(0, 16)}, panel)
yap("UIStroke", {Color = altin, Thickness = 3}, panel)
yap("UIGradient", {Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(150, 20, 35), Color3.fromRGB(12, 70, 40))}, panel)

-- seker cubugu seridi
for i = 0, 27 do
	yap("Frame", {Size = UDim2.fromOffset(9, 14), Position = UDim2.fromOffset(i * 9, 0),
		BackgroundColor3 = i % 2 == 0 and beyaz or kirmizi, BorderSizePixel = 0}, panel)
end

local function yazi(metin, y, boy, renk)
	return yap("TextLabel", {Text = metin, Position = UDim2.fromOffset(10, y), Size = UDim2.new(1, -20, 0, 22),
		BackgroundTransparency = 1, TextColor3 = renk or beyaz, Font = Enum.Font.FredokaOne, TextSize = boy,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3}, panel)
end
yazi("\u{1F384} Steal A Brainrot \u{1F384}", 24, 18, altin)
yazi("\u{1F381} Auto Gift Open", 50, 15)
local durum = yazi("Kapali", 122, 12)

local buton = yap("TextButton", {Text = "KAPALI", Position = UDim2.fromOffset(35, 80), Size = UDim2.fromOffset(180, 36),
	BackgroundColor3 = kirmizi, TextColor3 = beyaz, Font = Enum.Font.FredokaOne, TextSize = 17, ZIndex = 3}, panel)
yap("UICorner", {CornerRadius = UDim.new(1, 0)}, buton)
yap("UIStroke", {Color = beyaz, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, buton)

-- yagan kar
local TweenService = game:GetService("TweenService")
for i = 1, 16 do
	local x = math.random()
	local kar = yap("TextLabel", {Text = "\u{2744}", BackgroundTransparency = 1, TextColor3 = beyaz,
		TextTransparency = 0.4, TextSize = math.random(8, 16), Size = UDim2.fromOffset(16, 16),
		Position = UDim2.new(x, 0, 0, -20), ZIndex = 2}, panel)
	TweenService:Create(kar, TweenInfo.new(math.random(30, 60) / 10, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1, false, math.random() * 4),
		{Position = UDim2.new(x, math.random(-20, 20), 1, 5)}):Play()
end

local function hediyeMi(p)
	local islem = p.ActionText:lower()
	-- calma, satin alma ve baskasina hediye etme tuslarina dokunma
	for _, k in ipairs({"steal", "buy", "purchase", "sell", "trade"}) do
		if islem:find(k) then return false end
	end
	if islem == "gift" then return false end
	local model = p:FindFirstAncestorOfClass("Model")
	if model and Players:GetPlayerFromCharacter(model) then return false end
	local metin = islem .. " " .. p.ObjectText:lower() .. " " .. p:GetFullName():lower()
	return metin:find("gift") or metin:find("present") or metin:find("unwrap")
end

local function yer(p)
	local u = p.Parent
	if u:IsA("Attachment") then return u.WorldPosition end
	if u:IsA("BasePart") then return u.Position end
	if u:IsA("Model") then return u:GetPivot().Position end
end

local acik = false
buton.Activated:Connect(function()
	acik = not acik
	buton.Text = acik and "ACIK" or "KAPALI"
	buton.BackgroundColor3 = acik and yesil or kirmizi
	durum.Text = acik and "Calisiyor" or "Kapali"
end)

task.spawn(function()
	while gui.Parent do
		if acik then
			local ok, hata = pcall(function()
				local kok = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if not kok then return end
				local bulundu = false
				for _, p in ipairs(workspace:GetDescendants()) do
					if p:IsA("ProximityPrompt") and p.Enabled and hediyeMi(p) then
						local konum = yer(p)
						if konum and (konum - kok.Position).Magnitude <= p.MaxActivationDistance + 2 then
							bulundu = true
							if fireproximityprompt then
								fireproximityprompt(p)
							else
								p:InputHoldBegin()
								task.wait(p.HoldDuration + 0.1)
								p:InputHoldEnd()
							end
						end
					end
				end
				if acik then durum.Text = bulundu and "Aciliyor" or "Yakinda hediye yok" end
			end)
			if not ok then durum.Text = "Hata (konsola bak)" warn(hata) end
		end
		task.wait(0.5)
	end
end)
