--- Best guess: Manages Lord John-Paul's dialogue in Serpent's Hold, the overseer investigating the defacement of Lord British's statue.
function npc_lord_johnpaul_0195(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 1 then
        switch_talk_to(195)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = npc_id_in_party(197)
        var_0003 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(607) and not get_flag(613) and not get_flag(609) then
            add_answer("Horffe 爵士所為")
        end
        if get_flag(605) and not get_flag(609) then
            add_answer("Pendaran 爵士所為")
            remove_answer("Horffe 爵士所為")
        end
        if not get_flag(620) then
            add_dialogue("這名神情嚴肅的男子露出一絲微笑向你致意。")
            var_0004 = get_distance(-197, -195)
            if var_0004 < 10 then
                if get_flag(622) then
                    add_dialogue("Horffe 正立正站定在他身後不遠處。")
                else
                    add_dialogue("一隻長著雙翼的石像鬼正立正站定在他身後。")
                end
            end
            set_flag(620, true)
        else
            add_dialogue("「日安，」John-Paul 勳爵說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我乃 Serpent's Hold 的 John-Paul 勳爵。閣下便是 \" .. var_0000 .. \"，也就是聖者，沒錯吧？」")
                var_0005 = ask_yes_no()
                if var_0005 then
                    if get_flag(606) and not get_flag(608) then
                        add_dialogue("「我記得你。」")
                    else
                        add_dialogue("「太好了。」")
                        if not get_flag(611) then
                            add_dialogue("「我手頭有件事，你或許會感興趣。」")
                        end
                        add_answer("我很感興趣")
                    end
                else
                    add_dialogue("他露出驚訝的神色。「請原諒，\" .. var_0001 .. \"，我還以為……啊，罷了，無妨。」")
                end
                remove_answer("姓名")
                add_answer("Serpent's Hold")
            elseif answer == "職業" then
                add_dialogue("「我奉命鎮守這座要塞。」")
                add_answer("鎮守")
            elseif answer == "鎮守" then
                add_dialogue("「這差事倒也不難。Richter 爵士與 Horffe 爵士總會盡力確保這裡一切運作順暢。」")
                remove_answer("鎮守")
                add_answer({"Horffe 爵士", "Richter 爵士"})
            elseif answer == "Richter 爵士" then
                add_dialogue("「當我有其他公務在身時，便由他負責掌管要塞。最近他似乎有些改變，但我依然信任他。」")
                remove_answer("Richter 爵士")
                add_answer("改變")
            elseif answer == "改變" then
                add_dialogue("「這一切要從他加入友誼會說起。他變得更加……該怎麼說呢……循規蹈矩。」")
                add_dialogue("他微微一笑。「我想友誼會內部嚴明的組織架構對他大有裨益，不是嗎？」")
                remove_answer("改變")
                add_answer({"友誼會", "循規蹈矩"})
            elseif answer == "友誼會" then
                add_dialogue("「恐怕我對他們了解甚少。他們似乎幫助了許多人。不過，我注意到自從 Richter 入會後，Horffe 爵士便顯得有些憂心忡忡。」")
                var_0003 = true
                remove_answer("友誼會")
            elseif answer == "循規蹈矩" then
                add_dialogue("「這很難形容。他顯得更加嚴守紀律了，」他輕笑一聲：「當然，這倒也挺符合要塞的作風。」")
                remove_answer("循規蹈矩")
            elseif answer == "Horffe 爵士" then
                add_dialogue("「他是衛隊長。這個職位除了他之外，我不作第二人想。他是我生平見過最崇高正直的戰士。」")
                if var_0002 then
                    second_speaker(197, 0, "「多謝大人美言！」")
                end
                if not var_0003 then
                    add_dialogue("「不過，他似乎對友誼會頗有反感。我注意到他在 Richter 爵士面前總是不太願意提起這件事。」他聳了聳肩。")
                end
                remove_answer("Horffe 爵士")
            elseif answer == "Serpent's Hold" then
                add_dialogue("「自從你上次造訪以來，這裡幾乎沒什麼變化，\" .. var_0000 .. \"。當然，鎮守此地的人們倒是全都換過一輪了。」")
                add_answer("人們")
                remove_answer("Serpent's Hold")
            elseif answer == "人們" then
                add_dialogue("「恐怕我待會兒還有其他公務要處理，無法親自帶你參觀。不過我建議你去趟 Hallowed Dock。要塞裡的許多騎士傍晚時分都常去那裡。」")
                remove_answer("人們")
            elseif answer == "我很感興趣" then
                if not get_flag(608) then
                    add_dialogue("他感激地向你微笑致意，隨即開始來回踱步。")
                    add_dialogue("「就在不久前，這裡發生了一起惡劣的罪行。要塞廣場上那座不列顛王的雕像，竟遭一名身分不明的狂徒蓄意毀損。」")
                    add_dialogue("「也許，」他滿懷希望地看著你：「你能幫忙揪出那個惡徒嗎？」")
                    set_flag(611, true)
                    var_0006 = ask_yes_no()
                    if var_0006 then
                        add_dialogue("「太好了。最好的著手方式，就是先去和 Hallowed Dock 的酒館老闆 Denton 爵士談談。他破解謎團與難題的本領相當過人。等你解開這個小謎團後，請將調查結果回報給我。」")
                    else
                        add_dialogue("「當然，我能理解。你還有更要緊的大事等著去解決。我會從 Yew 請一位官員來處理這樁案件。」")
                        set_flag(608, true)
                    end
                    set_flag(606, true)
                else
                    add_dialogue("「喔，對了，我一時忘了。真抱歉為了這件事再次打擾你。請原諒我的健忘，\" .. var_0000 .. \"。此事已經在處理中了。」")
                    add_answer("在處理中？")
                end
                remove_answer("我很感興趣")
            elseif answer == "在處理中？" then
                add_dialogue("「我已經派人去請 Yew 高等法院的法官前來了。我知道你沒時間處理這種芝麻小事。」")
                add_answer("我有時間")
                remove_answer("在處理中？")
            elseif answer == "我有時間" then
                add_dialogue("「是啊，是啊，你真是太熱心了，但我相信你肯定有更重要的事務要忙。無論如何，還是謝謝你的好意。」")
                remove_answer("我有時間")
                add_answer("我-要-親-自-來-辦！")
            elseif answer == "我-要-親-自-來-辦！" then
                add_dialogue("「喔，我明白了。既然如此，最好的著手方式，就是先去和 Hallowed Dock 的酒館老闆 Denton 爵士談談。他破解謎團與難題的本領相當過人。等你解開這個小謎團後，請將調查結果帶回來告訴我。」")
                remove_answer("我-要-親-自-來-辦！")
            elseif answer == "Pendaran 爵士所為" then
                add_dialogue("他看起來有些困惑。")
                add_dialogue("「原來如此。那你是如何得出這個結論的？」")
                add_answer("Jehanne 女士")
                remove_answer("Pendaran 爵士所為")
            elseif answer == "Jehanne 女士" then
                utility_set_party_quest_prop8_1041(100)
                add_dialogue("他微笑著伸出手來。")
                add_dialogue("「做得好極了，\" .. var_0000 .. \"。我的感激之情難以言表。我會確保 Pendaran 爵士受到應有的懲戒。謝謝你，\" .. var_0000 .. \"。」")
                if get_flag(610) then
                    add_dialogue("「現在我得去向 Horffe 爵士致歉才行！」")
                    if var_0002 then
                        add_dialogue("*")
                        second_speaker(197, 0, "「無須如此！能查出真正的破壞者，我已心滿意足。」")
                    end
                end
                set_flag(609, true)
                remove_answer("Jehanne 女士")
            elseif answer == "Horffe 爵士所為" then
                add_dialogue("他顯得十分驚訝。")
                add_dialogue("「原來如此。那你是如何得出這個結論的？」")
                add_answer("碎片上有石像鬼的血跡")
                remove_answer("Horffe 爵士所為")
            elseif answer == "碎片上有石像鬼的血跡" then
                add_dialogue("「好吧。」他顯然感到十分痛心。")
                if var_0002 then
                    add_dialogue("他轉過身去訓斥身旁的石像鬼。")
                    return
                else
                    add_dialogue("「我會立刻處置此事！」")
                end
                set_flag(610, true)
                remove_answer("碎片上有石像鬼的血跡")
            elseif answer == "告辭" then
                add_dialogue("「繼續忙你的吧，\" .. var_0000 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end