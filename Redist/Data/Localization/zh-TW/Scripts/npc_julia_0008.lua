--- Best guess: Handles dialogue with Julia in Minoc, discussing her role as a tinker, murders, and Owen's monument, with options to join or leave.
function npc_julia_0008(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    if eventid == 1 then
        switch_talk_to(8)
        var_0000 = get_lord_or_lady()
        var_0001 = get_party_members()
        var_0002 = get_npc_name(8) --- Guess: Retrieves object reference from ID
        var_0003 = get_player_name()
        var_0004 = npc_id_in_party(2) --- Guess: Checks player status
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(267) then
            add_answer("設計圖")
        end
        if var_0004 and not get_flag(289) then
            add_answer("Spark")
        end
        if npc_id_in_party(8) then
            add_answer("離隊")
        end
        if get_flag(257) then
            add_answer("入隊")
        end
        if not get_flag(27) then
            add_dialogue("你看見了 Julia，她是你過往造訪不列顛尼亞時的冒險夥伴之一。")
            set_flag(27, true)
        else
            add_dialogue("「很高興能再次與你交談， " .. var_0003 .. "，」Julia 向你問候道。")
        end
        while true do
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                add_dialogue("「真的已經過了這麼久嗎， " .. var_0003 .. "？是我，Julia！」")
                remove_answer("姓名")
            elseif var_0005 == "職業" then
                if get_flag(287) then
                    add_dialogue("「現在並非歡欣重逢的時刻， " .. var_0003 .. "。這座城鎮已遭一股神祕的邪惡勢力染指。Minoc 發生了謀殺案。」")
                    set_flag(287, true)
                    add_answer({"Minoc", "謀殺案"})
                else
                    add_dialogue("「自從上次你在不列顛尼亞冒險、我與你同行之後，我便成了 Minoc 的工匠，替鎮民修補各種物件。不過我的職責與事務並不緊迫，若你希望我再度加入，我隨時可以同行。畢竟，每當你來到不列顛尼亞，通常都是為了修補更為重大的事物，並讓世界重回正軌。」")
                    add_answer({"Minoc", "工匠"})
                    if not npc_id_in_party(8) then
                        add_answer("入隊")
                    end
                end
            elseif var_0005 == "工匠" then
                add_dialogue("「這其實並不是我餘生想做的事。我沒有足夠的耐心去當個稱職的工匠。要我說的話，我已經犧牲得夠多了！」")
                remove_answer("工匠")
            elseif var_0005 == "入隊" then
                local party = get_party_members()
                local party_size = (type(party) == "table") and #party or 0
                if party_size < 6 then
                    if get_flag(257) then
                        add_dialogue("「唔……好吧。但我可不喜歡你之前叫我離隊！」")
                    else
                        add_dialogue("「好！這是我的榮幸！」")
                    end
                    set_flag(264, true)
                    add_to_party(8) --- Guess: Removes object from game
                    add_answer({"離隊", "Dupre", "Shamino", "Iolo"})
                    remove_answer("入隊")
                else
                    add_dialogue("「我看你的隊伍已經人手充足了。」")
                end
                remove_answer("入隊")
            elseif var_0005 == "離隊" then
                add_dialogue("「你確定要我離隊嗎？」")
                var_0008 = select_option()
                if var_0008 then
                    add_dialogue("「你要我在這兒等候，還是要我回家去？」")
                    save_answers()
                    var_0009 = ask_answer({"回家", "在此等候"})
                    if var_0009 == "在此等候" then
                        add_dialogue("「好的。我會在此等候，直到你歸來。」")
                        set_flag(257, true)
                        set_flag(264, false)
                        remove_from_party(8) --- Guess: Sets object state (e.g., active/inactive)
                        set_schedule_type(8, 15) --- Guess: Sets a generic object property
                        abort()
                    else
                        add_dialogue("「哼！好吧，既然這是你的意思，那我就走！」")
                        set_flag(257, true)
                        set_flag(264, false)
                        remove_from_party(8) --- Guess: Sets object state (e.g., active/inactive)
                        set_schedule_type(8, 11) --- Guess: Sets a generic object property
                        abort()
                    end
                else
                    add_dialogue("「那我就留下來。」")
                end
                remove_answer("離隊")
            elseif var_0005 == "Minoc" then
                add_dialogue("「我們鎮上竟發生這等可怕的謀殺案。Minoc 從前曾是個安寧祥和的地方。」")
                remove_answer("Minoc")
                add_answer({"謀殺案", "安寧祥和"})
            elseif var_0005 == "安寧祥和" then
                add_dialogue("「嗯，至少還算安全，雖然不見得安靜。尤其是因為 Owen 和他那座紀念碑鬧得滿城風雨。」")
                remove_answer("安寧祥和")
                add_answer({"紀念碑", "Owen"})
            elseif var_0005 == "Owen" then
                add_dialogue("「Owen 是我們本地的造船匠。老實說，我覺得他有點愚蠢。」")
                remove_answer("Owen")
            elseif var_0005 == "紀念碑" then
                add_dialogue("「友誼會想為 Owen 豎立一座雕像。如此一來，他們便能將他樹立為友誼會理念成功的典範。這還會讓 Owen 的生意大增，甚至動搖本地經濟，把藝術家公會逼上絕路！」")
                if get_flag(247) then
                    add_dialogue("「若不是你出手阻止了他們的盤算，他們還真會得逞呢。」")
                end
                remove_answer("紀念碑")
            elseif var_0005 == "謀殺案" then
                add_dialogue("「Frederico 與 Tania 在 Minoc 鋸木廠以極其慘無人道的手法遭到殺害。」")
                remove_answer("謀殺案")
                add_answer({"慘無人道", "Frederico 與 Tania"})
            elseif var_0005 == "Frederico 與 Tania" then
                add_dialogue("「Frederico 是吉普賽人的首領，而 Tania 是他的妻子。他們住在城鎮外頭。除此之外，我對他們一無所知。」")
                remove_answer("Frederico 與 Tania")
            elseif var_0005 == "慘無人道" then
                add_dialogue("「Frederico 與 Tania 遇害的手法看來像是一場儀式性的殺戮。據我所聞，這與你在 Trinsic 撞見的那起命案，以及不久前在 Britain 發生的案件如出一轍。真是令人費解的謎團。」")
                remove_answer("慘無人道")
            elseif var_0005 == "設計圖" then
                var_000A = check_inventory(359, 11, 797, 1, 357)
                if var_000A then
                    add_dialogue("「我可以看看嗎？」她仔細審視著設計圖上的每一條線條。「這些設計大有問題。依此規格建造的船隻極易傾覆沉沒。你應該把這些設計圖拿給市長看。」")
                    set_flag(253, true)
                else
                    add_dialogue("「Karl 手上有 Owen 建造卻沉沒的那些船隻設計圖？！我非常想看看。或許我能幫忙找出那些悲劇發生的原因。」")
                end
                remove_answer("設計圖")
            elseif var_0005 == "Iolo" then
                var_000B = npc_id_in_party(1) --- Guess: Checks player status
                if not var_000B then
                    add_dialogue("「或許我們該去找 Iolo，請他也加入我們。」")
                else
                    add_dialogue("「你好，Iolo。」")
                    second_speaker(1, 0, "「很高興再次見到你，Julia。」")
                end
                remove_answer("Iolo")
            elseif var_0005 == "Shamino" then
                var_000C = npc_id_in_party(3) --- Guess: Checks player status
                if not var_000C then
                    add_dialogue("「或許我們該去找 Shamino，請他也加入我們。」")
                else
                    add_dialogue("「你好，Shamino！」")
                    second_speaker(3, 0, "「哦，Julia！太好了，你又回來與我們同行了！」")
                end
                remove_answer("Shamino")
            elseif var_0005 == "Dupre" then
                var_000D = npc_id_in_party(4) --- Guess: Checks player status
                if not var_000D then
                    add_dialogue("「或許我們該去找 Dupre 爵士，請他也加入我們。」")
                else
                    add_dialogue("「我們又再次相逢了，Dupre 爵士！」")
                    second_speaker(4, 0, "「Julia！我才剛在想不知何時才能再見到你呢！」")
                    add_dialogue("「嗯，現在你不用再想了，Dupre。」")
                    second_speaker(4, 0, "\"" .. var_0003 .. "，就你知、我知、還有這盞路燈知，你最好留心點 Julia。她脾氣可不小呢。」")
                end
                remove_answer("Dupre")
            elseif var_0005 == "Spark" then
                add_dialogue("「這位俊秀的少年是誰呀？」")
                if var_0004 then
                    second_speaker(2, 0, "「在下名叫 Spark，夫人。」")
                    add_dialogue("「這孩子真可愛！而且真有禮貌！」")
                    second_speaker(2, 0, "Spark 的臉頓時漲得通紅。")
                    set_flag(289, true)
                end
                remove_answer("Spark")
            elseif var_0005 == "告辭" then
                break
            end
        end
        add_dialogue("「再會了， " .. var_0003 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(8) --- Guess: Triggers a game event
    end
end