local ThatRus
local InputedSeed

function RandomSeed()
	local R = ""
	for i = 1, math.random(3,16) do
        R = R .. tostring(math.random(0,9))
    end
	return R
end

function init()
	ThatRus = UiGetLanguage() == 7
	InputedSeed = RandomSeed()
end

function draw()
	UiFont("bold.ttf", 24)
	UiMakeInteractive()
	
	local w = UiWidth ()
	local h = UiHeight()
	
	local Step  = h/16
	local Scale = (w / 1920) * (h / 1080)
	
	UiPush()
		UiColor(0.5, 0.5, 0.5)
		UiRect(w, h)
	UiPop()
	
	UiAlign("center middle")
	
	UiPush()
		UiTranslate(0, Step)
		UiPush()
			UiTranslate(w/2, 0)
			UiScale(2 * Scale)
			UiText(ThatRus and "Квартира" or "Kvartira")
		UiPop()
		
		UiTranslate(0, Step)
		UiPush()
			UiTranslate(w/2, 0)
			UiText(ThatRus and "Сид" or "Seed")
		UiPop()
		
		UiTranslate(0, Step)
		UiPush()
			UiTranslate(w/2, 0)
			local NewInputedSeed = UiTextInput(InputedSeed, 200 * Scale, 20 * Scale)
			if #NewInputedSeed <= 16 and NewInputedSeed ~= InputedSeed then
				InputedSeed = NewInputedSeed:gsub("%D", "")
				InputedSeed = #InputedSeed > 16 and InputedSeed:sub(1,16) or InputedSeed
			end
			
			UiTranslate(175 * Scale, 0)
			if UiTextButton(ThatRus and "Случайный" or "Random") then InputedSeed = RandomSeed() end
		UiPop()
		
		UiTranslate(0, Step * 2)
		UiPush()
			local Total = 6

			for i = 0, Total - 1 do
				UiPush()
					UiTranslate(((i + 1) / (Total + 1)) * (w), 0)
					UiScale(3 * Scale)
					if UiImageButton("image.png") then end
				UiPop()
			end
		UiPop()
	UiPop()
	
	UiTranslate(0, h - Step)
	UiPush()
		UiTranslate(w/2, 0)
		if UiTextButton(ThatRus and "Старт" or "Start") then
			if #InputedSeed ~= 0 then
				StartLevel("main","MOD/main2.xml")
			end
		end
	UiPop()
end
