--- Best guess: Generates verb conjugations (e.g., "collate", "collating"), possibly for event triggers.
function utility_verb_conjugation_gen_0873(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    var_0000 = {
        {"整理歸檔", "整理歸檔", "整理歸檔"},
        {"炙燒", "*", "*"},
        {"呱呱叫", "*", "*"},
        {"高效小睡", "高效小睡", "高效小睡"},
        {"拓展人脈", "*", "*"},
        {"召喚", "召喚", "召喚"},
        {"四處奔走造勢", "*", "*"},
        {"抗議", "*", "*"},
        {"噴吐", "*", "*"},
        {"棲居", "*", "*"},
        {"審查刪節", "*", "*"},
        {"裁員", "裁員", "裁員"},
        {"輻射照射", "輻射照射", "輻射照射"},
        {"乾洗處理", "乾洗處理", "乾洗處理"}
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