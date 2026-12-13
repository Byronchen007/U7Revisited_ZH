-- Event 0 + chair 873: one bark per contiguous visit (within 1 tile), not once per save.
local famished_chair_visit = {}

--- Best guess: Manages Erethian's dialogue on the Island of Fire, covering his studies, the Dark Core, Arcadion, and the Talisman of Infinity, with topic selection and flag-based progression.
function npc_erethian_island_fire_0154(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016, var_0017, var_0018, var_0019

    -- Original usecode runs proximity (event 0) before the identifying-scroll
    -- check. Engine Interact(0) only reaches this object after set_schedule_type
    -- arms it, so other shape-154 mages do not blow candles.
    if eventid == 0 then
        var_0000 = find_nearest(objectref, 336, 1)
        var_0001 = find_nearest(objectref, 338, 1)
        var_0002 = find_nearest(objectref, 997, 1)
        if var_0000 or var_0001 or var_0002 then
            var_0003 = get_random(100)
            if var_0003 >= 60 then
                item_say("「該死的蠟燭！」", objectref)
                return
            elseif var_0003 <= 40 then
                var_0004 = {}
                if var_0000 then table.insert(var_0004, var_0000) end
                if var_0001 then table.insert(var_0004, var_0001) end
                if var_0002 then table.insert(var_0004, var_0002) end
                for _, var_0007 in ipairs(var_0004) do
                    var_0008 = get_object_position(var_0007)
                    remove_item(var_0007)
                    -- Horizontal XZ is [1] and [3]; [2] is height (same axes as 0407/0408).
                    sprite_effect(-1, 0, 0, 0, var_0008[3] - 1, var_0008[1] - 1, 5, var_0008[2])
                end
                play_sound_effect(8)
                delayed_execute_usecode_array(objectref, {17447, 8048, 3, 7463, "「An Ailem!", 17490, 7937, 1, 17447, 7791})
                return
            end
            return
        end

        -- 873 is a chair. Original said this when event 0 ran within 1 tile,
        -- then went quiet because it did not poll while sitting. U7R polls
        -- every 8-12s, so latch until he leaves that tile.
        if find_nearest(objectref, 873, 1) then
            if not famished_chair_visit[objectref] then
                item_say("「我餓壞了！」", objectref)
                famished_chair_visit[objectref] = true
            end
            return
        end
        famished_chair_visit[objectref] = nil

        var_0009 = find_nearest(objectref, 432, 2)
        var_0010 = find_nearest(objectref, 433, 2)
        if var_0009 then
            item_say("「總算找到我的門了。」", objectref)
            object_door_0432(1, var_0009)
            return
        elseif var_0010 then
            item_say("「總算找到我的門了。」", objectref)
            return
        end

        var_0011 = find_nearby(objectref, 607, 0, 0)
        for _, var_0014 in ipairs(var_0011) do
            if get_object_frame(var_0014) == 4 and get_object_frame(objectref) >= 16 then
                item_say("「啊，是面牆。」", objectref)
                delayed_execute_usecode_array(objectref, {18, "「我就沿著它走吧。」", 17490, 7715})
            else
                item_say("「我在哪裡？」", objectref)
            end
            return
        end
        return
    end

    -- Shape 154 is a generic mage. Scroll 797, quality 240, frame 4 is the
    -- inventory marker that isolates Erethian from every other mage.
    if not get_cont_items(objectref, 797, 240, 4) then
        return
    end

    if eventid == 1 then
        -- Original DOUBLECLICK: abort if the Avatar statue overlay is present,
        -- otherwise turn, then run this same function as event 2.
        -- Do not dispatch function 154: that suffix collides with npc_grod_0154.
        if utility_find_items_frames_18_21_0897() then
            return
        end
        -- Double-click when in bed: stand up and loiter now. Sitting stays seated when double-clicked.
        if is_sleeping and is_sleeping(objectref) then
            npc_frame(objectref, 0)
            set_schedule_type(objectref, 11)
        end
        var_0012 = utility_direction_to_target_1069(objectref)
        var_0013 = (var_0012 + 4) % 8
        execute_usecode_array(0, 154, 8533, var_0013, 17497, 7777)
        npc_erethian_island_fire_0154(2, objectref)
        return
    elseif eventid == 2 then
        -- Event 2 owns the complete conversation. Topic availability mirrors
        -- the original quest flags and is rebuilt on every interaction.
        start_conversation()
        var_0013 = get_player_name()
        if get_flag(782) then
            switch_talk_to(286, 1)
            add_dialogue("「我不會再與你多說一句了，聖者！」他不再理會你。")
            end_conversation()
            return
        end
        if not get_flag(784) then
            switch_talk_to(286)
            add_dialogue("見你走近，老人挺直身子，直視著你說道：「幸會， " .. var_0013 .. "。吾名喚作 Erethian。雖說你並不識得我，我卻對你知之甚深。")
            add_dialogue("我曾見你摧毀 Mondain 的力量，擊敗那誤入歧途的法師；我曾見你戰勝妖姬 Minax；我也曾見你以極為獨特的方式，將地獄孽種 Exodus 徹底擊垮。")
            add_dialogue("說到此處他頓時沉默下來，而你注意到這位老人的雙眼呈乳白色。")
            set_flag(784, true)
            add_answer({"告辭", "Exodus", "Minax", "Mondain", "職業", "姓名"})
        else
            if get_flag(810) or get_flag(811) then
                switch_talk_to(286, 1)
                add_dialogue("「照這樣下去，我的正事永遠都做不完了！你找我有何貴幹？」此時的 Erethian 顯得有些焦躁。")
            else
                switch_talk_to(286)
                add_dialogue("「再次問候你， " .. var_0013 .. "。我有何能效勞之處？」這位盲眼老人毫釐不差地望向你的方向。")
            end
            add_answer({"告辭", "職業", "姓名"})
        end
        -- Add only the quest topics whose original flag gates are currently
        -- satisfied; individual branches remove themselves after use.
        if get_flag(823) then
            if not get_flag(824) and not get_flag(816) then
                add_answer("黑劍")
            end
        elseif get_flag(785) and not get_flag(786) then
            add_answer("強大神器")
        end
        if get_flag(787) then
            if not get_flag(815) then
                add_answer("惡魔之鏡")
            elseif not get_flag(816) then
                if not get_flag(824) then
                    add_answer("惡魔寶石")
                end
            elseif not get_flag(825) then
                add_answer("惡魔之刃")
            end
        elseif get_flag(815) and get_flag(816) and not get_flag(825) then
            add_answer("惡魔之刃")
        end
        if get_flag(792) then
            add_answer("靈魂回歸")
        end
        if get_flag(807) then
            add_answer("莫大邪惡")
        end
        if get_flag(833) then
            add_answer("無限護符")
        end
        var_0014 = false
        var_0015 = false
        var_0016 = false
        var_0017 = false
        while true do
            local answer = get_answer()
            if type(answer) ~= "string" then
                answer = get_answer()
            end
            if type(answer) ~= "string" then
                break
            end
            local response = string.lower(answer)
            if response == "靈魂回歸" then
                switch_talk_to(286)
                add_dialogue("「這莫非是真的？」Erethian 失明的雙眼因毫不掩飾的狂喜而閃閃發亮。「這對我而言真是天賜良機。」")
                switch_talk_to(286, 1)
                add_dialogue("他再次察覺到你的存在。「好了，可別讓什麼搞破壞的古怪念頭鑽進你腦子裡，聖者。我絕不會讓你剝奪我體驗世間真正奇蹟的機會。快走吧……難道別處就沒有什麼等著你去顛倒的是非嗎？")
                remove_answer("靈魂回歸")
            elseif response == "莫大邪惡" then
                switch_talk_to(286, 1)
                add_dialogue("這位年邁的法師皺起眉頭。「我並未察覺到什麼莫大的邪惡，不過話說回來，我向來不太擅長那種洞察宇宙萬象的本事。話雖如此，你也別太庸人自擾了。這類事情總會船到橋頭自然直的。」你感覺自己彷彿剛被摸了摸頭，還被敷衍著叫到別處去玩。")
                remove_answer("莫大邪惡")
            elseif response == "無限護符" then
                if not get_flag(783) then
                    set_flag(783, true)
                    add_dialogue("「啊，沒錯。我曾有過一卷記載著該護符的卷軸。只可惜我記不得把它放哪兒去了。你手邊恰好帶著那張名為《無限卷軸》的羊皮紙嗎？」")
                    if ask_yes_no() then
                        if count_objects(-357, 797, 50, 1) == 0 then
                            add_dialogue("「倘若你身上沒有那份卷軸，此事我也愛莫能助。」")
                        else
                            add_dialogue("「就是這份。且讓我看看，它似乎是以一種奇特的格式書寫而成。甚至可以說是一種密文……我明白了！看來那枚護符目前正位於大虛空之中——那是個與我們相隔頗遠的位面。若你想要通往這片虛空，就必須打造兩枚透鏡：一枚凹透鏡，另一枚凸透鏡。光線透過施以適當附魔的透鏡聚焦後，便會在我們的界域與虛空之間開啟一條通道。我相信這篇論述提到了三枚準則護符，它們能向無窮護符發出呼喚並將其召來此處。一旦它來到這裡，其唯一的用途似乎便是將一股強大的力量強行逐入虛空。」一個念頭如閃電劈中大樹般驟然擊中法師的腦海。「不，聖者……你休想再從我這裡得到任何幫助。我雙目雖盲，卻早已看穿你的偽裝。我絕不會幫你把核心送進虛空。」Erethian 陷入沉默，看來他是不會再多說半句了。")
                            hide_npc(286)
                            switch_talk_to(292)
                            add_dialogue("Arcadion 的聲音如靜止池水中的漣漪般在你耳畔低語：「別怕，吾主。我對這些事略知一二。」")
                            set_flag(782, true)
                            end_conversation()
                            return
                        end
                    else
                        add_dialogue("「很好。我需要那份卷軸，才能提供你更進一步的情報。」")
                    end
                else
                    add_dialogue("「你的隨身物品之中，是否帶著無窮卷軸？」")
                    if ask_yes_no() then
                        if count_objects(-357, 797, 50, 1) == 0 then
                            add_dialogue("「我必須親手觸摸卷軸，才能領會其中的含意。否則我在此事上愛莫能助。」")
                        else
                            add_dialogue("「就是這份。且讓我看看，它似乎是以一種奇特的格式書寫而成。甚至可以說是一種密文……我明白了！看來那枚護符目前正位於大虛空之中——那是個與我們相隔頗遠的位面。若你想要通往這片虛空，就必須打造兩枚透鏡：一枚凹透鏡，另一枚凸透鏡。光線透過施以適當附魔的透鏡聚焦後，便會在我們的界域與虛空之間開啟一條通道。我相信這篇論述提到了三枚準則護符，它們能向無窮護符發出呼喚並將其召來此處。一旦它來到這裡，其唯一的用途似乎便是將一股強大的力量強行逐入虛空。」一個念頭如閃電劈中大樹般驟然擊中法師的腦海。「不，聖者……你休想再從我這裡得到任何幫助。我雙目雖盲，卻早已看穿你的偽裝。我絕不會幫你把核心送進虛空。」Erethian 陷入沉默，看來他是不會再多說半句了。")
                            hide_npc(286)
                            switch_talk_to(292)
                            add_dialogue("Arcadion 的聲音如靜止池水中的漣漪般在你耳畔低語：「別怕，吾主。我對這些事略知一二。」")
                            set_flag(782, true)
                            end_conversation()
                            return
                        end
                    else
                        add_dialogue("「只要你把卷軸帶來給我，我就能幫你解讀這段古文的含意。」")
                    end
                end
                remove_answer("無限護符")
            elseif response == "強大神器" then
                add_dialogue("「我曾嘗試鑄造一把蘊含強大力量的劍。」Erethian 凝神皺眉，隨後說道：「你若想接續我的未竟之業，就需要幾件鍛造器具……還得有個安置它們的地方……我正好知道一個合適的所在。跟我來吧，我看看能幫上你什麼忙。」")
                var_0015 = true
                break
            elseif response == "黑劍" then
                switch_talk_to(286, 1)
                add_dialogue("當你向他訴說手持那把黑劍時的困境，Erethian 點了點頭。「沒錯，不難想像這把劍在實戰中會顯得過於沉重笨拙。不過，若你能在劍柄之中束縛一股魔法力量之源，或許便能抵銷這把劍難以駕馭的特性。」")
                if get_cont_items(get_npc_name(-356), 760, -359, 13) then
                    second_speaker(291, 0, "聽到這番話，那顆小寶石頓時閃耀起光芒。「以我目前的形態，相信足以為這把劍充當穩定的力量核心。事實上，這也能讓我將自身更為驚人的部分力量借予你使用。」這隻魔靈對眼前的提議顯得異常興奮——或許有些興奮過頭了。")
                    add_dialogue("Erethian 壓低聲音說道：「在將 Arcadion 束縛進劍身之前，務必三思。誠然，他確實能解決這把劍失衡的問題，但你可曾想過，他自己本身的麻煩又該如何解決？」")
                    add_answer("問題")
                elseif get_flag(815) then
                    add_dialogue("你心想也許 Arcadion 能對此事作出一番解釋；彷彿看穿了你的心思，Erethian 說道：「提防那隻魔靈。他的目的與你我都大相逕庭。他若主動提出相助，實則是為了圖利他自己。這一點你大可確信無疑。」")
                end
                set_flag(824, true)
                remove_answer({"惡魔寶石", "黑劍"})
            elseif response == "問題" then
                add_dialogue("「這終究是你必須作出的抉擇。看來你確實急需讓這把劍發揮效用，但若這隻魔靈是你唯一的指望，我只能為你感到惋惜。因為正如 Arcadion 註定要被束縛於劍中一樣，你亦將受命運所縛，不得不持有此劍。我能告訴你的就只有這麼多了。」")
                remove_answer("問題")
            elseif response == "姓名" then
                add_dialogue("法師露出一抹淺笑：「看來你的記性不太管用了， " .. var_0013 .. "。正如我先前所言，我的名字是 Erethian。」")
                remove_answer("姓名")
            elseif response == "職業" then
                add_dialogue("「我是真理準則的追隨者。但與 Lyceaum 的那些人不同，我寧願主動出外探求知識，也不願坐等它自己找上門來。")
                add_dialogue("正是這份好奇心引領我來到這座島嶼——昔日 Mondain 與 Minax 的造物 Exodus，曾企圖由此地統治整個世界。")
                add_dialogue("這裡的典籍與卷軸教會了我許多關於不列顛尼亞歷史，以及其他……耐人尋味的課題。」")
                add_dialogue("他那雙渾濁的眼眸閃耀著睿智的光芒。但你不禁納悶，書籍與卷軸對一個雙目失明的人究竟能有什麼用處。")
                remove_answer("職業")
                add_answer({"失明", "課題", "Exodus", "Minax", "Mondain"})
            elseif response == "課題" then
                add_dialogue("「你若有興趣，大可隨意翻閱。這裡可不是什麼圖書館。」彷彿有些後悔自己剛才的大方之舉，他又補充道：「不過，那些年代較久遠的典籍，我信得過你會格外小心愛護。」他欲言又止地停了下來。")
                remove_answer("課題")
            elseif response == "失明" then
                if not get_flag(811) then
                    var_0014 = true
                    break
                else
                    add_dialogue("「真是個煩人的小輩。別來打擾我！」他不再理會你的存在。")
                    end_conversation()
                    return
                end
            elseif response == "Mondain" then
                add_dialogue("Erethian 皺起眉頭：「那確實是位法力高強的巫師。雖說性情有些扭曲，但誰又知道凡人的心智在承受他所駕馭的龐大力量時，會變成什麼模樣呢？")
                add_dialogue("甚至有傳言說，單憑他的頭骨就擁有毀滅敵人的力量……他必定在上面封印了某種魔法矩陣，這點我得好好研究一番。」他點了點頭，似乎在心裡記下一筆，隨後蒼老的面容露出一抹追憶的神色，繼續說道：")
                add_dialogue("「我真希望能有機會研究那顆迷人的永生寶石，只可惜啊，我生錯了時代。」")
                add_answer({"頭骨", "永生寶石"})
                remove_answer("Mondain")
            elseif response == "Minax" then
                add_dialogue("巫師臉上浮現一抹酸楚而溫柔的微笑：「她曾經是個相當標緻的姑娘，有著永不止息的求知慾。」他的神色隨即一沉：「然而 Mondain 卻硬生生摧毀了她所有的良知與理智。")
                add_dialogue("假以時日，她也自成一股不容小覷的勢力。我並不認為她的力量真能與昔日導師 Mondain 匹敵，但她依然是個不可輕忽的勁敵。")
                add_dialogue("而你確實憑藉快劍 Enilno 做到了。這番壯舉恐怕在未來千秋萬世都會被人傳唱不朽。」他低聲補了一句：「就算只有 Iolo 一個人在唱也一樣。」")
                if find_nearest(40, 465, objectref) then
                    switch_talk_to(1)
                    add_dialogue("Iolo 一臉憤慨地說道：「恕我冒昧，閣下。但請容我提醒您，傳頌聖者事蹟的民謠，至今依然迴盪在不列顛尼亞所有最上等的酒館之中。」")
                    switch_talk_to(286)
                    add_dialogue("「那可真是個令人生疑的殊榮啊。」法師的嘴角微微揚起一抹淡雅的笑意。")
                    second_speaker(1, 0, "眼見老法師舉起雙手示意休戰，Iolo 嘴邊正欲反擊的怒語頓時嚥了回去。")
                    add_dialogue("「請原諒在下方才的冒犯。你當知曉，我曾幾乎親眼目睹聖者在逆境中所展現的勇氣。")
                    add_dialogue("對於那位黑暗時代的終結者與啟蒙時代的先驅，我唯有致上最崇高的敬意。")
                end
                add_answer("Enilno")
                remove_answer("Minax")
            elseif response == "Exodus" then
                add_dialogue("「近來我對那存在簡直著了迷。」他興奮得幾乎容光煥發。「確實，這正是促使我來到此地的緣由。我在 Lyceaum 研讀時，偶然在一份手稿中讀到一段描述火之島的文字。")
                add_dialogue("經過深入探究後，我發現名為 Exodus 的存在並未真正毀滅，只是其兩部分與這世界之間的連結介面被切斷罷了。」")
                add_answer({"介面", "兩部分"})
                remove_answer("Exodus")
            elseif response == "兩部分" then
                add_dialogue("「其中一部分——姑且稱之為牠的心智——被居住在我們腳下、世界另一端國度裡的石像鬼帶走了。他們有著極其迷人的文化，不過我離題了……」你不禁開始納悶，這老頭究竟與世隔絕了多久。")
                add_dialogue("他接著說道：「至於另一部分，就在我這裡。我稱之為黑暗核心，因為少了心智，它幾乎毫無生氣。」他的面容彷彿年輕了幾歲，讓你覺得自己像在聽一個孩子炫耀他的新玩具……又或者，是他的寵物。")
                add_dialogue("「我相信，正是因為心智從核心中被抽離，才導致這座島嶼沉入海底。」")
                add_answer("石像鬼")
                if not var_0016 then
                    add_answer("心智")
                end
                if not var_0017 then
                    add_answer("黑暗核心")
                end
                remove_answer("兩部分")
            elseif response == "介面" then
                add_dialogue("他的神情令人難以捉摸，「你當年摧毀的那台機器，正是 Exodus 用來與這世界溝通並加以控制的媒介。")
                add_dialogue("當它被毀壞時，牠的心智便再也無法維繫對黑暗核心的掌控。")
                add_dialogue("我時常在想，倘若另行建置一個介面，牠的心智是否會回歸，抑或重新生成呢……」")
                add_dialogue("當他漫不經心的推想逐漸滑向某個潛藏危險的結論時，他的雙唇啪地一聲猛然緊閉。")
                if not var_0016 then
                    add_answer("心智")
                end
                if not var_0017 then
                    add_answer("黑暗核心")
                end
                remove_answer("介面")
            elseif response == "石像鬼" then
                add_dialogue("「真是群有趣的生物，你或許會稱他們為炎魔，但他們絕非史書所描繪的那種野獸。")
                add_dialogue("體型較大、生有雙翼者天賦異稟且深諳魔法；而體型較小、無翼者似乎則是該族的勞力階層。」")
                add_dialogue("他朝你的方向轉過頭，眼中帶著一絲困惑，「我有種極其古怪的感覺，彷彿你早已聽過這一切……」Erethian 隨即陷入了沉默。")
                remove_answer("石像鬼")
            elseif response == "心智" then
                add_dialogue("「總有一天，我會轉而研究那個存在。石像鬼將它安置在一尊雕像之內，供奉在他們獻給『勤勉』原則的神龕裡。」")
                var_0016 = true
                remove_answer("心智")
            elseif response == "黑暗核心" then
                if find_nearest(7, 990, get_npc_name(-356)) then
                    add_dialogue("「沒錯，就在這裡。就是擺在前方基座上的那個圓柱體。」他朝著黑暗核心的方向揮手示意。")
                end
                add_dialogue("「我發現它簡直是蘊藏無數實用知識的寶庫。它唯一的用途似乎就是儲存資訊。")
                add_dialogue("其中大多數資訊都相當瑣碎，像是詳細記載了億萬年前某一天天空的色澤，")
                add_dialogue("而另一些片段則記載著操縱這世界的指令。")
                add_dialogue("我甚至在裡頭找到了將我們腳下這座島嶼升起並維持至今的知識。這真是一件非凡的神器。」")
                add_dialogue("他思索了片刻，隨即神色緊張地望向你的方向，「請務必在它周圍小心行事。這些神器似乎總有個習性——該怎麼說呢——只要在你身邊就會不翼而飛。」")
                var_0017 = true
                remove_answer("黑暗核心")
            elseif response == "Enilno" then
                add_dialogue("「啊，這倒問住我了。自從黑暗時代結束以來，我便再未聽聞它的下落。真希望能知曉它身在何處。")
                add_dialogue("據說那是件蘊含強大魔力的奇物。你當初也是這麼認為嗎？」他一邊提問，一邊歪著頭看向你。")
                var_0018 = ask_yes_no()
                if var_0018 then
                    add_dialogue("「是啊，遺失如此古老的珍品實屬可惜。或許隨著時光流轉，它終會再度現世。這類事物總會在最意想不到的時刻浮出水面。」")
                else
                    add_dialogue("「沒有嗎？當年它似乎助你順利擊敗了女巫 Minax。不過我想，只有技藝拙劣的吟遊詩人才會怪罪自己的樂器吧。」他朝著你的方向狡黠地眨了眨眼。")
                end
                remove_answer("Enilno")
            elseif response == "永生寶石" then
                add_dialogue("他那雙乳白色的眼眸如彈珠般閃爍著看向你：「啊，沒錯。不過關於那枚小玩意兒，你再清楚不過了。")
                add_dialogue("畢竟，當初正是你將它擊碎成無數碎片，才害你在 Blackthorn 領主攝政期間惹上那麼多麻煩。")
                add_dialogue("那股力量如此強大，即便碎裂了，魔力依然在其中流淌。失去如此神器實乃憾事。」彷彿突然想起自己正在與誰交談，他連忙改口道：「不過總比讓 Mondain 到處惹是生非要好得多吧，我想。」")
                remove_answer("永生寶石")
            elseif response == "頭骨" then
                add_dialogue("「看來似乎有人，」他戲劇性地停頓了一下，「不小心讓那東西掉進火山裡了……」他那抹苦笑拆穿了語氣裡的漫不經心。")
                remove_answer("頭骨")
            elseif response == "惡魔之鏡" then
                add_dialogue("「啊，看來你已經見過那個愛吹牛的老傢伙了。說實話，我覺得甩掉那個累贅的孽畜會更好，但他有時倒也派得上用場。若不是他整天抱怨個不停，或許我跟他還能相處得更融洽些。」")
                add_answer({"釋放", "抱怨"})
                remove_answer("惡魔之鏡")
            elseif response == "抱怨" then
                add_dialogue("「這可是他最愛的消遣了。他哀求、懇求又威脅我，要我把他從那面愚蠢的鏡子裡放出來。相信我，要是我辦得到，早就這麼做了。」Erethian 布滿皺紋的臉上流露出懊惱之色。")
                remove_answer("抱怨")
            elseif response == "釋放" then
                add_dialogue("「他想要一件特別的小玩意兒。我曾經擁有過他所尋找的這顆寶石，但我不認為他到手後會有多開心。我曾試著告訴他，那只不過是把他關進一個比較方便移動的牢籠罷了，可惜啊，他的腦袋簡直像石頭一樣頑固。」")
                add_answer("牢籠")
                remove_answer("釋放")
            elseif response == "牢籠" then
                add_dialogue("「正是如此。Arcadion 企圖統治不列顛尼亞，並相信那顆寶石能賦予他在這世間施展力量的能力。然而事實上，以太寶石的作用恰恰相反——持有寶石之人，反而能駕馭他的力量。」")
                add_answer("以太寶石")
                remove_answer("牢籠")
            elseif response == "以太寶石" then
                add_dialogue("「那顆寶石被一條脾氣暴躁的母龍從我這兒偷走了。她一路炸進這座城堡，伏擊了守護原則神殿的魔像，接著在前往勇氣試煉的路上，還毀了一扇好端端的密門。我倒真想看看她怎麼從自己炸出的那個洞擠過去——對她那般龐大的身軀而言，那洞口實在太小了。」老法師乳白色的雙眼中閃爍著強忍的笑意。")
                add_answer({"勇氣試煉", "原則神殿", "魔像"})
                remove_answer("以太寶石")
            elseif response == "魔像" then
                add_dialogue("「嗯……沒錯。這對人形的魔法構裝體原本負責守護原則神殿，可惜在惡龍襲擊城堡時，其中一具遭落石擊毀。另一具便抱起他的……呃，姑且稱之為『兄弟』吧，帶著他穿過傳送門前往愛之試煉了。」")
                add_answer("愛之試煉")
                remove_answer("魔像")
            elseif response == "原則神殿" then
                add_dialogue("「神殿就在主廳後方的大門之後。你會在那裡見到三座雕像，每一座都奉獻給不列顛王在啟蒙時代伊始所立下的一項原則。」他神秘兮兮地補充道：「是有點古板無趣啦，不過拿來當衣帽架倒挺好用的。」")
                remove_answer("原則神殿")
            elseif response == "愛之試煉" then
                add_dialogue("「我還沒機會去細究那個古怪的地方，不過，歡迎你隨時前去一探究竟。」他微笑著，活像個送禮物給孫兒的老爺爺。")
                remove_answer("愛之試煉")
            elseif response == "勇氣試煉" then
                var_0019 = is_player_female() and "女英雄" or "英雄"
                add_dialogue("「我想這是不列顛王所設下的，目的是為了考驗……」他朝你的方向比了個手勢，「一位美德兼備的 " .. var_0019 .. " 的戰鬥能力與勇氣。不過，這座城堡後方的雕像能告訴你更多關於試煉的事。」Erethian 神秘地咧嘴一笑。")
                remove_answer("勇氣試煉")
            elseif response == "惡魔寶石" then
                add_dialogue("「原來如此……你已經將 Arcadion 收為僕從了啊。能擺脫他那沒完沒了的抱怨真是太好了。但願你會覺得他像我當初用起來那樣得力。」你不太確定，但他的這番話聽起來簡直像句詛咒。")
                if get_cont_items(get_npc_name(-356), 760, -359, 13) then
                    second_speaker(291, 0, "寶石閃耀得更加明亮：「能徹底擺脫你這老頭，我也高興得很哪。也許在來世，我將成為你的主人，而你則淪為奴僕。」那魔神發出一聲令人毛骨悚然的冷笑。")
                    switch_talk_to(286, 1)
                    add_dialogue("Erethian 聽到魔神的聲音時顯得有些動搖，但隨即迅速恢復鎮定。「我看未必，魔神。我可不確定這世上有什麼方法能讓你從那顆小寶石裡逃出來。」老法師的神情讓人難以捉摸。")
                    switch_talk_to(286)
                end
                remove_answer("惡魔寶石")
            elseif response == "惡魔之刃" then
                add_dialogue("「看來你並沒有聽進我的警告。唉，我會永遠同情你的。那麼，暗影之刃的主人兼奴僕啊，你有何事找我？」")
                set_flag(825, true)
                remove_answer("惡魔之刃")
            elseif response == "告辭" then
                if not get_flag(824) then
                    add_dialogue("「再會了，祝你好運……你會需要它的。」老法師壓低聲音竊笑著，彷彿正暗自得意著某個笑話——而那笑話的對象十有八九正是你。")
                else
                    add_dialogue("「再會了，祝你好運……」Erethian 的語氣聽起來充滿真切的同情。")
                end
                end_conversation()
                return
            end
        end
        -- These topics deliberately leave the answer loop first. Their
        -- movement/transformation routines take control after dialogue closes.
        if var_0014 then
            npc_erethian_transform_0406(objectref)
            end_conversation()
            return
        end
        if var_0015 then
            mech_teleport_summon_0410(objectref)
            end_conversation()
            return
        end
    end
    return
end