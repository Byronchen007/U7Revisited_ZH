--- Best guess: Handles dialogue with Sherry the Mouse, who assists in the Royal Nursery, plays with children, and searches for cheese, offering to recite "Hubert's Hair-Raising Adventure" and accepting cheese from the player.
function npc_sherry_0066(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(66)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(195) then
            add_dialogue("你看見一隻體型非常碩大的老鼠，周身散發著過人的聰慧氣息。")
            add_dialogue("「聖者！」她驚呼道。「真不敢相信你來到這裡了， " .. var_0000 .. "!\"")
            set_flag(195, true)
        else
            add_dialogue("「你好， " .. var_0000 .. "！」老鼠 Sherry 驚呼道。")
        end
        while true do
            coroutine.yield()
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「哎呀，難道你不記得 Sherry 了嗎， " .. var_0000 .. "?\"")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                var_0002 = get_schedule_type(66) --- Guess: Gets object state
                if var_0002 == 25 then
                    add_dialogue("「我正試著跟上這群孩子呢！我們正在城堡裡玩鬼抓人！我得跑了！晚點再到育嬰室找我聊吧！」")
                    abort()
                else
                    add_dialogue("「白天我主要在皇家育嬰室協助 Nanna。晚上 Nanna 去吃晚餐和參加友誼會聚會時，就由我獨自照看孩子們。其餘時間我會在城堡裡四處奔跑，尋找鼠糧！」")
                    add_answer({"鼠糧", "城堡", "皇家育嬰室"})
                end
            elseif var_0002 == "皇家育嬰室" then
                add_dialogue("「這些孩子非常有趣。我喜歡念他們最愛聽的故事給他們聽。那恰好也是不列顛王最喜歡的童話故事呢！好多年前，他曾念給我聽過。」")
                remove_answer("皇家育嬰室")
                add_answer({"故事", "孩子們"})
            elseif var_0002 == "孩子們" then
                add_dialogue("「如果你還沒機會認識他們，一定要四處走走看看。他們真是既乖巧又惹人喜愛。」")
                remove_answer("孩子們")
            elseif var_0002 == "城堡" then
                add_dialogue("「這裡跟你上次來時差不多，只是稍微整修過一番。畢竟距離你上次造訪已經過了兩百年了嘛！我記得不列顛王有一間儲藏室，裡面放了不少裝備。」")
                remove_answer("城堡")
            elseif var_0002 == "鼠糧" then
                add_dialogue("「嗯，起司是我的最愛。如果你手邊有起司可以分給我，我會非常開心地吃掉。不過一般來說我幾乎什麼都吃。你有帶起司給我嗎？」")
                var_0003 = select_option()
                if var_0003 then
                    var_0004 = utility_party_has_items_1073(26, 359, 377, 1, 357) --- Guess: Checks for cheese in inventory
                    var_0005 = utility_party_has_items_1073(27, 359, 377, 1, 357) --- Guess: Checks for cheese in inventory
                    if var_0004 or var_0005 then
                        add_dialogue("「想給我一點嗎？」")
                        var_0006 = select_option()
                        if var_0006 then
                            var_0005 = remove_party_items(true, 26, 359, 377, 1) --- Guess: Deducts cheese
                            var_0006 = remove_party_items(true, 27, 359, 377, 1) --- Guess: Deducts cheese
                            if var_0005 or var_0006 then
                                add_dialogue("「謝謝你， " .. var_0000 .. "!\"")
                            else
                                add_dialogue("「我現在沒辦法收下你的起司， " .. var_0001 .. ".\"")
                            end
                        else
                            add_dialogue("「哼！我還以為你是我的朋友呢！」")
                        end
                    else
                        add_dialogue("「可你身上根本沒有起司呀！」")
                    end
                else
                    add_dialogue("「太可惜了！如果你以後找到了，請別忘了我喔！」")
                end
                remove_answer("鼠糧")
            elseif var_0002 == "故事" then
                add_dialogue("「你想聽那個故事嗎？這故事叫做《Hubert 驚心動魄的冒險》。」")
                var_0007 = select_option()
                if var_0007 then
                    add_dialogue("Sherry 用後腳站了起來，深吸一口氣，接著憑著記憶飛快地背誦起來：")
                    save_answers()
                    utility_poem_hubert_lion_1004() --- Guess: Recites "Hubert's Hair-Raising Adventure"
                else
                    add_dialogue("「那就改天再說吧！」")
                end
                remove_answer("故事")
            elseif var_0002 == "告辭" then
                break
            end
        end
        add_dialogue("「再會了， " .. var_0001 .. "!\"")
    elseif eventid == 0 then
        var_0002 = get_schedule(66) --- Guess: Gets object state
        if var_0002 == 25 then
            var_0007 = random(1, 4)
            if var_0007 == 1 then
                var_0008 = "「抓到了！換你當鬼！」"
            elseif var_0007 == 2 then
                var_0008 = "「抓不到我！」"
            elseif var_0007 == 3 then
                var_0008 = "「略略略！換你當鬼！」"
            elseif var_0007 == 4 then
                var_0008 = "「有本事就來抓我呀！」"
            end
            bark(66, var_0008)
        end
    end
end