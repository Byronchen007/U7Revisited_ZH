--- Best guess: Manages dialogue with Merrick, a former farmer in Paws, covering his identity, the Fellowship, the venom theft, and local characters.
function npc_merrick_0170(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_MERRICK)
        var_0000 = get_player_name()
        var_0001 = "聖者"
        var_0002 = "這不關你的事"
        var_0003 = get_lord_or_lady()
        var_0004 = var_0003
        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if heard of theft (530)
        if get_flag(FLAG_STOLEN_VENOM) then
            add_answer("竊賊")
        end
        -- usecode: theft solved if case closed (536)
        if get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("竊案已破")
        end
        -- usecode: apology if Avatar-claim insult path (533) and not yet apologized (542)
        if get_flag(FLAG_MERRICK_TAUNTED_AVATAR) then
            var_0004 = var_0001
            if not get_flag(FLAG_MERRICK_APOLOGIZED) then
                add_answer("道歉")
            end
        end
        if get_flag(FLAG_MERRICK_KNOWS_PLAYER_NAME) then
            var_0004 = var_0000
        end
        if get_flag(FLAG_MERRICK_REFUSED_NAME) then
            var_0004 = var_0003
        end
        if not get_flag(FLAG_MET_MERRICK) then
            add_dialogue("你看到一個神色緊張、不停眨眼的男子。他看見你後，露出一副惱怒的模樣。「你是何人？」")
            var_0005 = ask_multiple_choice({"你是何人？", var_0000, var_0001, var_0002})
            if var_0005 == var_0000 then
                add_dialogue("「好吧， " .. var_0000 .. "。你想幹嘛？」")
                var_0004 = var_0000
                set_flag(FLAG_MERRICK_KNOWS_PLAYER_NAME, true)
            elseif var_0005 == var_0002 then
                add_dialogue("「隨便你！」")
                var_0004 = var_0003
                set_flag(FLAG_MERRICK_REFUSED_NAME, true)
            elseif var_0005 == var_0001 then
                add_dialogue("「你真是條可悲的小蟲。說真的，這整套聖者的鬼話，不過是可憐兮兮地想博取關注罷了。」")
                set_flag(FLAG_MET_MERRICK, true)
                set_flag(FLAG_MERRICK_TAUNTED_AVATAR, true)
                clear_answers()
                abort()
            end
            set_flag(FLAG_MET_MERRICK, true)
        else
            add_dialogue("「哦， " .. var_0004 .. "。原來是你！」")
        end
        while true do
            coroutine.yield()
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                add_dialogue("「我叫 Merrick。」")
                remove_answer("姓名")
            elseif var_0005 == "職業" then
                add_dialogue("「我以前在 Paws 當農夫。現在我大概算是為友誼會工作吧。我住在他們的收容所裡。」")
                add_answer({"友誼會", "Paws", "農夫"})
            elseif var_0005 == "道歉" then
                add_dialogue("「我向你致上最誠摯的歉意， " .. var_0004 .. "。想必你也清楚，自從你上次造訪我們以來，一直有許多人自稱是唯一真正的聖者。」")
                set_flag(FLAG_MERRICK_APOLOGIZED, true)
                remove_answer("道歉")
            elseif var_0005 == "農夫" then
                add_dialogue("「我曾經是個農夫；當然，那是在七年大旱之前的事了。Komor、Fenn 和我都淪落成了窮光蛋。」")
                remove_answer("農夫")
                add_answer({"窮光蛋", "Fenn", "Komor"})
            elseif var_0005 == "竊案已破" then
                add_dialogue("「我聽說偷走毒液的人就是 Garritt。哼！一想到我竟然跟那小混混住在同一個屋簷下。我得更小心看管我的財物才行。」")
                remove_answer("竊案已破")
            elseif var_0005 == "Paws" then
                add_dialogue("「我這輩子都住在 Paws。我現在不會離開，永遠也不會離開。」")
                remove_answer("Paws")
            elseif var_0005 == "友誼會" then
                var_0006 = is_player_wearing_fellowship_medallion()
                if var_0006 then
                    add_dialogue("「很高興看到你也成了我們的一員。能有聖者成為友誼會的成員，大大提升了友誼會的聲望。我敢肯定，已經有更多人因此想要加入了。」")
                else
                    utility_fellowship_intro_1049()
                end
                remove_answer("友誼會")
                add_answer("理念")
            elseif var_0005 == "理念" then
                utility_fellowship_philosophy_1050()
                remove_answer("理念")
            elseif var_0005 == "竊賊" then
                add_dialogue("「我聽說 Morfin 的一些毒液被人偷走了。我想像不出還有誰會做這種事，除非是那個跟農婦寡婦住在一起的小鬼。」")
                remove_answer("竊賊")
                add_answer({"寡婦", "小鬼"})
            elseif var_0005 == "小鬼" then
                add_dialogue("「我想他的名字好像叫 Tobias。」")
                remove_answer("小鬼")
            elseif var_0005 == "寡婦" then
                add_dialogue("「我想她的名字好像叫 Camille。」")
                remove_answer("寡婦")
            elseif var_0005 == "Komor" then
                add_dialogue("「他曾擁有全不列顛尼亞數一數二的大農場。他出身富裕家庭。失去農場後，他只好露宿路旁。有天晚上，一群惡霸想搶劫他的金幣。他身無分文，於是他們便把他打成了跛子。他變得非常怨恨世俗。真是悲慘。」")
                remove_answer("Komor")
            elseif var_0005 == "Fenn" then
                add_dialogue("「Fenn 以前是名農場工人，也是 Komor 最信任的朋友之一。農場沒了之後，Fenn 就無處可去，也沒有謀生之道了。」")
                remove_answer("Fenn")
            elseif var_0005 == "窮光蛋" then
                add_dialogue("「多年來，Komor、Fenn 和我只能靠撿拾別人的垃圾度日，睡在路邊。後來我遇見了友誼會，我的人生才得以好轉。我試過與朋友們分享這份新得的福分，但我擔心他們反而怨恨我比他們更有辦法。」")
                remove_answer("窮光蛋")
            elseif var_0005 == "告辭" then
                add_dialogue("「祝你順心， " .. var_0004 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_MERRICK)
    end
end
