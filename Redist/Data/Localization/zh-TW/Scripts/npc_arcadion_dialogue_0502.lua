--- Best guess: Manages dialogue with Arcadion in the mirror or sword, handling multiple conversation paths and flag updates based on player choices.
function npc_arcadion_dialogue_0502(eventid, mirror_id)
    -- Usecode arrays call this as (event 2, mirror id). One-arg callers
    -- (gem, black sword, gem-on-mirror) already pass the object.
    local objectref = mirror_id or eventid
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016, var_0017, var_0018, var_0019, var_0020, var_0021, var_0022, var_0023, var_0024, var_0025, var_0026, var_0027, var_0028, var_0029, var_0030

    start_conversation()

    -- Mirror conversations end by hiding Arcadion's portrait and rewinding
    -- the mirror animation to its idle frame.
    local function fade_mirror()
        end_conversation()
        utility_hide_npc290_add_items_0835(1, objectref)
    end

    local function frame_in_list(list, frame)
        if type(list) ~= "table" then
            return nil
        end
        for i = 1, #list do
            if get_object_frame(list[i]) == frame then
                return list[i]
            end
        end
        return nil
    end

    -- Before flag 815 Arcadion is still imprisoned in the mirror. These
    -- flags retain the player's promise and whether the Ether Gem is ready.
    if not get_flag(815) then
        switch_talk_to(290)
        local erethian = nil
        local nearby_mages = find_nearby(8, 10, 154, objectref)
        if type(nearby_mages) == "table" then
            for i = 1, #nearby_mages do
                if get_cont_items(nearby_mages[i], 797, 240, 4) then
                    erethian = nearby_mages[i]
                end
            end
        end
        local continue_talk = false
        if erethian then
            add_dialogue("「是的，主人。不知有何吩咐？」鏡中的黑影深深一鞠躬。")
            switch_talk_to(286, 1)
            local mage_name = "Erethian"
            if not get_flag(784) then
                mage_name = "法師"
            end
            add_dialogue("驚訝之餘， " .. mage_name .. " 環顧四周說道：「我不記得有召喚過你。罷了，我現在不需要你。退下吧！」老人漫不經心地揮了揮手。")
            switch_talk_to(290)
            add_dialogue("那身影擠出一絲僵硬的笑容，答道：「很好……」在意味深長地停頓片刻後，又補了一句：「主人。」*")
            fade_mirror()
            return
        elseif get_flag(818) then
            if get_flag(819) then
                add_dialogue("Arcadion 顯得大吃一驚：「你還在等什麼？！我求求你！釋放我吧！」")
                fade_mirror()
                return
            end
            local nearby_gems = find_nearby(0, 15, 760, objectref)
            if type(nearby_gems) == "table" and #nearby_gems > 0 then
                if frame_in_list(nearby_gems, 12) then
                    add_dialogue("「附近有一顆寶石能讓我重獲自由！那是一顆小小的藍色石頭。快拿去，用它把我從這面該死的魔鏡中釋放出來！」這隻巨大的惡魔因積鬱已久的挫敗而怒火中燒。*")
                    set_flag(819, true)
                    fade_mirror()
                    return
                end
                add_dialogue("「在釋放我的這件事上，我是否能幫上一點小忙呢？若是有需要，儘管開口便是。」Arcadion 咧開大嘴，笑容幾乎裂到耳根。")
                add_answer({"姓名", "職業", "釋放", "告辭"})
                continue_talk = true
            elseif get_cont_items(-357, 760, -359, 12) then
                add_dialogue("「你身上帶著一顆小小的藍色寶石。它能用來釋放我！快用它敲碎這面該死的魔鏡！一旦重獲自由，我就會進入寶石之中！」Arcadion 看起來簡直要衝出鏡面了。*")
                set_flag(819, true)
                fade_mirror()
                return
            else
                add_dialogue("「在釋放我的這件事上，我是否能幫上一點小忙呢？若是有需要，儘管開口便是。」Arcadion 咧開大嘴，笑容幾乎裂到耳根。")
                add_answer({"姓名", "職業", "釋放", "告辭"})
                continue_talk = true
            end
        elseif get_flag(817) then
            add_dialogue("「快滾吧，小凡人。別用你那無聊的廢話來煩擾比你高貴的存在。」他起初顯得漫不經心，隨即神色轉為銳利，「除非你重新考慮了我的提議……是這樣嗎？」")
            if ask_yes_no() then
                add_dialogue("一抹邪惡的得意神色在 Arcadion 的臉上一閃而過，隨即換上了一副滑稽的感激模樣：「你真是勇氣可嘉，竟敢發誓要釋放我。我將對你永懷感激。」惡魔的臉上堆滿了油滑的笑容，「凡人，你今天可是交了一個相當強大的盟友啊。」他眨了眨眼，似乎想表現得迷人一些。")
                set_flag(818, true)
                add_answer({"姓名", "職業", "惡魔", "釋放", "告辭"})
                continue_talk = true
            else
                add_dialogue("「啊，我明白了。看來你還是甘願跟其他綿羊混在一起啊。」他揮手打發你走，身影隨即在鏡中黯淡消散。*")
                fade_mirror()
                return
            end
        else
            if not get_flag(787) then
                add_dialogue("「是的，主人。不知有何吩咐……」鏡中搖曳的身影遲疑了片刻，「你不是我的主人。」")
                add_dialogue("接著他微微鞠躬說道：「向你致意，不列顛尼亞人。不知你找偉大的惡魔 Arcadion 所為何事？」")
                set_flag(787, true)
            else
                add_dialogue("「再次向你致意，不列顛尼亞人。你有什麼事要找我嗎？」這隻惡魔此刻顯得和藹可親極了。")
            end
            add_answer({"姓名", "職業", "惡魔", "告辭"})
            continue_talk = true
        end
        if not continue_talk then
            return
        end
        local offered_daemon = false
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("這隻大惡魔露出討好的笑容，露出一吋長的尖牙。「正如我說過的，我就是惡魔 Arcadion。」")
                if get_flag(818) then
                    add_dialogue("他那略顯圓滑的偽裝，似乎因迫切期盼重獲自由而開始露出了破綻。")
                end
                if not offered_daemon then
                    add_answer("惡魔")
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                if not get_flag(818) then
                    add_dialogue("Arcadion 試圖微笑，卻慘敗收場，反而擠出一個足以讓巨龍石化的猙獰鬼臉。「我目前正效命於一位名叫 Erethian 的法師。」他相當正式地說道。你強烈感覺到，Arcadion 隨時都想把 Erethian 撕成碎片，根本不想伺候他。")
                    add_answer({"Erethian", "效命"})
                else
                    add_dialogue("「哼，只要你信守承諾釋放我，我就能擺脫那個滿身蝨子跳蚤的老法師了。」")
                    add_answer("釋放")
                end
                remove_answer("職業")
            elseif answer == "Erethian" then
                add_dialogue("「他是我的主人……」惡魔的笑容扭曲成一道幾乎掩飾不住的怨恨怒容。「直到……另行安排妥當為止。」Arcadion 陰影般的臉龐上又浮現出那排森森利齒的笑容。")
                if not offered_daemon then
                    add_answer("惡魔")
                end
                remove_answer("Erethian")
            elseif answer == "惡魔" then
                add_dialogue("「你們人類就是這樣稱呼我們一族的。」從 Arcadion 的語氣中，你聽不出他是否在意這件事。")
                remove_answer("惡魔")
                offered_daemon = true
            elseif answer == "效命" then
                add_dialogue("這隻高大的惡魔閉上雙眼，似乎正在極力克制內心翻湧的駭人情緒，")
                add_dialogue("「我替那個老糊塗瞎子效命了兩百多年！」Arcadion 頓了頓，重新恢復鎮定。他陰沉的臉上明顯閃過一個念頭，「或許你可以幫我掙脫這副我不想要的枷鎖。我會是個極有價值的盟友。」惡魔停頓了一下，好讓你消化他的提議，接著說道：「那麼，凡人，你願意幫我嗎？」")
                if ask_yes_no() then
                    add_dialogue("一抹邪惡的得意神色在 Arcadion 的臉上一閃而過，隨即換上了一副滑稽的感激模樣：「你真是勇氣可嘉，竟敢發誓要釋放我。我的感激無以復加。」惡魔的臉上堆滿了油滑的笑容，「凡人，你今天可是交了一個相當強大的盟友啊。」他眨了眨眼，似乎想表現得迷人一些。")
                    set_flag(818, true)
                    remove_answer("效命")
                    if not offered_daemon then
                        add_answer("惡魔")
                    end
                    add_answer("釋放")
                else
                    set_flag(817, true)
                    switch_talk_to(290, 1)
                    add_dialogue("Arcadion 看起來簡直要強行衝破鏡面而出，隨即又再次壓抑住了那股驚人的怒火。")
                    switch_talk_to(290)
                    add_dialogue("他將粗壯的雙臂抱在寬闊的胸前，緩緩恢復了那副駭人的笑容：「在這種情況下，我倒也能理解你的膽怯。畢竟，Erethian 是位強大的法師，可不是像你這種綿羊能輕易招惹的人物。」隨著惡魔告退，他臉上輕蔑的冷笑也逐漸淡去。*")
                    fade_mirror()
                    return
                end
            elseif answer == "釋放" then
                add_dialogue("「當你敲碎這面囚禁我的魔鏡時，我需要一顆特殊的寶石來容納我的靈體。」想到即將重獲自由，他的雙眼閃爍著光芒。")
                add_answer("寶石")
                remove_answer("釋放")
            elseif answer == "寶石" then
                local gems_here = find_nearby(0, 15, 760, objectref)
                if type(gems_here) == "table" and #gems_here > 0 then
                    if frame_in_list(gems_here, 12) then
                        add_dialogue("「我能感應到那顆寶石就在附近！拿去！快拿去，用它把我從這面該死的魔鏡中釋放出來！」Arcadion 期待得簡直快流口水了。*")
                        set_flag(819, true)
                    else
                        add_dialogue("「這座島上曾有一顆，這點我敢肯定。找出它，帶到我面前，我們便能聯手打破這面將我束縛在那個該死法師身邊的鏡子。」*")
                    end
                elseif get_cont_items(-357, 760, -359, 12) then
                    add_dialogue("「你拿到寶石了！我感覺到了！快用它擊碎這面鏡子！只要一獲自由，我就會立刻進入寶石之中！」惡魔幾乎掩飾不住心中的狂喜。*")
                    set_flag(819, true)
                else
                    add_dialogue("「這座島上曾有一顆，這點我敢肯定。找出它，帶到我面前，我們便能聯手打破這面將我束縛在那個該死法師身邊的鏡子。」*")
                end
                fade_mirror()
                return
            elseif answer == "告辭" then
                if get_flag(818) then
                    add_dialogue("Arcadion 露出極不相稱的俏皮神色眨了眨眼，「後會有期了，勇敢的凡人。你的膽識在人類之中無人能及。」*")
                else
                    add_dialogue("面帶微笑的惡魔再次欠身行禮，「珍重了，不列顛尼亞人。後會有期。」話音未落，惡魔的身影便已開始漸漸淡去。*")
                end
                fade_mirror()
                return
            else
                break
            end
        end
        return
    elseif not get_flag(816) then
        -- Flag 815 moves Arcadion into the Ether Gem; flag 816 is set only
        -- after the gem and unfinished black sword have been bonded.
        switch_talk_to(291)
        local offered_master = false
        if not get_flag(787) then
            add_dialogue("這顆小巧的寶石隨著能量脈動起來，「現在，整個不列顛尼亞都將領教我的怒火。我在那面該死的鏡子裡被困了這麼多個十年，我要讓他們為每一個十年付出代價！」寶石的光芒愈發耀眼，你原本以為天地就要隨之撕裂……然而，什麼事也沒有發生。「不！」惡魔發出撕心裂肺的狂吼，透過寶石的傳導聽起來卻帶著幾分清脆的晶鳴。「這不可能！那個老糊塗竟然說對了。我依然被困在裡面！」惡魔痛苦萬分的聲音隨即歸於沉寂。")
            set_flag(787, true)
            add_answer({"姓名", "職業", "怒火", "受困", "告辭"})
            if get_flag(824) then
                add_answer("黑劍")
            end
        else
            add_dialogue("寶石朝你閃爍著微光，「是，主人。請問有何吩咐？」Arcadion 的聲音低沉而順從。")
            add_answer({"姓名", "職業", "主人", "告辭"})
            if get_flag(824) then
                add_answer("黑劍")
            end
            if get_flag(820) then
                add_answer("力量")
            end
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "黑劍" then
                add_dialogue("「主人，若你希望我將這顆寶石與長劍結合，只需下令即可。」")
                add_answer("結合")
                remove_answer("黑劍")
            elseif answer == "結合" then
                local sword_held = is_readied(15, 668, 1, -356) or is_readied(15, 668, 2, -356)
                local gem_held = is_readied(13, 760, 1, -356) or is_readied(13, 760, 2, -356)
                if sword_held and gem_held then
                    local blanks = get_cont_items(get_npc_name(-356), 668, -359, 15)
                    local gems = get_cont_items(get_npc_name(-356), 760, -359, 13)
                    if type(blanks) == "table" then
                        for i = 1, #blanks do
                            remove_item(blanks[i])
                        end
                    elseif blanks then
                        remove_item(blanks)
                    end
                    if type(gems) == "table" then
                        for i = 1, #gems do
                            remove_item(gems[i])
                        end
                    elseif gems then
                        remove_item(gems)
                    end
                    local blade = create_new_object(707)
                    if blade then
                        set_object_frame(blade, 0)
                    end
                    add_dialogue("「遵命，這就辦妥！」")
                    add_dialogue("當寶石觸及劍格的瞬間，空氣中響起金屬撕裂般的尖銳刺響。劍身隨即扭曲閃爍，彷彿活了過來一般。")
                    if give_last_created(-356) then
                        add_dialogue("緩緩地，這把劍恢復了原本的形狀，唯獨劍柄上多了一顆散發著幽光的藍色寶石。")
                    else
                        add_dialogue("一道只能以黑光形容的閃芒驟然迸發，長劍猛地從你手中掙脫，重重墜落地面。")
                        local pos = get_object_position(-356)
                        if pos and blade then
                            set_object_position(blade, pos[1] or pos.x, pos[2] or pos.y, pos[3] or pos.z)
                        end
                    end
                    set_flag(816, true)
                    set_flag(787, false)
                    if blade then
                        execute_usecode_array(blade, {1782, 8021, 1803, 8021, 7971, 7980})
                    end
                    end_conversation()
                    return
                else
                    add_dialogue("「長劍與寶石必須同時握於你手中，方能完成結合。」")
                end
                remove_answer("結合")
            elseif answer == "姓名" then
                add_dialogue("「我的名字依然是 Arcadion，只不過囚禁我的牢籠換了個地方罷了。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我如今已是你的僕從。請問有何差遣，主人？」")
                if not offered_master then
                    add_answer("主人")
                end
                remove_answer("職業")
            elseif answer == "怒火" then
                add_dialogue("Arcadion 回答時的語氣顯得有些沉思，「請原諒我方才的一時失態，主人。憤懣的情緒短暫蒙蔽了我的理智。我絕不會讓此事重演。」")
                if not offered_master then
                    add_answer("主人")
                end
                remove_answer("怒火")
            elseif answer == "受困" then
                local mage_name = "Erethian"
                if not get_flag(784) then
                    mage_name = "法師 Erethian"
                end
                add_dialogue("「看來 " .. mage_name .. " 說得沒錯，他早已料到一旦我進入這顆寶石，我的力量便無法任由我隨心所欲施展，反而只能聽命於持有寶石之人。」")
                set_flag(820, true)
                add_answer("力量")
                remove_answer("受困")
            elseif answer == "力量" then
                if not get_flag(819) then
                    add_dialogue("你聽見一聲微弱的嘆息，隨即傳來聲音，「你可願汲取我的一份力量？」")
                    if ask_yes_no() then
                        add_dialogue("Arcadion 的語氣聽來頗為失望，「果然不出我所料。我註定永遠要淪為意志薄弱的凡人之奴。也罷，準備好接收我浩瀚魔力中的一絲力量吧。」")
                        set_flag(819, true)
                        npc_daemon_mana_restore_0837(false)
                        if not offered_master then
                            add_answer("主人")
                        end
                    elseif not get_flag(821) then
                        add_dialogue("「或許是我看錯你了，主人。」他若有所思地停頓了片刻，「假以時日，說不定你也能視我為友，而不僅僅是盟友。」")
                        set_flag(821, true)
                        if not offered_master then
                            add_answer("主人")
                        end
                    elseif not offered_master then
                        add_answer("主人")
                    end
                else
                    add_dialogue("「你又需要我的力量了嗎？」Arcadion 帶著幾分慍色問道。")
                    if ask_yes_no() then
                        add_dialogue("「好吧，做好準備。」寶石隨即泛起微光。")
                        npc_daemon_mana_restore_0837(false)
                        if not offered_master then
                            add_answer("主人")
                        end
                    elseif not get_flag(821) then
                        add_dialogue("「你有何事求我……」他頓了一頓，「主人？」")
                        set_flag(821, true)
                        if not offered_master then
                            add_answer("主人")
                        end
                    else
                        add_dialogue("「你究竟是想用無謂的問題折磨我，還是真有事需要效勞……」他沉默了許久，「主人。」")
                        if not offered_master then
                            add_answer("主人")
                        end
                    end
                end
                remove_answer("力量")
            elseif answer == "主人" then
                add_dialogue("惡魔停頓了片刻，「你囚禁了我的實體，因此我受到遠比你我所能駕馭更為古老的力量所束縛，必須聽從你的意志。你要我為你做什麼？」")
                add_answer("束縛")
                offered_master = true
                remove_answer("主人")
            elseif answer == "束縛" then
                add_dialogue("「即使以我對時間的計算來看，那也是極為久遠之前的事了。當年我的族人企圖征服這個國度，卻被一個強大的種族擊敗。在你們的君主不列顛王來到此地許久之前，那個種族便已居住於此。我的族人戰敗後本已準備受死，但那些偉大而強大的存在並非毀滅者。然而，他們也不願再受我族滋擾。於是他們編織了超越我族理解範疇的魔咒，將我們與這片土地的居民束縛在一起。而你們的族人只不過是利用了現存的魔咒來奴役我們，有時甚至毫不知曉這究竟是如何辦到的。」")
                remove_answer("束縛")
            elseif answer == "告辭" then
                add_dialogue("「再會了，我的主人。」寶石的光芒似乎黯淡了些許。*")
                end_conversation()
                return
            else
                break
            end
        end
        return
    else
        -- Once flag 816 is set Arcadion speaks through the completed Shade
        -- Blade and exposes its powers through a nested answer menu.
        if not get_flag(787) then
            switch_talk_to(292)
            add_dialogue("當你向長劍說話時，劍身閃爍著幽暗的微光。「向您問安，我的主人。您卑微的僕人能為您效什麼勞？」這惡魔的嗓音已恢復了幾分那種奇異又令人不安的幽默感。")
            set_flag(787, true)
        else
            switch_talk_to(292)
            add_dialogue("「是，主人。您向您的僕人有何差遣？」Arcadion 以低沉而和諧的嗓音向你問道。")
        end
        add_answer({"力量", "告辭", "職業", "姓名"})
        if get_flag(782) and not get_flag(780) then
            add_answer("協助")
        end
        var_0011 = false
        var_0012 = false
        var_0013 = false
        var_0014 = false
        var_0015 = false
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("這把惡魔之劍語氣頗為不祥地說道：「我現在是，也將永遠是您的僕人 Arcadion。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我乃幽影之刃。我的宿命便是侍奉您，直到我們……」長劍頓了頓，「分離為止。」")
                remove_answer("職業")
            elseif answer == "力量" then
                if not is_readied(707, 1, 356, 359) then
                    add_dialogue("「主人，若您想動用我的力量，我必須握在您的手中才行。」")
                else
                    add_dialogue("「您想使用我的哪一項力量？」")
                    save_answers()
                    add_answer({"再看看", "歸返", "死亡", "火焰", "魔法"})
                end
            elseif answer == "協助" then
                add_dialogue("面對你的求助，Arcadion 用得意洋洋的語氣回答道：「沒錯，若您想將 Exodus 的殘餘之物放逐至虛空，我可以助您一臂之力。首先，您需要那位老糊塗提及的透鏡。其次，您必須取得三枚原則護符。最後，務必確保放置黑暗核心的基座兩側牆壁上，皆點燃了火把。」")
                add_answer({"護符", "透鏡"})
                remove_answer("協助")
            elseif answer == "透鏡" then
                add_dialogue("「您當年用來將無限智慧法典放逐至虛空的凹透鏡與凸透鏡，我記得如今正被遺忘在不列顛尼亞博物館之中。它們必須放置在黑暗核心與基座兩側的火把之間。」")
                remove_answer("透鏡")
            elseif answer == "護符" then
                add_dialogue("「原則護符必須像切分餡餅的楔塊一樣，擺放在黑暗核心之上。」")
                remove_answer("護符")
            elseif answer == "再看看" then
                add_dialogue("「如您所願，主人。我只求為您效力。」")
                restore_answers()
            elseif answer == "魔法" then
                var_0016 = get_schedule(292)
                if var_0016 == 7 or var_0016 == 0 or var_0016 == 1 then
                    npc_daemon_mana_restore_0837(true)
                else
                    add_dialogue("劍刃輕聲吟詠道：「唉，主人。我的能量似乎有些不足。或許若您能找些生物來斬殺，我的力量便會充沛了。畢竟，我也像您一樣有需求啊。」")
                end
            elseif answer == "死亡" then
                add_dialogue("「您所說的屍體在何處？」這把漆黑的長劍開始在你手中震顫。*")
                hide_npc(292)
                var_0011 = click_on_item()
                var_0017 = get_object_shape(var_0011)
                var_0018 = get_object_position(var_0011)
                switch_talk_to(292)
                if not is_npc(var_0011) then
                    if var_0017 == 721 or var_0017 == 989 then
                        add_dialogue("惡魔以假仁假義的口吻說道：「出於榮譽，我絕不能奪取我這般了不起的主人之性命。」")
                    elseif var_0017 == 466 and get_distance(var_0011, 356) < 5 then
                        add_dialogue("「沒錯！我早已期盼著我那背信棄義的舊主不列顛王迎來末日。」")
                        var_0019 = get_player_name()
                        switch_talk_to(23)
                        add_dialogue("\"" .. var_0019 .. "，你為何要在我面前揮舞那把黑劍？」")
                        hide_npc(292)
                        switch_talk_to(356)
                        add_dialogue("惡魔藉著你的嘴開口回應道：「這把劍便是你的末日，……」你怒聲吐出這幾個字：「不列顛王！」")
                        switch_talk_to(23)
                        add_dialogue("不列顛王看起來著實大吃一驚，雙眼精明地瞇了起來。「這是何等卑劣的背叛？」")
                        switch_talk_to(356)
                        add_dialogue("你發現自己無法開口回應，肌肉緊繃，彷彿正準備揮動手中這把邪惡的利刃劈砍而出。")
                        switch_talk_to(23)
                        add_dialogue("「或許當你關進地牢裡時，嘴就會鬆一些了。」")
                        add_dialogue("「衛兵！」*")
                        var_0014 = true
                    elseif var_0017 == 482 or var_0017 == 403 then
                        add_dialogue("「唉，主人，此人受著比我更強大的力量庇護。他的宿命另有所在。」")
                    elseif var_0017 == 504 and get_distance(var_0011, 356) < 5 and not get_cont_items(var_0011, 797, 241, 4) then
                        add_dialogue("「啊，Dracothraxus。我們又見面了。遺憾的是，這次相會你可活不成了。若是當初我開口向你索討那顆寶石時你便交出來，今日這一切不快也就無需發生了。」")
                        switch_talk_to(293)
                        add_dialogue("巨龍滿懷無奈地回應道：「此事由不得我做主，Arcadion。或許你也正逐漸發現，你的意志同樣由不得你自己。」")
                        hide_npc(293)
                        switch_talk_to(292)
                        add_dialogue("惡魔興許是被巨龍的反唇相譏刺痛了，陷入沉默，轉而執行它那血腥的勾當。*")
                        var_0015 = true
                    elseif var_0017 == 154 and get_distance(var_0011, 356) < 5 and not get_cont_items(var_0011, 797, 240, 4) then
                        add_dialogue("「主人，這件事我欠你一個大人情。多謝你讓我得以一雪前恥！」*")
                        var_0015 = true
                    else
                        add_dialogue("暗影之刃輕柔地低吟道：「再靠近那頭巨龍一點，主人，我便為您了結它的性命。」")
                    end
                else
                    add_dialogue("暗影之刃發出一陣刺耳的低語：「再靠近他一點，主人，我便為您辦妥這樁差事。」")
                end
            elseif answer == "歸返" then
                if not utility_check_position_bounds_0999() then
                    add_dialogue("「啊……又回家了。我永遠不會厭倦這種礁石遍布的小島。您真的想要前往那座荒蕪的 Isle of Fire 嗎？」")
                    if ask_yes_no() then
                        add_dialogue("「我明白了。很好，主人。不過我們可別忘了這份小小的人情……」劍柄上的寶石驟然大放光明，隨即四周陷入一片黯淡。*")
                        var_0013 = true
                    else
                        add_dialogue("「這就對了。我們的『美德奇才』終於恢復理智了。論及深謀遠慮，您當真無人能出其右，主人。」")
                    end
                else
                    add_dialogue("「恕我冒昧，主人，我們此刻不就已經在 Isle of Fire 或其附近了嗎？話雖如此，為何有人會想留在這塊荒蕪的礁石上，我實在難以理解。」")
                end
            elseif answer == "火焰" then
                add_dialogue("「那麼，請恕我斗膽一問，您那無邊無際、威猛無匹的怒火究竟指向何方呢，無盡毀滅的主宰啊？」")
                hide_npc(292)
                var_0012 = true
            elseif answer == "告辭" then
                add_dialogue("「請恕罪，主人，我是不會離開的。不過，您倒是可以停止說話……倘若您真如此希望的話。」*")
            else
                break
            end
        end
    end
    -- Sword powers defer their world-changing usecode arrays until after the
    -- dialogue loop so the conversation UI can release its current target.
    if var_0012 then
        utility_event_0508(objectref)
    end
    if var_0013 then
        execute_usecode_array(objectref, {1785, 8021, 1, 7719})
    end
    if var_0014 then
        var_001B = utility_direction_to_target_1069(var_0011)
        execute_usecode_array(var_0011, {8033, 2, 17447, 8042, 1, 17447, 8041, 1, 17447, 8040, 1, 17447, 8548, var_001B, 7769})
    end
    if var_0015 then
        var_001B = utility_direction_to_target_1069(var_0011)
        execute_usecode_array(var_0011, {8033, 2, 17447, 8042, 1, 17447, 8041, 1, 17447, 8040, 1, 17447, 8036, 2, 8487, var_001B, 7769})
    end
    return
end