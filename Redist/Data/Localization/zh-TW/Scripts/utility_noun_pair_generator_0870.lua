--- Best guess: Generates noun pairs (e.g., "batting cage" or "batting cages"), likely for item or concept references.
function utility_noun_pair_generator_0870()
    local var_0000, var_0001, var_0002, var_0003

    var_0000 = {
        {"打擊練習場", "*"},
        {"旗杆", "*"},
        {"手指頭", "*"},
        {"鐵釘", "*"},
        {"附生植物", "*"},
        {"馬屁精", "*"},
        {"煽動政客", "*"},
        {"先知", "利潤"},
        {"膿水", "膿水"},
        {"覆蓋土", "覆蓋土"},
        {"花園地精", "*"},
        {"個人危機", "個人危機"},
        {"機智", "*"},
        {"深海探測球", "*"},
        {"果凍香料", "*"},
        {"摺紙球", "*"},
        {"聖餐餅", "*"},
        {"末日決戰", "*"},
        {"氣球型尾款", "*"}
    }
    var_0001 = random(1, math.floor(#var_0000 / 2)) --- Guess: Generates random index
    var_0002 = var_0000[var_0001 * 2 - 1][1]
    var_0003 = var_0000[var_0001 * 2][1]
    if var_0003 == "*" then
        var_0003 = var_0002
    end
    return {var_0002, var_0003}
end