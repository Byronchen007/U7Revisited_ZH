--- Best guess: Manages Lucky's dialogue in Buccaneer's Den, a charismatic rogue offering training in deception and sharing insights on his worldly experiences.
function npc_lucky_0228(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 1 then
        switch_talk_to(228)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(228))
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(689) then
            add_dialogue("你看到一名男子，一身精壯筋骨宛如鋼鐵般結實。他眼中閃爍的精光告訴你，這人絕非愚鈍之輩。")
            set_flag(689, true)
        else
            add_dialogue("「你找 Lucky 有什麼事？」那名海盜問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我就是 Lucky……凡事都好運。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我靠這世道討生活！它給什麼……我就拿什麼！」海盜放聲大笑。「諸位朋友，我是個老於世故的紳士——這就是我的『職業』！哦，順帶我也收點零花錢，指點些入門新手。」")
                add_answer({"訓練", "世道"})
            elseif answer == "世道" then
                add_dialogue("「我說的是這世間的處世之道。我是個四海為家的人，見多識廣的旅者。我能化身成百種不同的模樣，走遍這大千世界。」")
                add_answer({"百變模樣", "旅者"})
                remove_answer("世道")
            elseif answer == "旅者" then
                add_dialogue("「說真的，這世上少有我沒去過的地方，也少有我沒幹過的勾當。」")
                remove_answer("旅者")
            elseif answer == "百變模樣" then
                add_dialogue("「只要先入為主地擺出架勢，你就能變成另一個人。這全憑一股氣度。我精研的，正是以魅力巧言行騙的藝術。這能讓人習得諸多本領。好比說，我可以大搖大擺地走進任何一間店鋪買東西。但等我離開時，帶走的遠比付錢買的多得多，因為我懂得如何把店主唬得一愣一愣的。就是這類小把戲。」")
                remove_answer("百變模樣")
            elseif answer == "訓練" then
                if var_0001 == 7 then
                    add_dialogue("「一次訓練收費 35 枚金幣。這價碼你可滿意？」")
                    if ask_yes_no() then
                        utility_training_lucky_sleight_0950(35, 2)
                    else
                        add_dialogue("Lucky 聳了聳肩。「在這座島上，你可找不到第二個訓練師了！」")
                        remove_answer("訓練")
                    end
                else
                    add_dialogue("「我很樂意在平常的營業時間，到我住處傳授你這套處世之道——也就是下午到晚間這段時辰。」")
                    remove_answer("訓練")
                end
            elseif answer == "告辭" then
                add_dialogue("「小心點，我的朋友。」")
                break
            end
        end
    elseif eventid == 0 then
        var_0001 = get_schedule_type(get_npc_name(228))
        if var_0001 == 11 then
            var_0002 = random2(4, 1)
            if var_0002 == 1 then
                var_0003 = "「哈！」"
            elseif var_0002 == 2 then
                var_0003 = "「喂，站住！」"
            elseif var_0002 == 3 then
                var_0003 = "「該死！」"
            elseif var_0002 == 4 then
                var_0003 = "「該死的鸚鵡屎……」"
            end
            bark(228, var_0003)
        else
            utility_npc_random_bark_1070(228)
        end
    end
    return
end