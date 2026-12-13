--- Best guess: Manages a shop dialogue for purchasing spells from different magical circles, handling spell selection, pricing, and spellbook checks, similar to func_08BB and func_08C3.
function utility_shop_0965()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    save_answers()
    var_0000 = true
    var_0001 = {35, 55, 85, 95, 125, 145, 165, 195}
    while var_0000 do
        add_dialogue("「你想修習哪一環的法術？」")
        var_0002 = utility_select_option_index_1036({"再看看", "第一環", "第二環", "第三環", "第四環", "第五環", "第六環", "第七環", "第八環"})
        var_0002 = var_0002 - 1
        if var_0002 == 0 then
            break
        elseif var_0002 == 1 then
            var_0003 = {"再看看", "造食術", "大滅火術", "照明術", "定位術"}
            var_0004 = {0, 8, 11, 13, 14}
        elseif var_0002 == 2 then
            var_0003 = {"再看看", "附魔術", "群體解毒", "防護術", "念動力"}
            var_0004 = {0, 17, 20, 21, 22}
        elseif var_0002 == 3 then
            var_0003 = {"再看看", "治療術", "蟲群術", "群體防護", "催眠術"}
            var_0004 = {0, 25, 26, 27, 31}
        elseif var_0002 == 4 then
            var_0003 = {"再看看", "具現術", "群體詛咒", "顯形術", "魔法開鎖"}
            var_0004 = {0, 32, 35, 37, 39}
        elseif var_0002 == 5 then
            var_0003 = {"再看看", "驅散結界", "大治療術", "隱形術", "火炎結界"}
            var_0004 = {0, 42, 44, 45, 46}
        elseif var_0002 == 6 then
            var_0003 = {"再看看", "恐懼術", "烈焰之環", "焰擊術", "催眠結界"}
            var_0004 = {0, 48, 50, 51, 54}
        elseif var_0002 == 7 then
            var_0003 = {"再看看", "死亡箭", "能量結界", "能量迷霧", "群體神力"}
            var_0004 = {0, 57, 59, 60, 62}
        else
            var_0003 = {"再看看", "死亡漩渦", "群體死亡", "群體隱形", "時間停止"}
            var_0004 = {0, 65, 66, 67, 71}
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