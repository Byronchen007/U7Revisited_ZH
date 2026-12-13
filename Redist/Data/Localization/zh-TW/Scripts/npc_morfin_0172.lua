--- Best guess: Manages Morfin's dialogue in Paws, a merchant running the slaughterhouse, discussing venom theft, his ledger, and meat sales.
function npc_morfin_0172(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016, var_0017, var_0018, var_0019, var_001A

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_MORFIN)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0004 = get_schedule_time() -- part of the day (0-7)
        var_0005 = get_schedule_type(NPC_MORFIN)
        var_0002 = "聖者"
        var_0003 = "這與你無關"
        var_0006 = var_0001
        -- usecode name restoration from first-meeting choices
        if get_flag(FLAG_MORFIN_KNOWS_PLAYER_NAME) then
            var_0006 = var_0000
        end
        if get_flag(FLAG_MORFIN_REFUSED_NAME) then
            var_0006 = var_0001
        end
        if get_flag(FLAG_MORFIN_TAUNTED_AVATAR) then
            var_0006 = var_0001
        end

        -- Greeting first so the dialogue box always has text even if later probes fail.
        if not get_flag(FLAG_MET_MORFIN) then
            add_dialogue("你看見一名男子，他的雙眼緩緩左右游移，嘴角泛起一抹狡黠的歪笑。他朝你走來，上下打量一番。「哦，城裡定是有巡迴雜耍團來了！」他竊笑著說道。「這身小丑裝扮真是漂亮！你是何方神聖？」")
            var_0008 = ask_multiple_choice({"你是何人？", var_0000, var_0002, var_0003})
            if var_0008 == var_0000 then
                add_dialogue("「好吧， " .. var_0000 .. "。你有何貴幹？」")
                set_flag(FLAG_MORFIN_KNOWS_PLAYER_NAME, true)
                var_0006 = var_0000
            elseif var_0008 == var_0003 then
                add_dialogue("「無禮的狗東西！」")
                set_flag(FLAG_MORFIN_REFUSED_NAME, true)
                set_flag(FLAG_MET_MORFIN, true)
                utility_paws_check_frame_ready()
                clear_answers()
                return
            elseif var_0008 == var_0002 then
                add_dialogue("「你真是個卑劣的蠢貨，急切地想討好別人。若非我更厭惡你，我倒真想可憐可憐你！」")
                set_flag(FLAG_MORFIN_TAUNTED_AVATAR, true)
                var_0006 = var_0002
                set_flag(FLAG_MET_MORFIN, true)
                utility_paws_check_frame_ready()
                clear_answers()
                return
            end
            set_flag(FLAG_MET_MORFIN, true)
            utility_paws_check_frame_ready()
        else
            add_dialogue("「日安， " .. var_0006 .. "，」Morfin 說道。")
        end

        add_answer({"告辭", "職業", "姓名"})
        -- usecode: apology if Avatar-insult path and not yet apologized
        if get_flag(FLAG_MORFIN_TAUNTED_AVATAR) and not get_flag(FLAG_MORFIN_APOLOGIZED) then
            add_answer("道歉")
        end
        -- usecode: Tobias accusation path if framed and not solved
        if get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) and not get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("Tobias 偷了毒液")
        end
        -- usecode: ledger only after reading Morfin's venom sales ledger
        if get_flag(FLAG_READ_MORFIN_LEDGER) then
            add_answer("帳本")
        end
        if is_object_in_party_inventory(SHAPE_SILVER_SERPENT_VENOM) then
            add_answer("歸還毒液")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我名叫 Morfin。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是個商人，在 Paws 經營著最興旺的生意之一，其中還包括那座屠宰場。」")
                add_answer({"屠宰場", "Paws", "商人"})
            elseif answer == "商人" then
                add_dialogue("「哦，我這兒賣點這個，那兒賣點那個。只要哪裡有需求，我就設法去供應。」")
                add_answer({"供應", "需求"})
                remove_answer("商人")
            elseif answer == "需求" then
                add_dialogue("「舉例來說，某些地方對銀蛇毒液的需求就相當大。」")
                remove_answer("需求")
            elseif answer == "供應" then
                add_dialogue("「我時常會留存少許銀蛇毒液，賣給不列顛尼亞的藥劑師賺點微薄利潤。在政府尚未確定這東西的效用有多危險之前，正試圖管制它的買賣呢。」")
                remove_answer("供應")
                add_answer({"效用", "藥劑師"})
            elseif answer == "藥劑師" then
                add_dialogue("「他名叫 Kessler。」")
                remove_answer("藥劑師")
            elseif answer == "Paws" then
                add_dialogue("「我倒覺得自己的買賣利潤頗豐，足夠讓我搬去 Britain 住了，但這兒的物價實在便宜得多。當然，那起竊案讓我有些提心吊膽。」")
                add_dialogue("「你若想多了解這裡的人們，去問問掌管友誼會收容所的那對夫婦吧，他們是 Feridwyn 和 Brita。」")
                remove_answer("Paws")
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_answer("竊案")
                end
            elseif answer == "屠宰場" then
                add_dialogue("「看來你已經聞到這股氣味了。若是如此，我深表歉意。」他露齒一笑，聳了聳肩並攤開雙手。")
                add_dialogue("「我倒覺得這是成功的氣息。你若願意，也可以買些肉回去。」")
                add_answer("買肉")
                remove_answer("屠宰場")
            elseif answer == "買肉" then
                if var_0005 == 7 then
                    add_dialogue("「我這裡賣羊肉、牛肉和火腿。你想買哪一種？」")
                    save_answers()
                    add_answer({"火腿", "牛肉", "羊肉", "再看看"})
                else
                    add_dialogue("「屠宰場現在打烊了。等開門營業時再來吧，屆時我自會賣肉給你。」")
                end
                remove_answer("買肉")
            elseif answer == "再看看" then
                add_dialogue("「或許改天吧。」")
                restore_answers()
            elseif answer == "羊肉" then
                add_dialogue("「每份要價 3 枚金幣。還有興趣嗎？」")
                if ask_yes_no() then
                    add_dialogue("「你要買幾份？」")
                    var_0009 = input_numeric_value(1, 1, 20, 1)
                    var_000A = var_0009 * 3
                    var_000B = remove_party_items(true, 359, 644, 359, var_000A)
                    if var_000B then
                        var_000C = add_party_items(true, 8, 359, 377, var_0009)
                        if var_000C then
                            add_dialogue("「拿去吧。」")
                        else
                            add_dialogue("「你身上沒有空位放這些肉了。」")
                            var_000D = add_party_items(true, 359, 359, 644, var_000A)
                        end
                    else
                        add_dialogue("「你身上的金幣不夠買這東西， " .. var_0006 .. "。或許看看別的吧。」")
                    end
                else
                    add_dialogue("「或許下次吧， " .. var_0006 .. ".\"")
                end
                remove_answer("羊肉")
            elseif answer == "牛肉" then
                add_dialogue("「每份要價 2 枚金幣。還有興趣嗎？」")
                if ask_yes_no() then
                    add_dialogue("「你要買幾份？」")
                    var_000E = input_numeric_value(1, 1, 20, 1)
                    var_000F = var_000E * 2
                    var_0010 = remove_party_items(true, 359, 644, 359, var_000F)
                    if var_0010 then
                        var_0011 = add_party_items(true, 9, 359, 377, var_000E)
                        if var_0011 then
                            add_dialogue("「拿去吧。」")
                        else
                            add_dialogue("「你身上沒有空位放這些肉了。」")
                            var_0012 = add_party_items(true, 359, 359, 644, var_000F)
                        end
                    else
                        add_dialogue("「你身上的金幣不夠買這東西， " .. var_0006 .. "。或許看看別的吧。」")
                    end
                else
                    add_dialogue("「或許下次吧， " .. var_0006 .. ".\"")
                end
                remove_answer("牛肉")
            elseif answer == "火腿" then
                add_dialogue("「每份要價 4 枚金幣。還有興趣嗎？」")
                if ask_yes_no() then
                    add_dialogue("「你要買幾份？」")
                    var_0013 = input_numeric_value(1, 1, 20, 1)
                    var_0014 = var_0013 * 4
                    var_0015 = remove_party_items(true, 359, 644, 359, var_0014)
                    if var_0015 then
                        var_0016 = add_party_items(true, 11, 359, 377, var_0013)
                        if var_0016 then
                            add_dialogue("「拿去吧。」")
                        else
                            add_dialogue("「你身上沒有空位放這些肉了。」")
                            var_0017 = add_party_items(true, 359, 359, 644, var_0014)
                        end
                    else
                        add_dialogue("「你身上的金幣不夠買這東西， " .. var_0006 .. "。或許看看別的吧。」")
                    end
                else
                    add_dialogue("「或許下次吧， " .. var_0006 .. ".\"")
                end
                remove_answer("火腿")
            elseif answer == "毒液" then
                add_dialogue("「真是樁惡劣的罪行，害我蒙受了不小的錢財損失，也讓鄰近的街坊鄰居都開始擔憂自家財物安危。」")
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「若你願意協助調查此事，我定當效犬馬之勞。你可願意？」")
                    var_0018 = ask_yes_no()
                    if var_0018 then
                        add_dialogue("「那我定會全力配合， " .. var_0001 .. "。」他躬身行禮。")
                    else
                        add_dialogue("「那麼，我只盼能透過其他法子揪出真兇了。」")
                    end
                else
                    add_dialogue("「多謝你查明幕後主使究竟是誰。」")
                end
                remove_answer("毒液")
            elseif answer == "竊案" then
                add_dialogue("「你是剛來 Paws 的外地人吧。小心在這鎮上出沒的竊賊！那傢伙偷走了我不少珍貴的銀蛇毒液！」")
                set_flag(FLAG_STOLEN_VENOM, true)
                remove_answer("竊案")
                add_answer("毒液")
            elseif answer == "道歉" then
                add_dialogue("「我為先前對你的無禮致歉， " .. var_0006 .. "。我已明白你是位正直之人，請寬恕我先前的冒犯。」他躬身施禮，卻滿是虛情假意。")
                remove_answer("道歉")
                set_flag(FLAG_MORFIN_APOLOGIZED, true)
            elseif answer == "帳本" then
                add_dialogue("你告訴 Morfin 你看過他的帳本了。「等等， " .. var_0006 .. "！我承認除了藥劑師之外，我確實還將銀蛇毒液賣給別的地方。但我的所作所為，『嚴格來說』並不算違法！」")
                add_answer({"法律", "販售"})
                remove_answer("帳本")
            elseif answer == "販售" then
                add_dialogue("「我的貨源來自 Buccaneer's Den 的幾位老朋友。至於他們是從哪兒弄來的，這誰說得準呢？」")
                remove_answer("販售")
            elseif answer == "法律" then
                add_dialogue("「我跟不列顛尼亞礦業公司簽有公證合約。他們用這種毒液讓石像鬼工時更長。看來石像鬼對銀蛇毒液的副作用更有耐受力。真是可憐的傢伙。」他對自己的玩笑露出惡毒的笑容。")
                remove_answer("法律")
                add_answer("效用")
            elseif answer == "效用" then
                add_dialogue("「這可是人盡皆知的。銀蛇毒液是一種藥材，小劑量服用時，能暫時增強體力、耐力與敏捷，並帶來一陣愉悅感。」")
                add_dialogue("「藥效退去後，服用者會感到精疲力竭。這往往會讓他們忍不住想再次服用。」")
                add_dialogue("「長此以往，便會引發皮膚潰爛的症狀，最終導致血肉腐壞。」")
                add_dialogue("「最後，劑量過大或是日積月累之下，便會致命，畢竟這毒液本就是劇毒。」")
                add_dialogue("「若以我們尚未發現的其他方式使用，它或許確實具有某些療效，但凡是服用此毒液者，都切莫掉以輕心。」")
                remove_answer("效用")
                add_answer("服用者")
            elseif answer == "服用者" or answer == "Tobias 偷了毒液" then
                if get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
                    add_dialogue("「我不太確定偷走毒液的會是 Tobias。我在 Tobias 身上沒見過任何服用毒液的跡象，而我對這症狀可是再熟悉不過了。不過，仔細想想，我倒是注意到 Garritt 最近顯得十分疲憊，時而亢奮異常，時而又病懨懨的。」")
                    -- Re-offer if flag was set by a failed give (stub) but key isn't in inventory.
                    if not get_flag(FLAG_GOT_GARRITT_KEY) or not is_object_in_party_inventory(641) then
                        add_answer("Garritt")
                    end
                    remove_answer("Tobias 偷了毒液")
                else
                    add_dialogue("「我想我在鎮上還沒見過誰顯露出服用毒液的症狀。從現在起我會多加留意，你過段時間再來問吧。」")
                end
                remove_answer("服用者")
            elseif answer == "Garritt" then
                add_dialogue("「或許你該去搜查一下 Garritt 的私人物品！這倒提醒了我——早先我見他在屠宰場附近玩耍，他掉了這把鑰匙。說不定能打開什麼……重要的東西。」")
                -- Exult: add_party_items(1, 641, 224, 6, false); Lua decompiler reversed args.
                var_0019 = add_party_items(false, 6, 224, 641, 1)
                if var_0019 then
                    add_dialogue("「拿去吧。」")
                    set_flag(FLAG_GOT_GARRITT_KEY, true)
                else
                    add_dialogue("「等你兩手騰出空來，我再把這交給你。」")
                    -- Don't leave the topic locked if the give failed.
                    set_flag(FLAG_GOT_GARRITT_KEY, false)
                end
                remove_answer("Garritt")
            elseif answer == "歸還毒液" then
                var_001A = remove_party_items(true, 359, 649, 359, 1)
                if var_001A then
                    add_dialogue("「多謝你揪出竊賊，並把我的蛇毒物歸原主。」")
                    if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                        add_dialogue("「原來 Garritt 就是罪魁禍首啊？仔細想想我也不覺得意外。往後我得把毒液看管得更緊些才行。」")
                    end
                else
                    add_dialogue("「當然，你若已經找回了我的毒液，我還是希望你能歸還給我。」")
                end
                remove_answer("歸還毒液")
            elseif answer == "告辭" then
                add_dialogue("「祝你順心。」")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_MORFIN)
    end
end
