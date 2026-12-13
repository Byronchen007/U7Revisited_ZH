--- Best guess: Handles dialogue with Battles, a bodyguard for Robin in New Magincia, discussing his role, his partner Leavell, their employer Robin, and a locket seen with Robin before drinking at The Modest Damsel.
function npc_battles_0135(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        switch_talk_to(135)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = npc_id_in_party(134) --- Guess: Checks player status
        var_0003 = npc_id_in_party(136) --- Guess: Checks player status
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(381) then
            add_answer("墜飾")
        end
        if not get_flag(400) then
            add_dialogue("眼前的男子用狡詐閃爍的眼神打量著你。他的姿態微弓，彷彿隨時準備對周遭的一切發動攻擊。")
            set_flag(400, true)
            if get_flag(384) then
                add_answer("外來者")
            end
        else
            add_dialogue("「啥？」Battles 問道。")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「Battles。至於俺嘛，俺在這 New Magincia 只是個外來者。」")
                add_answer("New Magincia")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「俺受僱當 Robin 老爺的保鑣，俺的搭檔 Leavell 也是。這差事的酬勞可真不錯。」")
                add_answer({"Leavell", "Robin"})
            elseif var_0001 == "Robin" then
                add_dialogue("「Robin 是個玩大把籌碼的賭客老爺，在 Buccaneer's Den 的賭場討生活。」")
                if var_0002 then
                    second_speaker(134, 0, "「若是沒有你 Battles 賣力效勞，這行當也賺不了這麼多銀兩。」")
                    add_dialogue("「謝過大人。」")
                end
                remove_answer("Robin")
                add_answer({"賭場", "賭客老爺"})
            elseif var_0001 == "賭客老爺" then
                add_dialogue("「賭博就是 Robin 吃飯的本事。俺看他這輩子大概從沒幹過什麼正經差事！」")
                if var_0002 then
                    second_speaker(134, 0, "「哎呀，多謝你的誇獎了，Battles！」")
                end
                remove_answer("賭客老爺")
            elseif var_0001 == "賭場" then
                add_dialogue("「Buccaneer's Den 的那間賭場叫作博弈屋，是俺這輩子見過最氣派的地方。俺永遠忘不了 Robin 頭一次帶俺去那兒的情景。不到一個時辰的工夫，他就抱著一百枚金幣大搖大擺地走出來了！」")
                remove_answer("賭場")
            elseif var_0001 == "Leavell" then
                add_dialogue("「他啊，可是個風流萬人迷。不過你可別以為他打起架來是個軟腳蝦。那可是會要了你小命的誤判。」")
                if var_0003 then
                    second_speaker(136, 0, "「我摔角都快贏過你了，Battles，你這條老狗！」")
                    add_dialogue("「哈！哈！哈！哈！」")
                end
                remove_answer("Leavell")
                add_answer({"打架", "萬人迷"})
            elseif var_0001 == "萬人迷" then
                add_dialogue("「嘿，俺算過，Leavell 傷透的芳心，簡直跟俺打停的心跳一樣多！」")
                if var_0003 then
                    second_speaker(136, 0, "「數也數不清！」")
                end
                remove_answer("萬人迷")
            elseif var_0001 == "打架" then
                add_dialogue("「光憑 Leavell 應付那些醋勁大發的丈夫練出來的身手，就足以讓任何人成為格鬥大師了！」")
                remove_answer("打架")
            elseif var_0001 == "外來者" then
                add_dialogue("「外來者？你八成是在說俺們吧！」Battles 大聲嗤笑了一聲。")
                remove_answer("外來者")
            elseif var_0001 == "New Magincia" then
                add_dialogue("「俺們正想離開 New Magincia 這塊無聊透頂的破石頭，回到 Buccaneer's Den 去。你若有法子帶俺們回去，離這些鄉巴佬遠一點，Robin 老爺定會重重酬謝你。」")
                remove_answer("New Magincia")
                add_answer({"鄉巴佬", "破石頭"})
            elseif var_0001 == "破石頭" then
                add_dialogue("「你能想像一輩子待在這兒，日復一日什麼事都沒發生嗎？這簡直能把人逼瘋！」")
                remove_answer("破石頭")
            elseif var_0001 == "鄉巴佬" then
                add_dialogue("「這兒的人簡直沒見過世面，連賭博是什麼都沒聽過！沒聽過賭博？那可是人生的全部意義啊！」")
                remove_answer("鄉巴佬")
            elseif var_0001 == "墜飾" then
                add_dialogue("「俺見過一個跟你形容的一模一樣的墜飾，就在 Robin 老爺手上。俺上次見到它是在……讓俺想想……就在俺們三個去樸實淑女酒館喝酒之前的事了。」")
                set_flag(389, true)
                remove_answer("墜飾")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「回頭見啦。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(135) --- Guess: Triggers a game event
    end
end