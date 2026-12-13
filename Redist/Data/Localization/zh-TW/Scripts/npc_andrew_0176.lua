--- Best guess: Manages Andrew's dialogue in Paws, a dairy owner selling milk and cheese, providing clues about the venom theft and Morfin's slaughterhouse.
function npc_andrew_0176(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_ANDREW)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(get_npc_name(NPC_ANDREW))
        var_0003 = false
        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if already heard of theft (530)
        if get_flag(FLAG_STOLEN_VENOM) then
            add_answer("竊賊")
        end
        -- usecode: theft solved if case closed (536)
        if get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("竊案已破")
        end
        if not get_flag(FLAG_MET_ANDREW) then
            add_dialogue("汝見一位開朗俊俏的年輕男子，見汝走近便友善地揮手致意。")
            set_flag(FLAG_MET_ANDREW, true)
        else
            add_dialogue("「問安， " .. var_0000 .. "，」Andrew 說道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「吾名為 Andrew。近來可好， " .. var_0000 .. "?\"")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「吾乃此地 Paws 乳品店的店主。」")
                add_answer({"Paws", "乳品店"})
            elseif answer == "乳品店" then
                add_dialogue("「是的，吾販售牛奶與起司。乳品店便位於 Camille 的農莊與屠宰場之間。」")
                remove_answer("乳品店")
                add_answer({"起司", "牛奶", "屠宰場", "Camille"})
            elseif answer == "牛奶" then
                if var_0002 == 7 then
                    local buy_more = true
                    while buy_more do
                        add_dialogue("「一加侖售價 3 枚金幣。汝可有興趣購買？」")
                        if ask_yes_no() then
                            var_0004 = remove_party_items(true, 359, 644, 359, 3)
                            if var_0004 then
                                var_0005 = add_party_items(true, 7, 359, 616, 1)
                                if var_0005 then
                                    add_dialogue("「請拿好，」他將陶壺遞給汝。「可還要再來一壺？」")
                                    var_0006 = ask_yes_no()
                                    if not var_0006 then
                                        buy_more = false
                                    end
                                else
                                    add_dialogue("「汝的行囊已無空間容納這只陶壺。」")
                                    var_0007 = add_party_items(true, 359, 359, 644, 3)
                                    buy_more = false
                                end
                            else
                                add_dialogue("「汝身上的金幣不足以購買此物， " .. var_0000 .. "。或許改日再來吧。」")
                                buy_more = false
                            end
                        else
                            add_dialogue("「或許下次吧， " .. var_0000 .. ".\"")
                            buy_more = false
                        end
                    end
                else
                    add_dialogue("「吾甚樂意賣給汝一壺牛奶，但此刻乳品店已打烊了。」")
                end
                remove_answer("牛奶")
            elseif answer == "起司" then
                if var_0002 == 7 then
                    add_dialogue("「塊裝起司每塊售 2 枚金幣。可仍有興趣？」")
                    if ask_yes_no() then
                        add_dialogue("「汝欲購買幾塊？」")
                        var_0008 = input_numeric_value(1, 1, 20, 1)
                        var_0009 = var_0008 * 2
                        var_000A = count_objects(-357, 644, -359, -359)
                        if var_000A >= var_0009 then
                            var_000B = add_party_items(true, 27, 359, 377, var_0008)
                            if var_000B then
                                add_dialogue("「請拿好。」")
                                var_000C = remove_party_items(true, 359, 644, 359, var_0009)
                            else
                                add_dialogue("「汝的行囊已無空間容納這塊起司。」")
                            end
                        else
                            add_dialogue("「汝身上的金幣不足以購買此物， " .. var_0000 .. "。或許看看別樣商品。」")
                        end
                    else
                        add_dialogue("「吾明白， " .. var_0000 .. "。或許待汝腹中飢餓時再來。」")
                    end
                else
                    add_dialogue("「吾甚樂意賣給汝一些起司，但此刻乳品店已打烊了。」")
                end
                remove_answer("起司")
            elseif answer == "Camille" then
                add_dialogue("「Camille 是位善良的婦人。她至今仍堅守著古老的美德。她獨力經營著農莊——嗯，還有她兒子 Tobias 從旁協助。」")
                remove_answer("Camille")
                add_answer("Tobias")
            elseif answer == "Tobias" then
                add_dialogue("「那是個戒心頗重的少年，吾對他倒也所知不多。」")
                remove_answer("Tobias")
            elseif answer == "Paws" then
                add_dialogue("「理所當然，鎮上眾人如今都因這樁毒液失竊案而群情激憤。」")
                remove_answer("Paws")
            elseif answer == "毒液" then
                add_dialogue("「它可能藏在任何地方。這鎮上商旅往來頻繁，要藏匿東西再容易不過。關於那種物質，吾所知甚微。或許 Morfin 本人會知道它能產生何種效用。」")
                remove_answer("毒液")
            elseif answer == "竊賊" then
                add_dialogue("「務必小心，這鎮上出了竊賊！Morfin 的銀蛇毒液遭人竊走了。」")
                set_flag(FLAG_STOLEN_VENOM, true)
                remove_answer("竊賊")
                add_answer("毒液")
                if not var_0003 then
                    add_answer("Morfin")
                end
            elseif answer == "竊案已破" then
                add_dialogue("「汝揪出了真兇，令鎮上居民終於得以安心！」")
                remove_answer("竊案已破")
            elseif answer == "屠宰場" then
                add_dialogue("「屠宰場是由商人 Morfin 經營的。他總是忙個不停，不分晝夜進進出出，有時還搬運著東西。」")
                remove_answer("屠宰場")
                if not var_0003 then
                    add_answer("Morfin")
                end
            elseif answer == "Morfin" then
                add_dialogue("「他在數年前買下了這間屠宰場，那時他剛加入友誼會不久。吾認識前任店主。」")
                remove_answer("Morfin")
                add_answer("前任店主")
                var_0003 = true
            elseif answer == "前任店主" then
                add_dialogue("「吾初次見到那間舊屠宰場時還是個孩子。當時的老人家甚至曾帶吾看過裡頭的儲藏室。那扇門上了鎖，吾想 Morfin 把鑰匙放在他家中的某處。」")
                remove_answer("前任店主")
            elseif answer == "告辭" then
                add_dialogue("「但願吾能對汝有所助益， " .. var_0000 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_ANDREW)
    end
end
