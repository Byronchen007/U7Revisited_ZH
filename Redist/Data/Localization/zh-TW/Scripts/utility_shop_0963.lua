--- Best guess: Manages a shop dialogue for purchasing spells from different magical circles, similar to func_08BB, with different spell selections and pricing.
function utility_shop_0963()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    save_answers()
    var_0000 = true
    var_0001 = {25, 45, 65, 85, 115, 135, 155, 185}
    while var_0000 do
        add_dialogue("「你想修習哪一環的法術？」")
        var_0002 = utility_select_option_index_1036({"再看看", "第一環", "第二環", "第三環", "第四環", "第五環", "第六環", "第七環", "第八環"})
        var_0002 = var_0002 - 1
        if var_0002 == 0 then
            break
        elseif var_0002 == 1 then
            var_0003 = {"再看看", "解毒術", "偵測陷阱", "大點火術", "定位術"}
            var_0004 = {0, 9, 10, 12, 14}
        elseif var_0002 == 2 then
            var_0003 = {"再看看", "破除陷阱", "附魔術", "防護術", "巫師之眼"}
            var_0004 = {0, 16, 17, 21, 23}
        elseif var_0002 == 3 then
            var_0003 = {"再看看", "蟲群術", "麻痺術", "千里眼", "毒擊術"}
            var_0004 = {0, 26, 28, 29, 30}
        elseif var_0002 == 4 then
            var_0003 = {"再看看", "標記術", "歸返術", "通靈術", "魔法開鎖"}
            var_0004 = {0, 34, 36, 38, 39}
        elseif var_0002 == 5 then
            var_0003 = {"再看看", "驅散結界", "爆裂術", "隱形術", "群體催眠"}
            var_0004 = {0, 42, 43, 45, 47}
        elseif var_0002 == 6 then
            var_0003 = {"再看看", "烈焰之環", "魔法風暴", "劇毒結界", "震地術"}
            var_0004 = {0, 50, 52, 53, 55}
        elseif var_0002 == 7 then
            var_0003 = {"再看看", "死亡箭", "延遲爆破", "能量結界", "能量迷霧"}
            var_0004 = {0, 57, 58, 59, 60}
        else
            var_0003 = {"再看看", "死亡漩渦", "群體死亡", "召喚術", "魔劍斬"}
            var_0004 = {0, 65, 66, 69, 70}
        end
        add_dialogue("「你想購買哪個法術？」")
        var_0005 = utility_select_option_index_1036(var_0003)
        if var_0005 == 1 then
            add_dialogue("「好吧。」")
            break
        end
        var_0006 = var_0004[var_0005]
        var_0007 = var_0001[var_0002]
        var_0008 = var_0003[var_0005]
        add_dialogue("「『" .. var_0008 .. "』法術需要 " .. var_0007 .. " 枚金幣。」")
        var_0009 = spell_declined_1059(var_0007, var_0006)
        if var_0009 == 1 then
            add_dialogue("「成交！」")
        elseif var_0009 == 2 then
            add_dialogue("「你並沒有法術書。」")
            var_0000 = false
        elseif var_0009 == 3 then
            add_dialogue("「你身上的金幣不夠買那個！」")
        elseif var_0009 == 4 then
            add_dialogue("「你已經學會那個法術了！」")
        end
        add_dialogue("「還想再看看其他法術嗎？」")
        var_0000 = ask_yes_no()
    end
    restore_answers()
    return
end