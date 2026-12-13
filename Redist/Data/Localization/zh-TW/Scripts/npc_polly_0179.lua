--- Best guess: Manages Polly's dialogue in Paws, the bartender at the Salty Dog, offering rooms and discussing local residents and the venom theft.
function npc_polly_0179(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_POLLY)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(get_npc_name(NPC_POLLY))
        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if already heard of theft (530); remove if solved (536)
        if get_flag(FLAG_STOLEN_VENOM) then
            add_answer("竊賊")
        end
        if get_flag(FLAG_VENOM_CASE_SOLVED) then
            remove_answer("竊賊")
        end
        -- usecode: Merrick after Avatar/Merrick insult path (533)
        if get_flag(FLAG_MERRICK_TAUNTED_AVATAR) then
            add_answer("Merrick")
        end
        -- usecode: Morfin after Morfin insult path (532)
        if get_flag(FLAG_MORFIN_TAUNTED_AVATAR) then
            add_answer("Morfin")
        end
        -- usecode: Thurston after he mentioned Salty Dog feelings (534)
        if get_flag(FLAG_THURSTON_LOVES_POLLY) then
            add_answer("Thurston")
        end
        if not get_flag(FLAG_MET_POLLY) then
            add_dialogue("你看見鎮上的酒保。她看起來十分忙碌，但顯然對自己的工作引以為傲。")
            set_flag(FLAG_MET_POLLY, true)
        else
            add_dialogue("Polly 微笑著說：「我能為你做點什麼， " .. var_0000 .. "?\"")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Polly。很高興認識你。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是鹹狗酒館的店主兼老闆，這可是全 Paws 最棒的飲食去處，隨時為你效勞。」")
                if var_0002 == 23 then
                    add_answer({"房間", "買賣", "Paws"})
                else
                    add_dialogue("「不過，鹹狗酒館現在打烊了。請在營業時間再來吧。」")
                    add_answer("Paws")
                end
            elseif answer == "買賣" then
                utility_shopfood_0973()
                remove_answer("買賣")
            elseif answer == "房間" then
                add_dialogue("「只要 5 枚金幣，就能租下我們舒適的客房。你想在這裡過夜嗎？」")
                if ask_yes_no() then
                    var_0003 = get_party_list2()
                    var_0004 = 0
                    if type(var_0003) == "table" then
                        for _ in pairs(var_0003) do
                            var_0004 = var_0004 + 1
                        end
                    else
                        var_0004 = 1
                    end
                    var_0008 = var_0004 * 5
                    var_0009 = count_objects(-357, 644, -359, -359)
                    if var_0009 >= var_0008 then
                        var_000A = add_party_items(true, 359, 255, 641, 1)
                        if var_000A then
                            add_dialogue("「這是這間旅店的鑰匙。它只能使用一次。」")
                            var_000B = remove_party_items(true, 359, 644, 359, var_0008)
                        else
                            add_dialogue("「抱歉， " .. var_0000 .. "，你得先放下一些包袱，我才能把鑰匙交給你。」")
                        end
                    else
                        add_dialogue("「真是抱歉， " .. var_0000 .. "，但房價比你身上的金幣還要多。」")
                    end
                else
                    add_dialogue("「那就等改天晚上再說吧。」")
                end
                remove_answer("房間")
            elseif answer == "Paws" then
                add_dialogue("「說實話，Paws 並沒有其他旅店或酒館了。這裡是個小地方，不過說真的，我們這兒的食物和酒水可是一流的。」")
                remove_answer("Paws")
            elseif answer == "竊賊" then
                add_dialogue("「這鎮上有個小偷！經營屠宰場的商人 Morfin，他的銀蛇毒液被偷了。」")
                set_flag(FLAG_STOLEN_VENOM, true)
                remove_answer("竊賊")
            elseif answer == "Merrick" then
                add_dialogue("「他以前是個農夫，人並不壞，只是運氣不太好。現在他是友誼會的虔誠信徒。」")
                remove_answer("Merrick")
            elseif answer == "Morfin" then
                add_dialogue("「Morfin 是個非常精明又成功的商人，同時也是友誼會成員，但我總覺得只要價錢合適，他連自己的親娘都賣得下去。難怪小偷會挑上他下手。」")
                add_answer("竊賊")
                remove_answer("Morfin")
            elseif answer == "Thurston" then
                add_dialogue("你將從 Thurston 那裡聽來的話轉告給 Polly。她聽完大吃一驚。「Thurston 真的這麼評價我！我一直都很喜歡他，但說實話，我總覺得自己配不上他！」")
                set_flag(FLAG_POLLY_TOLD_ABOUT_THURSTON, true)
                remove_answer("Thurston")
            elseif answer == "告辭" then
                add_dialogue("「祝你有個美好的一天， " .. var_0000 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_POLLY)
    end
end
