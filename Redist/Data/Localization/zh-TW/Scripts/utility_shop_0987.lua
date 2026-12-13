--- Best guess: Manages a shop dialogue for purchasing spells from different magical circles, handling spell selection, pricing, and spellbook checks, similar to func_08BB, func_08C3, and func_08C5.
function utility_shop_0987()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    save_answers()
    var_0000 = true
    var_0001 = {25, 45, 65, 85, 115, 135, 155, 185}
    while var_0000 do
        add_dialogue("「你想研習第幾環的法術？」")
        var_0002 = utility_select_option_index_1036({"再看看", "第一環", "第二環", "第三環", "第四環", "第五環", "第六環", "第七環", "第八環"})
        var_0002 = var_0002 - 1
        if var_0002 == 0 then
            break
        elseif var_0002 == 1 then
            var_0003 = {"再看看", "解毒術", "偵測陷阱", "照明術", "群體喚醒"}
            var_0004 = {0, 9, 10, 13, 15}
        elseif var_0002 == 2 then
            var_0003 = {"再看看", "解除陷阱", "火焰衝擊", "強效照明", "念力移物"}
            var_0004 = {0, 16, 18, 19, 22}
        elseif var_0002 == 3 then
            var_0003 = {"再看看", "詛咒術", "治療術", "麻痺術", "毒殺術"}
            var_0004 = {0, 24, 25, 28, 30}
        elseif var_0002 == 4 then
            var_0003 = {"再看看", "閃電術", "標記術", "回歸術", "通靈術"}
            var_0004 = {0, 33, 34, 36, 38}
        elseif var_0002 == 5 then
            var_0003 = {"再看看", "魅惑術", "狂舞術", "爆裂術", "強效治療"}
            var_0004 = {0, 40, 41, 43, 44}
        elseif var_0002 == 6 then
            var_0003 = {"再看看", "分身術", "魔法風暴", "毒霧結界", "催眠結界"}
            var_0004 = {0, 49, 52, 53, 54}
        elseif var_0002 == 7 then
            var_0003 = {"再看看", "煉金術", "延遲爆破", "群體魅惑", "復原術"}
            var_0004 = {0, 56, 58, 61, 63}
        else
            var_0003 = {"再看看", "末日浩劫", "復活術", "召喚術", "天劍斬"}
            var_0004 = {0, 64, 68, 69, 70}
        end
        add_dialogue("「你想購買哪個法術？」")
        var_0005 = utility_select_option_index_1036(var_0003)
        if var_0005 == 1 then
            add_dialogue("「好的。」")
            break
        end
        var_0006 = var_0004[var_0005]
        var_0007 = var_0001[var_0002]
        var_0008 = var_0003[var_0005]
        add_dialogue("「習得 " .. var_0008 .. " 法術需要花費 " .. var_0007 .. " 枚金幣。」")
        var_0009 = spell_declined_1059(var_0007, var_0006)
        if var_0009 == 1 then
            add_dialogue("「成交！」")
        elseif var_0009 == 2 then
            add_dialogue("「你沒有魔法書。」")
            var_0000 = false
        elseif var_0009 == 3 then
            add_dialogue("「你的金幣不夠買這個法術！」")
        elseif var_0009 == 4 then
            add_dialogue("「你已經學會那個法術了！」")
        end
        add_dialogue("「還要再看看別的法術嗎？」")
        var_0000 = ask_yes_no()
    end
    restore_answers()
    return
end