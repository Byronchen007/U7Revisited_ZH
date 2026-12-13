--- Best guess: Manages Carrocio's dialogue, handling his puppet show, strength test, and personal life with Nell, with poetic responses and flag-based secrecy about Nell's pregnancy.
function npc_carrocio_0044(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid ~= 1 then
        if eventid == 0 then
            var_0001 = get_schedule_time() -- part of the day (0-7)
            var_0002 = get_schedule_type(get_npc_name(44))
            var_0008 = random2(4, 1)
            if var_0002 == 7 and (var_0001 == 3 or var_0001 == 4 or var_0001 == 5 or var_0001 == 6) then
                if var_0008 == 1 then
                    var_0009 = "「來看木偶戲喔！」"
                elseif var_0008 == 2 then
                    var_0009 = "「你能敲響大鐘嗎？」"
                elseif var_0008 == 3 then
                    var_0009 = "「下一場戲很快就要開演啦！」"
                elseif var_0008 == 4 then
                    var_0009 = "「來試試你的氣力吧！」"
                end
                bark(44, var_0009)
            else
                utility_npc_random_bark_1070(44)
            end
        end
        add_dialogue("「但願在仁慈的耳畔尋得，一道如溫柔摯友般的心聲。吾在此道別，然請君切記歸返，若欲再賞木偶好戲，或重試氣力幾分。」")
        return
    end

    start_conversation()
    switch_talk_to(44)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_schedule_type(get_npc_name(44))
    var_0003 = is_player_female()
    var_0004 = npc_id_in_party(2)
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(122) then
        add_answer("Nell 懷有身孕")
    end
    if get_flag(137) then
        add_answer("Charles 很生氣")
    end
    if not get_flag(173) then
        add_dialogue("你看見一位打扮華麗浮誇的紳士。他性格十分開朗外向，面帶微笑地向你揮手致意。")
        set_flag(173, true)
    else
        if not var_0003 then
            add_dialogue("「轉瞬之間，一言以蔽之，向您問安，閣下。」")
        else
            add_dialogue("「今日能向您問候，實乃我的榮幸，女士。」")
        end
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「自黎明破曉、朝日初升之時，直至翌晨月落西沉之刻，我皆聽候您的差遣與呼喚，您謙卑的僕人，Carrocio！」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我拉開木偶戲的布幕，由我雙手演繹故事篇章；為博少男少女展顏歡笑，觀賞只需區區一枚金幣。")
            add_dialogue("若想掂量你那經美德之心烈火鍛造的力量，便趁此時敲響這口大鐘，測試你的氣力直至筋骨痠痛吧。」")
            if not var_0003 then
                add_dialogue("「說不定還能藉此打動你的心上人呢！」Carrocio 向你眨了眨眼。")
            end
            add_dialogue("「又或者你渴望成為一國之君？那邊石頭裡正插著一把劍。只要你能將它拔出來，你便是下一位登基的王者！」")
            add_answer({"氣力測試", "看戲", "木偶戲"})
        elseif answer == "木偶戲" then
            add_dialogue("「我兒時的雙眼曾見證父親的辛勞，演繹著皇家般輝煌的木偶好戲。歲月如風吹逝，父親已然離去，昔日稚子亦已長成，徒留遺憾隨行。如今全靠齒輪與機括牽動人偶，再不須假手於人，於是我便獨自一人，讓他的嘉年華樂章永不止息地奏響。」")
            remove_answer("木偶戲")
            add_answer({"齒輪與機括", "遺憾"})
        elseif answer == "氣力測試" then
            if var_0002 ~= 7 then
                add_dialogue("「很遺憾，我今天已經收攤休息了。待我真正開張營業之時，再來這場地測驗你的身手吧。」")
            else
                add_dialogue("「雙手握緊這把木槌，朝著底座狠狠敲下一擊，倘若你臂膀蓄滿神力，便能聽見清脆的鐘聲迴響。若是一槌落下卻鴉雀無聲，那你便知自己氣力不足。然而你若贏得這場氣力測試，便能獲得一隻填充玩具龍作為獎賞。」")
            end
            remove_answer("氣力測試")
        elseif answer == "齒輪與機括" then
            add_dialogue("「我唯恐這門以人心驅動的祖傳技藝就此斷絕，然而血肉骨骸終會老去，唯獨機械不會，人也無法像替換零件般輕易更替。我只能竭盡所能地支撐下去，以一具機器來接替父親的位置，在暗處操縱著懸絲木偶，苦苦試圖為它們注入一縷靈魂。」")
            remove_answer("齒輪與機括")
        elseif answer == "遺憾" then
            add_dialogue("「台前一張張緊挨的臉龐，在轉瞬即逝的歡樂片刻裡，從卑微低賤的乞丐，到高居王座的君主，人人都各安其位，卻也催促著我去追尋屬於我的那個人——那位能與我共度此生、撫慰這顆孤寂等待之心的女子。」")
            remove_answer("遺憾")
            add_answer({"女子", "王座上的君主", "卑微乞丐"})
        elseif answer == "卑微乞丐" then
            add_dialogue("「有個叫 Snaz 的乞丐總愛來看我的戲，專偷我最拿手的笑話拿去兜售，真是我的死對頭。」")
            remove_answer("卑微乞丐")
        elseif answer == "王座上的君主" then
            add_dialogue("「你的無知真讓我捏了把冷汗，你肯定聽說過英明的不列顛王吧。」")
            remove_answer("王座上的君主")
        elseif answer == "女子" then
            add_dialogue("「喚醒我心中田園詩篇的那個人，此刻彷彿依然近在眼前。世上沒有任何吟遊詩人能夠描繪或道盡，我那美麗的 Nell 究竟有多麼溫柔。」")
            remove_answer("女子")
            add_answer("Nell")
        elseif answer == "Nell" then
            add_dialogue("「世人皆言愛情是熾熱的天使，乘著純潔救贖的絲絨雙翼而來；然而我這顆木偶般的心卻沉重如鐵砧，只因她投來的目光令人既狂喜又戰慄。我受我的天使 Nell 親手施膏受洗，卑微的怯懦已被激情之刃斬斷；我從此受命成為她的摯愛，或許這正是命運早已註定的良緣美眷。」")
            remove_answer("Nell")
            add_answer({"婚姻", "狂喜戰慄"})
        elseif answer == "狂喜戰慄" then
            add_dialogue("Carrocio 看起來彷彿沉浸在往事的回憶之中。過了片刻，他才回過神來。")
            add_dialogue("「若再多言此事便有失紳士風度了，請原諒我敞開心扉時的坦率直言。」")
            add_dialogue("他顯得有些尷尬，大聲清了好幾次喉嚨。")
            remove_answer("狂喜戰慄")
        elseif answer == "婚姻" then
            add_dialogue("「我積攢的金幣如急箭般射向圓滿的未來，只盼著珠寶匠售出婚戒的那一天；只因我這顆堅定的心並非木石雕成，而她此刻卻仍在宮中服侍君王的寢宮。」")
            remove_answer("婚姻")
            if get_flag(122) then
                add_answer("Nell 懷有身孕")
            end
        elseif answer == "Nell 懷有身孕" then
            add_dialogue("Carrocio 震驚地望著你，隨即跪倒在你面前。「我懇求你， " .. var_0000 .. "，請務必守口如瓶，我的 Nell 從未傷害過任何人；若是讓這樁秘密在鎮上長舌婦的嘴裡傳開，將會嚴重毀損她的名聲，也會徹底斷送我的生計，更會將我們共度幸福人生的希望扼殺殆盡。」他雙眼直視著你，苦苦哀求道：「我只能將全部的希望與信任都託付於你。我一時情迷所種下的果實，千萬別再向任何人提起——你絕不能告訴任何一個靈魂！」")
            if not get_flag(137) then
                add_dialogue("他望著你，等待著你的回應。你願意替他保守這個秘密嗎？")
                var_0005 = ask_yes_no()
                if var_0005 then
                    add_dialogue("「你行事光明磊落，我知道你絕不會洩漏出去。至於尊嚴上的汙點我並不在意，我心中唯一的牽掛只有 Nell 而已。」")
                else
                    add_dialogue("「請你務必三思再三思，你實在太不近人情了。若是被 Nell 的兄長知道這件事，他一定會殺了我；我可不願看見 Nell 還沒機會成為新娘，就先成了寡婦。」")
                end
            end
            remove_answer("Nell 懷有身孕")
        elseif answer == "Charles 很生氣" then
            add_dialogue("「雖然你不顧一切地說了實話，我還是感激你的坦白，但你又何必將自己捲入我們兩人的私事之中？看在 Nell 的份上，我絕不忍心傷害她的兄長；我會親自向他表明我的心意，證明我唯愛 Nell 一人，別無他念。現在請離開吧，我必須利用這段時間好好準備。」")
            return
        elseif answer == "看戲" then
            if var_0002 ~= 7 then
                add_dialogue("「很遺憾，我今天已經收攤休息了。請在破曉時分再來這場地吧，那時這些木偶也真正地醒來準備好登場了。」")
            else
                add_dialogue("「看那愚蠢的傲慢與愛情、殘暴與罪愆，盡在 Carrocio 那方寸大小的活動木偶世界；足以令你屏息、落淚或展顏。凡想一飽眼福者，此刻請聽我呼喚——因為木偶好戲，即將開演！」")
                var_0006 = find_nearby_avatar(503)
                halt_scheduled(var_0006[1])
                var_0007 = delayed_execute_usecode_array(15, 503, 7765, var_0006[1])
            end
            remove_answer("看戲")
            return
        elseif answer == "告辭" then
            break
        end
    end
    return
end