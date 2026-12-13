--- Best guess: Manages Lady Jehanne's dialogue in Serpent's Hold, a provisioner selling a ship and revealing Sir Pendaran's statue defacement.
function npc_lady_jehanne_0194(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    if eventid == 1 then
        switch_talk_to(194)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(619) then
            add_dialogue("這位女子向你行了個屈膝禮致意。")
            set_flag(619, true)
        else
            add_dialogue("「日安， \" .. var_0001 .. \"，」Jehanne 女士說道。")
        end
        if get_flag(636) and get_flag(604) and not get_flag(605) then
            add_answer("廣場")
            var_0002 = true
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Jehanne 女士， \" .. var_0001 .. \"。」")
                set_flag(636, true)
                remove_answer("姓名")
                if get_flag(604) and not get_flag(605) and not var_0002 then
                    add_answer("廣場")
                end
            elseif answer == "職業" then
                add_dialogue("「我是 Serpent's Hold 的補給品商人。」")
                if not get_flag(628) then
                    add_dialogue("「而且，」她補充道，「要是你有興趣的話，我這兒還有一艘船要出售。」")
                    add_answer("船隻")
                end
                add_answer({"補給品", "Serpent's Hold"})
            elseif answer == "船隻" then
                add_dialogue("「嗯，它曾是那艘氣派非凡的『星座號』。不過為了不讓船隻落入來襲海盜的手中，船長親手將它摧毀了。後來人們用僅存的殘骸重建出了一艘更精良的船，名為『龍息號』。你有興趣以 600 枚金幣買下它嗎？」")
                var_0003 = ask_yes_no()
                if var_0003 then
                    var_0004 = get_party_gold()
                    if var_0004 >= 600 then
                        var_0005 = add_party_items(false, 359, 19, 797, 1)
                        if var_0005 then
                            add_dialogue("「這是你的船契。」")
                            var_0006 = remove_party_items(true, 359, 359, 644, 600)
                            set_flag(628, true)
                        else
                            add_dialogue("「很遺憾， \" .. var_0001 .. \"，你身上沒有足夠空間放這張船契。」")
                        end
                    else
                        add_dialogue("「我明白， \" .. var_0001 .. \"，你手頭上現在的錢還不夠。」")
                    end
                else
                    add_dialogue("「也許將來某天有機會吧， \" .. var_0001 .. \"。」")
                end
                remove_answer("船隻")
            elseif answer == "Serpent's Hold" then
                add_dialogue("「我們這裡大多數都是騎士，立誓保衛不列顛尼亞與不列顛王的高貴戰士。我的良人，」她自豪地綻放笑顏，「正是一位這樣的騎士——Pendaran 爵士。」")
                remove_answer("Serpent's Hold")
                add_answer({"騎士", "Pendaran 爵士"})
            elseif answer == "Pendaran 爵士" then
                add_dialogue("「我們三年前相識。他既勇敢又強壯，我最喜歡看他戰鬥時的英姿了。」她微笑道。")
                add_dialogue("「不過，我實在不確定他能否和友誼會的其他人處得來。」")
                remove_answer("Pendaran 爵士")
                add_answer({"友誼會", "戰鬥"})
            elseif answer == "戰鬥" then
                add_dialogue("「過去在操練結束後，他常和 Menion 一起切磋劍術。那真是一幅……賞心悅目的景象， \" .. var_0001 .. \"，」她紅著臉說道。")
                remove_answer("戰鬥")
                add_answer("過去")
            elseif answer == "過去" then
                add_dialogue("「那時候，Pendaran 是唯一能跟得上 Menion 身手的人。如今 Menion 開始指導其他學員了，便不再有時間陪我的良人對練了。」")
                remove_answer("過去")
            elseif answer == "友誼會" then
                var_0007 = is_player_wearing_fellowship_medallion()
                if var_0007 then
                    add_dialogue("「呃，我是說，他『加入之前』才不合群，我是那個意思，」她結結巴巴地說。")
                else
                    add_dialogue("「其實沒什麼。只是他在加入之前，個性比較……特立獨行一點。我倒不是覺得友誼會一定有什麼問題，只是沒料到那會是吸引 Pendaran 興趣的組織。」")
                end
                remove_answer("友誼會")
            elseif answer == "騎士" then
                add_dialogue("除了包括我在內的少數幾人之外，這裡駐守的戰士全都是騎士。你或許可以去和 John-Paul 閣下談談，他是 Serpent's Hold 的負責人，應該更能帶你四處看看。")
                remove_answer("騎士")
            elseif answer == "補給品" then
                var_0008 = get_schedule_type(get_npc_name(194))
                if var_0008 == 7 then
                    add_dialogue("「你想買些什麼嗎？」")
                    var_0009 = ask_yes_no()
                    if var_0009 then
                        utility_shop_0929()
                    else
                        add_dialogue("「那麼，或許下次再說吧， \" .. var_0001 .. \"。」")
                    end
                else
                    add_dialogue("「想買東西的話，還是等我的店開門營業時再來吧。」")
                end
                remove_answer("補給品")
            elseif answer == "廣場" then
                add_dialogue("一瞬間，你從她臉上看到一絲猶豫，隨即她像是潰堤般妥協了，話語如潮水般傾瀉而出。")
                add_dialogue("「我原本不敢說出口，但我知道任何偽裝都瞞不過你的眼睛，我再也無法隱瞞真相了。我的良人 Pendaran 爵士，自從加入友誼會之後，便不再是過去那個溫柔敦厚的人了。」")
                add_dialogue("「就在不久前，我的 Pendaran 還是一名令淑女引以為傲的高貴騎士。可是現在，」她搖了搖頭，「為了抗議他眼中所謂不列顛尼亞朝政的不公，他竟然毀損了我們敬愛的不列顛王雕像。」她開始啜泣起來。")
                add_dialogue("「而且，他還與一名在作案時恰巧撞見他的同僚騎士大打出手，甚至傷了對方。他來找我時，」她強忍著淚水，「劍上還沾著別人的鮮血！」")
                add_dialogue("在你安撫了片刻之後，她總算平復了情緒。")
                add_dialogue("「請不要對他太嚴厲，」她懇求道。")
                set_flag(605, true)
                remove_answer("廣場")
                add_answer("另一人")
            elseif answer == "另一人" then
                add_dialogue("「我不知道是誰， \" .. var_0001 .. \"，Pendaran 不肯說！」")
                remove_answer("另一人")
            elseif answer == "告辭" then
                add_dialogue("「願好運常伴你左右， \" .. var_0001 .. \"。」")
                return
            end
        end
    elseif eventid == 0 then
        var_000A = get_schedule_time() -- part of the day (0-7)
        var_0008 = get_schedule_type(get_npc_name(194))
        var_000B = random(4, 1)
        if var_0008 == 7 then
            if var_000B == 1 then
                var_000C = "「快來買補給品！」"
            elseif var_000B == 2 then
                var_000C = "「趁早備貨喔！」"
            elseif var_000B == 3 then
                var_000C = "「全鎮最棒的補給品！」"
            elseif var_000B == 4 then
                var_000C = "「備齊行囊再出發！」"
            end
        elseif var_0008 == 26 then
            if var_000B == 1 then
                var_000C = "「絕世美味！」"
            elseif var_000B == 2 then
                var_000C = "「醇美佳釀！」"
            elseif var_000B == 3 then
                var_000C = "「嗯……真香……」"
            elseif var_000B == 4 then
                var_000C = "「我吃飽了。」"
            end
        end
        bark(194, var_000C)
    end
    return
end