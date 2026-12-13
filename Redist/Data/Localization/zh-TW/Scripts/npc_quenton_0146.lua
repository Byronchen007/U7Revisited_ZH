--- Best guess: Handles dialogue with Quenton, a ghostly fisherman in Skara Brae's Keg O' Spirits tavern, discussing his tragic past, the fire that destroyed the town, and the Liche Horance's control. Includes refusal to be a sacrifice due to his daughter Marney's soul.
function npc_quenton_0146(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    if eventid == 1 then
        switch_talk_to(146)
        if not get_flag(442) then
            add_dialogue("蒼白的幽靈似乎看見了你，但不知為何無法對你開口。幽靈懊惱地轉過身去。")
            abort()
        end
        var_0000 = false
        var_0001 = get_lord_or_lady()
        var_0002 = npc_id_in_party(140) --- Guess: Checks player status
        if get_flag(452) then
            var_0003 = "Markham"
        else
            var_0003 = "酒保"
        end
        if get_flag(408) then
            add_answer("犧牲")
        end
        var_0004 = get_schedule_time() -- part of the day (0-7)
        var_0005 = get_schedule_type(146) --- Guess: Gets schedule
        if not get_flag(426) then
            if var_0004 == 0 or var_0004 == 1 then
                if var_0005 == 14 then
                    add_dialogue("當你正要對這名蒼白的幽靈開口時，你注意到他的視線彷彿穿透了你，就好像你根本不存在一般。你在他眼前揮了揮手，卻毫無反應。")
                    abort()
                elseif var_0005 ~= 16 then
                    add_dialogue("「求求你，求求你。我……現在無法與你交談。我不知道自己究竟怎麼了。請原諒我， " .. var_0001 .. "。」這名憔悴的幽靈看起來比平時更加蒼白。")
                    abort()
                end
            end
        end
        if npc_id_in_party(144) or npc_id_in_party(147) then
            if npc_id_in_party(144) then
                second_speaker(144, 0, "「你好，Quenton。希望你一切安好。」Rowena 對著蒼白的幽靈露出迷人的微笑。")
                add_dialogue("「是的，夫人。我一切尚可。見到妳重獲自由，我心中甚感欣慰。妳去見過 Trent 了嗎？」")
                second_speaker(144, 0, "「唉，還沒有呢。這位好心人正要帶我去見他。」她示意著你。")
                add_dialogue("「這真是令人欣喜的消息，因為他非常想念妳。」")
            end
            if npc_id_in_party(147) then
                second_speaker(147, 0, "「幸會，Quenton。」市長微笑著，嘴上的八字鬍隨之展開。")
                add_dialogue("「您好，市長。大人您近來可好？」")
                second_speaker(147, 0, "Forsythe 似乎對 Quenton 這番誠摯的問候感到有些錯愕。「啊，我過得很好，Quenton。多謝你的關心。」")
                switch_talk_to(146)
                add_dialogue("他微笑著回應市長的謝意。")
            end
            var_0009 = true
        end
        if not var_0009 then
            switch_talk_to(146)
        end
        if not get_flag(459) then
            add_dialogue("面色蒼白的幽靈轉向你，露出淡淡的微笑。「你好，我們以前是不是曾在哪裡見過， " .. var_0001 .. "？」你看見他眼中閃過一絲認出的神色，隨即又黯淡了下去。")
            add_dialogue("「請見諒。」他搖了搖頭，隨即微笑道：「我是 Quenton 的亡魂。」")
            set_flag(459, true)
        else
            add_dialogue("Quenton 轉向你這邊。「向你致意， " .. var_0001 .. "。來吧，暫且歇下旅途的勞頓，陪我坐一會兒。我雖只是一介微不足道的亡魂，但或許有些對你有用的消息。」")
            add_answer("消息")
        end
        add_answer({"告辭", "亡魂", "職業", "姓名"})
        if get_flag(380) then
            add_answer("受難者")
        end
        while true do
            var_000A = get_answer()
            if var_000A == "姓名" then
                add_dialogue("「我的名字是 Quenton， " .. var_0001 .. ".\"")
                remove_answer("姓名")
            elseif var_000A == "職業" then
                add_dialogue("他聽見你的問題微微一笑，「我生前曾馳騁於海上，一次出海便是數日，滿載漁獲而歸。」")
            elseif var_000A == "消息" then
                add_dialogue("「我在世上已經歷了許許多多年月。而且，」他微笑著說，「在這段歲月裡，我見過許許多多的事物。」")
                remove_answer("消息")
            elseif var_000A == "受難者" then
                add_dialogue("「Caine 嗎？他曾是這裡 Skara Brae 的鍊金術士。如今他因內疚自己引發了摧毀這座城鎮的大火，日日夜夜承受著永無止境的痛苦。」")
                remove_answer("受難者")
            elseif var_000A == "亡魂" then
                add_dialogue("「我的故事既漫長又悲傷。希望你有時間聽我娓娓道來。」他沉思了片刻，隨即開口說道。")
                add_dialogue("「在我年輕的時候，遇見了一位名叫 Gwen 的美麗女子。我娶她為妻，我們曾度過一段幸福無憂的時光。她為這個世界帶來了一道光芒，我們為孩子取名為 Marney，意指暴風雨過後的涼風。」他似乎想起了什麼往事而獨自微笑，隨後又皺起眉頭繼續說道。")
                add_dialogue("「然而有一天，我的妻子被人從我身邊奪走了。我不知道她被帶往何處，也不知是誰擄走了她，只知道那是群惡徒。不久之後，我心愛的 Marney 便抑鬱成疾，我十分擔憂她的健康。我無法放下捕魚的生計去照顧她，但我急需金錢。於是我和一個惹不得的人物做了一筆交易。這正是我敗亡的根源——當我無力償還欠款時，他在某個夜晚找上我，將我殺害。我連反抗或呼救的機會都沒有。」他陷入了沉默。")
                add_dialogue("「但那已是許久以前的事了，遠在那場將整座島嶼化為亡靈之地的火災之前。」")
                remove_answer("亡魂")
                add_answer({"火災", "Marney"})
            elseif var_000A == "Marney" then
                add_dialogue("「我遇害之後，我的摯友 Yorl 將她視如己出般悉心照料。他已盡了全力，但她的病情卻日益惡化。幾個月後，她日漸虛弱，終究還是離世了。」說到這裡他停了下來，幽靈般的雙眼盈滿淚水，隨即憤怒地說道：「而現在，她的靈魂竟被巫妖 Horance 所囚禁！你必須從那卑劣的怪物手中救出她！」他試圖抓住你，但他的雙手卻毫無阻礙地穿透了你的身體。")
                if var_0002 then
                    if get_flag(436) then
                        second_speaker(140, 0, "「好了，好了，Quen。冷靜點。」 " .. var_0003 .. " 靠向你身邊低聲說道：「原諒他吧， " .. var_0001 .. ".\"")
                        second_speaker(140, 0, "「每次一談起他的女兒，他有時就會這樣情緒失控。不過我相信你一定能體諒的。」")
                    end
                else
                    add_dialogue("Quenton 重新平復了情緒。「請原諒我， " .. var_0001 .. "。我無權將自己的悲痛強加於你。只是每當想到我心愛的 Marney 落入那個……魔頭的掌控之中，便令我心如刀割。」")
                end
                remove_answer("Marney")
            elseif var_000A == "火災" then
                add_dialogue("「看來鎮上的治療師 Mordra 女士曾想到一個阻止巫妖 Horance 的計畫，並告訴了市長。我不清楚她具體計畫了什麼，但其中牽涉到鎮上的鐵匠 Trent 以及鍊金術士 Caine。就在 Caine 動工後不久，一場烈焰風暴席捲了整座島嶼，摧毀了一切。Skara Brae 整整燃燒了好幾天。」")
                remove_answer("火災")
                add_answer({"Caine", "Trent", "市長", "巫妖", "Mordra 女士"})
            elseif var_000A == "巫妖" then
                add_dialogue("「從前，在兩百多年前，我認識一位名叫 Horance 的天賦法師。他生平兩大愛好便是鑽研魔法與撰寫優美的詩篇。Skara Brae 的居民因為知道有這樣一位法師守護著城鎮而感到安心。直到他開始變了。")
                add_dialogue("「起初，他優美的十四行詩變成了押韻的打油詩，而這更成了他唯一的說話方式。他在鎮民面前施展的法術也變得充滿破壞性與暴力。人們開始畏懼他。我也是大約在那個時候遇害的。不久之後，他便變得深居簡出。他在島嶼北端建了一座高塔，從此足不出戶。")
                add_dialogue("「後來，在某個夜晚，墓園裡的墳墓裂開了，死者紛紛從墓中爬起行走。」")
                if var_0002 then
                    if get_flag(436) then
                        second_speaker(140, 0, var_0003 .. " 用力地點了點頭：「沒錯，我親眼見到了，真的。」")
                    end
                end
                add_dialogue("「那些亡靈一路行軍前往他的高塔，如今更是遍布全島四處遊蕩，聽從他的差遣。」")
                if var_0002 then
                    if get_flag(436) then
                        second_speaker(140, 0, "「世道變得連幽靈都沒法安安分分過日子了。哼。」 " .. var_0003 .. " 看起來有些悶悶不樂。")
                    end
                end
                remove_answer("巫妖")
            elseif var_000A == "Mordra 女士" then
                add_dialogue("Quenton 眼中燃起一絲希望，「如果你願意幫助我們，她是最值得前去請教的人。至少，她似乎知道該如何替我們除掉那名巫妖。」")
                remove_answer("Mordra 女士")
            elseif var_000A == "市長" then
                add_dialogue("「至於市長……，」Quenton 謹慎地斟酌著用詞。「……嗯，他向來信奉『明哲保身勝過逞強好勇』的道理。因此，他或許能為你提供一些幫助，但你恐怕得先說服他，你此行並非為了加害於他。」")
                remove_answer("市長")
            elseif var_000A == "Trent" then
                add_dialogue("「啊，那個可憐人和我一樣，深知失去摯愛那種撕心裂肺的痛苦。他的妻子 Rowena 慘遭行屍殺害。而且 Mordra 女士聲稱，曾看見她坐在巫妖身旁的王座上。我想這讓 Trent 變得有些神智不清了。他日以繼夜地打造著一個形狀奇特的牢籠。奇怪的是，那牢籠卻彷彿永遠也造不完。他似乎也不記得自己早已葬身火海，但心中對 Horance 的深仇大恨至今仍在熊熊燃燒。」")
                remove_answer("Trent")
            elseif var_000A == "Caine" then
                add_dialogue("他看起來早已預料到你會這麼問。「唉，Caine 本想將我們從巫妖手中解放出來，結果卻反而害我們淪為同一個巫妖的奴隸。」")
                remove_answer("Caine")
                add_answer("奴隸")
            elseif var_000A == "奴隸" then
                add_dialogue("「是的，我們都是他的奴隸。每晚午夜時分，我們都必須前往黑暗高塔，成為他黑彌撒上的僕役。我之所以知道這件事，也全是因為 Mordra 告訴我們的。我對自己去過黑暗高塔一事毫無記憶。」他的神情流露出深深的恐懼。")
                remove_answer("奴隸")
            elseif var_000A == "犧牲" then
                if not get_flag(412) then
                    add_dialogue("你向他解釋，你需要一個自願進入靈魂之井的亡魂，才能將其徹底摧毀。Quenton 思索了片刻，隨後答道：「請你體諒， " .. var_0001 .. "。我真心希望自己能有那樣的勇氣。但我絕不能冒任何可能害 Marney 魂飛魄散的風險。別忘了，她的靈魂就和墓園裡所有的死者一樣，被困在那口井裡。」")
                    set_flag(412, true)
                else
                    add_dialogue("「不，我很抱歉。我不能冒這個險。」他看起來十分疲憊。")
                end
                remove_answer("犧牲")
            elseif var_000A == "告辭" then
                break
            end
        end
        add_dialogue("「再會了， " .. var_0001 .. ".\"")
        if not npc_id_in_party(140) then --- Guess: Checks player status
            add_dialogue("他轉過身去，繼續陪伴著 " .. var_0003 .. ".")
        end
    elseif eventid == 0 then
        abort()
    end
end