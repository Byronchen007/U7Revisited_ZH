--- Best guess: Handles dialogue with Rowena, a ghostly lady in Horance's tower on Skara Brae, discussing her role as mistress, her lord Horance (the Liche), and the tower's beauty. Includes conditional ghostly behavior based on player actions and time of day.
function npc_rowena_0144(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        if not get_flag(440) then
            switch_talk_to(144)
            add_dialogue("這名美麗的幽魂以茫然失神的目光穿透了你。無論你做什麼，似乎都無法引起她的注意。")
            set_flag(423, false)
            abort()
        end
        if get_flag(408) then
            add_answer("獻祭")
        end
        var_0000 = is_player_female()
        var_0001 = get_lord_or_lady()
        -- Func0490. Reunion once 422 is set. Escort to Trent once the Soul
        -- Cage sets 426. Music-box awakening while 423 is set and 425 is clear.
        if get_flag(422) then
            switch_talk_to(144, 1)
            npc_trent_rowena_no_sacrifice_0982()
            return
        end
        if get_flag(426) then
            switch_talk_to(144, 1)
            npc_rowena_escort_trent_0984()
            return
        end
        if get_flag(423) and not get_flag(425) then
            switch_talk_to(144, 1)
            utility_music_0983()
            return
        end
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(144) --- Guess: Gets schedule
        if var_0002 == 0 or var_0002 == 1 then
            if var_0003 == 14 then
                switch_talk_to(144)
                npc_rowena_unresponsive_0985() --- Guess: Triggers sleep event
            elseif var_0003 ~= 16 then
                switch_talk_to(144)
                npc_rowena_unwell_0986() --- Guess: Triggers other event
            end
        end
        switch_talk_to(144)
        if not get_flag(457) then
            add_dialogue("你看見一位身穿黑色長禮服的幽魂貴婦。她的模樣有種說不出的詭異，但你一時又難以指出究竟怪在何處。停頓片刻後，她說道：「向你致敬， " .. var_0001 .. "。我是 Rowena，這座宏偉高塔的女主人。」她環顧四周比劃了一下，指著腐朽的牆壁與佈滿蛛網的屋樑。")
            set_flag(457, true)
        else
            add_dialogue("見你走近，Rowena 露出一抹恍惚迷離的微笑。「啊，你回來了， " .. var_0001 .. "。高塔的女主人能為你效什麼勞呢？」")
        end
        add_answer({"告辭", "高塔", "職業", "姓名"})
        while true do
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「人們稱我為……Rowena」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("她呆滯地凝視了一秒，接著彷彿照本宣科般說道：「我是這座高塔的女主人。我照料吾主 Horance 的一切所需，並維持我們居所的體面整潔。」看來她在後一項職責上顯然疏忽已久。")
                add_answer("Horance")
            elseif var_0004 == "高塔" then
                add_dialogue("過了片刻，她說道：「這真是座宜人的高塔，你說是嗎？」未等你回答，她便繼續說下去。")
                add_dialogue("「你看見地面石板上嬉戲的動人光影了嗎？噴泉中的流水閃閃發亮。這實在是再美妙不過的居所了。」她的雙眼直勾勾地盯著地板。")
                remove_answer("高塔")
            elseif var_0004 == "Horance" then
                add_dialogue("她眨了眨眼，隨後說道：「Horance……多麼美妙的名字。他在我迷惘孤獨之時找到了我，帶我來到這裡成為一名貴婦。難道他不是世上最崇高偉大的領主嗎？」")
                remove_answer("Horance")
            elseif var_0004 == "告辭" then
                add_dialogue("她停頓了一下。「再會了， " .. var_0001 .. "。願你喜歡造訪我們這座輝煌的高塔。請隨時再來。」你覺得自己彷彿一直在對著一尊雕像說話。")
                abort()
            end
        end
    elseif eventid == 0 then
        abort()
    end
end