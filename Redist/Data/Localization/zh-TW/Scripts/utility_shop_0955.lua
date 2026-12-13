--- Best guess: Manages a shop dialogue for purchasing spells from different magical circles, handling spell selection, pricing, and spellbook checks.
function utility_shop_0955(eventid)
    start_conversation()
    local var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010

    save_answers()
    var_0001 = true
    var_0002 = {20, 40, 60, 80, 100, 130, 150, 180}
    while var_0001 do
        add_dialogue("「你對哪一環的法術感興趣？」")
        var_0003 = utility_select_option_index_1036({"再看看", "第一環", "第二環", "第三環", "第四環", "第五環", "第六環", "第七環", "第八環"})
        var_0003 = var_0003 - 1
        if var_0003 == 0 then
            break
        elseif var_0003 == 1 then
            var_0004 = {"再看看", "照明術", "造食術", "解毒術", "偵測陷阱"}
            var_0005 = {0, 13, 8, 9, 10}
        elseif var_0003 == 2 then
            var_0004 = {"再看看", "巫師之眼", "念動力", "防護術", "破除陷阱"}
            var_0005 = {0, 23, 22, 21, 16}
        elseif var_0003 == 3 then
            var_0004 = {"再看看", "治療術", "千里眼", "催眠術", "群體防護"}
            var_0005 = {0, 25, 29, 31, 27}
        elseif var_0003 == 4 then
            var_0004 = {"再看看", "標記術", "歸返術", "通靈術", "魔法開鎖"}
            var_0005 = {0, 34, 36, 38, 39}
        elseif var_0003 == 5 then
            var_0004 = {"再看看", "隱形術", "魅惑術", "火炎結界", "狂舞術"}
            var_0005 = {0, 45, 40, 46, 41}
        elseif var_0003 == 6 then
            var_0004 = {"再看看", "分身術", "催眠結界", "恐懼術", "魔法風暴"}
            var_0005 = {0, 49, 54, 48, 52}
        elseif var_0003 == 7 then
            var_0004 = {"再看看", "群體神力", "能量迷霧", "完全復原", "能量結界"}
            var_0005 = {0, 62, 60, 63, 59}
        else
            var_0004 = {"再看看", "復活術", "時間停止", "魔劍斬", "群體隱形"}
            var_0005 = {0, 68, 71, 70, 67}
        end
        add_dialogue("「你想購買哪個法術？」")
        var_0006 = utility_select_option_index_1036(var_0004)
        if var_0006 == 1 then
            add_dialogue("「好吧。」")
            break
        end
        var_0007 = var_0005[var_0006]
        var_0008 = var_0002[var_0003]
        var_0009 = var_0004[var_0006]
        add_dialogue("「『" .. var_0009 .. "』法術需要 " .. var_0008 .. " 枚金幣。」")
        var_0010 = spell_declined_1059(var_0008, var_0007)
        if var_0010 == 1 then
            add_dialogue("「成交！」")
        elseif var_0010 == 2 then
            add_dialogue("「你並沒有法術書。」")
            var_0001 = false
        elseif var_0010 == 3 then
            add_dialogue("「你身上的金幣不夠買那個！」")
        elseif var_0010 == 4 then
            add_dialogue("「你已經學會那個法術了！」")
        end
        add_dialogue("「還想再看看其他法術嗎？」")
        var_0001 = ask_yes_no()
    end
    restore_answers()
    return
end