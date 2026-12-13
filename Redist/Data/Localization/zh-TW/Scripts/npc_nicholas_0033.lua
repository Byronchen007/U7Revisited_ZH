--- Best guess: Handles dialogue with Nicholas, a toddler in the Royal Nursery, engaging in tag and diaper-changing interactions, with Nanna's commentary.
function npc_nicholas_0033(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        switch_talk_to(33)
        var_0000 = npc_id_in_party(34) --- Guess: Checks player status
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(162) then
            add_dialogue("你看見一個剛學會走路的幼兒。")
            set_flag(162, true)
        else
            add_dialogue("「呼！唷喔！」Nicholas 咿呀叫著。")
        end
        while true do
            coroutine.yield()
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                if var_0000 then
                    second_speaker(34, 0, "「他叫 Nicholas。」")
                else
                    add_dialogue("「Nick-las。」")
                end
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                var_0001 = get_schedule_type(33) --- Guess: Gets object state
                if var_0001 == 25 then
                    add_dialogue("這名幼兒顯然正全神貫注地玩著捉人遊戲，不肯停下來搭話。")
                    abort()
                else
                    if var_0000 then
                        second_speaker(34, 0, "「哎呀，他的差事就是弄濕尿布呀！是不是呀，Nicholas？」Nanna 用哄寶寶的語氣說道。")
                        add_dialogue("「呼！尿——布！」")
                        second_speaker(34, 0, "「Nicholas 是我們收容的孤兒之一。某天清晨他被遺棄在城堡大門前。發生這種事真是令人鼻酸的世道。」")
                    else
                        add_dialogue("「呼！尿——布！」")
                    end
                    add_answer({"尿布", "弄濕"})
                end
            elseif var_0001 == "弄濕" then
                add_dialogue("你注意到 Nicholas 的尿布濕了。")
                if var_0000 then
                    second_speaker(34, 0, "「哎呀，他尿濕了，對吧？能麻煩你當個好心人，幫我替他換一下嗎？我會非常感激你的！」")
                end
                add_dialogue("「咿——！尿——布！咯咯！」Nicholas 開心地喊著。")
                remove_answer("弄濕")
            elseif var_0001 == "尿布" then
                if var_0000 then
                    second_speaker(34, 0, "「尿布就放在那張桌子上。只要拿一塊替 Nicholas 換上……」")
                else
                    add_dialogue("Nicholas 指著桌上的尿布。")
                end
                remove_answer("尿布")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「掰掰！」")
    elseif eventid == 0 then
        var_0001 = get_schedule_type(33) --- Guess: Gets object state
        if var_0001 == 25 then
            var_0002 = random(1, 4)
            if var_0002 == 1 then
                var_0003 = "「抓到了！換你當鬼！」"
            elseif var_0002 == 2 then
                var_0003 = "「來抓我呀！來抓我呀！」"
            elseif var_0002 == 3 then
                var_0003 = "「略略略！」"
            elseif var_0002 == 4 then
                var_0003 = "「抓到了！呼！」"
            end
            bark(33, var_0003)
        end
    end
end