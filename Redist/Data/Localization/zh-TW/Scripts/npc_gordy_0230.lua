--- Best guess: Manages Gordy's dialogue in Buccaneer's Den, the overseer of the House of Games, handling gambling registration and revealing Fellowship backing, with suspicion toward Avatars.
function npc_gordy_0230(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 1 then
        switch_talk_to(230)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = is_player_wearing_fellowship_medallion()
        var_0002 = get_lord_or_lady()
        var_0003 = get_player_name()
        var_0004 = "聖者"
        var_0005 = "化名"
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(260) or get_flag(309) then
            add_answer("Hook")
        end
        if not get_flag(691) then
            add_dialogue("你看見一名衣著華貴、顯然身家頗豐的海盜。他渾身散發著濃烈的髮油味。")
            set_flag(691, true)
        else
            add_dialogue("「有事嗎？」Gordy 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Gordy。」他咧嘴大笑，向你伸出手。你注意到那隻手實在算不上乾淨。")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我就是博弈之屋的『先生』。在本館裡，你可以一試自己在博弈賭局上的技巧。」他仔細打量著你，掂量你的身價與好騙程度。")
                if var_0000 == 5 or var_0000 == 6 or var_0000 == 7 or var_0000 == 0 then
                    add_dialogue("「請進，盡情享樂吧！不過你得先登記一下。請在名簿上簽名，好讓我們核實你所報上的身價。」你要簽下哪個名字？")
                    var_0006 = {var_0005, var_0004, var_0003}
                    var_0007 = utility_select_option_string_1035(var_0006)
                    if var_0007 == var_0003 then
                        add_dialogue("你簽下了自己的名字。「很好， " .. var_0003 .. "。歡迎來到博弈之屋！」Gordy 敞開雙臂做了個盛大的歡迎手勢，顯然非常樂意歡迎你的錢財進到他的賭坊裡來。")
                    elseif var_0007 == var_0004 then
                        add_dialogue("Gordy 看到你寫下的名字時皺起了眉頭。「聖者，是吧？一週前才來過這麼一位呢。他在賭桌上出老千被抓個正著！」他後退一步，怒目而視。「你是來找我們麻煩的嗎？」")
                        if not ask_yes_no() then
                            add_dialogue("「那你就不能進去！」")
                            return
                        else
                            add_dialogue("「這可說不準，咱們走著瞧！」")
                        end
                    elseif var_0007 == var_0005 then
                        add_dialogue("你簽下了一個假名。「很好， " .. var_0002 .. "。俺很樂意歡迎你！」Gordy 敞開雙臂做了個盛大的歡迎手勢，顯然非常樂意歡迎你的錢財進到他的賭坊裡來。")
                    end
                else
                    add_dialogue("「希望在營業時間能看到你前來光顧。」")
                end
                if get_flag(6) then
                    add_dialogue("「啊，你是友誼會的成員。你在這些賭桌上肯定能大有斬獲！」Gordy 朝你眨眨眼、用手肘輕輕撞了你一下，隨後放聲大笑。")
                end
                add_answer({"技巧", "博弈之屋", "先生"})
            elseif answer == "博弈之屋" then
                add_dialogue("「博弈之屋是六年前由……某方有興趣的人士出資創立的。這裡吸引了全不列顛尼亞想拿錢財冒險尋刺激的人前來。這門生意可說是賺得盆滿缽滿。」他拍了拍自己的錢袋，裡頭的錢幣叮噹作響。「利潤極為豐厚啊。」他咧嘴笑道。")
                remove_answer("博弈之屋")
                add_answer({"利潤豐厚", "某方人士"})
            elseif answer == "先生" then
                add_dialogue("「這是指我身為此處的總管，不過這裡的每個人一直都叫我『先生』。我也不清楚是為什麼，但我很喜歡這個稱呼。」他像隻矮腳公雞般挺起胸膛，試圖顯得舉足輕重。他還差點真成功了。")
                add_dialogue("「對你來說，得叫我 Gordy『先生』！」")
                remove_answer("先生")
                add_answer("Gordy 先生")
            elseif answer == "Gordy 先生" then
                add_dialogue("「是，我能為你效勞嗎？」")
                add_dialogue("他咧嘴一笑，對自己十分得意。")
                remove_answer("Gordy 先生")
            elseif answer == "技巧" then
                add_dialogue("「每種賭局都需要實打實的技巧，才能判斷出最有利可圖的下注方式。許多來到博弈之屋的客人發現自己頗具技巧。可惜的是，也有些人並不具備。」")
                if not get_flag(6) and var_0001 then
                    add_dialogue("他朝你的友誼會徽章示意了一下。「你應該不會有任何問題。」他眨了眨眼，還挑了挑眉毛。")
                end
                remove_answer("技巧")
            elseif answer == "利潤豐厚" then
                add_dialogue("「這個嘛，Buccaneer's Den 並不在不列顛尼亞稅務委員會的管轄範圍內。我們無須繳納不列顛尼亞的稅賦。」Gordy 狡黠一笑。「而這點……正是利潤極為豐厚的原因！」")
                remove_answer("利潤豐厚")
            elseif answer == "Hook" then
                var_0008 = utility_party_has_items_1073(1, 359, 981, 1, 357)
                if var_0008 then
                    add_dialogue("方塊震動了片刻。「沒錯，我跟 Hook 熟得很。他就住在博弈之屋的地下。去找 Sintag 談談，他會為你指路的。」")
                else
                    add_dialogue("「我不認識符合那種描述的人。」Gordy 神色緊張地四下張望，並扯了扯衣領，彷彿領口突然變得太緊似的。")
                end
                remove_answer("Hook")
            elseif answer == "某方人士" then
                var_0008 = utility_party_has_items_1073(1, 359, 981, 1, 357)
                if var_0008 then
                    add_dialogue("方塊震動了片刻。「那當然就是友誼會了。」")
                else
                    add_dialogue("「嘿，這下可好……這豈不是要洩漏我這門生意的獲利機密了嗎？」他的神態變得充滿威脅，朝你湊近並低吼道：「自己去找你的金主吧，小鬼！」")
                    return
                end
                remove_answer("某方人士")
            elseif answer == "告辭" then
                add_dialogue("「再會了，朋友。期待你的再度光臨。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(230)
    end
    return
end