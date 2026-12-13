--- Best guess: Generates a random phrase from a predefined list, likely for NPC dialogue or a dramatic effect.
---@return string phrase A randomly selected phrase
function utility_random_phrase_0875()
    local var_0000, var_0001, var_0002

    var_0000 = {"趁我不知情時", "在沒辦妥正式文件的情況下", "歷經千秋萬世", "力排萬難地"}
    table.insert(var_0000, {"跟你母親一起", "拐彎抹角地", "言外之意地", "明明白白地", "焦躁不安地"})
    var_0001 = random2(#var_0000, 1)
    var_0002 = var_0000[var_0001]
    return var_0002
end