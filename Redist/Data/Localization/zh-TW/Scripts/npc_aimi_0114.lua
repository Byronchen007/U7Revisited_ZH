--- Best guess: Handles dialogue with Aimi, a monk at Yew's Abbey, discussing her gardening, painting, and winemaking, offering flower bouquets for sale or as a gift for Reyna's loss, and directing the player to Taylor for local knowledge.
function npc_aimi_0114(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(114)
        var_0000 = get_lord_or_lady()
        var_0001 = false
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(346) and get_flag(347) then
            add_answer("花園")
        end
        if not get_flag(332) then
            add_dialogue("那名修士將兜帽往後拉開，剛好足以讓你看清她的臉龐。")
            set_flag(332, true)
        else
            add_dialogue("「向你問候， " .. var_0000 .. "。願你的每一天都充滿美好。」")
        end
        while true do
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「你可以叫我 Aimi， " .. var_0000 .. ".\"")
                set_flag(347, true)
                if not get_flag(346) and not var_0001 then
                    add_answer("花園")
                end
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                add_dialogue("「身為一名修士，我不太確定該怎麼回答你的問題。我經常幫忙釀造葡萄酒。不過， " .. var_0000 .. "，我在空閒時會畫畫，或是在修道院裡照料我的花園。」")
                add_answer({"修道院", "花園", "畫畫"})
                if get_flag(328) then
                    add_answer("Kreg")
                end
            elseif var_0002 == "修道院" then
                add_dialogue("「我很少與這帶的其他人來往。你不妨去問問 Taylor，他對這附近的人物、動物與風景的了解，可比我多得多。」")
                add_answer("Taylor")
                remove_answer("修道院")
            elseif var_0002 == "Taylor" then
                add_dialogue("「他是我的同袍修士。他平時都在研究不列顛尼亞的植物、動物和地理。」")
                remove_answer("Taylor")
            elseif var_0002 == "畫畫" then
                add_dialogue("「是的，」她臉紅了，「我一直很欽佩那些能透過視覺藝術表達自我的人。可惜的是，」她笑著說，「我畫得並不好。不過，我也有收藏藝術品。事實上，我房裡就掛著一幅 Sterling 的真跡。也許改天你可以去看看。」")
                remove_answer("畫畫")
            elseif var_0002 == "花園" then
                var_0001 = true
                add_dialogue("「我的花園嗎？我已經照料它好幾年了。我深信美學的價值，所以我只種植花卉。有時候別人想要的話，我會把花紮成花束出售，但這種情況非常少見。」")
                add_answer({"買賣", "美學"})
                remove_answer("花園")
            elseif var_0002 == "美學" then
                add_dialogue("「那指的是對一切美好事物的實踐與研究。」")
                remove_answer("美學")
            elseif var_0002 == "買賣" then
                add_dialogue("「你想買一束花嗎？」")
                var_0002 = select_option()
                if var_0002 then
                    add_dialogue("「你有想要送花的對象嗎？」")
                    var_0003 = select_option()
                    if var_0003 then
                        if get_flag(296) and not get_flag(348) then
                            add_dialogue("你向她訴說了 Reyna 母親辭世的消息。")
                            add_dialogue("「啊，是的。我聽聞了 Reyna 喪母的事。這真是個高尚的理由。請收下這些花，帶去送給她吧。」")
                            var_0004 = add_party_items(true, 4, 359, 999, 1) --- Guess: Checks inventory space
                            set_flag(348, true)
                        else
                            add_dialogue("「很好。送花總是得有個接收的人才好。這些花要價 10 枚金幣。你還是要買嗎？」")
                            var_0003 = select_option()
                            if var_0003 then
                                var_0006 = utility_party_has_items_1073(359, 359, 644, 10, 357) --- Guess: Checks item in inventory
                                var_0007 = add_party_items(true, 4, 359, 999, 1) --- Guess: Checks inventory space
                                if var_0006 then
                                    if var_0007 then
                                        var_0008 = remove_party_items(true, 359, 359, 644, 10) --- Guess: Deducts item and adds item
                                        add_dialogue("「我想你會發現這些花格外的美麗。」")
                                    else
                                        add_dialogue("「看來你身上沒有空間放我的花了。真遺憾。」")
                                    end
                                else
                                    add_dialogue("「很抱歉， " .. var_0000 .. "。你身上的金幣不夠。」")
                                end
                            else
                                add_dialogue("「我明白， " .. var_0000 .. "。免費的花朵確實最棒了。而野花更是完全免費。至於現在嘛， " .. var_0000 .. "，你只要答應我，會抽空好好欣賞我的花園就行了。」")
                            end
                        end
                    else
                        add_dialogue("「那真是太遺憾了， " .. var_0000 .. "。送花總是得有個接收的人才好。」")
                    end
                else
                    add_dialogue("「也許下次你就會有興趣了。至於現在嘛， " .. var_0000 .. "，你只要答應我，會抽空好好欣賞我的花園就行了。」")
                end
                remove_answer("買賣")
            elseif var_0002 == "Kreg" then
                add_dialogue("「恐怕我並不認識這樣一個人。」")
                remove_answer("Kreg")
            elseif var_0002 == "告辭" then
                break
            end
        end
        add_dialogue("「珍重， " .. var_0000 .. "。願美好事物的芬芳永遠伴隨你左右。」")
        abort()
    elseif eventid == 0 then
        utility_npc_random_bark_1070(114) --- Guess: Triggers a game event
    end
end