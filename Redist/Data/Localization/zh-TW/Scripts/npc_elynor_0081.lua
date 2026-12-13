--- Best guess: Handles dialogue with Elynor, head counselor of the Fellowship in Minoc, discussing the Fellowship, local murders, and a package delivery quest, with reactions to the player's actions and knowledge about Owen and the candelabra.
function npc_elynor_0081(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    start_conversation()
    if eventid == 1 then
        switch_talk_to(81)
        var_0000 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        var_0001 = utility_party_has_items_1073(1, 359, 981, 1, 357) -- the party carries the Cube
        var_0002 = get_lord_or_lady()
        var_0003 = get_schedule_time() -- part of the day (0-7)
        var_0004 = get_schedule_type(81) --- Guess: Gets object state
        if var_0003 == 7 and var_0004 == 28 then
            add_dialogue("「儀式該開始了。」Elynor 說道。")
            utility_ship_0891() --- Guess: Starts Fellowship ceremony
        end
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(135) then
            add_answer("Elizabeth 與 Abraham")
        end
        var_0005 = npc_id_in_party(82) --- Guess: Checks player status
        if var_0005 and var_0004 == 16 then
            add_answer("Gregor")
        end
        if get_flag(293) then
            add_answer("燭台")
        end
        if not get_flag(268) then
            add_dialogue("你看見一位舉止優雅卻隱約流露出一絲傲慢的女子。")
            set_flag(268, true)
        else
            add_dialogue("「你是在對我說話嗎， " .. var_0002 .. "？」Elynor 問道。")
        end
        while true do
            var_0006 = get_answer()
            if var_0006 == "姓名" then
                add_dialogue("她挺直雙肩，直視著你的雙眼。")
                add_dialogue("「我是 Elynor。」")
                remove_answer("姓名")
            elseif var_0006 == "職業" then
                if get_flag(287) then
                    add_dialogue("「我是此地 Minoc 友誼會分會的首席顧問。我們是一個尋求靈性昇華的社團，致力於發揮我們最高的潛能，並增進兄弟間的德行、團結與信任。」")
                    if not get_flag(150) then
                        add_dialogue("「或許你也想加入我們的友誼會？」")
                        if ask_yes_no() then
                            add_dialogue("「這對友誼會而言真是偉大的一天！請前往 Britain 尋找 Batlin，他是我們的創始人。迎接聖者加入友誼會這等無上榮耀，理當唯獨留給他親自主持。」")
                        else
                            add_dialogue("「從你的眼神我就能看出，你還缺乏踏出人生這關鍵一步的勇氣。或許不久後的某一天，你就會準備好了。」")
                            add_dialogue("她居高臨下地睨視著你。「我們走著瞧……」")
                        end
                    else
                        add_dialogue("「啊——不過這些你早就知道了。」")
                    end
                    if get_flag(143) and not get_flag(265) and not get_flag(258) and not get_flag(286) then
                        add_dialogue("「我剛想起 Batlin 寄給我的訊息。我一直在等你。你是被派來運送我們的包裹的，現在可以交出來了。」")
                        add_answer("交付")
                    end
                    if var_0000 and not get_flag(6) then
                        add_dialogue("Elynor 注意到了你的徽章。「我認為你現在還不該佩戴這枚徽章。你尚未正式入會成為友誼會的一員！恐怕我必須將你的虛偽行徑稟報給 Batlin！」")
                    end
                    add_answer({"友誼會", "Minoc"})
                else
                    add_dialogue("「你挑選了最不合時宜的時刻來閒話家常。也許你會有興趣知道，這座鋸木廠裡剛發現了兩起謀殺案！」")
                    set_flag(287, true)
                    add_answer("謀殺案")
                end
            elseif var_0006 == "Minoc" then
                if not get_flag(247) then
                    add_dialogue("「我們應該努力將謀殺案這件事拋諸腦後。Minoc 很快就會以建造宏偉船隻之城而聞名於整個不列顛尼亞。鎮中心甚至還將豎立一座雕像，以表彰我們的造船師 Owen。他是我們社群中技藝精湛且備受敬重的成員，當然，也是友誼會的成員。」")
                    add_answer({"友誼會", "Owen", "謀殺案"})
                else
                    add_dialogue("「我們這裡雖不像 Britain 那樣是座繁華大城，但作為商業重鎮與礦場所在地亦是遠近馳名。至於 Owen 身後留下的那點小小難堪，終究會隨著時間淡去的。」")
                    add_answer("Owen")
                end
                remove_answer("Minoc")
            elseif var_0006 == "謀殺案" then
                add_dialogue("「我對生命的逝去深感哀痛，但也說不上意外。Frederico 與 Tania 本就是充滿敵意的人。大多數吉普賽人也都是如此。當然，我個人對他們並沒有成見。」")
                add_answer({"吉普賽人", "敵意"})
                remove_answer("謀殺案")
                if get_flag(64) then
                    add_answer("王冠寶石號")
                end
                if get_flag(67) then
                    add_answer("Hook")
                end
            elseif var_0006 == "交付" then
                -- The sealed box (798) or the opened one (799) Batlin sent, both quality 1;
                -- its contents are shape 797, quality 8.
                local sealed = find_object(-357, 798, 1, -359)
                local opened = find_object(-357, 799, 1, -359)
                local contents = nil
                if opened then
                    contents = find_object(opened, 797, 8, -359)
                elseif sealed then
                    contents = find_object(sealed, 797, 8, -359)
                end
                local intact = contents ~= nil
                if sealed or opened then
                    add_dialogue("你拿出包裹遞到 Elynor 面前。她的目光在你與包裹之間來回游移。")
                    add_dialogue("「你想必已受過指示，不得拆開這件包裹。你該不會還是將它打開了吧？」")
                    if ask_yes_no() then
                        add_dialogue("「你心裡很清楚，上級指示過必須原封不動地送達包裹。身為友誼會的一員，你理當明白我們必須德行兼備，方能配得上所求的回報。既然你辜負了 Batlin 的信任，所有酬勞一概沒收。你的失職將會稟報給他，而他絕不會感到高興。」")
                        add_dialogue("她從你手中接過盒子。")
                        if sealed then
                            add_dialogue("「胡說八道。這包裹明明還封得完好如初。」她滿腹狐疑地盯著你。")
                            add_dialogue("「我不明白你為何要聲稱它被拆開過，但你必須學會更加信任你的兄弟。既然盒子依然完好無損，你仍會獲得酬勞，不過你的舉動仍會上報。好自為之吧，我的兄弟。」")
                            if add_party_items(50, 644, -359, -359, true) then
                                add_dialogue("她遞給你 50 枚金幣。")
                                set_flag(265, true)
                                utility_set_party_quest_prop8_1041(500)
                                if contents then
                                    remove_item(contents)
                                end
                                remove_item(sealed)
                            else
                                add_dialogue("「你帶不動你的酬勞了！哎呀，看來你的旅程真是收穫頗豐呢。好吧，那麼你得再接受一項考驗。等你騰得出空間裝下這些多餘的金幣時，再把封好的盒子交還給我，屆時便會支付你應得的報酬。」")
                            end
                        else
                            if intact then
                                add_dialogue("她檢查了一下盒子內部。")
                                add_dialogue("「啊，很好。至少裡頭的東西還完好無缺。犯錯之人不過是一時受好奇心驅使，並非真正的竊賊。」")
                                add_dialogue("她上下打量著你。「或許你終究還是能學會成為我們顯赫會籍中一位當之無愧的成員。我們拭目以待。」")
                                if contents then
                                    remove_item(contents)
                                end
                                set_flag(258, true)
                                utility_set_party_quest_prop8_1041(500)
                            else
                                add_dialogue("她檢查了一下盒子內部。")
                                add_dialogue("「我看見盒子裡的東西不翼而飛了。你不是竊賊，就是對信使的職責太過敷衍。無論如何， " .. var_0002 .. "，這盒子已經被人洗劫一空了！」")
                                add_dialogue("她上下打量著你。「這番……進展，將會一五一十地稟報給 Batlin。」")
                                set_flag(286, true)
                                utility_set_party_quest_prop8_1041(500)
                            end
                            remove_item(opened)
                        end
                    else
                        if sealed then
                            if add_party_items(50, 644, -359, -359, true) then
                                add_dialogue("Elynor 從你手中接過包裹。")
                                add_dialogue("「你辦得非常好。現在依約定，這是你的酬勞。」")
                                set_flag(265, true)
                                utility_set_party_quest_prop8_1041(500)
                                if contents then
                                    remove_item(contents)
                                end
                                remove_item(sealed)
                            else
                                add_dialogue("「你帶不動你的酬勞了！哎呀，看來你的旅程真是收穫頗豐呢。好吧，那麼你得再接受一項考驗。等你騰得出空間裝下這些多餘的金幣時，再把封好的盒子交還給我，屆時便會支付你應得的報酬。」")
                            end
                        else
                            add_dialogue("Elynor 從你手中接過包裹。仔細檢視後，她立刻察覺到它曾被拆開過。")
                            add_dialogue("\"" .. var_0002 .. "！這盒子是打開的！像你這般盡責的人，總不會是遭了劫吧？」")
                            if intact then
                                add_dialogue("她檢查了一下盒子內部。")
                                add_dialogue("「啊，很好。至少裡頭的東西還完好無缺。犯錯之人不過是一時受好奇心驅使，並非真正的竊賊。」")
                                add_dialogue("她上下打量著你。「或許你終究還是能學會成為我們顯赫會籍中一位當之無愧的成員。我們拭目以待。」")
                                add_dialogue("她冷哼一聲。「此事理所當然會稟報給 Batlin。」")
                                if contents then
                                    remove_item(contents)
                                end
                                set_flag(258, true)
                                utility_set_party_quest_prop8_1041(500)
                            else
                                add_dialogue("她往裡頭窺視一眼，頓時怒火中燒。「看來你是遭竊了。顯然你辜負了 Batlin 託付給你的重任，因此你休想拿到任何酬勞。」")
                                add_dialogue("「你的這番失職將會稟報給 Batlin。」")
                                set_flag(286, true)
                                utility_set_party_quest_prop8_1041(500)
                            end
                            remove_item(opened)
                        end
                    end
                else
                    add_dialogue("「你現在沒有帶在身上嗎？在親手交到我手上之前，你一毛錢也別想拿到。我只希望你把它藏在安全的地方了。」")
                end
                remove_answer("交付")
            elseif var_0006 == "Owen" then
                if not get_flag(247) then
                    add_dialogue("「他正是友誼會徹底改變一個人命運的典範。在加入友誼會之前，他毫無自信，甚至準備放棄這門手藝。如今，他正站在即將被世人公認為當世最頂尖匠人的門檻上。」")
                else
                    add_dialogue("Elynor 翻了個白眼。「哦，拜託！」她語氣不耐地說道。「近來我可懶得去操心他那種人。」")
                end
                remove_answer("Owen")
            elseif var_0006 == "敵意" then
                add_dialogue("「Frederico 與 Tania 待我們友誼會成員宛如避瘟疫一般。尤其是 Frederico，經常欺凌我們的會眾。你也知道，我們向來是和平主義者，這是眾所皆知的事。就連在他自己的族人之間，他也是以殘暴聞名。他會落得橫死的下場，一點也不令人意外。」")
                remove_answer("敵意")
            elseif var_0006 == "友誼會" then
                add_dialogue("「友誼會在 Minoc 備受推崇。瞧，就連市長本人都是會眾呢，還是我親自引介他加入友誼會的，他正是我們當地分會的第一位新成員。我們這裡友誼會的負責人 Gregor，執掌著不列顛尼亞礦業公司。許多友誼會成員都會途經 Minoc。」")
                remove_answer("友誼會")
            elseif var_0006 == "Elizabeth 與 Abraham" then
                if not get_flag(535) then
                    add_dialogue("「你剛才錯過他們了！他們先前來這裡募款，如今已經動身前往 Paws，去探視我們設在那裡的庇護所了。」")
                    set_flag(261, true)
                else
                    add_dialogue("「自從上次他們來過之後，我就再也沒見過 Elizabeth 或 Abraham 了。」")
                end
                remove_answer("Elizabeth 與 Abraham")
            elseif var_0006 == "Hook" then
                if var_0001 then
                    add_dialogue("立方體震動了起來。「Hook 住在 Buccaneer's Den 的某處。我不曉得確切位置。」")
                else
                    add_dialogue("「有個裝著鐵鉤（Hook）的男人？若曾見過那樣的人，我敢保證自己一定會記得；而且我十分確定，這完全不符合本分會曾接觸過的任何一位友誼會成員的特徵。」")
                end
                remove_answer("Hook")
            elseif var_0006 == "王冠寶石號" then
                if var_0001 then
                    add_dialogue("立方體震動了起來。「那是 Hook 的船。我已經有一段時間沒見過它了。」")
                else
                    add_dialogue("「我們這座繁忙的港口每天船隻來來往往的。我哪認得什麼特定的一艘船。或許你該去問問 Owen。」")
                end
                remove_answer("王冠寶石號")
            elseif var_0006 == "Gregor" then
                add_dialogue("「你竟敢在 Gregor 與我共度良宵時窺伺我們？！你難道毫無廉恥之心嗎？！Gregor 與我和其他戀人一樣，都有權享有隱私！」")
                remove_answer("Gregor")
            elseif var_0006 == "燭台" then
                if var_0001 then
                    add_dialogue("立方體震動了起來。「那座燭台是不小心遺留在謀殺案現場的。Hook 和 Forskis 變得越來越粗心大意了。」")
                else
                    add_dialogue("「沒錯，友誼會確實委託了 Xanthia 打造你所描述的那座燭台。它的設計融入了我們的三大信條：『U』代表團結（Unity），『T』代表信任（Trust），而『W』代表德行（Worthiness）。」")
                    add_dialogue("你告訴 Elynor 它是在謀殺案現場被發現的。Elynor 臉上露出驚訝的神色。")
                    add_dialogue("「我真無法想像它怎麼會在那裡。一定是有人企圖栽贓陷害友誼會！」")
                    add_dialogue("她思索了片刻。")
                    add_dialogue("「若你要問我的看法，我敢打賭 Frederico 和 Tania 是被他們自己的族人殺害的，而另一個吉普賽人把燭台放在現場來嫁禍給我們。那些吉普賽人為了賺點金幣，可是連親生母親都下得了手！」")
                end
                remove_answer("燭台")
            elseif var_0006 == "吉普賽人" then
                add_dialogue("「他們在鎮子東南方紮營，就在鋸木廠附近。這不是很可疑嗎，你不覺得？」")
                remove_answer("吉普賽人")
            elseif var_0006 == "告辭" then
                break
            end
        end
        add_dialogue("「我有種預感，我們還會再見面的。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(81) --- Guess: Triggers a game event
    end
end