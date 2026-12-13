--- Best guess: Handles dialogue with Fred, a farmer at the Farmer's Market, selling meats and discussing the slaughterhouse in Paws run by Morfin, a merchant from Buccaneer's Den.
function npc_fred_0050(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    start_conversation()
    if eventid == 1 then
        switch_talk_to(50)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(50) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(179) then
            add_dialogue("你看到一位面帶友善笑容的農夫，見你走近便揮手致意。")
            set_flag(179, true)
        else
            add_dialogue("「又見面了， " .. var_0000 .. "。」Fred 說道。")
        end
        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我叫 Fred。」")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「我在 Britain 的農夫市集這兒賣肉。」")
                add_answer({"農夫市集", "肉品"})
            elseif var_0003 == "肉品" then
                add_dialogue("「這些可是你能買到最鮮美的肉品了。別虧待自己，買些嚐嚐吧。」")
                remove_answer("肉品")
                add_answer("買賣")
            elseif var_0003 == "農夫市集" then
                add_dialogue("「在農夫市集這兒，我們販售向城外農戶收購的新鮮蔬菜，還有從 Paws 屠宰場運來的肉品。」")
                remove_answer("農夫市集")
                add_answer({"Paws", "屠宰場"})
            elseif var_0003 == "屠宰場" then
                add_dialogue("「那座屠宰場是由一位名叫 Morfin 的男子經營的，他是來自 Buccaneer's Den 的大商人，生意做得可紅火了。」")
                remove_answer("屠宰場")
                add_answer({"Buccaneer's Den", "Morfin"})
            elseif var_0003 == "Morfin" then
                add_dialogue("「Morfin 這人可不尋常。若不是我對他知根知底，簡直要懷疑他暗地裡涉足了不少見不得光的勾當。」")
                remove_answer("Morfin")
            elseif var_0003 == "Buccaneer's Den" then
                add_dialogue("「Morfin 離開那裡，是因為他見那處興起的商貿威脅到自己的買賣，這才搬到了 Paws。」")
                remove_answer("Buccaneer's Den")
            elseif var_0003 == "Paws" then
                add_dialogue("「想撿便宜的話，Paws 是個不錯的去處。遺憾的是，那兒不少居民都相當貧困。那裡沒什麼熱絡的商業往來，不過在 Paws，與人打交道總得更講些人情味才行。」")
                remove_answer("Paws")
            elseif var_0003 == "買賣" then
                if var_0002 ~= 7 then
                    add_dialogue("「你得等農夫市集開張的時候再來。」")
                else
                    add_dialogue("「想買些肉品嗎？」")
                    var_0003 = select_option()
                    if var_0003 then
                        add_dialogue("「我們今天為你準備了上好的肉品， " .. var_0000 .. ".\"")
                        utility_shopfood_0908() --- Guess: Processes meat purchase
                    else
                        add_dialogue("「等你肚子餓了再回來吧，屆時我們定會好好款待你。」")
                    end
                end
                remove_answer("買賣")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「再會了， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(50) --- Guess: Gets object state
        if var_0002 == 7 then
            var_0004 = random(1, 4)
            if var_0004 == 1 then
                var_0005 = "「快來買新鮮蔬菜啊！」"
            elseif var_0004 == 2 then
                var_0005 = "「快來買上等鮮肉啊！」"
            elseif var_0004 == 3 then
                var_0005 = "「新鮮雞蛋大甩賣囉！」"
            elseif var_0004 == 4 then
                var_0005 = "「全不列顛尼亞最公道的價錢！」"
            end
            bark(50, var_0005)
        else
            utility_npc_random_bark_1070(50) --- Guess: Triggers a game event
        end
    end
end