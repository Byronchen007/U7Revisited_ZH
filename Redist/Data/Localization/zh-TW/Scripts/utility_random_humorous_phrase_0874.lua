--- Best guess: Generates a random humorous phrase from a predefined list, likely for NPC dialogue or a comedic effect.
---@return string phrase A randomly selected humorous phrase
function utility_random_humorous_phrase_0874()
    local var_0000, var_0001, var_0002

    var_0000 = {"在被窩之間", "抱著一顆瓜", "胸有成竹地", "在你家屋頂上", "在地底深處"}
    table.insert(var_0000, {"心驚膽戰地", "呆頭呆腦地", "在財政上", "如法炮製地", "遍及全宇宙"})
    var_0001 = random2(#var_0000, 1)
    var_0002 = var_0000[var_0001]
    return var_0002
end