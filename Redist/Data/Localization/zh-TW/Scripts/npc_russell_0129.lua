--- Best guess: Handles dialogue with Russell, a shipwright in New Magincia, selling ship deeds and sextants, and discussing a shipwreck involving three strangers, a locket, the Crown Jewel, and Hook.
function npc_russell_0129(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 1 then
        switch_talk_to(129)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(129) --- Guess: Gets object state
        var_0003 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(381) then
            add_answer("墜盒")
        end
        if var_0003 then
            add_answer("徽章")
        end
        if get_flag(295) then
            add_answer({"Crown Jewel", "Hook"})
        end
        if get_flag(384) then
            add_answer("陌生人")
        end
        if not get_flag(394) then
            add_dialogue("站在你面前的是一位看起來精明能幹的工匠，臉上顯然洋溢著平靜生活的滿足感。")
            set_flag(394, true)
        else
            add_dialogue("「有什麼能為你效勞的嗎？」Russell 說道。")
        end
        while true do
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「我是 Russell，一名造船匠。」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「我在 New Magincia 造船，這是我非常熱愛的行業。我也出售船隻的契據，以及用來在茫茫大海上航行的六分儀。」")
                add_answer({"六分儀", "船契", "New Magincia"})
            elseif var_0004 == "船契" then
                if var_0002 == 7 then
                    if get_flag(403) then
                        add_dialogue("「但我已經把『水精靈號』的船契賣給你了！恐怕那是我目前唯一的一艘船了。」")
                    else
                        add_dialogue("「你想買下我的船『水精靈號』嗎？這張船契要價 600 枚金幣。」")
                        var_0005 = select_option()
                        if var_0005 then
                            var_0006 = get_party_gold() --- Guess: Counts items
                            if var_0006 >= 600 then
                                var_0007 = add_party_items(false, 359, 17, 797, 1) --- Guess: Checks inventory space
                                if var_0007 then
                                    add_dialogue("「『水精靈號』歸你了， " .. var_0000 .. "。祝你航行愉快。」")
                                    var_0008 = remove_party_items(true, 359, 359, 644, 600) --- Guess: Deducts item and adds item
                                    set_flag(403, true)
                                else
                                    add_dialogue("「你身上的東西太多，拿不下船契了。先放下一些東西再回來吧。」")
                                end
                            else
                                add_dialogue("「抱歉了， " .. var_0000 .. "，你身上的金幣不夠。」")
                            end
                        else
                            add_dialogue("「我明白， " .. var_0000 .. "，大海並不是人人都適合的。」")
                        end
                    end
                else
                    add_dialogue("「等我的店重新開張時，我會非常樂意為你效勞。」")
                end
                remove_answer("船契")
            elseif var_0004 == "六分儀" then
                if var_0002 == 7 then
                    add_dialogue("「你想買一個我製作的精良六分儀嗎？這要價 40 枚金幣。」")
                    var_0009 = select_option()
                    if var_0009 then
                        var_000A = utility_party_has_items_1073(359, 359, 644, 40, 357) --- Guess: Checks item in inventory
                        if var_000A then
                            add_dialogue("「它是你的了， " .. var_0000 .. "。祝你航行愉快。」")
                            var_000B = remove_party_items(true, 359, 359, 644, 40) --- Guess: Deducts item and adds item
                            var_000B = add_party_items(true, 359, 359, 650, 1) --- Guess: Checks inventory space
                            if not var_000B then
                                add_dialogue("「我很樂意把六分儀交給你，但你得先放下些東西！你帶的東西太多，拿不下了。」")
                            end
                        else
                            add_dialogue("「抱歉了， " .. var_0000 .. "，你身上的金幣不夠。」")
                        end
                    else
                        add_dialogue("「我明白， " .. var_0000 .. "，我們之中有些人光憑肉眼觀星就能辨明航向！」")
                    end
                else
                    add_dialogue("「目前我的店已經打烊了。如果你能在營業時間回來，我會很樂意幫忙。」")
                end
                remove_answer("六分儀")
            elseif var_0004 == "New Magincia" then
                add_dialogue("「New Magincia 一向非常平靜。最近也沒什麼外來者惹是生非。」")
                add_answer("外來者")
                remove_answer("New Magincia")
            elseif var_0004 == "外來者" then
                add_dialogue("「在你來到之前，New Magincia 已經好幾年沒有陌生人造訪了，除了那場船難的倖存者之外。」")
                add_answer("船難")
                remove_answer("外來者")
            elseif var_0004 == "船難" then
                add_dialogue("「我發現了船隻殘骸。當時有三個男人正死命抓著它求生。」")
                add_answer({"三個男人", "船隻殘骸"})
                remove_answer("船難")
            elseif var_0004 == "船隻殘骸" then
                add_dialogue("「我以前從沒見過那樣的船。船上的標記顯示它是由 Minoc 一位名叫 Owen 的造船匠所建造的。造工可不怎麼樣。」")
                remove_answer("船隻殘骸")
            elseif var_0004 == "三個男人" or var_0004 == "陌生人" then
                add_dialogue("「他們來自 Buccaneer's Den。會來到這裡的人，大多是因為往返 Buccaneer's Den 的途中迷了路。」")
                set_flag(384, true)
                add_answer("Buccaneer's Den")
                remove_answer({"三個男人", "陌生人"})
            elseif var_0004 == "Buccaneer's Den" then
                add_dialogue("「那三個男人想回去。他們說 Buccaneer's Den 裡有座賭場。」Russell 聳了聳肩。「彷彿那是個非去不可的理由似的。」")
                add_dialogue("「我曾提出要賣他們一艘船，但他們身無分文。我不肯白送給他們，他們居然還一副被冒犯了的樣子！」")
                remove_answer("Buccaneer's Den")
            elseif var_0004 == "墜盒" then
                add_dialogue("「那三個陌生人曾試圖拿某種小飾物跟我交換，要我造一艘或賣一艘船給他們。聽起來很像你描述的墜盒。」")
                add_answer("小飾物")
                remove_answer("墜盒")
            elseif var_0004 == "小飾物" then
                add_dialogue("「我原本也不會答應他們的提議，但我挺好奇的。後來我想再看一眼那個小飾物時，他們卻隻字不提。我懷疑它已經不在他們身上了。」")
                remove_answer("小飾物")
            elseif var_0004 == "徽章" then
                add_dialogue("「我忍不住注意到你的徽章。它看起來著實有些不祥。我印象中從未見過這樣的徽章。」")
                remove_answer("徽章")
            elseif var_0004 == "Crown Jewel" then
                if not get_flag(385) then
                    add_dialogue("「Crown Jewel 號不久前才剛離開這裡。我不知道它駛向何處。」")
                    set_flag(385, true)
                else
                    add_dialogue("「自從我們上次談過之後，我就再也沒聽過關於 Crown Jewel 號的消息了。」")
                end
                remove_answer("Crown Jewel")
            elseif var_0004 == "Hook" then
                if not get_flag(386) then
                    add_dialogue("「就在 Crown Jewel 號離港之際，我看到一個裝著鐵鉤的男人跳上了船。當時還有一隻石像鬼陪著他。」")
                    set_flag(386, true)
                else
                    add_dialogue("「自從我們上次談過之後，我就再也沒聽過這個名叫 Hook 的人的消息了。」")
                end
                remove_answer("Hook")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「一路保重， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(129) --- Guess: Triggers a game event
    end
end