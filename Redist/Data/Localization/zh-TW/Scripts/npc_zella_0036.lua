--- Best guess: Handles dialogue with Zella, a trainer in Britain specializing in boxing, discussing her combat philosophy and offering training for 45 gold.
function npc_zella_0036(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(36)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(36) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(165) then
            add_dialogue("你看見一位體格精瘦、神采奕奕的年輕武者。")
            set_flag(165, true)
        else
            add_dialogue("「又見面了！」Zella 說道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「我名叫 Zella。」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「我是名訓練師，專精徒手搏擊。畢竟，武者永遠不知道自己何時會撞見強敵，卻赫然發現手無寸鐵。我稱之為『拳擊』。拳擊不僅是一種格鬥之法——它更是一門藝術。」")
                add_answer({"訓練", "搏擊"})
            elseif var_0000 == "搏擊" then
                add_dialogue("「戰場之上包羅萬象，幾乎任何情勢都可能發生。每位武者都應當通曉並熟練多種戰鬥形式。我對此有自己的一套戰鬥理論。」")
                remove_answer("搏擊")
                add_answer({"理論", "戰場"})
            elseif var_0000 == "戰場" then
                add_dialogue("「戰場上的諸般變化、使用各式兵器所學到的種種流派，都並非格鬥最純粹的本質。欲成真正偉大的武者，必須溯本清源，直探一切戰鬥學問的根源。」")
                remove_answer("戰場")
            elseif var_0000 == "理論" then
                add_dialogue("「正如城堡須由地基築起，武者的修煉亦然。人不能一開始就只顧著學習兵器之術。兵器不過是人體四肢的延伸，真正的武者必先懂得運用自身的四肢。」")
                remove_answer("理論")
                add_answer({"四肢", "武者"})
            elseif var_0000 == "武者" then
                add_dialogue("「切莫搞錯了。武者是千錘百鍊造就的，而非天生如此。若無求勝之心與堅定意志，世間所有的天賦亦是徒勞。而這份意志的一部分，便是勇於尋出自身極限並奮力突破。」")
                remove_answer("武者")
            elseif var_0000 == "四肢" then
                add_dialogue("「你的雙臂、你的雙腿、你的雙拳。這正是『拳擊』的真諦。」")
                remove_answer("四肢")
            elseif var_0000 == "訓練" then
                if var_0001 == 29 then
                    add_dialogue("「我的訓練費是 45 枚金幣。這樣可以嗎？」")
                    if select_option() then
                        utility_boxing_training_zella_1104(45, 4) --- Guess: Trains boxing skill
                    else
                        add_dialogue("「那麼祝你在別處找到更便宜的訓練吧。」")
                    end
                else
                    add_dialogue("「煩請你在正常的訓練時段再來，可好？」")
                    remove_answer("訓練")
                end
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你順心。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(36) --- Guess: Triggers a game event
    end
end