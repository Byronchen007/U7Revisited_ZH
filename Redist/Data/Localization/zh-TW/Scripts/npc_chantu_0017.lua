--- Best guess: Handles dialogue with Chantu, the Trinsic healer, discussing his services, the Fellowship, and the local murder, with healing options.
function npc_chantu_0017(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(17)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion()
        add_answer({"告辭", "服務", "謀殺案", "職業", "姓名"})
        if get_flag(63) then
            add_answer({"Klog", "友誼會"})
        end
        if not get_flag(82) then
            add_dialogue("你看到一名身穿治療師長袍、神情莊重的男子。")
            set_flag(82, true)
        else
            add_dialogue("「又見面了，」Chantu 說道。「請問我能為你效勞嗎？」")
        end

        while true do
            coroutine.yield(0)
            local var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「我叫 Chantu，」他微微鞠躬說道。")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                add_dialogue("「我是 Trinsic 的治療師。我可以為你的任何一位同伴施展治療、解毒或復活術。當然，對你本人也一樣。」")
            elseif var_0002 == "謀殺案" then
                add_dialogue("「發生這樣的事，對不列顛尼亞而言真是令人悲痛的現狀。Christopher 是個好人，真希望能早日將兇手繩之以法。」")
                remove_answer("謀殺案")
            elseif var_0002 == "服務" then
                add_dialogue("「呼叫通用治療師腳本」")
                --utility_healer_services_0864(400, 50, 30) --- Guess: Performs healing, curing, or resurrection
            elseif var_0002 == "友誼會" then
                add_dialogue("治療師皺起眉頭。「友誼會並不欣賞治療師在不列顛尼亞所付出的努力。雖然他們確實做了一些值得稱許的事，")
                add_dialogue("但友誼會在評估治療師的必要性時實在太過短視。他們以為單靠他們所謂的『內在力量三原則』就能取代我們的工作。」")
                if var_0001 then
                    add_dialogue("Chantu 注意到你胸前的徽章，頓時睜大了雙眼。")
                    add_dialogue("「失禮了， " .. var_0000 .. "，我無意冒犯你。」")
                end
                remove_answer("友誼會")
            elseif var_0002 == "Klog" then
                add_dialogue("治療師聳了聳肩。「他按他認為合適的方式盡他的職責，而我也盡我自己的本分。」")
                remove_answer("Klog")
            elseif var_0002 == "告辭" then
                add_dialogue("「再會。」")
                clear_answers()
                --break
            end
        end
        
    elseif eventid == 0 then
        var_0002 = get_schedule_type(17) --- Guess: Gets object state
        var_0003 = random(1, 4)
        if var_0002 == 29 then
            if var_0003 == 1 then
                var_0004 = "「感覺好些了嗎？」"
            elseif var_0003 == 2 then
                var_0004 = "「我們今天狀況如何？」"
            elseif var_0003 == 3 then
                var_0004 = "「你的高燒已經退了些。」"
            elseif var_0003 == 4 then
                var_0004 = "「試著休息入睡吧……」"
            end
            bark(17, var_0004)
        else
            utility_npc_random_bark_1070(17) --- Guess: Triggers a game event
        end
    end
end