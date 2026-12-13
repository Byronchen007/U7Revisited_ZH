--- Best guess: Manages Gilberto's dialogue, discussing the Trinsic murder, his attack, and dock duties, with password verification.
function npc_gilberto_0013(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 0 then
        return
    end

    start_conversation()
    -- debug flag setting to test conversations, REMOVE LATER
    --set_flag(61, true)

    switch_talk_to(13)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    add_answer({"告辭", "謀殺案", "職業", "姓名"})
    if get_flag(61) then
        add_answer("通關密語")
    end
    if get_flag(63) then
        add_answer({"Klog", "友誼會"})
    end
    if var_0000 == 7 or var_0000 == 0 or var_0000 == 1 then
        add_answer("船隻")
    end
    if get_flag(67) then
        add_answer("Hook")
    end

    if not get_flag(77) then
        add_dialogue("你看到一個脾氣暴躁的傢伙，頭上纏著滲血的繃帶。")
        set_flag(77, true)
        --set_schedule_type(16, -13)
        --add_dialogue("\"I am on duty. I have no time to talk.\"")
        else
            add_dialogue("「你還有其他事嗎？」 Gilberto 問道。你注意到他的傷口癒合得不錯。")
    end

    while true do
        coroutine.yield(0)
        var_0001 = get_answer()
        if var_0001 == "姓名" then
            add_dialogue("「我是 Gilberto 。」")
            remove_answer("姓名")
        elseif var_0001 == "職業" then
            add_dialogue("「我負責在碼頭大門值夜班。」")
        elseif var_0001 == "謀殺案" then
            add_dialogue("「那必定是在我被打昏前不久發生的。」")
            add_answer("被打昏")
            remove_answer("謀殺案")
        elseif var_0001 == "被打昏" then
            add_dialogue("「那時天剛破曉，我正望向大海，突然間感到後腦重重挨了一擊。」")
            add_dialogue("他痛得皺起眉頭。")
            add_answer({"疼痛", "重擊"})
            remove_answer("被打昏")
        elseif var_0001 == "疼痛" then
            add_dialogue("Gilberto 看起來仍然有些搖晃，但他的手勢表明並不需要你的攙扶。")
            add_dialogue("「我的腦袋還在嗡嗡作響，不過很快就會沒事的。」")
            remove_answer("疼痛")
        elseif var_0001 == "重擊" then
            add_dialogue("「等我回過神來時，人已經倒在地上。接下一班的守衛 Johnson 正搖晃著我。我大概昏迷了十分鐘左右。")
            add_dialogue("我之所以知道，是因為太陽才剛從海平線探出頭，而『The Crown Jewel』號已經揚帆離港了！」")
            add_answer({"Crown Jewel", "Johnson"})
            remove_answer("重擊")
        elseif var_0001 == "Crown Jewel" then
            add_dialogue("「我忘了說嗎？那是艘昨晚一直停泊在這裡的船。我想它正準備啟航前往 Britain 。")
            add_dialogue("你可以去問問造船匠 Gargan 來確認一下。總之，我沒看見襲擊我的人。」這名守衛咕噥道。")
            set_flag(64, true)
            add_answer({"Gargan", "襲擊者"})
            remove_answer("Crown Jewel")
        elseif var_0001 == "襲擊者" then
            add_dialogue("「唔……不知道他們是不是跳上那艘船逃走了！他們現在說不定已經一路逃到 Britain 去了！」")
            remove_answer("襲擊者")
        elseif var_0001 == "Gargan" then
            add_dialogue("「他是個好人，但你最好別站得離他太近，免得染上什麼病。」")
            remove_answer("Gargan")
        elseif var_0001 == "船隻" then
            add_dialogue("「你若想要一艘船，必須先向造船匠取得船契，而且還得知道通關密語才能離開城鎮。」")
            remove_answer("船隻")
            add_answer("通關密語")
        elseif var_0001 == "通關密語" then
            add_dialogue("「密語是什麼？」")
            var_0001 = {"拜託嘛", "國王萬歲", "呃，我不知道"}
            if get_flag(61) then
                var_0001 = {"拜託嘛", "國王萬歲", "呃，我不知道", "Blackbird"}
            end
            var_0002 = utility_select_option_string_1035(var_0001)
            if var_0002 == "Blackbird" then
                var_0003 = door_portcullis_password_raise_0820()
                if var_0003 then
                    add_dialogue("「好吧，你可以通過了。」")
                else
                    add_dialogue("「你不能通過。」")
                end
                return
            else
                add_dialogue("「你不知道通關密語。鎮長可以告訴你正確的密語。」")
            end
        elseif var_0001 == "Johnson" then
            add_dialogue("「他負責在碼頭值早班。」")
            remove_answer("Johnson")
        elseif var_0001 == "友誼會" then
            add_dialogue("他聳了聳肩。")
            add_dialogue("「你問錯人了。我想他們還算不錯吧，我從沒跟他們鬧過什麼麻煩。」")
            remove_answer("友誼會")
        elseif var_0001 == "Hook" then
            add_dialogue("守衛思索了片刻。")
            add_dialogue("「不，我沒見過什麼帶著鐵鉤的人。」")
            remove_answer("Hook")
        elseif var_0001 == "Klog" then
            add_dialogue("「我跟他沒打過什麼交道。」")
            remove_answer("Klog")
        elseif var_0001 == "告辭" then
            add_dialogue("「再會，小心背後。」")
            clear_answers()
            --break
        end
    end
    
    return
end