--- Best guess: Manages Mara's dialogue in Vesper, a miner expressing strong distrust of gargoyles and concerns about town safety.
function npc_mara_0204(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 1 then
        switch_talk_to(204)
        var_0000 = get_lord_or_lady()
        var_0001 = get_player_name()
        var_0002 = "聖者"
        var_0003 = get_npc_name(204)
        var_0004 = get_npc_name(203)
        var_0005 = get_schedule_time() -- part of the day (0-7)
        var_0006 = get_schedule_type(var_0003)
        var_0007 = get_alignment(var_0003)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if var_0007 == 2 then
            set_schedule_type(0, var_0003)
            set_schedule_type(0, var_0004)
        end
        if not get_flag(649) then
            add_dialogue("你看見一位肌肉結實的女子，她抬起頭向你示意。")
            set_flag(649, true)
        else
            add_dialogue("「有事嗎，\" .. var_0000 .. \"？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("這名女子一把抓住你的手使勁搖了搖。「你好，我叫 Mara。」")
                if var_0006 == 26 then
                    add_dialogue("「你叫什麼名字？」")
                    var_0008 = utility_select_option_string_1035({var_0000, var_0002, var_0001})
                    if var_0008 == var_0002 then
                        add_dialogue("「聖者！」她憤怒地大喊。「原來就是你把那些該死的石像鬼帶進我們這片美好家園的！」")
                        set_schedule_type(0, var_0003)
                        set_alignment(2, var_0003)
                        set_schedule_type(0, var_0004)
                        set_alignment(2, var_0004)
                        return
                    else
                        add_dialogue("「很高興見到你！」")
                    end
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("她驕傲地秀了秀肌肉：「我是 Vesper 的一名礦工。」")
                add_answer("Vesper")
            elseif answer == "Vesper" then
                add_dialogue("「這以前曾是個宜人的城鎮，」她環顧四周，顯然在確認附近有沒有人，「直到那些石像鬼變得如此跋扈。如今我們大多數人都得成天提心吊膽，不知道石像鬼何時會決定要殺了我們。」")
                add_answer({"我們", "石像鬼"})
                remove_answer("Vesper")
            elseif answer == "石像鬼" then
                add_dialogue("她聳了聳肩。「沒什麼好說的，除了他們就是個禍害。沒有他們的話，這座城鎮會好上許多。」")
                remove_answer("石像鬼")
            elseif answer == "我們" then
                add_dialogue("「這個嘛，我知道 Cador 跟我想法一樣，他妻子也是。我也聽鎮長表達過對他們的擔憂。至於他的書記 Liana，我就不太熟了。」")
                add_answer({"Liana", "鎮長", "妻子", "Cador"})
                remove_answer("我們")
            elseif answer == "妻子" then
                add_dialogue("「Yvella 是個很親切的女人。她整天都在照顧他們的女兒 Catherine。」")
                remove_answer("妻子")
            elseif answer == "Liana" then
                add_dialogue("「我只見過她幾次。我跟她不算熟，不該這麼說，但我覺得她在對什麼事生氣，因為她看起來總是心情很糟。」")
                remove_answer("Liana")
            elseif answer == "Cador" then
                add_dialogue("「他負責管理礦場，幹得相當不錯。他平時常會來鍍金蜥蜴酒館找我一起喝一杯。」")
                add_answer("鍍金蜥蜴酒館")
                remove_answer("Cador")
            elseif answer == "鎮長" then
                add_dialogue("「他叫 Auston。我挺喜歡他的，不過我懷疑真正維持 Vesper 秩序的人其實是 Liana。」")
                remove_answer("鎮長")
            elseif answer == "鍍金蜥蜴酒館" then
                add_dialogue("「那是我們 Vesper 這兒的酒館。老闆叫 Yongi，他倒的大杯麥酒還算頗具水準。」")
                remove_answer("鍍金蜥蜴酒館")
            elseif answer == "告辭" then
                add_dialogue("Mara 握住你的手並拍了拍你的背，說道：「一路順風，朋友！」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(204)
    end
    return
end