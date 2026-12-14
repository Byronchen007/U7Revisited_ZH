--- Best guess: Progresses a murder investigation with a multi-step dialogue (occupation, evidence, suspect).
function utility_finnigan_report()
    debug_print("Starting utility_finnigan_report(), reporting to Finnigan")
    local var_884_0000, var_884_0001, var_884_0002, var_884_0003, var_884_0004, var_884_0005, var_884_0006
    debug_print("Declared local variables")
    -- --start_conversation()
    var_884_0000 = get_player_name() --- Guess: Gets player name
    if not get_flag(94) then

        var_884_0001 = ask_multiple_choice({"「很好。那麼 Christopher 的職業是什麼？」", "酒保", "雜貨商", "鐵匠", "裁縫師"})
        if var_884_0001 == "鐵匠" then
            set_flag(94, true)
        else
            add_dialogue("「不對。看來你還得再去多做點調查才行。」")
            return
        end
    end
    if not get_flag(95) then
        var_884_0001 = ask_multiple_choice({"「你在命案現場發現了什麼？」", "一個水桶", "一把鑰匙", "一具屍體", "再看看"})
        if var_884_0001 == "一把鑰匙" then
            set_flag(95, true)
        elseif var_884_0001 == "一具屍體" then
            add_dialogue("「這我當然知道！你還發現了什麼『別的』東西？聖者，你應該再仔細找找！」")
            return
        elseif var_884_0001 == "一個水桶" then
            add_dialogue("「是啊，裡頭顯然裝滿了可憐的 Christopher 的鮮血。但那裡肯定還有其他能指認兇手的線索——聖者，你該再去仔細檢視一遍。」")
            return
        elseif var_884_0001 == "再看看" then
            add_dialogue("「你應該再仔細找找，『聖者』！」")
            return
        end
    end
    if not get_flag(96) then
        var_884_0001 = ask_multiple_choice({"「那把鑰匙打開了什麼？」", "一個箱子", "一扇活板門", "一扇門", "一本書"})
        if var_884_0001 == "一個箱子" then
            set_flag(96, true)
        else
            add_dialogue("「我想這答案不對。」")
            return
        end
    end
    if not get_flag(97) then
        var_884_0001 = ask_multiple_choice({"「你在箱子裡找到了什麼？」", "以上皆是", "以上皆非", "一卷卷軸", "一枚徽章", "金幣"})
        if var_884_0001 == "以上皆是" then
            var_884_0002 = ask_yes_no("「你有懷疑的對象嗎？」")
            if var_884_0002 then
                set_flag(97, true)
            else
                add_dialogue("「那麼，繼續蒐集線索，直到你鎖定嫌疑人為止。」")
                return
            end
        elseif var_884_0001 == "金幣" or var_884_0001 == "一枚徽章" or var_884_0001 == "一卷卷軸" then
            add_dialogue("「嗯……我不相信箱子裡只有這樣而已……」")
            return
        elseif var_884_0001 == "以上皆非" then
            add_dialogue("「我看你並沒有好好搜查過。」")
            return
        end
    end
    if not get_flag(98) then
        var_884_0002 = {"「這個惡徒長什麼模樣？」", "眼罩", "木腿", "傷疤", "我不知道"}
        if get_flag(67) then
            table.insert(var_884_0002, "鐵鉤")
        end
        var_884_0003 = ask_multiple_choice(var_884_0002)
        if var_884_0003 == "鐵鉤" or var_884_0003 == "hook" then
            set_flag(98, true)
        else
            add_dialogue("「這回答可不能讓人滿意……」")
            return
        end
    end
    if not get_flag(99) then
        var_884_0002 = {"「唔。有找到這名惡徒下落的線索嗎？」", "沒人看見他", "他可能在任何地方", "我不知道"}
        if get_flag(64) then
            table.insert(var_884_0002, "皇冠寶石號")
        end
        var_884_0004 = ask_multiple_choice(var_884_0002)
        if var_884_0004 == "皇冠寶石號" or var_884_0004 == "Crown Jewel" then
            set_flag(99, true)
            add_dialogue("鎮長露出了滿意的神色。")
            add_dialogue("「看來你正全力以赴地追查這起案件。依我看，你應該動身前往 Britain ，看看能否找到這個鐵鉤男。」")
            if not get_flag(68) then
                add_dialogue("「這是一半的賞金。等你證明兇手已被繩之以法時，就會拿到剩下的另一半！」")
                -- 100 gold coins into the party's packs, as in the original (0x884).
                var_884_0005 = add_party_items(100, 644, -359, -359, true)
                if not var_884_0005 then
                    add_dialogue("「你的同伴人手不足，拿不動這筆賞金！你必須晚點再來找我，我再把金幣交給你。」")
                    set_flag(69, true)
                else
                    add_dialogue("鎮長遞給你 100 枚金幣。")
                    set_flag(68, true)
                    set_flag(69, false)
                end
            end
            set_flag(66, true)
            var_884_0001 = ask_yes_no("「你需要通關密語嗎？」")
            if var_884_0001 then
               add_dialogue("「太好了！我現在毫無疑問，你就是那位真正的聖者！」")
               add_dialogue("「啊——我差點忘了！進出城鎮的通關密語是『Blackbird』！」")
               set_flag(61, true)
               utility_set_party_quest_prop8_1041(100)
            else
               add_dialogue("「那好吧。你應該知道進出我們城鎮必須有通關密語吧？……」")
               add_dialogue("「好的， " .. var_884_0000 .. "。感謝你的協助。」")
            end
        end
    end
end
