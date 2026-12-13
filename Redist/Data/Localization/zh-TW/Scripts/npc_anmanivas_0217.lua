--- Best guess: Manages Anmanivas's dialogue in Vesper, a hostile gargoyle who may attack the player due to resentment toward humans.
function npc_anmanivas_0217(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000D, var_000E, var_000F

    if eventid == 1 then
        switch_talk_to(217)
        var_0000 = get_npc_name(217)
        var_0001 = get_npc_name(218)
        var_0002 = get_player_name()
        var_0003 = get_lord_or_lady()
        var_0004 = "聖者"
        var_0005 = get_alignment(var_0000)
        if var_0005 == 1 then
            add_dialogue("這名石像鬼的恨意如此深沉，竟抵抗住了法術。")
            set_alignment(2, var_0000)
            set_alignment(2, var_0001)
            return
        end
        var_0006 = get_schedule_type(var_0000)
        if var_0006 == 16 then
            start_conversation()
            add_answer({"告辭", "職業", "姓名"})
            add_dialogue("這名石像鬼瞪著你，對被打擾顯得十分不悅。")
            while true do
                local answer = get_answer()
                if answer == "姓名" then
                    add_dialogue("「無意告訴你！給我報上名來，你們是誰！」")
                    remove_answer("姓名")
                    var_0007 = utility_select_option_string_1035({var_0003, var_0004, var_0002})
                    if var_0007 == var_0004 then
                        add_dialogue("當石像鬼抬頭望向你時，怒容頓時浮現於臉上。他猛然起身，打翻了桌上的飲料。")
                        var_0008 = 0
                        var_0009 = get_party_list2()
                        for _ = 1, var_0009 do
                            var_0008 = var_0008 + 1
                        end
                        if var_0008 == 1 then
                            var_000D = "人類"
                            var_000E = " 他指著你說道。"
                        else
                            var_000D = "人類"
                            var_000E = " 他指著你和你的夥伴們說道。"
                        end
                        add_dialogue("\"「^\" .. var_000D .. \"！」\" .. var_000E .. \" 「正是我們不幸的根源。」\"")
                        var_000F = npc_id_in_party(218)
                        if not var_000F then
                            second_speaker(218, 0, "他身旁的石像鬼也隨之站了起來。")
                            second_speaker(218, 0, "\"「正是我們貧困的原因。受死吧，\" .. var_000D .. \"，受死吧！」\"")
                            add_dialogue("那兩名石像鬼輕而易舉地將擋路的桌子推開，朝你猛撲而來。")
                        else
                            add_dialogue("他輕而易舉地將擋路的桌子推開，朝你猛撲而來。")
                        end
                        set_schedule_type(0, var_0000)
                        set_schedule_type(0, var_0001)
                        set_alignment(2, var_0000)
                        set_alignment(2, var_0001)
                        return
                    else
                        add_dialogue("「叫你給我滾！」")
                        return
                    end
                elseif answer == "職業" then
                    add_dialogue("「什麼也沒有！」他兇狠地瞪著你。")
                    remove_answer("職業")
                elseif answer == "告辭" then
                    add_dialogue("他冷哼一聲，示意要你退下。")
                    return
                end
            end
        else
            add_dialogue("那名石像鬼經過時雖惡狠狠地瞪了你一眼，但似乎一心急著趕往目的地，無暇理會你。")
            return
        end
    elseif eventid == 0 then
        return
    end
    return
end