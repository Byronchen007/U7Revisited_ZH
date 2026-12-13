--- Best guess: Handles dialogue with Neno, an ambitious bard and member of The Avatars, boasting about his talent and aspirations to perform solo and tour Britannia.
function npc_neno_0039(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(39)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        if var_0000 == 7 then
            var_0001 = npc_id_in_party(54) --- Guess: Checks player status
            if var_0001 then
                add_dialogue("Neno 正忙著與 The Avatars 同台演出，此刻無暇與你交談。")
            else
                add_dialogue("「我得趕去藍野豬酒館登台了！今晚可是 The Avatars 的演出！」")
            end
            abort()
        end
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(168) then
            add_dialogue("你眼前站著一位英俊而張揚的樂師。")
            set_flag(168, true)
        else
            add_dialogue("「你好，」Neno 說道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("這位樂師向你點了點頭。「在下便是 Neno。」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「我正在潛心修習，立志成為不列顛尼亞有史以來最偉大的吟遊詩人。說起來，我現在恐怕已經是不列顛尼亞最偉大的吟遊詩人了。」你注意到 Neno 可一點都不謙虛。")
                add_answer({"修習", "吟遊詩人"})
            elseif var_0000 == "吟遊詩人" then
                add_dialogue("「身為吟遊詩人乃莫大的榮耀。你不僅能為他人帶來歡愉，同時還能滿足內心創作的渴望。那真是神奇無比。這點我從與 The Avatars 一同演出的經歷中深有體會。」")
                remove_answer("吟遊詩人")
                add_answer("The Avatars")
            elseif var_0000 == "修習" then
                add_dialogue("「音樂廳提供了絕佳的學習環境。Judith 是位極為出色的導師，這裡的機會更是首屈一指。總有一天，我會雲遊四方，為平民百姓與達官顯貴獻藝。」")
                remove_answer("修習")
                add_answer("獻藝")
            elseif var_0000 == "獻藝" then
                add_dialogue("「名揚四海正是我的夢想。我要年年巡迴全國，在每座城鎮最氣派的酒館裡獻唱。」他朝你眨了眨眼。「那樣肯定能迷倒不少姑娘，你說是不是？」")
                remove_answer("獻藝")
            elseif var_0000 == "The Avatars" then
                add_dialogue("「那是我所屬的演唱團體。我們每晚都在藍野豬酒館演出。請務必前來聆賞。」Neno 湊近身來低聲說道：「不過我打算很快就要單飛了。明眼人都看得出來，我是四重奏裡最有才華的成員。」")
                remove_answer("The Avatars")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「告辭了！你可得留意佈告欄上我們的演出日期！」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(39) --- Guess: Triggers a game event
    end
end