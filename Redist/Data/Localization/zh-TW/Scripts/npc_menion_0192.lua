--- Best guess: Manages Menion's dialogue in Serpent's Hold, a trainer and swordsmith offering combat training and forging instructions.
function npc_menion_0192(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(192)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_type(get_npc_name(192))
        var_0002 = get_schedule_time() -- part of the day (0-7)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(617) then
            add_dialogue("這名身材魁梧、肌肉虯結的男子和善地對你微笑。")
            set_flag(617, true)
        else
            add_dialogue("「向你致敬，\\\" .. var_0000 .. \\\"，」Menion 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我便是 Menion，\\\" .. var_0000 .. \\\"。」他握了握你的手。")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是名訓練師，協助戰士變得更壯碩、更強大、更精於戰鬥。我也鍛造利劍，以配得上門生們臂膀中的神力。」")
                add_answer({"門生", "鍛造", "訓練"})
            elseif answer == "門生" then
                add_dialogue("「我教導過許多戰士如何運用他——或是她——的力量對付敵手。」")
                remove_answer("門生")
                add_answer("力量")
            elseif answer == "力量" then
                add_dialogue("「正是如此，\\\" .. var_0000 .. \\\"。有效作戰的關鍵，在於對敵人施以沉重且精準的打擊。」")
                remove_answer("力量")
                add_answer({"精準", "沉重"})
            elseif answer == "沉重" then
                add_dialogue("「體魄之力能讓攻勢有更大機會貫穿對手的護甲。顯然，在生死相搏之中，這是至關重要的目標。」")
                remove_answer("沉重")
            elseif answer == "精準" then
                add_dialogue("「毋庸贅言，人身上的某些要害比其他部位更有價值。出招最好能重創敵手使其喪失戰力，或製造足以令其分心的劇痛。」")
                remove_answer("精準")
            elseif answer == "訓練" then
                if var_0001 == 7 then
                    add_dialogue("「我收取 45 枚金幣為你訓練。你願意支付嗎？」")
                    if ask_yes_no() then
                        utility_strength_training_0958(45, 4, 0)
                    else
                        add_dialogue("「好吧。」")
                    end
                else
                    add_dialogue("「或許等我執勤工作時再談這件事會更妥當。」")
                end
            elseif answer == "鍛造" then
                add_dialogue("「你想親手鑄造一柄長劍嗎？」")
                if var_0002 == 3 or var_0002 == 4 or var_0002 == 5 then
                    var_0003 = ask_yes_no()
                    if not var_0003 then
                        add_dialogue("「也許等哪天你有較多空閒時再說吧。」")
                    else
                        add_dialogue("他微笑起來。「我很樂意指點你鍛造一把上等利刃的必備步驟。」他在卷軸上迅速寫下幾筆，隨即轉身遞給你。")
                        var_0004 = add_party_items(true, 0, 13, 797, 1)
                        if var_0004 then
                            add_dialogue("「願你的劍刃堅固又鋒利！」")
                        else
                            add_dialogue("「也許等你行囊裡的東西少一些時，我再把這份卷軸交給你。」")
                        end
                    end
                else
                    add_dialogue("「我工作時就能幫你處理這件事。」")
                end
                remove_answer("鍛造")
            elseif answer == "告辭" then
                add_dialogue("「願你臂膀中的氣力，永遠配得上你心中的意志。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(192)
    end
    return
end