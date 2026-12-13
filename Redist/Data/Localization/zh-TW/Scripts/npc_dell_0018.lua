--- Best guess: Handles dialogue with Dell, the Trinsic shopkeeper, discussing his shop, the Fellowship, and the local murder, with options to buy items during business hours.
function npc_dell_0018(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    if eventid == 1 then
        switch_talk_to(18)
        var_0000 = get_schedule_time() --- Guess: Checks game state or timer
        var_0001 = get_lord_or_lady()
        var_0002 = get_player_name()
        var_0003 = get_schedule(18) --- Guess: Gets object state
        var_0004 = "聖者"
        if var_0000 == 7 then
            var_0005 = utility_distance_under_20_1020(18, 16) -- the leader (Klog) is near: the meeting is in progress
            if var_0005 then
                add_dialogue("Dell 對你皺起眉頭，顯然不滿你在友誼會集會期間打擾他。")
            else
                add_dialogue("「我沒空與你閒聊！我得趕去參加友誼會的集會！明天再上我店裡來吧！」")
            end
            abort()
        end
        if not get_flag(83) then
            add_dialogue("你看到一位神情嚴厲的店主，從前或許曾是名強悍的戰士。")
            if var_0003 == 7 then
                add_dialogue("「既然踏進了我的店門，最好就買點東西再走。」")
            end
            var_0006 = ask_multiple_choice({"「不知閣下尊姓大名？」", var_0002, var_0004})
            if var_0006 == var_0002 then
                add_dialogue("「哼。我叫 Dell。」")
            else
                add_dialogue("「哦，當真如此？我可不知道原來『聖者』竟有這麼多位！哼，上週才剛有個自稱『聖者』的傢伙打這兒經過！還騙走了我 20 枚金幣呢！真是個老練的騙子！」")
                add_dialogue("Dell 上下打量了你一番。「還聖者呢！我最討厭什麼聖者了。算了，不提也罷。我叫 Dell。你究竟想幹嘛？」")
            end
            set_flag(83, true)
        else
            add_dialogue("「有何貴幹？」Dell 問道。")
        end
        add_answer({"告辭", "謀殺案", "職業", "姓名"})
        while true do
            coroutine.yield()
            var_0007 = get_answer()
            if var_0007 == "姓名" then
                add_dialogue("「我叫 Dell。這話我方才不是說過了嗎？」")
                remove_answer("姓名")
            elseif var_0007 == "職業" then
                add_dialogue("Dell 看起來一臉不快。「只要沒在為友誼會辦事，我就在這兒販賣武器、護甲和補給品。」")
                add_answer("買賣")
                if var_0003 == 7 then
                    add_dialogue("「若是不打算買東西，就給我滾出我的視線！」")
                end
                add_answer("友誼會")
            elseif var_0007 == "謀殺案" then
                add_dialogue("「除了街頭巷尾的傳聞之外，我對此事一無所知，所以別來問我。若是不打算買東西，你就是在浪費我的時間。走吧。」")
                remove_answer("謀殺案")
                var_0008 = npc_id_in_party(1)
                if var_0008 then
                    second_speaker(1, 0, "Iolo 對你低聲說道：「真是個和氣的傢伙，不是嗎？」")
                end
            elseif var_0007 == "友誼會" then
                utility_fellowship_intro_1049()
                remove_answer("友誼會")
            elseif var_0007 == "理念" then
                utility_fellowship_philosophy_1050()
                remove_answer("理念")
            elseif var_0007 == "買賣" then
                if var_0003 == 7 then
                    add_dialogue("「當然沒問題， " .. var_0001 .. "。你想瞧瞧哪一類貨物？」")
                    save_answers()
                    clear_answers()
                    add_answer({"補給品", "護甲", "武器", "再看看"})
                else
                    add_dialogue("「營業時間再上我店裡來吧。」")
                end
            elseif var_0007 == "武器" then
                utility_shopweapons_0882()
            elseif var_0007 == "護甲" then
                utility_shoparmor_0873()
            elseif var_0007 == "補給品" then
                utility_shopprovisions_0874()
            elseif var_0007 == "再看看" then
                restore_answers()
            elseif var_0007 == "告辭" then
                break
            end
        end
        add_dialogue("「哼。」")
        if var_0003 == 7 then
            add_dialogue("「下次光顧時多花點錢吧。」")
            clear_answers()
        end
    elseif eventid == 0 then
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(18) --- Guess: Gets object state
        var_0008 = random(1, 4)
        if var_0003 == 7 then
            if var_0008 == 1 then
                var_0009 = "「買點東西吧！」"
            elseif var_0008 == 2 then
                var_0009 = "「護甲！武器！」"
            elseif var_0008 == 3 then
                var_0009 = "「沼澤靴？睡袋？」"
            elseif var_0008 == 4 then
                var_0009 = "「這裡有上等好貨！」"
            end
            bark(18, var_0009)
        else
            utility_npc_random_bark_1070(18) --- Guess: Triggers a game event
        end
    end
end