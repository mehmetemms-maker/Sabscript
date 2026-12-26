-- LocalScript: kendi oyunundaki kod ekranının ScreenGui'sine koy
-- İsimler: TextButton "Submit", sonuç yazısı TextLabel "Sonuc"
local RunService = game:GetService("RunService")
local gui = script.Parent

local buton = gui:FindFirstChild("Submit", true)
local sonuc = gui:FindFirstChild("Sonuc", true)

if not buton or not sonuc then
	warn("Submit veya Sonuc bulunamadi, isimleri kontrol et")
	return
end

-- Sayaç yazısı yoksa script kendisi oluşturur (ekranın üst ortasında)
local sure = gui:FindFirstChild("Sure", true)
if not sure then
	sure = Instance.new("TextLabel")
	sure.Name = "Sure"
	sure.AnchorPoint = Vector2.new(0.5, 0)
	sure.Position = UDim2.fromScale(0.5, 0.08)
	sure.Size = UDim2.fromOffset(200, 50)
	sure.BackgroundColor3 = Color3.new(0, 0, 0)
	sure.TextColor3 = Color3.new(1, 1, 1)
	sure.TextScaled = true
	sure.ZIndex = 10
	sure.Text = "0.000 sn"
	sure.Parent = gui
end

local basla, baglanti

local function guncelle()
	sure.Text = string.format("%.3f sn", os.clock() - basla)
end

local function durdur()
	if not baglanti then return end
	if string.find(string.lower(sonuc.Text), "sold out", 1, true) and sonuc.Visible then
		guncelle()
		baglanti:Disconnect()
		baglanti = nil
	end
end

-- Parmak/mouse değdiği anda başlar (bırakmayı beklemez)
buton.InputBegan:Connect(function(input)
	local t = input.UserInputType
	if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
	if baglanti then return end

	sonuc.Text = "" -- eski SOLD OUT sayacı hemen durdurmasın
	basla = os.clock()
	baglanti = RunService.RenderStepped:Connect(guncelle)
end)

-- Yazı çıktığı anda durur
sonuc:GetPropertyChangedSignal("Text"):Connect(durdur)
sonuc:GetPropertyChangedSignal("Visible"):Connect(durdur)
