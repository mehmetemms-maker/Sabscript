-- Parçalı Code Sniper - Android / AnkuLua

-- ===== AYAR PENCERESİ =====
dialogInit()
addTextView("Parça sayısı: ")
addEditNumber("parca_sayisi", 3)
newRow()
addTextView("Üst satır Y: ")
addEditNumber("ust_y", 160)
newRow()
addTextView("Alt satır Y: ")
addEditNumber("alt_y", 232)
newRow()
addTextView("Kod kutusu X / Y: ")
addEditNumber("kutu_x", 864)
addEditNumber("kutu_y", 576)
newRow()
addTextView("Submit X / Y: ")
addEditNumber("submit_x", 864)
addEditNumber("submit_y", 662)
newRow()
addCheckBox("otomatik_gonder", "Submit'e otomatik bas", true)
dialogShow("Code Sniper")

local PARCA_SAYISI = parca_sayisi
local SATIRLAR = {
    Region(600, ust_y, 480, 70),
    Region(600, alt_y, 480, 70),
}
local KUTU = Location(kutu_x, kutu_y)
local SUBMIT = Location(submit_x, submit_y)
local EN_AZ, EN_COK = 2, 8              -- bir parçanın uzunluğu

-- image klasörü: büyük harfler A.png, küçükler kucuk_a.png, rakamlar 1.png
local tablo = {}
local function ekle(karakterler, onek)
    for i = 1, #karakterler do
        local c = karakterler:sub(i, i)
        table.insert(tablo, { target = onek .. c .. ".png", char = c })
    end
end
ekle("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", "")
ekle("abcdefghijklmnopqrstuvwxyz", "kucuk_")

local function oku(satir)
    local metin, bulundu = charOCRNoFindException(satir, tablo)
    if bulundu and #metin >= EN_AZ and #metin <= EN_COK then
        return metin
    end
    return nil
end

local gorulen = {}
for _, satir in ipairs(SATIRLAR) do
    local p = oku(satir)
    if p then gorulen[p] = true end
end

local toplanan = {}
toast("Dinliyorum")

while true do
    for _, satir in ipairs(SATIRLAR) do
        local p = oku(satir)
        if p and not gorulen[p] and #toplanan < PARCA_SAYISI then
            if oku(satir) == p then     -- iki kez aynı okunduysa al
                gorulen[p] = true
                table.insert(toplanan, p)
                toast(#toplanan .. "/" .. PARCA_SAYISI .. ": " .. table.concat(toplanan))
            end
        end
    end

    if #toplanan == PARCA_SAYISI then
        click(KUTU)
        wait(0.3)
        type(table.concat(toplanan))
        wait(0.2)
        if otomatik_gonder then click(SUBMIT) end
        toplanan = {}
        wait(2)
    end
    wait(0.1)
end
