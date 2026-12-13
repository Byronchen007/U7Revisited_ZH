--- Best guess: Handles dialogue with Gaye, the clothier in Britain, discussing her shop, Fellowship involvement, and relationship with Willy, offering Avatar costumes and clothing for sale.
function npc_gaye_0053(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 1 then
        switch_talk_to(53)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(53) --- Guess: Gets object state
        if var_0002 == 7 then
            var_0004 = utility_distance_under_20_1020(26, 53) --- Guess: Checks time for Fellowship meeting
            if var_0004 then
                add_dialogue("Gaye 正在觀看友誼會的聚會。她略顯生硬地轉向你，將一根手指豎在唇邊，示意你保持安靜。")
                abort()
            else
                if get_flag(218) then
                    add_dialogue("「真不知 Batlin 究竟去了哪裡。我好擔心他……」")
                else
                    add_dialogue("「我現在沒空說話！我正要趕去會堂參加友誼會的聚會！」")
                end
                abort()
            end
        end
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(181) then
            add_answer("Willy")
        end
        if not get_flag(182) then
            add_dialogue("你看見一位渾身散發著半真半假友善氣息的女子。")
            set_flag(182, true)
        else
            add_dialogue("「又見面了，今天有什麼能為你效勞的嗎？」Gaye 問道。")
        end
        while true do
            coroutine.yield()
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                add_dialogue("「我名叫 Gaye。」")
                remove_answer("姓名")
            elseif var_0005 == "職業" then
                add_dialogue("「當我不在研習友誼會的教義時，我就在 Britain 這裡掌管這家服飾店。」")
                add_answer({"友誼會", "買賣", "服飾店"})
            elseif var_0005 == "服飾店" then
                add_dialogue("「我們服飾店裡販售著你所見過最上等的絲綢與華服，皆是從不列顛尼亞各地引進，以滿足各種品味的需求。」")
                remove_answer("服飾店")
            elseif var_0005 == "買賣" then
                if var_0003 ~= 19 then
                    add_dialogue("「真抱歉，服飾店已經打烊了。請在正常營業時間再來吧。我們每天從九點營業到六點。」")
                else
                    if get_flag(103) then
                        add_dialogue("「別說了！一定是 Raymundo 派你來買聖者戲服的吧！一件要價三十枚金幣。你需要買一件嗎？」")
                        var_0005 = select_option()
                        if var_0005 then
                            add_dialogue("她上下打量著你。「嗯，我想我們應該能找出適合你穿的尺寸。」")
                            add_dialogue("在店裡翻找了幾分鐘後，Gaye 走了回來。「就在這兒！剩下的不多了——最近大夥兒都搶著買呢！」")
                            var_0006 = count_objects(359, 359, 644, 357) --- Guess: Checks player inventory or gold
                            if var_0006 < 30 then
                                add_dialogue("「嗯，或許你可以等金幣帶夠了再回來。」她放下戲服，微笑著說道。")
                            else
                                var_0007 = add_party_items(false, 359, 359, 838, 1) --- Guess: Checks inventory space
                                if not var_0007 then
                                    add_dialogue("「噢，你身上已經拿滿了東西，帶不動這件戲服。或許你可以先清理掉一些物品，再回來取這件戲服。」")
                                else
                                    add_dialogue("「能與您做生意真是榮幸之至啊，偉大的聖者！」她咧嘴一笑，將戲服遞給了你。")
                                    var_0008 = remove_party_items(true, 359, 359, 644, 30) --- Guess: Deducts gold and adds costume
                                    set_flag(104, true)
                                end
                            end
                        else
                            add_dialogue("「真是奇怪！我還以為你肯定很喜歡演戲呢！」")
                            utility_shop_0910() --- Guess: Processes clothing purchase
                        end
                    else
                        add_dialogue("「今天想買些衣物嗎？」")
                        var_0009 = select_option()
                        if var_0009 then
                            add_dialogue("「我們有許多漂亮的衣物可供挑選。」")
                            utility_shop_0910() --- Guess: Processes clothing purchase
                        else
                            add_dialogue("「你可以自己隨意逛逛。若是改變主意了，千萬要告訴我。」")
                        end
                    end
                end
                remove_answer("買賣")
            elseif var_0005 == "友誼會" then
                if not var_0001 then
                    utility_ship_1049() --- Guess: Explains Fellowship philosophy
                end
                add_dialogue("「今晚九點你一定會想參加友誼會的聚會。聆聽我們創辦人 Batlin 的話語，總是令人動容的體驗。」")
                remove_answer("友誼會")
                remove_answer("理念")
            elseif var_0005 == "Willy" then
                add_dialogue("「是啊，他是個非常風趣的人。我對他相當著迷，甚至明知不妥還是常與他見面。不過，他看起來並不像會加入友誼會的那種人。既然友誼會就是我的全部，我真不知道其中是否還有容納他的空間。這件事我還沒拿定主意。」")
                remove_answer("Willy")
            elseif var_0005 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你有美好的一天， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(53) --- Guess: Gets object state
        if var_0003 == 19 then
            var_000A = random(1, 4)
            if var_000A == 1 then
                var_000B = "「要買衣服嗎？靴子呢？」"
            elseif var_000A == 2 then
                var_000B = "「要沼澤靴嗎？」"
            elseif var_000A == 3 then
                var_000B = "「束腰外衣？還是長裙？」"
            elseif var_000A == 4 then
                var_000B = "「上等好衣就在這兒！」"
            end
            bark(53, var_000B)
        else
            utility_npc_random_bark_1070(53) --- Guess: Triggers a game event
        end
    end
end