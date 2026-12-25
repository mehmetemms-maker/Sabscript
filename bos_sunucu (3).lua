local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local UIS = game:GetService("UserInputService")

local TUS = Enum.KeyCode.H
local EN_FAZLA = 1 -- sunucudaki en fazla kisi
local player = Players.LocalPlayer
local parent = gethui and gethui() or player:WaitForChild("PlayerGui")

local eski = parent:FindFirstChild("BosSunucu")
if eski then eski:Destroy() end

local function yap(sinif, ozellik, ust)
	local o = Instance.new(sinif)
	for k, v in pairs(ozellik) do o[k] = v end
	o.Parent = ust
	return o
end
local function kose(o) yap("UICorner", {CornerRadius = UDim.new(0, 10)}, o) end

local beyaz = Color3.new(1, 1, 1)
local gui = yap("ScreenGui", {Name = "BosSunucu", ResetOnSpawn = false}, parent)
local panel = yap("Frame", {Size = UDim2.fromOffset(240, 140), Position = UDim2.new(0.5, -120, 0.3, 0),
	BackgroundColor3 = Color3.fromRGB(22, 22, 28), Active = true}, gui)
kose(panel)

local function yazi(sinif, metin, x, y, w, h, renk)
	local o = yap(sinif, {Text = metin, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
		BackgroundColor3 = renk or beyaz, BackgroundTransparency = renk and 0 or 1,
		TextColor3 = beyaz, Font = Enum.Font.GothamBold, TextSize = 15}, panel)
	kose(o)
	return o
end

yazi("TextLabel", "BOS SUNUCU", 10, 6, 180, 30)
local kapat = yazi("TextButton", "X", 204, 6, 28, 28, Color3.fromRGB(190, 60, 60))
local durum = yazi("TextLabel", "Hazir", 10, 42, 220, 24)
local buton = yazi("TextButton", "SUNUCU BUL [H]", 14, 78, 212, 46, Color3.fromRGB(70, 110, 240))

-- paneli surukleme
local surukle, basla, ilk
panel.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		surukle, basla, ilk = i, i.Position, panel.Position
	end
end)
local c1 = UIS.InputChanged:Connect(function(i)
	if surukle and (i == surukle or i.UserInputType == Enum.UserInputType.MouseMovement) then
		local d = i.Position - basla
		panel.Position = UDim2.new(ilk.X.Scale, ilk.X.Offset + d.X, ilk.Y.Scale, ilk.Y.Offset + d.Y)
	end
end)
local c2 = UIS.InputEnded:Connect(function(i)
	if i == surukle or i.UserInputType == Enum.UserInputType.MouseButton1 then surukle = nil end
end)

local denenen = {} -- ayni sunucuyu tekrar secme
local sonHata
local c4 = TeleportService.TeleportInitFailed:Connect(function(p, sonuc, mesaj)
	if p ~= player then return end
	sonHata = sonuc.Name
	warn("Teleport hatasi:", sonuc.Name, mesaj)
end)

local function bul()
	local temel = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
	local imlec
	for sayfa = 1, 5 do
		durum.Text = "Araniyor... sayfa " .. sayfa
		local url = imlec and (temel .. "&cursor=" .. imlec) or temel
		local veri = HttpService:JSONDecode(game:HttpGet(url))
		for _, s in ipairs(veri.data) do
			if s.id ~= game.JobId and not denenen[s.id] and s.playing and s.playing <= EN_FAZLA then
				return s
			end
		end
		imlec = veri.nextPageCursor
		if type(imlec) ~= "string" then break end
		task.wait(1)
	end
end

local mesgul = false
local function git()
	if mesgul then return end
	mesgul = true
	for deneme = 1, 3 do
		local ok, sunucu = pcall(bul)
		if not ok then
			durum.Text = "Hata, biraz bekle"
			break
		elseif not sunucu then
			durum.Text = "Uygun sunucu yok"
			break
		end
		denenen[sunucu.id] = true
		sonHata = nil
		durum.Text = "Gidiliyor (" .. sunucu.playing .. " kisi)"
		local tarayici = game:GetService("ReplicatedStorage"):FindFirstChild("__ServerBrowser")
		local basladi, hata = pcall(function()
			if tarayici and deneme == 1 then
				task.spawn(tarayici.InvokeServer, tarayici, "teleport", sunucu.id)
			else
				TeleportService:TeleportToPlaceInstance(game.PlaceId, sunucu.id, player)
			end
		end)
		if not basladi then
			sonHata = "Engellendi"
			warn(hata)
		end
		local t = 0
		while not sonHata and t < 10 do t += task.wait(0.5) end
		local kopyala = setclipboard or toclipboard
		if not sonHata and kopyala then
			kopyala(("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s"):format(game.PlaceId, sunucu.id))
			durum.Text = "Link kopyalandi"
			if not (tarayici and deneme == 1) then break end
		end
		durum.Text = sonHata and ("Olmadi: " .. sonHata) or "Isinlanma baslamadi"
		task.wait(2)
	end
	mesgul = false
end

buton.Activated:Connect(git)

panel.Size = UDim2.fromOffset(240, 178)
local test = yazi("TextButton", "TEST", 14, 132, 212, 34, Color3.fromRGB(60, 60, 75))
test.Activated:Connect(function()
	sonHata = nil
	durum.Text = "Test ediliyor..."
	local ok = pcall(TeleportService.Teleport, TeleportService, game.PlaceId, player)
	task.wait(10)
	durum.Text = (not ok and "Test: engelli") or (sonHata and ("Test: " .. sonHata)) or "Test: atmadi"
end)
local c3 = UIS.InputBegan:Connect(function(i, yaziyor)
	if not yaziyor and i.KeyCode == TUS then git() end
end)
kapat.Activated:Connect(function() gui:Destroy() end)
gui.Destroying:Connect(function()
	c1:Disconnect() c2:Disconnect() c3:Disconnect() c4:Disconnect()
end)
