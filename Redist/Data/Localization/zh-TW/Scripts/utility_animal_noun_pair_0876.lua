--- Best guess: Generates a random singular/plural noun pair from a list of animals and biological categories, appending "s" to the singular form if the plural is "*".
function utility_animal_noun_pair_0876()
    local var_0000, var_0001, var_0002, var_0003

    var_0000 = {
        "犰狳", "*",
        "章魚", "章魚",
        "有蹄類動物", "*",
        "鳳頭鸚鵡", "*",
        "雪貂", "*",
        "黃鼠狼", "*",
        "大角兔", "*",
        "鴨嘴獸", "鴨嘴獸",
        "小黑蚊", "*",
        "羊駝", "*",
        "月牛", "*",
        "雷霆駝鹿", "*",
        "大羊駝", "*",
        "鬣蜥", "*",
        "爬蟲類", "*",
        "兩棲類", "*",
        "哺乳類", "*",
        "無脊椎動物", "*"
    }
    var_0001 = random(1, #var_0000 / 2) --- Guess: Selects random index
    var_0002 = var_0000[(var_0001 * 2) - 1] --- Guess: Gets singular form
    var_0003 = var_0000[var_0001 * 2] --- Guess: Gets plural form
    if var_0003 == "*" then
        var_0003 = var_0002 --- Guess: Plural matches singular in zh-TW
    end
    return {var_0002, var_0003} --- Guess: Returns singular/plural pair
end