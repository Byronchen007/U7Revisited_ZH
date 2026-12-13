--- Best guess: Handles dialogue with Kliftin, Jhelom's Armoury master, discussing his soldier past, selling weapons and armour, and crafting a duplicate honor flag to save Sprellic from a duel with the Library of Scars.
function npc_kliftin_0121(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    if eventid == 1 then
        switch_talk_to(121)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(121) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(390) then
            add_answer("Sprellic")
        end
        if get_flag(359) and not get_flag(360) then
            add_answer("假榮譽旗")
        end
        if not get_flag(371) then
            add_dialogue("你看見一位飽經戰火、滿身傷疤的老兵。")
            set_flag(371, true)
        else
            add_dialogue("「你好！」Kliftin 說道。「近來可有惹上什麼麻煩？」")
        end
        while true do
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我叫 Kliftin。」")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「想當年我可是個了不起的猛將。如今則是這兒 Jhelom 軍械庫的掌櫃。」")
                add_answer({"買賣", "Jhelom", "軍械庫", "士兵"})
            elseif var_0003 == "買賣" then
                if var_0002 == 7 or var_0002 == 19 then
                    add_dialogue("「我這裡販售護甲與武器，能滿足你的一切需求。你想看看護甲還是武器？」")
                    save_answers()
                    add_answer({"武器", "護甲"})
                else
                    add_dialogue("「我的店鋪目前尚未營業，但請務必再來， " .. var_0000 .. ".\"")
                end
                remove_answer("買賣")
            elseif var_0003 == "護甲" then
                utility_shoparmor_0938() --- Guess: Purchases armour
            elseif var_0003 == "武器" then
                utility_shopweapons_0937() --- Guess: Purchases weapons
            elseif var_0003 == "士兵" then
                add_dialogue("「你該不會想聽些陳年戰場往事吧？！我見過的殺戮與毀滅已經夠多了。就此打住吧。」")
                remove_answer("士兵")
            elseif var_0003 == "軍械庫" then
                add_dialogue("「我買賣並收藏各類武器。生意向來興隆，儘管我最棒的顧客總是死在決鬥之中！」")
                remove_answer("軍械庫")
                add_answer({"買賣", "決鬥"})
            elseif var_0003 == "Jhelom" then
                add_dialogue("「Jhelom 是個民風彪悍之地。如果你不喜歡惹上麻煩，世上還有許多比這兒更適合你的地方。」")
                remove_answer("Jhelom")
            elseif var_0003 == "決鬥" then
                add_dialogue("「每天正午，人們都會聚集到城鎮廣場解決彼此的恩怨。他們要麼見血方休，要麼決一死戰。簡直是瘋了！就拿那個叫 Sprellic 的傢伙來說吧。」")
                remove_answer("決鬥")
                add_answer("Sprellic")
            elseif var_0003 == "Sprellic" then
                if not get_flag(390) then
                    add_dialogue("「Sprellic 是我們這兒向來溫文儒雅的旅店老闆，卻從傷痕圖書館的牆上偷走了榮譽旗，而且拒絕歸還。現在他必須與本地最頂尖的三名鬥士進行生死決鬥。」")
                    add_answer("鬥士")
                elseif not get_flag(359) then
                    add_dialogue("你將 Sprellic 的遭遇講給老人聽，他全神貫注地聆聽著。「依我看，這像是詭術師 Sullivan 的傑作。他是個傳奇神偷兼騙子，從未失手被擒！事實上，甚至很少有人相信他真有其人。光憑這樣一番說詞，你是無法勸阻那些決鬥者的。」")
                    add_answer("勸阻")
                else
                    add_dialogue("「你在這危難時刻肯伸出援手幫幫可憐的 Sprellic，真是太好了。」")
                end
                remove_answer("Sprellic")
            elseif var_0003 == "鬥士" then
                add_dialogue("「若你想知道更多詳情，大可到酒館去打聽這件事的來龍去脈。」")
                remove_answer("鬥士")
            elseif var_0003 == "勸阻" then
                add_dialogue("「唯一能打消他們殺死可憐的 Sprellic 這念頭的辦法，就是歸還榮譽旗！那旗子想必是被 Sullivan 偷走了，但那些決鬥者並不知情！要是我們能有一面榮譽旗的複製品，就能拿去頂替了！」")
                remove_answer("勸阻")
                add_answer("複製品")
            elseif var_0003 == "複製品" then
                add_dialogue("「我當年縫合傷口的手藝可不算差……嗯，或許我能做出一面榮譽旗的複製品。這場騙局只要撐到他們正式取消決鬥就夠了。」")
                remove_answer("複製品")
                add_answer({"縫紉", "騙局"})
            elseif var_0003 == "縫紉" then
                add_dialogue("「經歷了那麼多場戰役，我幫無數同袍縫合過傷口。如今退隱了，縫紉反倒成了我的一項嗜好。」他略顯尷尬地望著你。「這也沒什麼不對嘛！」")
                remove_answer("縫紉")
            elseif var_0003 == "騙局" then
                add_dialogue("「就算他們察覺那並非真正的榮譽旗，也絕不會承認。這麼做只會讓他們看起來像個蠢蛋。誰要是敢指出那不是他們的榮譽旗，他們寧可乾脆向對方再發起一場決鬥！不過眼下我們還是一場一場來應付吧。」")
                remove_answer("騙局")
                add_answer("榮譽旗")
            elseif var_0003 == "榮譽旗" then
                add_dialogue("「你想讓我趕製一面能交給傷痕圖書館的榮譽旗，好藉此平息這場決鬥嗎？」")
                var_0004 = select_option()
                if var_0004 then
                    if get_flag(368) then
                        add_dialogue("「那麼你務必在前往決鬥場之前來找我取旗。決鬥場就在我店鋪外面、緊鄰傷痕圖書館的空地上。想及時趕工完成的話，我得趕緊動手才行！請幾個時辰後再回我店裡來。」")
                        set_flag(359, true)
                        set_flag(379, true)
                        set_timer(0) --- Guess: Starts flag crafting
                        abort()
                    else
                        add_dialogue("「那麼你務必在 Sprellic 前往決鬥場之前來找我取旗。決鬥場就在我店鋪外面、緊鄰傷痕圖書館的空地上。想及時趕工完成的話，我得趕緊動手才行。請幾個時辰後再回我店裡來。」")
                        set_flag(379, true)
                        set_flag(359, true)
                        set_timer(0) --- Guess: Starts flag crafting
                        abort()
                    end
                else
                    if get_flag(368) then
                        add_dialogue("「你想親自與傷痕圖書館交涉？那好吧，但我得先警告你——在他們眼裡，唯有勝利才是榮譽。」")
                    else
                        add_dialogue("「救下 Sprellic 性命的關鍵明明就在你手中，你怎能眼睜睜看著他走向必死之局卻無動於衷？！」")
                    end
                end
                remove_answer("榮譽旗")
            elseif var_0003 == "假榮譽旗" then
                var_0005 = get_timer(0) --- Guess: Checks flag crafting status
                if var_0005 <= 2 then
                    add_dialogue("「別打擾我！旗子還沒做好呢！晚點再來我店裡吧。」")
                else
                    add_dialogue("「這便是我仿製的傷痕圖書館榮譽旗。」")
                    var_0006 = add_party_items(false, 359, 359, 286, 1) --- Guess: Checks inventory space
                    if var_0006 then
                        add_dialogue("「決鬥的時刻想必已迫在眉睫。祝 Sprellic 好運，也祝你好運！」")
                        set_flag(360, true)
                    else
                        add_dialogue("「若想帶著這面旗子，你得先放下些隨身物品才行！」")
                    end
                end
                remove_answer("假榮譽旗")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你順心。」")
    elseif eventid == 0 then
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(121) --- Guess: Gets object state
        var_0006 = die_roll(4, 1) --- Guess: Generates random number
        if var_0002 == 7 or var_0002 == 19 then
            if var_0006 == 1 then
                var_0007 = "「精良武器與護甲熱賣中！"
            elseif var_0006 == 2 then
                var_0007 = "「快來看看這座精良的軍械庫！"
            elseif var_0006 == 3 then
                var_0007 = "「我這有最鋒利的武器！"
            elseif var_0006 == 4 then
                var_0007 = "「我這有最堅固的護甲！"
            end
            item_say(var_0007, 121) --- Guess: Item says message
        else
            utility_npc_random_bark_1070(121) --- Guess: Triggers a game event
        end
    end
end