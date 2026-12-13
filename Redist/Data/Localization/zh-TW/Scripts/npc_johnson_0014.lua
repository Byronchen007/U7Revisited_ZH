--- Best guess: Manages Johnson's dialogue, handling dock duties, Fellowship membership, and password verification for Trinsic.
function npc_johnson_0014(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    --set_flag(61, true)

    if eventid == 0 then
        return
    end

    start_conversation()
    switch_talk_to(14)
    var_0000 = get_schedule_time()
    if var_0000 == 7 then
        var_0001 = utility_distance_under_20_1020(14, 16) -- the leader (Klog) is near: the meeting is in progress
        if var_0001 then
            add_dialogue("「等友誼會集會結束後，我再和你談。」")
        else
            add_dialogue("「我得去參加友誼會的集會！我遲到了！我們明天再談好嗎？」")
        end
        return
    end
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(61) then
        add_answer("通關密語")
    end
    if get_flag(60) then
        add_answer("謀殺案")
    end
    if get_flag(63) then
        add_answer({"Klog", "友誼會"})
    end
    if get_flag(67) then
        add_answer("Hook")
    end
    if get_flag(64) then
        add_answer("Crown Jewel")
    end
    if not get_flag(78) then
        add_dialogue("你看見一名機警且一絲不苟的衛兵。")
        set_flag(78, true)
    else
        add_dialogue("「有什麼事？」Johnson 嚴厲地問道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        debug_print("Answer is " .. answer .. ".")
        if answer == "姓名" then
            add_dialogue("「Johnson。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我負責早班守衛碼頭。每艘船隻的進出都由我核准。」")
            add_answer("船隻")
        elseif answer == "謀殺案" then
            add_dialogue("「我聽說過這件事。日出時我抵達崗位，就發現 Gilberto 被打倒躺在地上。")
            add_dialogue("如果你要問我有沒有看到什麼——我沒有。自從我來到碼頭後，就沒有人從我身邊經過。」")
            remove_answer("謀殺案")
        elseif answer == "Crown Jewel" then
            add_dialogue("「那艘船剛過日出就離開了。我想它是駛往 Britain。你可以去問問造船匠 Gargan。」")
            remove_answer("Crown Jewel")
        elseif answer == "友誼會" then
            var_0002 = ask_yes_no("「是的，我是會員。你想加入嗎？」")
            if var_0002 then
                add_dialogue("「那麼你應該去 Britain 找 Batlin。」")
            else
                add_dialogue("「那是你的損失。」")
            end
            remove_answer("友誼會")
        elseif answer == "Klog" then
            add_dialogue("「他是個好人，也是我們 Trinsic 分會的會長。」")
            remove_answer("Klog")
        elseif answer == "船隻" then
            add_dialogue("「如果你想要一艘船，必須向造船匠取得船契。而且要出城還必須有通關密語。」")
            add_answer({"船契", "通關密語"})
            remove_answer("船隻")
        elseif answer == "通關密語" then
            if get_flag(61) then
                var_0003 = ask_multiple_choice({"「是什麼？」", "請通融一下", "國王萬歲", "呃，我不知道", "黑鳥"})
            else
                var_0003 = ask_multiple_choice({"「是什麼？」", "請通融一下", "國王萬歲", "呃，我不知道"})
            end
            if var_0003 == "黑鳥" then
                add_dialogue("「很好，你可以通行了。」")
                clear_answers()
                door_portcullis_password_raise_0820()
                return
            else
                add_dialogue("「你不知道通關密語。抱歉，市長那裡應該能給你正確的密語。」")
                set_flag(66, true)
            end
        elseif answer == "Hook" then
            add_dialogue("「裝著鐵鉤的男人？不，我整晚到整個早上都沒看到任何人。」")
            remove_answer("Hook")
        elseif answer == "船契" then
            add_dialogue("「你可以向造船匠 Gargan 購買。」")
            remove_answer("船契")
        elseif answer == "告辭" then
            add_dialogue("「日安。」")
            clear_answers()
        end
    end
end