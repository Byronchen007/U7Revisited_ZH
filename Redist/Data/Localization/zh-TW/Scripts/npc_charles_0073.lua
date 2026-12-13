--- Best guess: Handles dialogue with Charles, a servant in Lord British's castle, discussing his family, unrequited love for Jeanette, and Nell's engagement, offering wine and reacting to news about Jeanette and Nell's pregnancy.
function npc_charles_0073(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0007

    start_conversation()
    if eventid == 1 then
        switch_talk_to(73)
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(118) then
            add_answer("Nell")
        end
        if get_flag(125) then
            add_answer("Jeanette")
        end
        if get_flag(126) then
            add_answer("算你走運")
        end
        if not get_flag(202) then
            add_dialogue("你看見一位端著一盤酒杯的年輕平民。")
            set_flag(202, true)
        else
            add_dialogue("「你好，聖者。」")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「我是 Charles。」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「我是不列顛王城堡裡的僕役，擔任貼身男僕等雜務。現在我正在端送美酒。」")
                add_answer({"美酒", "僕役"})
            elseif var_0000 == "僕役" then
                add_dialogue("「我們一家侍奉不列顛王已有很多年了。我父親 Bennie 以前也曾擔任我現在的職務，如今他是僕役長。我想有朝一日我也會當上僕役長吧。到那時，或許我的心上人就會愛上我了。」")
                remove_answer("僕役")
                add_answer({"心上人", "家人"})
            elseif var_0000 == "家人" then
                add_dialogue("「你會見到他們的。我母親在廚房掌杓，我那正經古板的妹妹則是城堡女僕。」")
                remove_answer("家人")
            elseif var_0000 == "心上人" then
                add_dialogue("Charles 嘆了口氣，顯然已深陷情網。「她叫 Jeanette，在 Blue Boar 酒館工作。但恐怕我『配不上她的標準』。我想她心中已經另有所屬了。我真不知道該怎麼辦才好。」")
                set_flag(123, true)
                remove_answer("心上人")
                add_answer("Jeanette")
            elseif var_0000 == "Jeanette" then
                add_dialogue("「我知道她不愛我。她寧願嫁給一個有錢人，我一點機會都沒有。」")
                remove_answer("Jeanette")
            elseif var_0000 == "算你走運" then
                add_dialogue("你把 Jeanette 的話轉告給 Charles。")
                add_dialogue("「真的嗎？你是說我還有機會？」Charles 興奮得差點把手中的托盤掉在地上。「噢，聖者，太感謝你帶來這個充滿希望的好消息！我得趕緊去送她鮮花或禮物！我一定要向她表白我的愛意！」他轉身離去，整個人顯然樂得像飄在雲端上。")
                abort()
            elseif var_0000 == "Nell" then
                add_dialogue("「她和旋轉木馬的經理訂婚了。這還真讓人一時難以習慣。我向來對我這小妹保護有加，我敢打賭她連初吻都還在！就連 Carrocio 也沒親過她！這主要都是因為我一直看顧著她。誰敢碰她一根寒毛，我絕對揍扁他！再說，Nell 向來貞潔又矜持，她絕不可能讓男人親吻她的。」")
                remove_answer("Nell")
                set_flag(124, true)
                if get_flag(122) then
                    add_answer("孩子")
                end
            elseif var_0000 == "孩子" then
                add_dialogue("你想起了 Nell 告訴過你關於她的「狀況」。你要向 Charles 提起這件事嗎？")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("你把 Nell 私下透露的事告訴了 Charles。")
                    add_dialogue("Charles 瞠目結舌，震驚不已。「什麼，那個不知檢點的女人！我的妹妹！她簡直是個蕩婦！等我逮到 Carrocio 瞧我怎麼收拾他！」")
                    add_dialogue("Charles 轉過身去，眼中滿是殺意。")
                    set_flag(137, true)
                    abort()
                else
                    add_dialogue("你克制住了搬弄是非的念頭，心中頓覺問心無愧。")
                    remove_answer("孩子")
                end
            elseif var_0000 == "美酒" then
                add_dialogue("「要來點酒嗎？」")
                var_0001 = select_option()
                if var_0001 then
                    var_0002 = get_party_members()
                    var_0003 = 0
                    for _ = 1, var_0002 do
                        var_0003 = var_0003 + 1
                    end
                    var_0007 = add_party_items(true, 0, 359, 628, var_0003) --- Guess: Checks inventory space
                    if var_0007 then
                        add_dialogue("「這杯算我請的。」Charles 遞給你和你的夥伴一人一杯酒。")
                    else
                        add_dialogue("「哎呀，你身上帶的東西太多了。等你騰出手來再問我吧！」")
                    end
                else
                    add_dialogue("「那就改天吧。」")
                end
                remove_answer("美酒")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("Charles 向你點了點頭，便繼續忙自己的事去了。")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(73) --- Guess: Triggers a game event
    end
end