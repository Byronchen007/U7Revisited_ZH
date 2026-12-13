--- Best guess: Manages Draxinusom's dialogue in Terfin, an aged gargoyle reflecting on his past, The Fellowship, and the loss of his Ethereal Ring.
function npc_draxinusom_0180(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(180)
        var_0000 = get_player_name()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(569) and not get_flag(568) then
            add_answer("Inamo")
        end
        if get_flag(4) then
            add_answer("月之門")
        end
        if not get_flag(581) then
            add_dialogue("你看見一位年邁的石像鬼，身軀佝僂枯槁，卻仍透著威嚴的氣度。他溫和地微笑著。")
            set_flag(581, true)
        else
            add_dialogue("「很高興再次見到你，老朋友。這麼快又需要 Draxinusom 效勞了嗎？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「一別已是多年。是你的舊識啊， " .. var_0000 .. "，我乃 Draxinusom。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「問及職業嗎？實不相瞞，如今的我已算不上真正有什麼差事了。年輕一輩已不再向我尋求指引。他們大多轉向 Teregus，或者更多時候，是投向友誼會裡的那群人。」")
                add_answer({"友誼會", "Teregus"})
            elseif answer == "Terfin" then
                add_dialogue("「此處對我們而言已算舒適安穩。然而不幸的是，人們竟認為有必要將我們與人類隔離開來。這在我們年輕一代心中埋下了怨懟與隔閡。他們早已不記得昔日的歲月了，我的朋友——那些我們必須攜手合作才能生存下來的日子。」他面露微笑，彷彿重溫著過往記憶，隨後搖了搖頭。")
                add_dialogue("「遷居到此地時，我們不得不割捨許多東西。」")
                add_answer("割捨")
                remove_answer("Terfin")
            elseif answer == "割捨" then
                add_dialogue("「其中有許多心愛的珍藏。要搬運這麼多東西實在太過費事了。」他嘆了口氣。")
                if get_flag(480) then
                    add_dialogue("「尤其令人痛惜的，是賣掉了我的乙太戒指。」")
                    add_answer({"乙太戒指", "變賣"})
                end
                remove_answer("割捨")
            elseif answer == "乙太戒指" then
                add_dialogue("「啊，那確實是一件絕美的珍寶，而且相當實用。非得將它賣掉，實在令人惋惜。那曾是我最鍾愛的寶物之一。」")
                remove_answer("乙太戒指")
            elseif answer == "變賣" then
                add_dialogue("「當我們……呃……姑且說是『受邀』遷居到這座島上時，我變賣了大部分的財寶。你也知道，這一切發生得相當倉促。多數寶物都賣給了 Spektran 的蘇丹。」")
                add_answer("蘇丹")
                remove_answer("變賣")
            elseif answer == "蘇丹" then
                add_dialogue("「就一個人類來說，他看來還算和善。只不過這人有些瘋癲——即便以人類的標準來看也是如此。實話告訴你，他就住在我們西方不遠處的一座島上。至少我知道，我珍愛的寶物交到他手中會很安全。」")
                add_answer("安全")
                set_flag(571, true)
                utility_set_party_quest_prop8_1041(50)
                remove_answer("蘇丹")
            elseif answer == "安全" then
                add_dialogue("他點了點頭。「據傳他擁有全不列顛尼亞戒備最森嚴的寶庫之一。聽說還施有魔法防護。至於細節，我便不得而知了。」")
                remove_answer("安全")
            elseif answer == "Inamo" then
                remove_answer("Inamo")
                add_dialogue("「是個優秀的年輕石像鬼。由祭壇守護者 Teregus 撫養長大。當初因祭壇信徒與友誼會之間的矛盾衝突而離開了城鎮。他對友誼會心懷憤懣與不信任。你有他的消息嗎？」")
                var_0001 = ask_yes_no()
                if var_0001 then
                    add_dialogue("「太好了！你見到他了嗎？可知他近況如何？可還安好？」")
                    set_flag(568, true)
                    save_answers()
                    add_answer({"安好", "欠安", "遭殺害"})
                else
                    add_dialogue("「唉，那真是太遺憾了。老實說，Teregus 一直很想知道他過得怎麼樣。」")
                end
            elseif answer == "安好" then
                add_dialogue("「那就太好了。Teregus 得知這個消息，想必也會倍感欣慰！」")
                restore_answers()
            elseif answer == "遭殺害" then
                add_dialogue("「真是噩耗！他原本是那樣優秀的石像鬼。Teregus 必定會心碎欲絕。雖不願見他如此哀痛，但還是請你立刻去向他報信吧。這消息由你親口告訴他會比較好。」")
                restore_answers()
            elseif answer == "月之門" then
                add_dialogue("「我自己的月之寶珠最近竟炸裂了！從此再也無法透過月之門旅行。真是怪事！」")
                remove_answer("月之門")
            elseif answer == "欠安" then
                add_dialogue("「真是遺憾。請將這孩子的消息帶給 Teregus 吧。難怪我們最近一直沒有收到 Inamo 的音訊。」")
                restore_answers()
            elseif answer == "Teregus" then
                add_dialogue("「他確實是一位卓越的年輕石像鬼，也是最明理的其中之一。他選擇堅守古道，也就是侍奉祭壇的傳統之道。如今雖仍有部分年幼族人敬仰著他，但大多數似乎都已被友誼會的光鮮表象所迷惑了。」")
                if not get_flag(568) then
                    add_dialogue("「告訴你，他拉拔長大的孩子 Inamo 目前正在 Trinsic。」")
                    set_flag(569, true)
                    add_answer("Inamo")
                end
                remove_answer("Teregus")
            elseif answer == "友誼會" then
                add_dialogue("「實在不知該如何看待他們與其教義。表面上看來並無危險，卻並未遵循古道——也就是熱情、勤勉與節制之道。當然，他們在 Terfin 也會假意參拜聖壇，尤其是節制聖壇，但我仍無法信任他們。且再靜觀其變吧。他們有著強勢的領袖，鼓吹著順從的學說。」他聳了聳肩。")
                add_dialogue("「也許他們真是出於真誠的感召，又或許並非如此。」")
                add_answer({"領袖", "Terfin"})
                remove_answer("友誼會")
            elseif answer == "領袖" then
                add_dialogue("「實不相瞞，這裡的友誼會是由兩位有翼同胞所領導的。他們分別名為 Runeb 與 Quan。」")
                add_answer({"Quan", "Runeb"})
                remove_answer("領袖")
            elseif answer == "Runeb" then
                add_dialogue("「以你們人類的語言來說，這名字意為『赤霧』。之所以得此稱號，是因為與他在戰場上交手的敵人，最後只會化作一團血霧。在受友誼會感化之前，他向來以極其殘酷且危險的石像鬼聞名。」")
                var_0002 = is_dead(get_npc_name(184))
                if var_0002 then
                    add_dialogue("「如今已不在人世——他已經死了。」")
                end
                remove_answer("Runeb")
            elseif answer == "Quan" then
                add_dialogue("「啊，那可是個耐人尋味的傢伙。他性格強勢、氣場十足，出身於我們社會中最具顯赫貴族血統的家族之一。他向來極度自私自利，畢生只為替自己謀取地位與財富。自從加入友誼會後，他確實改變了口風。然而，我十分懷疑他的野心是否也隨之改變了。」")
                remove_answer("Quan")
            elseif answer == "告辭" then
                add_dialogue("「就此別過了，老朋友。若還有任何需要我效勞之處，切莫猶豫，隨時回來找我。對於一個恪守古道的老石像鬼而言，如今待在這裡真是倍感孤寂啊……」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end