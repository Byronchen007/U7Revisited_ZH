--- Best guess: Manages Chad's dialogue in Moonglow, offering light weapon training and town information, with humorous Avatar banter.
function npc_chad_0161(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    if eventid == 1 then
        switch_talk_to(161)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = "聖者"
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(497) then
            var_0003 = var_0000
        elseif not get_flag(499) then
            var_0003 = var_0002
        elseif not get_flag(498) then
            var_0003 = var_0001
        end
        if not get_flag(515) then
            add_dialogue("你看見一名身手矯健的戰士朝你的方向微笑。")
        else
            add_dialogue("Chad 微笑道：「你好， " .. var_0003 .. "。希望你近來一切順心。」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「Chad，願為你效勞， " .. var_0001 .. "。請問你尊姓大名？」")
                remove_answer("姓名")
                var_0004 = utility_select_option_string_1035({var_0001, var_0002, var_0000})
                if var_0004 == var_0000 then
                    add_dialogue("「問候你， " .. var_0000 .. "。我隨時聽候你的差遣。」")
                    set_flag(497, true)
                elseif var_0004 == var_0001 then
                    add_dialogue("「問候你， " .. var_0001 .. "。」他聳了聳肩。")
                    set_flag(498, true)
                elseif var_0004 == var_0002 then
                    add_dialogue("「當然，當然，」他笑著說。「我早該認出你就是聖者。哎呀，離你上次來訪，嗯，起碼也有兩星期了吧！」他眨了眨眼。")
                    var_0005 = npc_id_in_party(3)
                    second_speaker(3, 0, "「你是個蠢貨嗎！你那雙老花眼看不出這位就是聖者嗎？」")
                    add_dialogue("「是啊，是啊！我看得出來，」他大笑道。「那我一定是 Iolo 囉！」")
                    var_0006 = npc_id_in_party(1)
                    switch_talk_to(3)
                    if var_0006 then
                        add_dialogue("「不，混帳！他才是 Iolo！」他朝 Iolo 點了點頭。「你……是個有眼無珠的白癡！」")
                    else
                        add_dialogue("「不，混帳，你才是個有眼無珠的白癡！」")
                    end
                    hide_npc(3)
                    switch_talk_to(161)
                    set_flag(499, true)
                end
                set_flag(515, true)
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我在 Moonglow 這裡教授輕型武器的專精技巧。」")
                add_answer({"Moonglow", "訓練"})
            elseif answer == "Moonglow" then
                add_dialogue("「你想打聽這座城鎮的位置，還是想了解鎮上的居民？」")
                add_answer({"居民", "位置"})
                remove_answer("Moonglow")
            elseif answer == "位置" then
                add_dialogue("「Moonglow 位於 Britain 與 Paws 邊界正東方的島嶼上。」")
                remove_answer("位置")
            elseif answer == "居民" then
                add_dialogue("「要打聽那種消息得去問酒保 Phearcy。我認識的只有其他酒客：Tolemac 和 Morz，他們是兩個農夫。」")
                remove_answer("居民")
            elseif answer == "訓練" then
                var_0007 = get_schedule_time() -- part of the day (0-7)
                if var_0007 == 6 or var_0007 == 7 then
                    add_dialogue("「沒錯，我負責訓練學員，但只在白天授課。現在是喝酒的時間了！」")
                else
                    add_dialogue("「你願意支付 45 枚金幣來參加訓練課程嗎？」")
                    if ask_yes_no() then
                        utility_training_chad_0863(45, 4, {1})
                    else
                        add_dialogue("「好吧，也許下次你就會願意了。」")
                    end
                end
            elseif answer == "告辭" then
                add_dialogue("「記住，隨時保持機敏，讓利刃準備就緒。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(161)
    end
    return
end