--- Best guess: Handles dialogue with Shamino in Britain, discussing his life, companions, and the pocketwatch, with options to join or leave.
function npc_shamino_0003(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 1 then
        switch_talk_to(3)
        var_0000 = is_player_female()
        var_0001 = get_party_members()
        var_0002 = get_npc_name(3) --- Guess: Retrieves object reference from ID
        var_0003 = get_player_name()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(748) then
            add_answer("Amber")
        end
        if get_flag(749) then
            add_answer("安頓下來")
        end
        if npc_id_in_party(3) then
            add_answer("離隊")
        end
        if not npc_id_in_party(3) then
            add_answer("入隊")
        end
        if not get_flag(22) then
            add_dialogue("你的老朋友 Shamino 就站在你面前，你不禁感嘆他竟然也終於步入了人們所謂的『中年』時期。")
            set_flag(22, true)
        else
            add_dialogue("「怎麼了， " .. var_0003 .. "？」Shamino 問道。")
        end
        while true do
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("你的朋友看著你，彷彿你失了心智似的。「我是 Shamino。聽清楚了，是 Sha-mi-no。」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「我巴不得能和你一起去冒險！我已經厭倦了在 Britain 閒晃。我們還有好多大事可以去做呢！對了，你這段時間到底去哪裡了？」")
                if not get_flag(213) then
                    add_dialogue("「不過還是快告訴我，是什麼風把你吹來的吧！」")
                    add_answer("Trinsic 謀殺案")
                end
                add_answer({"大展身手", "Britain"})
            elseif var_0004 == "大展身手" then
                add_dialogue("「嗯，不知道你是否已經察覺，我們現在整個魔法體系以及月之門都出了很多狀況。」")
                remove_answer("大展身手")
                add_answer({"月之門", "魔法"})
            elseif var_0004 == "Britain" then
                add_dialogue("「沒錯，我最近一直待在 Britain 想辦法找點差事做。你也知道，冒險的機會實在太少見了，人總得找些『其他』消遣才行。對了，這讓我想起來……你的懷錶在我這兒。」")
                remove_answer("Britain")
                add_answer({"懷錶", "消遣"})
            elseif var_0004 == "懷錶" then
                if not get_flag(217) then
                    add_dialogue("「你上次造訪不列顛尼亞時把它遺落了。拿去吧。」")
                    var_0004 = add_party_items(false, 359, 359, 159, 1) --- Guess: Adds item to inventory
                    if var_0004 then
                        add_dialogue("Shamino 把懷錶遞給了你。")
                        set_flag(217, true)
                    else
                        add_dialogue("「哎呀，你的東西太多，拿不下了。等會兒再向我要吧。」")
                    end
                else
                    add_dialogue("「我已經把懷錶還給你了， " .. var_0003 .. "。希望你沒有又把它弄丟了吧！」")
                end
                remove_answer("懷錶")
            elseif var_0004 == "消遣" then
                add_dialogue("「還不就老樣子。我不太常見到我們的老朋友，不列顛王也很少派工作給我。我當然也沒有時間去尋花問柳或酗酒——我已經成熟了不少。」")
                remove_answer("消遣")
                var_0005 = npc_id_in_party(1) --- Guess: Checks player status
                if var_0005 then
                    second_speaker(1, 0, "「咳咳，我好像聽說過某位女演員的事，不是嗎？」")
                    add_dialogue("「你究竟知道些什麼？」")
                    second_speaker(1, 0, "\"" .. var_0003 .. "，去問問他關於『Amber』的事吧。」")
                    add_dialogue("「你真是個卑鄙小人，Iolo。」")
                    add_answer({"不列顛王", "朋友", "Amber"})
                end
            elseif var_0004 == "不列顛王" then
                if not get_flag(152) then
                    add_dialogue("「我建議你立刻動身去見他！」")
                    abort()
                else
                    add_dialogue("「真慶幸我看起來沒有像『他』那樣顯老！」")
                end
                remove_answer("不列顛王")
            elseif var_0004 == "朋友" then
                add_dialogue("「我想你指的是 Iolo 和 Dupre 吧？」")
                remove_answer("朋友")
                add_answer({"Dupre", "Iolo"})
            elseif var_0004 == "Iolo" then
                var_0006 = npc_id_in_party(1) --- Guess: Checks player status
                if var_0006 then
                    add_dialogue("「你是指那個簡直丟盡弓箭手臉面的傢伙嗎？」")
                    second_speaker(1, 0, "「說話放尊重點，無賴！」")
                    add_dialogue("「對，那就是 Iolo！」")
                else
                    add_dialogue("「他肯定就在這附近某處。你上次把他留在哪裡了？」")
                end
                remove_answer("Iolo")
            elseif var_0004 == "Dupre" then
                var_0006 = npc_id_in_party(4) --- Guess: Checks player status
                if var_0006 then
                    add_dialogue("「你是指那個無藥可救的好色之徒兼酒鬼嗎？」")
                    second_speaker(4, 0, "「別忘了我光用一隻大拇指就能把你的臉捏扁，就像捏棉花糖一樣。」")
                    add_dialogue("「對，那就是 Dupre！」")
                    second_speaker(4, 0, "「對你來說，得稱呼 Dupre『爵士』！」")
                    add_dialogue("「Dupuke 爵士？你剛才是不是說 Dupuke 爵士？」")
                    second_speaker(4, 0, "「是 Du-pre 才對！」")
                    add_dialogue("「真是失敬了，Dupuke 爵士！」")
                    second_speaker(4, 0, "「這種鬼話我再也聽不下去了。」")
                else
                    if not get_flag(23) then
                        add_dialogue("「我想他現在人在 Jhelom。」")
                    else
                        add_dialogue("「他一定就在附近什麼地方！」")
                    end
                end
                remove_answer("Dupre")
            elseif var_0004 == "入隊" then
                local party = get_party_members()
                local party_size = (type(party) == "table") and #party or 0
                if party_size < 8 then
                    add_dialogue("Shamino 露出了鬆一口氣的表情。「你這樣問真是『太』好了。」他收拾好行囊，準備跟隨你出發。")
                    add_to_party(3) --- Guess: Removes object from game
                    add_answer("離隊")
                    remove_answer("入隊")
                else
                    add_dialogue("「嗯……我不喜歡人多吵雜的隊伍。等你們人數少一點的時候我再加入吧。」")
                end
            elseif var_0004 == "離隊" then
                add_dialogue("「嗯……你是只要我在這裡等候，還是要我直接回家去？」")
                save_answers()
                var_000B = ask_answer({"回家", "在這裡等候"})
                if var_000B == "在這裡等候" then
                    add_dialogue("「好吧。我就在這兒等著你歸來。」")
                    remove_from_party(3) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(3, 15) --- Guess: Sets a generic object property
                    abort()
                else
                    add_dialogue("「我實在很不情願，但既然你堅持的話。」Shamino 勉為其難地收拾起隨身物品。")
                    remove_from_party(3) --- Guess: Sets object state (e.g., active/inactive)
                    set_schedule_type(3, 11) --- Guess: Sets a generic object property
                    abort()
                end
            elseif var_0004 == "Trinsic 謀殺案" then
                add_dialogue("Shamino 聆聽著你訴說整件事的經過。「我很榮幸能加入你的行列，協助你調查這樁案件。」")
                set_flag(213, true)
                remove_answer("Trinsic 謀殺案")
            elseif var_0004 == "月之門" then
                if not get_flag(4) then
                    add_dialogue("「月之門無法正常運作這件事，也讓我百思不得其解。」")
                else
                    add_dialogue("「你因此受困在這裡，真是太遺憾了。」")
                end
                remove_answer("月之門")
            elseif var_0004 == "魔法" then
                if not get_flag(3) then
                    if not get_flag(108) then
                        add_dialogue("「全不列顛尼亞的魔法似乎都受到了干擾。話說回來，你還記得大森林裡的 Nicodemus 嗎？他變得瘋瘋癲癲、舉止荒誕極了。也許我們該去探望他一下。」")
                        set_flag(108, true)
                    else
                        add_dialogue("「現在魔法施展起來很不對勁。我也搞不懂究竟是怎麼回事。」")
                    end
                else
                    add_dialogue("「現在魔法應該能運作得非常順暢了， " .. var_0003 .. ".\"")
                end
                remove_answer("魔法")
            elseif var_0004 == "Amber" then
                add_dialogue("當你提起她的名字時，你看到 Shamino 的雙眼閃爍著光芒。顯然他已深陷愛河。~~「她是我認識的一位女演員。」")
                remove_answer("Amber")
                set_flag(107, true)
            elseif var_0004 == "安頓下來" then
                add_dialogue("「那個女人！她就是不明白，我必須去冒險啊！我現在還不能安頓下來。『至少目前』還不行！也許過陣子吧。」~~Shamino 顯得有些苦惱。「我已經長大成熟了。至少有一點吧。」")
                remove_answer("安頓下來")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("Shamino 微微鞠了一躬。")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(3) --- Guess: Triggers a game event
    end
end