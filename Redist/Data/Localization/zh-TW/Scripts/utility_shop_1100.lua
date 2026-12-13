--- Best guess: Manages a magic shop interaction, allowing the purchase of spells from various circles, with spellbook and gold checks.
function utility_shop_1100()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    save_answers()
    var_0000 = true
    var_0001 = {30, 50, 70, 90, 120, 140}
    while var_0000 do
        add_dialogue("「想修習第幾環的法術？」")
        var_0002 = _SelectIndex({"再看看", "第一環", "第二環", "第三環", "第四環", "第五環", "第六環"}) - 1
        if var_0002 == 0 then
            if get_flag(3) then
                add_dialogue("「吾明白了。」")
            else
                add_dialogue("「真不明白你為何如此打擾吾！」")
            end
            break
        elseif var_0002 == 1 then
            var_0003 = {"再看看", "強效點燃", "強效熄滅", "定位術", "照明術"}
            var_0004 = {0, 12, 11, 14, 13}
        elseif var_0002 == 2 then
            var_0003 = {"再看看", "火焰衝擊", "附魔術", "解除陷阱", "強效照明"}
            var_0004 = {0, 18, 17, 16, 19}
        elseif var_0002 == 3 then
            var_0003 = {"再看看", "麻痺術", "毒殺術", "詛咒術", "蜂群術"}
            var_0004 = {0, 28, 30, 24, 26}
        elseif var_0002 == 4 then
            var_0003 = {"再看看", "閃電術", "群體詛咒", "顯形術", "召魔術"}
            var_0004 = {0, 33, 35, 37, 32}
        elseif var_0002 == 5 then
            var_0003 = {"再看看", "群體催眠", "爆裂術", "驅散結界", "火焰結界"}
            var_0004 = {0, 47, 43, 42, 46}
        else
            var_0003 = {"再看看", "火環術", "分身術", "焰擊術", "震地術"}
            var_0004 = {0, 50, 49, 51, 55}
        end
        add_dialogue("「想購買哪一個法術？」")
        var_0005 = _SelectIndex(var_0003)
        if var_0005 == 1 then
            add_dialogue("「甚好。」")
            break
        end
        var_0006 = var_0004[var_0005]
        var_0007 = var_0001[var_0002]
        var_0008 = var_0003[var_0005]
        add_dialogue("「習得此術需花費 " .. var_0007 .. " 枚金幣，用以學習 " .. var_0008 .. " 法術。」")
        var_0009 = spell_similar_to_func_0923_handles_s_1060(var_0007, var_0006)
        if var_0009 == 1 then
            add_dialogue("「成交！」")
        elseif var_0009 == 2 then
            add_dialogue("「人類，你身上並無魔法書。」")
            break
        elseif var_0009 == 3 then
            add_dialogue("「你的金幣不足以購買此法術！」")
        elseif var_0009 == 4 then
            add_dialogue("「看來你已經習得該法術了。」")
        end
        add_dialogue("「還想再看看其他法術嗎？」")
        var_0000 = select_option()
    end
    restore_answers()
end