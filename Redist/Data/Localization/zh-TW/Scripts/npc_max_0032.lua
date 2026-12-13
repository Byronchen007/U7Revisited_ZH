--- Best guess: Handles dialogue with Max, a toddler in the Royal Nursery, engaging in playful interactions like tag, singing, and a pacifier game.
function npc_max_0032(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        switch_talk_to(32)
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(161) then
            add_dialogue("這個學步小童精力充沛，原本正玩得起勁，一看到你便停下了手邊的動作。")
            set_flag(161, true)
        else
            add_dialogue("「嗨！」Max 朝你咧嘴一笑。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「Makth。」")
                var_0000 = npc_id_in_party(34) --- Guess: Checks player status
                if var_0000 then
                    second_speaker(34, 0, "「他說他叫 Max。」")
                end
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                var_0001 = get_schedule_type(32) --- Guess: Gets object state
                if var_0001 == 25 then
                    add_dialogue("「在玩鬼抓人！」")
                    add_dialogue("小男孩從你身邊跑開，去追另一個孩子。")
                    abort()
                else
                    add_dialogue("「我是搞笑小男孩！」Max 咯咯大笑個不停。「Makth 還會唱歌喔！」")
                    add_answer({"唱歌", "搞笑小男孩"})
                end
            elseif var_0000 == "搞笑小男孩" then
                add_dialogue("「你『也是』搞笑小男孩！」Max 瘋狂大笑著，把他的奶嘴朝你丟了過來。他指著奶嘴說道：「Binky！」")
                add_answer("Binky")
                remove_answer("搞笑小男孩")
            elseif var_0000 == "Binky" then
                add_dialogue("Max 拚命點頭。「Binky！撿 Binky！撿 Binky！」")
                add_dialogue("你這才明白小男孩是想讓你把奶嘴撿起來。看來這是某種只有幼兒才懂的遊戲。你撿起奶嘴遞給他，他立刻把它塞進嘴裡。")
                remove_answer("Binky")
            elseif var_0000 == "唱歌" then
                add_dialogue("Max 站直身子放聲高唱：「不列顛王有個老農場，咿呀咿呀喲！農場裡面養了一頭幼龍，咿呀咿呀喲！這裡『吼』一聲，那裡『吼』一聲，這裡『吼』、那裡『吼』，到處都在『吼』『吼』叫！    不列顛王有個老農場，咿呀咿呀喲！」")
                remove_answer("唱歌")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「掰掰！」")
    elseif eventid == 0 then
        var_0001 = get_schedule_type(32) --- Guess: Gets object state
        if var_0001 == 25 then
            var_0002 = random(1, 4)
            if var_0002 == 1 then
                var_0003 = "「抓到了！換你當鬼！」"
            elseif var_0002 == 2 then
                var_0003 = "「抓不到我！」"
            elseif var_0002 == 3 then
                var_0003 = "「略略略！換你當鬼！」"
            elseif var_0002 == 4 then
                var_0003 = "「有本事來抓我呀！」"
            end
            bark(32, var_0003)
        end
    end
end