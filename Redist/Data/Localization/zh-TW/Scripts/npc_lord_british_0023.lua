--- Best guess: Handles dialogue with Lord British, discussing Britannia's state, magic issues, the Trinsic murder, and quests involving the Isle of Fire, Rudyom, and Weston, with healing and equipment offers.
-- Lord British and the Avatar face each other; the Avatar kneels and Lord
-- British's script is called back with eventid 2 to finish the knighting.
local function lord_british_knighting_animation(objectref)
    local facing = utility_direction_to_target_1069(objectref)
    local opposite = (facing + 4) % 8
    execute_usecode_array(objectref, {1047, 8021, 11, 7975, 2, 7975, 3, 7975, 1047, 8021, 3, 7975, 2, 7975, 1, 8487, opposite, 7769})
    execute_usecode_array(get_npc_name(356), {8033, 1, 17447, 8044, 6, 17447, 8045, 1, 17447, 8044, 1, 8487, facing, 7769})
end

function npc_lord_british_0023(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011

    var_0000 = false
    start_conversation()
    -- Flag 30 is set by Armageddon. The normal greeting never runs.
    if get_flag(30) and (eventid == 1 or eventid == 2) then
        switch_talk_to(23)
        add_dialogue("「愚蠢！！究竟是什麼鬼迷心竅，讓你施放那該死的末日浩劫法術？我就知道這很危險！你也早就知道這很危險！！現在看看我們這副德行！整顆星球上只剩下我們兩個！不列顛尼亞毀了！你算什麼聖者！？！如今月之門全都失效，我們倆都得被迫在這片遭天譴的荒原上度過永恆了！")
        add_dialogue("「當然，這或許也能算作解決我們所有難題的絕妙辦法。畢竟，現在就連那位所謂的守護者也不會想要這片不列顛尼亞了！」")
        return
    end
    if eventid == 1 then
        -- Flag 780: the remains of Exodus are destroyed (Forge of Virtue).
        -- Lord British knights the Avatar once; flag 781 is set when the
        -- kneel animation calls back with eventid 2.
        if get_flag(780) then
            if not get_flag(781) then
                switch_talk_to(23)
                add_dialogue("「我感受到了 Exodus 殘骸從這個世界消逝的氣息。這卸下了我肩上的重擔。因此，聖者，我不能讓這份功績得不到回報。請跪下吧，我的朋友。」當你遵從他的指示時，不列顛王伸出了雙手。")
                lord_british_knighting_animation(objectref)
                return
            end
        elseif not get_flag(766) then
            add_answer("震動")
        end
        var_0001 = get_player_name()
        var_0002 = get_party_members()
        var_0003 = npc_id_in_party(1) --- Guess: Checks player status
        var_0004 = npc_id_in_party(4) --- Guess: Checks player status
        var_0005 = npc_id_in_party(3) --- Guess: Checks player status
        switch_talk_to(23)
        var_0006 = false
        var_0007 = false
        var_0008 = false
        add_answer({"友誼會", "告辭", "職業", "姓名"})
        if not get_flag(221) then
            add_answer("月之寶珠")
        end
        if get_flag(205) and not get_flag(204) then
            add_answer("Weston")
        end
        if get_flag(211) then
            add_answer("治療")
        end
        if get_flag(295) then
            add_answer("守護者")
        end
        if get_flag(212) then
            remove_answer("守護者")
        end
        if not get_flag(152) then
            add_dialogue("你見到了你的老友不列顛王，他看起來比你上次見面時蒼老了些。一見到你，他的雙眼便閃爍著欣喜的光芒。")
            add_dialogue("「歡迎你，我的朋友，」他擁抱著你說道。「請告訴我，是什麼風把你吹來不列顛尼亞的？或者更確切地說，是什麼把你『帶』到這裡來的？」")
            set_flag(152, true)
            add_answer({"月之寶珠", "紅色月之門"})
        else
            add_dialogue("「是的， " .. var_0001 .. "？」不列顛王問道。")
        end
        while true do
            coroutine.yield()
            var_0009 = get_answer()
            if var_0009 == "姓名" then
                add_dialogue("不列顛王大笑道。「什麼，你在開玩笑嗎，聖者？難道你認不出你的老朋友了？」")
                remove_answer("姓名")
            elseif var_0009 == "職業" then
                add_dialogue("不列顛王翻了個白眼。「我們非得走這套繁文縟節不可嗎？」他搖著頭笑道。")
                add_dialogue("「好吧。如你所知，我乃不列顛尼亞的君主，統治此地已有一段時日。儘管我與你來自同一片故土，但我已選擇在此度過餘生。」")
                add_answer({"故鄉", "不列顛尼亞"})
            elseif var_0009 == "故鄉" then
                add_dialogue("「我知道距離我上次造訪我們的地球已經過了許多年，但你一定還記得我們倆來自同一個時代與地方吧？而且身為同鄉手足，你也該記住，只要你需要援助，隨時都可以向我開口。」")
                remove_answer("故鄉")
                add_answer("援助")
            elseif var_0009 == "援助" then
                add_dialogue("「別忘了，聖者，我有為你治療的力量。這似乎是少數在我身上依然奏效的魔法。此外，我應該也能提供你一些裝備和一本法術書。」")
                add_answer({"法術書", "裝備"})
                if not get_flag(211) then
                    add_answer("治療")
                end
                set_flag(211, true)
                remove_answer("援助")
            elseif var_0009 == "不列顛尼亞" then
                add_dialogue("「國土的繁榮程度可說是前所未有。你可知道，按不列顛尼亞的曆法，你已經離開兩百年了嗎？」不列顛王朝你搖了搖手指。")
                add_dialogue("我確信你的朋友們都對你的缺席感到惋惜。真遺憾你離開了這麼久！不過……能見到你我實在太高興了。不列顛尼亞如今繁榮富足。四處看看吧。去探索這座重新整修過的城堡，到各地遊歷一番。和平已遍布國土的每個角落。")
                add_dialogue("是的，不列顛尼亞從未如此美好。嗯，幾乎沒有比現在更好的時候了。")
                remove_answer("不列顛尼亞")
                add_answer({"幾乎沒有", "城堡", "朋友"})
                if not get_flag(102) then
                    add_answer("魔法")
                end
            elseif var_0009 == "幾乎沒有" then
                add_dialogue("「嗯，『物質層面』確實一切安好。真正令我擔憂的，是『人民』。」")
                add_dialogue("不列顛尼亞有些不對勁，但我說不上來是哪裡出了問題。彷彿有股陰霾籠罩在不列顛尼亞人民的頭頂。他們並不快樂，從他們的眼神中就能看出來。由於和平持續了太久，如今已沒有什麼能凝聚眾人的力量。")
                add_dialogue("或許你能查明究竟發生了什麼事。我懇請你走入民間，觀察他們的日常勞作，與他們交談、共事、一同用餐。也許他們正需要像聖者這樣的人，來關心他們的生活。")
                remove_answer("幾乎沒有")
            elseif var_0009 == "紅色月之門" then
                add_dialogue("你向他講述了一道紅色月之門如何出現在你家後方，並神秘地將你傳送至 Trinsic 的經過。")
                add_dialogue("當你訴說時，不列顛王的眉頭深鎖。最後他說道：「我並沒有派遣那道紅色月之門去接你。必定是有什麼人或事物啟動了那座月之門。這實在非常奇怪，因為我們最近正為月之門的問題感到頭痛。事實上，整個魔法領域都出了些麻煩！」")
                remove_answer("紅色月之門")
                if not var_0007 then
                    add_answer("月之門")
                end
                if not var_0008 then
                    add_answer("魔法")
                end
            elseif var_0009 == "月之寶珠" then
                add_dialogue("「自從魔法出現異常以來，我的寶珠就失效了。事實上，已經有好長一段時間沒有任何月之門能穩定運作了！」")
                add_dialogue("「你有帶來你的月之寶珠嗎？」")
                if select_option() then
                    add_dialogue("「真的嗎？在哪裡呢？你身上並沒有帶著它啊！ " .. var_0001 .. "\"")
                else
                    add_dialogue("「我明白了。 " .. var_0001 .. "\"")
                end
                add_dialogue("「唔……那你可能會受困在不列顛尼亞。來，何不試試我的？我先借給你用。也許它在你手中能發揮作用。不過務必小心，月之門現在已經變得相當危險了。」")
                var_0009 = add_party_items(1, 785, -359, -359, false) -- one Orb of the Moons (shape 785), any quality and frame
                if var_0009 then
                    add_dialogue("不列顛王將他的月之寶珠遞給了你。")
                    set_flag(221, true)
                else
                    add_dialogue("「你的雙手拿太滿了，接不下這顆寶珠！」")
                end
                remove_answer("月之寶珠")
                if not var_0007 then
                    add_answer("月之門")
                end
                if not var_0008 then
                    add_answer("魔法")
                end
            elseif var_0009 == "城堡" then
                add_dialogue("「是的，自從你上次造訪之後，這裡便重新裝潢過了。建築師與工匠們的手藝真是出色。」")
                add_dialogue("這位統治者朝你傾過身來，臉上露出一絲苦笑。")
                add_dialogue("整座城堡唯一美中不足的，就是那該死的育兒室！")
                remove_answer("城堡")
                add_answer("育兒室")
            elseif var_0009 == "育兒室" then
                add_dialogue("「我才不會靠近那種地方！國王與髒尿布可扯不上關係。自從幾名親信陸續成家後，大議會便說服我設置了那間育兒室。雖然那或許確有必要，但我還是會當作它不存在！」")
                remove_answer("育兒室")
            elseif var_0009 == "Trinsic" then
                add_dialogue("「我已經許多年沒去過南邊那裡了。那裡發生了什麼事嗎？」")
                remove_answer("Trinsic")
                save_answers()
                add_answer({"沒什麼大事", "一起謀殺案"})
            elseif var_0009 == "沒什麼大事" then
                add_dialogue("「確實如此。這麼看來，自從我上次去過之後， Trinsic 似乎沒有太大變化。」他的眼中閃過一絲笑意。")
                restore_answers()
                remove_answer("沒什麼大事")
            elseif var_0009 == "一起謀殺案" then
                add_dialogue("「謀殺案？發生在 Trinsic？」這位統治者神色凝重。")
                add_dialogue("我對此事一無所知。你正在調查這起案件嗎？")
                var_000A = select_option()
                if var_000A then
                    add_dialogue("「很好。你能如此關心我的子民，令我深感欣慰。」")
                else
                    add_dialogue("「啊，不過你或許該去查一查！」")
                end
                add_dialogue("國王停頓了片刻。「經你這麼一提，過去幾個月裡我也接獲過其他類似謀殺案的報告。事實上，三、四年前就在這裡—— Britain 城內，也曾發生過一起。屍體以某種儀式性的手法遭到殘害。顯然有個發狂的兇手正逍遙法外。不過我毫不懷疑，像你這樣的聖者一定能揪出他！」")
                remove_answer("一起謀殺案")
                restore_answers()
                add_answer({"兇手", "儀式性手法"})
            elseif var_0009 == "儀式性手法" then
                add_dialogue("「具體細節我記不太清了。你應該去問問鎮長 Patterson，他或許記得更清楚。」")
                remove_answer("儀式性手法")
                set_flag(209, true)
            elseif var_0009 == "兇手" then
                add_dialogue("「這當然只是我個人的推測。但目前我們掌握的線索也僅止於此。除非你已經查出了什麼有用的情報？」")
                remove_answer("兇手")
                if get_flag(67) then
                    add_answer("Hook")
                end
                if get_flag(64) then
                    add_answer("Crown Jewel")
                end
            elseif var_0009 == "友誼會" then
                add_dialogue("「他們是一群極其得力且富有作為的公民團體。你務必前往位於 Britain 的友誼會總部，與 Batlin 談談。友誼會在不列顛尼亞各地行善無數，包括救濟貧民、教育並協助需要幫助的人，並致力於宣揚善意與和平。」")
                remove_answer("友誼會")
                add_answer({"總部", "Batlin"})
            elseif var_0009 == "總部" then
                add_dialogue("「是的，離城堡不遠，就在西南方，劇院的正南邊。」")
                remove_answer("總部")
            elseif var_0009 == "Batlin" then
                add_dialogue("「他是一名德魯伊，大約在二十年前創立了友誼會。他極具智慧，也是個溫暖而溫和的人。」")
                remove_answer("Batlin")
            elseif var_0009 == "Hook" then
                add_dialogue("「一個裝著鐵鉤的男子？」國王摩挲著下巴。")
                add_dialogue("不，我不記得曾見過任何裝著鐵鉤的人。")
                remove_answer("Hook")
            elseif var_0009 == "Crown Jewel" then
                add_dialogue("「恐怕我無法掌握進出我國港口的每一艘船隻。如果你還沒問過的話，應該去向造船師 Clint 打聽一下。」")
                remove_answer("Crown Jewel")
            elseif var_0009 == "朋友" then
                add_dialogue("「你指的當然是 Iolo、Shamino 和 Dupre 了。」")
                remove_answer("朋友")
                add_answer({"Dupre", "Shamino", "Iolo"})
            elseif var_0009 == "Iolo" then
                add_dialogue("「這幾年來我很少見到我們這位老朋友。據我所知，他大部分時間都待在 Trinsic。」")
                if var_0003 then
                    add_dialogue("「你好啊，Iolo！近來可好？」")
                    second_speaker(1, 0, "「臣一切安好，陛下！見到您真是太好了！」")
                end
                remove_answer("Iolo")
                add_answer("Trinsic")
            elseif var_0009 == "Shamino" then
                add_dialogue("「那小子不常來走動，不過據我所知，他近來大多待在 Britain！」")
                if var_0005 then
                    add_dialogue("「Shamino，你對自己這陣子的行蹤有什麼要說的嗎？」")
                    second_speaker(3, 0, "「請恕罪，大人，」Shamino 說道。")
                    add_dialogue("「我聽說有個女人是怎麼回事？還是個女演員？嗯？」")
                    second_speaker(3, 0, "Shamino 紅了臉，不安地挪動著雙腳。")
                    add_dialogue("「我就猜是這樣！」這位統治者大笑道。")
                end
                remove_answer("Shamino")
            elseif var_0009 == "Dupre" then
                add_dialogue("「自從我冊封他為騎士以來，就再也沒見過他人影了。真是典型——我才剛給了他一份恩典，他就消失得無影無蹤！我聽說他可能在 Jhelom。」")
                if var_0004 then
                    add_dialogue("「Dupre 爵士，你究竟跑到哪裡去了？」")
                    second_speaker(4, 0, "「喔，到處闖蕩罷了，大人，」這名戰士回答道。")
                    add_dialogue("「我在不列顛尼亞並沒有多少來自故鄉的朋友。你一定要更常來拜訪才行！尤其是你現在已是騎士了！」")
                    second_speaker(4, 0, "「遵命，大人，」Dupre 躬身行禮道。")
                end
                remove_answer("Dupre")
                add_answer("Jhelom")
            elseif var_0009 == "Jhelom" then
                add_dialogue("「據各方的說法，那是個相當尚武好鬥的地方。我已經有好一陣子沒去那裡拜訪了。」")
                remove_answer("Jhelom")
            elseif var_0009 == "魔法" then
                add_dialogue("「事情不太對勁。魔法已經失效很長一段時間了。我甚至連用魔法變出食物都很困難！這必定與魔法乙太出了什麼問題有關。」")
                add_dialogue("加上月之門的異狀和 Nystul 的情況，有人說魔法正在消亡。我開始懷疑他們說的也許是真的！")
                add_dialogue("不列顛王端詳了你片刻。")
                add_dialogue("「也許魔法在你身上能施展得更順利。你來到不列顛尼亞還不算久，影響魔法的異變或許尚未波及到你身上。請試試看吧。有一本法術書就和你的其他裝備存放在一起。」")
                set_flag(102, true)
                remove_answer("魔法")
                add_answer({"裝備", "法術書", "Nystul"})
                var_0008 = true
                if not var_0007 then
                    add_answer("月之門")
                end
            elseif var_0009 == "Nystul" then
                if not get_flag(3) then
                    if not get_flag(153) then
                        add_dialogue("「呃……試著去跟他說說話吧。」")
                    else
                        add_dialogue("國王壓低了聲音。")
                        add_dialogue("他表現得很古怪，不是嗎？他的心智似乎出了點狀況。他看起來再也無法專注於施展魔法了。")
                    end
                else
                    add_dialogue("「他已經開始表現得正常多了。」")
                end
                remove_answer("Nystul")
            elseif var_0009 == "月之門" then
                add_dialogue("「月之門無法正常運作了！我們已經不能像過去那樣使用它們。它們不僅失靈，甚至還十分危險！我的一位心腹賢者曾借用我的月之寶珠前往謙卑神殿，結果一踏入月之門，他的軀體便當場粉碎！要是 Cove 的那位法師沒有發瘋就好了！」")
                remove_answer("月之門")
                add_answer({"Cove", "瘋法師"})
                var_0007 = true
            elseif var_0009 == "瘋法師" then
                add_dialogue("這位統治者身體前傾，壓低音量說道。")
                add_dialogue("在 Cove 有位名叫 Rudyom 的瘋法師。你還記得他嗎？Rudyom 一直在研究一種名為『黑石』的魔法物質。在他發瘋之前，他曾宣稱這種礦石能夠解決月之門的問題。我建議你前往 Cove 尋找他，試著查明他當時究竟在用這種黑石材料做些什麼。那或許是我們唯一的希望。")
                set_flag(101, true)
                utility_set_party_quest_prop8_1041(20) --- Guess: Adds item or triggers quest
                remove_answer("瘋法師")
                add_answer("Rudyom")
            elseif var_0009 == "Rudyom" then
                add_dialogue("「他曾是一位才華洋溢且備受敬重的法師。但這幾年不知怎麼了，他似乎變得完全糊塗失智。」")
                if get_flag(153) then
                    add_dialogue("突然間，有件事喚醒了不列顛王的記憶。「不知 Rudyom 的遭遇與 Nystul 身上發生的事之間，是否有所關聯！」")
                end
                remove_answer("Rudyom")
            elseif var_0009 == "Cove" then
                add_dialogue("「你一定還記得 Cove 吧。那是位於 Britain 東方一座十分宜人的城鎮，相當令人放鬆。」")
                remove_answer("Cove")
            elseif var_0009 == "守護者" then
                add_dialogue("「我沒聽說過什麼『守護者』。你確定他真的存在嗎？你應該再深入調查一番。」")
                set_flag(212, true)
                remove_answer("守護者")
            elseif var_0009 == "法術書" then
                add_dialogue("「是的，我把一本法術書和其他裝備一起存放在裡面了。」")
                remove_answer("法術書")
            elseif var_0009 == "裝備" then
                add_dialogue("「我的任何裝備你都可以儘管取用。我把它們存放在城堡內一間上鎖的儲藏室裡。鑰匙就在我的書房中。」")
                remove_answer("裝備")
                add_answer({"書房", "儲藏室"})
            elseif var_0009 == "儲藏室" then
                add_dialogue("「我相信你一定找得到的。」")
                add_dialogue("這位統治者狡黠地一笑。「就當作是一場小遊戲吧！」")
                remove_answer("儲藏室")
            elseif var_0009 == "書房" then
                add_dialogue("「就在城堡的西端。」")
                remove_answer("書房")
            elseif var_0009 == "治療" then
                utility_free_healer_services_0948(0, 0, 0) --- Guess: Heals player
                var_0006 = true
            elseif var_0009 == "Weston" then
                add_dialogue("不列顛王聆聽了你講述關於 Weston 的經過，神色顯得有些憂慮。")
                add_dialogue("我不記得有過這樁案子。讓我查查看……唔……")
                add_dialogue("只因從皇家果園偷了一顆蘋果就被關進大牢……真是荒謬！定是有人越權濫用我的名義。你可以視同此人已獲赦免。我將立刻著手調查他遭到逮捕的來龍去脈，以及那個名叫 Figg 的傢伙。多謝你了，聖者。")
                set_flag(204, true)
                utility_set_party_quest_prop8_1041(20) --- Guess: Adds item or triggers quest
                remove_npc(69) --- Guess: Triggers quest event
                remove_answer("Weston")
            elseif var_0009 == "震動" then
                add_dialogue("不列顛王神情嚴肅地看著你：「一座島嶼的升起撼動了不列顛尼亞的根基。這場變故絕非偶然的天災，而是出於巫術的圖謀。」")
                add_answer("島嶼")
                remove_answer("震動")
            elseif var_0009 == "島嶼" then
                add_dialogue("「是的， " .. var_0001 .. "。當這座島嶼從海中升起時，我感受到乙太中傳來一陣劇烈的波動。那座島嶼正是你當年擊敗地獄孽種 Exodus 的火焰之島。」")
                add_answer({"Exodus", "火焰之島"})
                remove_answer("島嶼")
            elseif var_0009 == "火焰之島" then
                add_dialogue("\"" .. var_0001 .. "，你應當知曉，當初我建立美德神殿時，也曾在這座島上設立了三座偉大的神殿，分別獻給真理、仁愛與勇氣的原則。」")
                add_dialogue("它們就位於火焰城堡的高牆之內。過去我從未向你提及此事，因為當火焰之島神秘沉入海底時，我以為它們早已永遠失落了。")
                add_dialogue("這些神殿專為聖者而設，因此必須持有護符方能使用。")
                add_dialogue("護符受到試煉的守護，若你欲求神殿的指引，以你的能耐定能順利通過。")
                utility_ship_0949() --- Guess: Activates access to shrines
                remove_answer("火焰之島")
            elseif var_0009 == "Exodus" then
                add_dialogue("「你與那個結合了機械與靈魂的詭異存在之間的一戰，如今已成為傳說。若你要前往那座島嶼，務必萬分小心，因為那存在的殘骸至今仍留在火焰城堡的某間密室裡。」")
                remove_answer("Exodus")
            elseif var_0009 == "告辭" then
                break
            end
        end
        add_dialogue("「再見了， " .. var_0001 .. "。務必早日回來。」")
    elseif eventid == 2 then
        if get_flag(30) then
            abort()
        end
        if not get_flag(781) then
            set_flag(781, true)
            -- Knighting: sparkle on the Avatar, then strength and health to at least 60.
            var_000F = get_object_position(get_npc_name(356))
            sprite_effect(-1, 0, 0, 0, var_000F[3] - 1, var_000F[1] - 1, 7)
            play_sound_effect(67)
            var_0010 = { get_npc_property(356, 0), get_npc_property(356, 3) }
            if var_0010[1] < 60 then
                set_npc_property(356, 0, 60)
            end
            if var_0010[2] < 60 then
                set_npc_property(356, 3, 60)
            end
        else
            switch_talk_to(23)
            var_0001 = get_player_name()
            add_dialogue("「我向你致賀並感謝你， " .. var_0001 .. "。你的豐功偉業始終為人所傳頌。」")
            abort()
        end
    else
        utility_npc_random_bark_1070(23) --- Guess: Triggers a game event
    end
end