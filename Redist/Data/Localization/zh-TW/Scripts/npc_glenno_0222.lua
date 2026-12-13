--- Best guess: Manages Glenno's dialogue in Buccaneer's Den, the manager of The Baths, handling entry fees and Fellowship perks, with special interactions for young Spark.
function npc_glenno_0222(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0008, var_0009

    if eventid == 1 then
        switch_talk_to(222)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = is_player_wearing_fellowship_medallion()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(683) then
            add_dialogue("你看見一名英俊健壯的男子，神態間帶著幾分頑皮狡黠。")
            set_flag(683, true)
        else
            add_dialogue("「你好，有什麼能為你效勞的嗎？」Glenno 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「Glenno 隨時為你效勞！」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是這家大浴場的經理。")
                if var_0000 == 6 or var_0000 == 7 or var_0000 == 0 then
                    add_dialogue("「入場費為 300 枚金幣，採一口價全包，無須另外給小費。請問你想進去嗎？」")
                    if ask_yes_no() then
                        var_0002 = get_party_gold()
                        if var_0002 >= 300 then
                            var_0003 = add_party_items(false, 4, 251, 641, 1)
                            if var_0003 then
                                add_dialogue("「太好了！這是你的鑰匙！」")
                                var_0004 = remove_party_items(true, 359, 359, 644, 300)
                            else
                                add_dialogue("「你的手拿得太滿了，拿不動這把鑰匙！」")
                                return
                            end
                        else
                            add_dialogue("「你想耍什麼花樣？你身上根本沒有 300 枚金幣！」")
                            return
                        end
                    else
                        add_dialogue("「好吧，那就改天再說囉！來這兒保證不會讓你後悔的！絕對物超所值。」")
                        return
                    end
                    add_dialogue("「請進！放輕鬆點，盡情享受！讓我們的男侍或女侍為你提供最舒適的款待。")
                    if var_0001 then
                        add_dialogue("他注意到你的徽章。「我們特別歡迎友誼會的成員！」")
                        add_answer("友誼會")
                    end
                    add_dialogue("「別客氣，請當作自己家一樣！如果想喝點什麼，隨時告訴我。」")
                    var_0005 = npc_id_in_party(2)
                    if var_0005 then
                        add_dialogue("「嗯，等一下。小鬼，你今年幾歲了？」")
                        second_speaker(2, 0, "「呃，十八歲。」")
                        add_dialogue("「你看起來可不像有十八歲啊。」")
                        second_speaker(2, 0, "「好吧，我其實十六歲。」")
                        add_dialogue("「你看起來也不像十六歲呀。算了，沒關係，你可以進去，但千萬別讓管事的撞見你。」Glenno 抓了抓頭。「對了，不過……不對！我就是管事的啊！好吧，進去吧，只是別惹出什麼麻煩。」")
                        second_speaker(2, 0, "「太棒了！姑娘們！」")
                        var_0006 = npc_id_in_party(1)
                        if var_0006 then
                            second_speaker(1, 0, "Iolo 在你耳邊低聲說道：「我看年輕的 Spark 跟著你四處冒險，還真學到了不少東西呢！」")
                        end
                        switch_talk_to(222)
                    end
                    add_answer({"飲料", "大浴場"})
                else
                    add_dialogue("「請在深夜時分再來光顧，那時我們的男侍和女侍都會在場！」")
                end
            elseif answer == "大浴場" then
                add_dialogue("「大浴場的宗旨，就是讓造訪 Buccaneer's Den 的旅人盡情享樂。你可以在溫泉池中沐浴，在交誼廳裡休憩並與迷人的男侍或女侍交流；你可以暢飲佳釀與麥酒，欣賞我們珍藏的藝術品，還可以……沉浸在如夢似幻的境地之中！」")
                remove_answer("大浴場")
                add_answer({"藝術品", "交誼廳", "男侍或女侍", "溫泉池"})
            elseif answer == "飲料" then
                utility_tavern_buy_drinks_0911()
            elseif answer == "男侍或女侍" then
                add_dialogue("「他們來自不列顛尼亞各地，專為滿足你的每一個願望而來！我 Glenno 向他們保證過，大浴場是當世同類場所中最具聲望的地方。這大概也是世上獨一無二的場所了吧！」")
                remove_answer("男侍或女侍")
            elseif answer == "溫泉池" then
                add_dialogue("「這兒的泉水保證純淨、溫暖且能洗淨身心。」")
                remove_answer("溫泉池")
            elseif answer == "交誼廳" then
                add_dialogue("「你可以舒適地躺在眾多柔軟的坐墊與枕頭之間。好好認識一下身邊的同伴……『深入』地認識一下！」")
                remove_answer("交誼廳")
            elseif answer == "藝術品" then
                add_dialogue("「啊，沒錯，那些都是不列顛尼亞藝術家 Glen Johnson 親手繪製的艷情傑作。你看這幅畫上的線條多麼自然生動，你不覺得嗎？」")
                remove_answer("藝術品")
            elseif answer == "友誼會" then
                add_dialogue("「是的，我也是會員。若不是多虧了友誼會，我也當不上大浴場的經理！我忠實地為會裡效勞，信任眾多兄弟，追求團結，然後……嗯，我的付出先於回報，而這一切……就是我應得的回報！」Glenno 露出宛如剛吞下老鼠的公貓般得意的笑容。")
                remove_answer("友誼會")
                add_answer("回報")
            elseif answer == "回報" then
                add_dialogue("「是啊，這地方是友誼會給我的。你知道，這產業歸他們所有。」Glenno 突然用手摀住嘴，像是說漏了什麼不該說的話。「我的意思是，友誼會只擁有這棟建築底下的『土地』而已。大浴場是我用友誼會獎賞給我的錢『親手蓋起來』的。好了，不提這個了——祝你玩得開心。我得去忙生意了！」說完，Glenno 便轉過身去不理你了。")
                remove_answer("回報")
                return
            elseif answer == "告辭" then
                add_dialogue("「這麼快就要走了嗎？」")
                break
            end
        end
    elseif eventid == 0 then
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0007 = get_schedule_type(get_npc_name(222))
        var_0008 = random2(4, 1)
        if var_0007 == 11 and (var_0000 == 5 or var_0000 == 7 or var_0000 == 0) then
            if var_0008 == 1 then
                var_0009 = "「美酒與佳人！」"
            elseif var_0008 == 2 then
                var_0009 = "「水手，需要姑娘作伴嗎？」"
            elseif var_0008 == 3 then
                var_0009 = "「女士，想找個猛男嗎？」"
            elseif var_0008 == 4 then
                var_0009 = "「來大浴場放鬆一下吧！」"
            end
            bark(222, var_0009)
        else
            utility_npc_random_bark_1070(222)
        end
    end
    return
end