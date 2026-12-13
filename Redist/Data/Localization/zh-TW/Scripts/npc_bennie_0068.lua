--- Best guess: Handles dialogue with Bennie, Head Servant at Lord British's castle, serving meals and discussing his family's service, with comments on his absent-mindedness.
function npc_bennie_0068(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0009, var_000A

    start_conversation()
    if eventid == 1 then
        switch_talk_to(68)
        var_0000 = get_player_name()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(113) then
            add_answer("健忘")
        end
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_party_members()
        if not get_flag(197) then
            add_dialogue("你看到一位面帶和藹笑容、性格風趣的老者。")
            set_flag(197, true)
        else
            add_dialogue("「有何吩咐，聖者？」Bennie 不失威嚴地問道。")
        end
        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「熟識我的朋友都叫我 Bennie。」")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「我是城堡裡的僕役長。我的職責便是管束其他僕從，並操辦膳食伺候。」")
                add_answer({"膳食", "僕役長"})
            elseif var_0003 == "僕役長" then
                add_dialogue("「是的，我擔任僕役長已有許多年頭。我們一家老小都在為不列顛王效力。犬子是國王的貼身男僕，小女是宮廷女侍，內人則是主廚。我們都很榮幸能為不列顛王效勞。」")
                remove_answer("僕役長")
            elseif var_0003 == "膳食" then
                add_dialogue("「內人 Boots 是這裡的主廚。她的拿手好菜是烤牛肉，做的糕點也是一絕。要是吃得太多，可是會讓你的身材變得一點也不像聖者的！」")
                if var_0001 == 3 or var_0001 == 6 then
                    add_dialogue("「請問你想點份餐點嗎？」")
                    var_0003 = select_option()
                    if var_0003 then
                        if not get_flag(216) then
                            var_0004 = get_timer(1) --- Guess: Checks daily meal limit
                        else
                            set_flag(216, true)
                            var_0004 = 25
                        end
                        if var_0004 >= 24 then
                            add_dialogue("「對閣下而言，一律免費！」")
                            add_dialogue("Bennie 為你和你的同伴端上了美味的牛肉與糕點。")
                            var_0002 = get_party_members()
                            var_0005 = 0
                            for _ = 1, var_0002 do
                                var_0005 = var_0005 + 1
                            end
                            var_0009 = add_party_items(true, 9, 359, 377, var_0005) --- Guess: Checks inventory space
                            var_000A = add_party_items(true, 6, 359, 377, var_0005) --- Guess: Checks inventory space
                            if var_0009 or var_000A then
                                set_timer(1) --- Guess: Resets daily meal limit
                                add_dialogue("「明日再來，你又能享用一頓免費佳餚。」")
                            else
                                add_dialogue("「你身上的東西太重了，拿不動這份牛肉與糕點！」")
                            end
                        else
                            add_dialogue("「十分抱歉， " .. var_0000 .. "，但規定每日只能為你供餐一次。請明日再來用膳吧。」")
                        end
                    else
                        add_dialogue("「哦。好吧，等你腹中飢餓時再來便是。」")
                    end
                else
                    add_dialogue("「早餐或晚餐時分請移步至餐廳，我將深感榮幸為你效力！」")
                end
                remove_answer("膳食")
            elseif var_0003 == "健忘" then
                add_dialogue("「是啊，我想確是如此。我這雙耳朵也漸漸有些重聽了。當人活到我這把年紀，諸般官能也就大不如前囉。」")
                remove_answer("健忘")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「旅途平安， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(68) --- Guess: Triggers a game event
    end
end