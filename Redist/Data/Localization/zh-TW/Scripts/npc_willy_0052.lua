--- Best guess: Handles dialogue with Willy, a baker in Britain, discussing his bread, secret recipes, and romantic interests (Jeanette and Gaye), offering to buy flour or hire the player to make bread.
function npc_willy_0052(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    if eventid == 1 then
        switch_talk_to(52)
        var_0000 = get_lord_or_lady()
        var_0001 = get_player_name()
        var_0002 = get_schedule_type(52) --- Guess: Gets object state
        var_0003 = get_schedule_time() -- part of the day (0-7)
        var_0004 = npc_id_in_party(2) --- Guess: Checks player status
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(133) then
            add_answer("Jeanette")
        end
        if get_flag(203) then
            add_answer("做好麵包")
        end
        var_0005 = utility_party_has_items_1073(14, 359, 863, 1, 357) --- Guess: Verifies Avatar identity
        var_0006 = utility_party_has_items_1073(15, 359, 863, 1, 357) --- Guess: Verifies Avatar identity
        if var_0005 or var_0006 then
            add_answer("出售麵粉")
        end
        if not get_flag(181) then
            add_dialogue("你看見一名衣著十分整潔、體態圓潤的年輕男子正拚命地向你揮手。")
            set_flag(181, true)
        else
            add_dialogue("「啊，你好啊！真高興又見到你了！」Willy 說道。")
        end
        while true do
            coroutine.yield()
            var_0007 = get_answer()
            if var_0007 == "姓名" then
                add_dialogue("「我的本名是 Wilhelm，不過從來沒人那樣叫我。我更喜歡別人稱呼我為 Willy。多謝配合。」")
                remove_answer("姓名")
            elseif var_0007 == "職業" then
                add_dialogue("「我就是 Britain 這兒的麵包師傅，而且我做出來的麵包，絕對是你這輩子嚐過最香甜可口的！ 」")
                if var_0002 == 18 then
                    add_dialogue("「你有機會嚐過我的麵包了嗎？」")
                    var_0007 = select_option()
                    if var_0007 then
                        add_dialogue("「啊，那你也認同這是最香甜的麵包了，不是嗎？」")
                        var_0008 = select_option()
                        if var_0008 then
                            add_dialogue("「哈！你現在明白了吧？大家都一致認同！這證據夠充分了吧！」")
                            var_0004 = npc_id_in_party(2) --- Guess: Checks player status
                            if var_0004 then
                                second_speaker(2, 0, "「我也想吃！」")
                                add_dialogue("「拿去吧，小夥子。」Willy 遞給 Spark 一塊酥餅，那男孩一口就吞了下去。")
                                second_speaker(2, 0, "「嗯——真香！我說， " .. var_0001 .. "，我看咱們路上得帶上很多這種點心才行。我們最好多買一些，好不好？」")
                            end
                        else
                            add_dialogue("「你沒嚐過？！哎呀，別開玩笑了！你怎麼可能沒吃過！」")
                        end
                    else
                        add_dialogue("「那就拿去，你非得嚐嚐不可！」他從自己抱著的幾條麵包中撕下一塊，直接塞進你的嘴裡。「如何！這難道不是你這輩子吃過最香甜的麵包嗎？絕對是吧，不是嗎？！」你只好以最快的速度嚼碎嚥下，好開口回答他。")
                        var_0009 = select_option()
                        if var_0009 then
                            add_dialogue("他雙手捧住你的臉頰，在你的額頭上響亮地親了一口。「你真是個懂吃又有高雅品味的人啊！」")
                        else
                            add_dialogue("Willy 垂頭喪氣地低頭看著手中抱著的那條麵包。他聞了兩下，隨即一把將它扔到看不見的地方。")
                        end
                    end
                    add_answer({"麵包", "麵包師傅"})
                else
                    add_dialogue("「請在白天麵包店開門營業時過來一趟，你就能好好品嚐一番了！」")
                end
            elseif var_0007 == "麵包師傅" then
                add_dialogue("他點了點頭。「沒錯，我是一名麵包師傅，手裡握有許多父母傳承下來的秘方。哎呀，甚至還有人稱讚我是位烘焙大師呢！」")
                add_dialogue("「但也有些人私底下叫我……甜甜圈。」他皺著眉頭說道。")
                remove_answer("麵包師傅")
                add_answer({"甜甜圈", "烘焙大師", "父母", "秘方"})
            elseif var_0007 == "秘方" then
                add_dialogue("「哎呀，天哪。別告訴我你也是想來從我口中套出秘方的人！如果你打的是這個算盤，那你可就要失望囉！」")
                remove_answer("秘方")
            elseif var_0007 == "父母" then
                add_dialogue("Willy 拭去一滴眼淚。「走了，他們二老都走了。去天上那座宏偉的廚房裡與列祖列宗團聚了。我這輩子恐怕都無法做出像他們那樣的手藝。儘管如此，我仍一步一腳印地努力守住家族的名號，這便是我成為麵包師傅的原因。不過，這倒也不是唯一的理由。」")
                remove_answer("父母")
                add_answer("原因")
            elseif var_0007 == "烘焙大師" then
                add_dialogue("「沒錯，許多人都這麼跟我說。現在連你也這麼講。既然你都這麼認為了，那肯定就是千真萬確的！」")
                add_dialogue("Willy 咬了一口自己做的麵包。「嗯——我——確實——是個烘焙大師！」")
                remove_answer("烘焙大師")
            elseif var_0007 == "甜甜圈" then
                add_dialogue("他困惑地盯著你看了許久。過了一會兒，他拿起一條自己的麵包，朝著你的頭上敲了下去。")
                remove_answer("甜甜圈")
            elseif var_0007 == "原因" then
                add_dialogue("「其實，我會當麵包師傅，還有一個非常充分的理由。」")
                remove_answer("原因")
                add_answer("理由")
            elseif var_0007 == "理由" then
                add_dialogue("「因為要擄獲女人的芳心，得先抓住她的胃。瞧，現在就有兩位姑娘愛慕著我，而且我連追都不用去追呢。」")
                remove_answer("理由")
                add_answer("兩位姑娘")
            elseif var_0007 == "兩位姑娘" then
                add_dialogue("他嘆了口氣。「既然你非要知道不可，她們的名字分別是 Jeanette 和 Gaye。」")
                remove_answer("兩位姑娘")
                add_answer({"Gaye", "Jeanette"})
            elseif var_0007 == "Jeanette" then
                add_dialogue("「Jeanette 是個挺討喜的姑娘，但老實說，我無法想像自己跟一個酒館女侍在一起。她以為我沒察覺到她對我的心意。坦白講，我真希望她別再來煩我了。」")
                remove_answer("Jeanette")
            elseif var_0007 == "Gaye" then
                add_dialogue("「經營服飾店的 Gaye 倒比較合我的胃口。不過她是友誼會的成員，而我完全不想入會。希望這不會妨礙我們之間的交往。」")
                remove_answer("Gaye")
            elseif var_0007 == "麵包" then
                add_dialogue("「我的麵包是全不列顛尼亞最上等的貨色，以絕佳的風味與極為公道的價格聞名遐邇。不過，要做出足夠應付源源不絕需求的麵包可真是項苦差事。我需要僱人來幫我才行。」")
                remove_answer("麵包")
                add_answer({"僱人", "買賣"})
            elseif var_0007 == "買賣" then
                if var_0002 == 18 then
                    add_dialogue("「我這兒不僅有麵包出售，還有酥餅、蛋糕和餐包。這些都是你夢寐以求、最美味可口的烘焙點心！你想買些嗎？」")
                    var_000A = select_option()
                    if var_000A then
                        utility_bakery_purchase_1094() --- Guess: Processes bread purchase
                    else
                        add_dialogue("「如果你真是個品味高雅之人，就該買上一些！」")
                    end
                else
                    add_dialogue("「恐怕現在麵包店已經打烊了。請在正常營業時間再來光顧吧。」")
                end
                remove_answer("買賣")
            elseif var_0007 == "僱人" then
                if var_0002 == 18 then
                    add_dialogue("「你可以在我店裡幫忙做麵包。或者，我也願意向你收購一袋袋的麵粉。你可以去 Paws 批發買來，我會以每袋 4 枚金幣的價格向你收購。」")
                    add_dialogue("「你願意留在店裡替我幹活嗎？」Willy 滿懷希望地問道。")
                    var_000B = select_option()
                    if var_000B then
                        add_dialogue("「太棒了！你馬上就可以開工了！你每做出五條麵包，我就付給你 5 枚金幣。沒問題吧？」")
                        var_000C = select_option()
                        if var_000C then
                            set_flag(203, true)
                            add_dialogue("「首先，你得用麵粉來揉製麵糰。只要把一些麵粉撒在桌上，加點水揉成濃稠的、嗯……黏糊糊的麵糰。接著把麵糰放進烤爐裡烘烤。稍等片刻，然後——瞧！香噴噴的麵包就出爐啦！」")
                        else
                            add_dialogue("「好吧。不過我可得提醒你，在這年頭想找份差事可不容易呢！」")
                        end
                    else
                        add_dialogue("「真是可惜你抽不出空。你看起來倒像是個在廚房裡頗有一套的人呢。」")
                    end
                else
                    add_dialogue("「若你在正常營業時間前來店裡，我很樂意與你詳談僱用之事。」")
                end
                remove_answer("僱人")
            elseif var_0007 == "做好麵包" then
                utility_bread_delivery_reward_1095() --- Guess: Submits player-made bread
                remove_answer("做好麵包")
            elseif var_0007 == "出售麵粉" then
                utility_flour_delivery_reward_1096() --- Guess: Sells flour to Willy
                remove_answer("出售麵粉")
            elseif var_0007 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你有個美好的一天， " .. var_0000 .. "，祝你好胃口！」")
    elseif eventid == 0 then
        var_0003 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(52) --- Guess: Gets object state
        if var_0002 == 18 then
            var_000D = random(1, 4)
            if var_000D == 1 then
                var_000E = "「香甜可口的麵包喔！」"
            elseif var_000D == 2 then
                var_000E = "「美味誘人的酥餅喔！」"
            elseif var_000D == 3 then
                var_000E = "「御膳等級的極品麵包喔！」"
            elseif var_000D == 4 then
                var_000E = "「新鮮出爐的酥餅喔！」"
            end
            bark(52, var_000E)
        else
            utility_npc_random_bark_1070(52) --- Guess: Triggers a game event
        end
    end
end