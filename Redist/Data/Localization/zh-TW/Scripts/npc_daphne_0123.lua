--- Best guess: Manages Daphne's dialogue, a barmaid at The Bunk and Stool in Jhelom, discussing her overworked role, Sprellic's troubles, and betting against him, with flag-based interactions and banter with Ophelia.
function npc_daphne_0123(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(123)
        end
        return
    end

    start_conversation()
    switch_talk_to(123)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_schedule_type(get_npc_name(123))
    var_0003 = npc_id_in_party(122)
    var_0004 = false
    var_0005 = is_dead(get_npc_name(124))
    var_0006 = is_dead(get_npc_name(125))
    var_0007 = is_dead(get_npc_name(126))
    var_0008 = is_dead(get_npc_name(127))
    if var_0005 or var_0006 or var_0007 or var_0008 then
        var_0004 = true
    end
    add_answer({"告辭", "職業", "姓名"})
    if var_0005 and not get_flag(378) then
        add_answer("領取賭金")
    end
    if not get_flag(373) then
        add_dialogue("你看見一位滿臉怨氣、顯然操勞過度的酒館女侍。她敷衍地哼了一聲，權當打招呼。")
        set_flag(373, true)
        var_0009 = npc_id_in_party(4)
        if var_0009 then
            add_dialogue("「你怎麼還在這裡？」她問 Dupre。")
            second_speaker(4, 0, "「我對貴店這座高雅飲酒場所的評鑑還沒做完呢！」")
            add_dialogue("「什麼？難道你是替 Brommer 的不列顛尼亞旅遊指南工作的嗎？」")
            second_speaker(4, 0, "「不，親愛的。這項考察純粹是為了滿足我個人的口腹之慾！」")
        end
    else
        add_dialogue("「祝你日安， " .. var_0000 .. "。好好歇息片刻、卸下疲勞吧。」")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我叫 Daphne。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「這還用問嗎？我是床凳酒館裡任勞任怨的苦力。當我們那位駐店公主忙著跟客人調情時，做菜、打掃和端盤子全都是我一個人在做。」")
            add_answer({"房間", "床凳酒館", "買賣", "公主", "苦力"})
        elseif answer == "買賣" then
            if var_0002 == 23 then
                utility_food_drink_purchase_0881()
            else
                add_dialogue("「抱歉， " .. var_0000 .. "，我現在這時候不供應食物和酒水。」")
            end
            remove_answer("買賣")
        elseif answer == "苦力" then
            add_dialogue("「自從店主 Sprellic 惹上傷痕圖書館的麻煩之後，就再也沒有別人能打理這家店了。哎呀，我這痠痛的背啊！」")
            remove_answer("苦力")
            add_answer({"傷痕圖書館", "Sprellic"})
        elseif answer == "公主" then
            add_dialogue("「哼！那當然就是指 Ophelia 囉。」")
            remove_answer("公主")
            add_answer("Ophelia")
        elseif answer == "房間" then
            add_dialogue("「這事你得去問 Ophelia。我的地盤只有廚房！」")
            remove_answer("房間")
        elseif answer == "Ophelia" then
            add_dialogue("「左一個 Ophelia，右一個 Ophelia！我這倒楣的一整天聽到的全都是她！如果你只想聊她，找別人談去！」")
            if var_0003 then
                second_speaker(122, 0, "「別只因為我天生麗質就討厭我嘛，Daphne。」")
                add_dialogue("「我討厭你才不是因為這個，Ophelia！」")
                second_speaker(122, 0, "「噢，對了，我想起來了。你討厭我是因為我天生麗質，而你不是！」")
                add_dialogue("「真是太謝謝你了， " .. var_0000 .. "，還特地提起我最喜歡的話題啊。」")
                _hide_npc(122)
                switch_talk_to(123)
            end
            remove_answer("Ophelia")
        elseif answer == "床凳酒館" then
            add_dialogue("「床凳酒館是 Jhelom 的武者和惡棍們聚在一起喝酒的地方。這群人整天不是喝酒就是決鬥和賭博，要把他們伺候得服服貼貼可不是件容易事。」")
            remove_answer("床凳酒館")
            add_answer("賭博")
        elseif answer == "Sprellic" then
            add_dialogue("「那個傻瓜竟然偷竊傷痕圖書館牆上的榮譽旗幟，還當場被抓個正著！現在那三位向他發出挑戰的學徒要在決鬥場上取他性命。真是場悲劇。」")
            set_flag(366, true)
            remove_answer("Sprellic")
        elseif answer == "傷痕圖書館" then
            add_dialogue("「那是 Jhelom 的一家武館，培養出全不列顛尼亞最兇悍的戰士。而 Sprellic 這輩子可是連一場架都沒打過啊。」")
            remove_answer("傷痕圖書館")
        elseif answer == "賭博" then
            if var_0004 then
                add_dialogue("「很抱歉，既然這件事已經解決了，所有賭注也都作廢了。」")
            else
                add_dialogue("「事實上，我正為了即將舉行的決鬥開盤收注。你想下注賭 Sprellic 會敗給那三位決鬥者中的任何一位嗎？」")
                var_000A = ask_yes_no()
                if var_000A then
                    add_dialogue("「你想下注多少？」")
                    var_000B = ask_number(0, 10, 200, 0)
                    if var_000B == 0 then
                        add_dialogue("「看來你對自己的判斷也沒那麼有把握嘛。也許那位公主會願意接你的賭注。」")
                    else
                        add_dialogue("「你要下注 " .. var_000B .. " 枚金幣，賭 Sprellic 會輸嗎？」")
                        var_000C = ask_yes_no()
                        if not var_000C then
                            add_dialogue("「很好。你想下注多少？」")
                            goto gambling_start
                        end
                        var_000D = get_party_gold()
                        if var_000D >= var_000B then
                            var_000E = add_party_items(false, 1, 359, 921, var_000B // 10)
                            if var_000E then
                                var_000F = remove_party_items(true, 359, 359, 644, var_000B)
                                set_flag(378, true)
                                add_dialogue("「很好。讓我把你的金幣換成賭券吧。每張賭券面額為 10 枚金幣。如果 Sprellic 輸了，你可以來向我領取雙倍的金幣。~~「要是他贏了， " .. var_0000 .. "，你的賭券理所當然就一文不值了。」")
                                add_dialogue("「如果決鬥結束後你贏了，可以來找我用這張賭券兌換你的獎金。」")
                            else
                                add_dialogue("「噢！你得等背包裡有足夠空間放得下這些賭券時再回來。」")
                            end
                        else
                            add_dialogue("「你身上根本沒有這麼多金幣可以下注！你是想詐騙我嗎？」")
                        end
                    end
                else
                    add_dialogue("「那麼如果你想賭 Sprellic 贏，可以去找 Ophelia，但我可警告你，那簡直是在把錢往水裡丟！」")
                end
            end
            remove_answer("賭博")
        elseif answer == "領取賭金" then
            var_0011 = count_objects(1, 359, 921, 357)
            var_0012 = var_0011 * 20
            var_0013 = add_party_items(true, 359, 359, 644, var_0012)
            if var_0013 then
                var_0014 = remove_party_items(false, 1, 359, 921, var_0011)
                add_dialogue("「這是你贏得的獎金， " .. var_0000 .. "。不過我有理由相信，殺害可憐的 Sprellic 的人就是你！如果你是靠這種手段發財的，那你真該為此感到羞恥！」")
                set_flag(378, true)
            else
                add_dialogue("「你根本拿不動這麼多金幣。你得等能拿得下足額金幣時再回來！」")
            end
            remove_answer("領取賭金")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「請自便吧。」")

::gambling_start::
end