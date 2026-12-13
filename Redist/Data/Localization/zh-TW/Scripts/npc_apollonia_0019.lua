--- Best guess: Handles dialogue with Apollonia, the Trinsic innkeeper, discussing her pub and inn services, the local murder, and flirtatious interactions, with options to buy food, drink, or a room.
function npc_apollonia_0019(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E
    start_conversation()
    if eventid == 1 then
        var_0001 = get_player_name()
        var_0002 = get_lord_or_lady()
        var_0003 = get_schedule(19)
        var_0004 = is_player_female()
        switch_talk_to(19)
        add_answer({"告辭", "謀殺案", "職業", "姓名"})
        if var_0003 == 23 then
            add_answer({"買賣", "房間", "飲料", "食物"})
        end
        if not get_flag(81) then
            add_dialogue("你眼前是一位年約三十出頭、艷麗而豐腴的女子。")
            set_flag(81, true)
        else
            add_dialogue("「又見面了！」Apollonia 眨著閃亮的雙眼說道。")
        end
        while true do
            coroutine.yield()
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                if not var_0004 then
                    var_0006 = "同時用舌尖輕舔著上唇。"
                else
                    var_0006 = "同時上下打量著你。"
                end
                add_dialogue("「我叫 Apollonia，」她說， " .. var_0006)
                remove_answer("姓名")
            elseif var_0005 == "職業" then
                add_dialogue("「哎呀，我經營著忠犬酒館與旅店，」她輕聲細語地說。")
                if var_0003 == 23 then
                    add_dialogue("「你想開一間房嗎？還是想吃點東西、喝點小酒？儘管開口，我一定端出拿手佳餚來好好款待你。」")
                    if not var_0004 then
                        add_dialogue("你意識到她正在向你調情。")
                        add_answer("調情")
                    end
                else
                    add_dialogue("「在營業時間內，我很樂意為你效勞！」")
                end
                add_answer({"忠犬酒館"})
            elseif var_0005 == "忠犬酒館" then
                add_dialogue("「在整個 Trinsic，我想不出還有比這裡更適合歇息安眠、或是品嚐點心滿足口腹之慾的地方了。」")
                remove_answer("忠犬酒館")
            elseif var_0005 == "謀殺案" then
                add_dialogue("Apollonia 閉上雙眼搖了搖頭，彷彿剛咬了一口極酸的檸檬。")
                add_dialogue("「唔啊，那真是……太駭人了！怎麼有人下得了如此毒手？你是在打聽線索嗎？我真希望你能找到兇手。」")
                remove_answer("謀殺案")
            elseif var_0005 == "食物" then
                add_dialogue("「我們供應最上等的肉品、鮮魚和糕點。我們的招牌菜是銀葉大餐。如果你想買些什麼，請儘管說！」")
                add_answer("銀葉")
                remove_answer("食物")
            elseif var_0005 == "飲料" then
                add_dialogue("「我可以為你提供蜂蜜酒、葡萄酒和麥酒。」")
                remove_answer("飲料")
            elseif var_0005 == "房間" then
                add_dialogue("「我們的房間很便宜，每人每晚只要 6 枚金幣。要訂房嗎？」")
                var_0007 = select_option()
                if var_0007 then
                    local party = get_party_members()
                    local party_size = (type(party) == "table") and #party or 0
                    var_000B = party_size * 6
                    var_000C = get_party_gold()
                    if var_000C >= var_000B then
                        -- Exult order: (count, shape, quality, frame [, temporary])
                        -- shape 641 = key, quality 255 = KEY_INN, frame any
                        var_000D = add_party_items(1, 641, 255, -359, true)
                        if not var_000D then
                            add_dialogue("「哎呀，你身上帶的東西太多了，拿不下房間鑰匙。」")
                        else
                            add_dialogue("「這是你的房間鑰匙，只使用到你離開為止。」")
                            -- Exult: remove_party_items(amount, gold_shape 644, any, any)
                            var_000E = remove_party_items(var_000B, 644, -359, -359)
                        end
                    else
                        add_dialogue("「你的金幣不夠， " .. var_0002 .. ".\"")
                    end
                else
                    add_dialogue("「那就改天晚上再說吧。」")
                end
                remove_answer("房間")
            elseif var_0005 == "銀葉" then
                add_dialogue("「嗯……真是人間美味！這絕對是你這輩子吃過最棒的佳餚！花再多金幣都物超所值。」")
                remove_answer("銀葉")
            elseif var_0005 == "調情" then
                add_dialogue("Apollonia 臉頰泛紅，眨了眨眼睫毛。「哦， " .. var_0001 .. "！我敢打賭，你對每個酒吧女侍都這麼說吧！」")
                remove_answer("調情")
            elseif var_0005 == "買賣" then
                utility_shopinn_0842()
                debug_print("Back in 0413")
            elseif var_0005 == "告辭" then
                break
            end
        end
        if not var_0004 then
            add_dialogue("Apollonia 朝你送出一個飛吻。「一定要再來喔！」")
            clear_answers()
        else
            add_dialogue("Apollonia 朝你揮了揮手。「一定要再來喔！」")
            clear_answers()
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(19)
    end
end