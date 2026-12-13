--- Best guess: Generates verb conjugations (e.g., "lactate", "lactated"), likely for dialogue or actions.
---@return table conjugations A table containing {present, past, present_participle} verb forms
function utility_verb_conjugation_generator_0872()
    local var_0000, var_0001, var_0002, var_0003, var_0004

    var_0000 = {
        {"泌乳", "泌乳", "泌乳"},
        {"卑躬屈膝", "卑躬屈膝", "卑躬屈膝"},
        {"釀造", "*", "*"},
        {"消化", "*", "*"},
        {"抱怨", "*", "*"},
        {"發傻", "*", "*"},
        {"哄堂大笑", "*", "*"},
        {"遊蕩", "*", "*"},
        {"兜售拉客", "*", "*"},
        {"代表", "*", "*"},
        {"詞形變化", "*", "*"},
        {"沉沒", "沉沒", "*"},
        {"收割", "*", "*"},
        {"說三道四", "*", "*"},
        {"偽造", "偽造", "*"},
        {"提告", "提告", "提告"},
        {"旋轉扭動", "旋轉扭動", "旋轉扭動"},
        {"伸展", "*", "*"},
        {"採花", "*", "*"}
    }
    var_0001 = random(1, math.floor(#var_0000 / 3)) --- Guess: Generates random index
    var_0002 = var_0000[var_0001 * 3 - 2][1]
    var_0003 = var_0000[var_0001 * 3 - 1][1]
    var_0004 = var_0000[var_0001 * 3][1]
    if var_0003 == "*" then
        var_0003 = var_0002
    end
    if var_0004 == "*" then
        var_0004 = var_0002
    end
    return {var_0002, var_0003, var_0004}
end