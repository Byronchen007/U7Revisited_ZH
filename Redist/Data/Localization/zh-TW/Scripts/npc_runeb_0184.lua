--- Best guess: Manages Runeb's dialogue in Terfin, a volatile Fellowship clerk with a sinister plot to destroy the altars and frame Quan.
function npc_runeb_0184(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 1 then
        switch_talk_to(184)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_npc_name(184)
        if var_0000 == 7 then
            var_0002 = utility_distance_under_20_1020(185, 184)
            if var_0002 then
                add_dialogue("這名石像鬼轉向你，皺起眉頭。他舉起碩大的手放到嘴邊，用一根手指比在唇前示意噤聲。友誼會的集會正在進行中。")
            else
                add_dialogue("這名石像鬼顯然急著辦事，完全無視於你。")
            end
            return
        end
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if not get_flag(585) then
            add_dialogue("這名石像鬼兇狠地瞪著你。從他龐大的體型來看，絕對是個棘手的強敵。")
            set_flag(585, true)
        else
            add_dialogue("「要問你需要什麼？」Runeb 說道。")
        end
        if get_flag(595) then
            add_answer("毀壞祭壇")
        end
        if get_flag(576) then
            add_answer("陷害 Quan")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Runeb。」")
                set_flag(597, true)
                add_answer("Runeb")
                remove_answer("姓名")
                if get_flag(575) then
                    add_answer("毀壞祭壇")
                end
                if get_flag(576) then
                    add_answer("陷害 Quan")
                end
            elseif answer == "職業" then
                add_dialogue("「是友誼會書記。」")
            elseif answer == "Runeb" then
                add_dialogue("「意思是『忙碌之人』。」他語帶諷刺地說道。")
                remove_answer("Runeb")
            elseif answer == "友誼會" then
                var_0003 = is_player_wearing_fellowship_medallion()
                if var_0003 then
                    add_dialogue("「在此處設有分會。每晚於尋常時辰聚會。」")
                else
                    add_dialogue("「此刻還有更要緊之事待辦。過後再來問我，人類。」")
                end
                remove_answer("友誼會")
            elseif answer == "陷害 Quan" or answer == "毀壞祭壇" then
                utility_set_party_quest_prop8_1041(100)
                add_dialogue("「很遺憾你知道了這件事。現在必須殺了 Sarpling。」他朝你咧嘴一笑。")
                add_dialogue("「現在必須殺了你！」")
                set_schedule_type(0, var_0001)
                set_alignment(2, var_0001)
                return
            elseif answer == "告辭" then
                add_dialogue("他等著你離開後，才回去繼續手頭上的事。")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end