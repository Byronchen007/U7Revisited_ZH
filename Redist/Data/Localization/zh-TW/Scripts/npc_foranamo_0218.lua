--- Best guess: Manages Foranamo's dialogue in Vesper, a hostile gargoyle who may attack the player due to resentment toward humans, often alongside Anmanivas.
function npc_foranamo_0218(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000D, var_000E

    if eventid == 1 then
        switch_talk_to(218)
        var_0000 = get_npc_name(218)
        var_0001 = get_npc_name(217)
        var_0002 = get_player_name()
        var_0003 = get_lord_or_lady()
        var_0004 = "聖者"
        var_0005 = get_alignment(var_0001)
        if var_0005 == 1 then
            add_dialogue("這名石像鬼怒火中燒，竟抵抗住了這道法術。")
            set_alignment(2, var_0000)
            set_alignment(2, var_0001)
            return
        end
        var_0006 = get_schedule_type(var_0000)
        if var_0006 == 16 then
            start_conversation()
            add_answer({"告辭", "職業", "姓名"})
            add_dialogue("這名石像鬼顯然對你的冒然打擾十分不悅。")
            while true do
                local answer = get_answer()
                if answer == "姓名" then
                    add_dialogue("「毫無意願告訴你。反要質問你是何人！」")
                    remove_answer("姓名")
                    var_0007 = utility_select_option_string_1035({var_0003, var_0004, var_0002})
                    if var_0007 == var_0004 then
                        var_0008 = 0
                        var_0009 = get_party_list2()
                        for _ = 1, var_0009 do
                            var_0008 = var_0008 + 1
                        end
                        if var_0008 == 1 then
                            var_000D = "人類"
                        else
                            var_000D = "人類"
                        end
                        add_dialogue("這名石像鬼轉過頭看著你，喉間發出低吼。他站起身來，")
                        var_000E = npc_id_in_party(217)
                        if not var_000E then
                            add_dialogue("將一隻手搭在身旁另一名石像鬼的肩上。")
                            second_speaker(217, 0, "另一名石像鬼也隨之起身。他臉上閃過怒意，舉起一根手指指著你。")
                            second_speaker(217, 0, "「正是造成我們不幸的元兇，\" .. var_000D .. \"！」")
                        end
                        add_dialogue("「正是我們貧困的禍首。去死吧，\" .. var_000D .. \"，去死吧！」")
                        set_schedule_type(0, var_0000)
                        set_schedule_type(0, var_0001)
                        set_alignment(2, var_0001)
                        set_alignment(2, var_0000)
                        return
                    else
                        add_dialogue("「叫你滾開！」")
                        return
                    end
                elseif answer == "職業" then
                    add_dialogue("「沒有！」他惡狠狠地瞪著你。")
                    remove_answer("職業")
                elseif answer == "告辭" then
                    add_dialogue("他冷哼一聲，打發你走。")
                    return
                end
            end
        else
            add_dialogue("這名石像鬼僅僅停下腳步，給了你一個充滿威脅的眼神。")
            return
        end
    elseif eventid == 0 then
        return
    end
    return
end