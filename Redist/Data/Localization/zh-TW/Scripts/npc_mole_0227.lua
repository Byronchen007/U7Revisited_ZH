--- Best guess: Manages Mole's dialogue in Buccaneer's Den, a retired pirate reflecting on his past and Fellowship membership, with a focus on his strained relationship with Blacktooth.
function npc_mole_0227(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 1 then
        switch_talk_to(227)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion()
        var_0002 = get_npc_name(227)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        -- Offer Blacktooth's confession once he has confessed (677).
        if get_flag(677) then
            add_answer("他很想念你")
        end
        if not get_flag(688) then
            add_dialogue("你看見一位年邁的海盜，他年輕時想必曾是極其危險的人物。")
            set_flag(688, true)
        else
            add_dialogue("「什麼事？」Mole 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「俺名叫 Mole，就是俺！別問俺這名字打哪來的，說來話長囉。」")
                remove_answer("姓名")
                add_answer("故事")
            elseif answer == "職業" then
                add_dialogue("「好些年來，俺在海上四處闖蕩，燒殺擄掠、無惡不作。如今俺也過了半百年紀，只想在 Buccaneer's Den 這裡圖個清靜，安安穩穩地度過餘生。」")
                add_answer({"Buccaneer's Den", "清靜"})
            elseif answer == "故事" then
                add_dialogue("「你當真想聽？這故事可長得很吶。」")
                if ask_yes_no() then
                    add_dialogue("「好吧。俺是在山洞裡出生的，所以俺娘就給俺取名叫 Mole（鼴鼠）。」")
                    var_0003 = npc_id_in_party(1)
                    if var_0003 then
                        second_speaker(1, 0, "「我還以為你說這是個很長的故事呢。」")
                    end
                else
                    add_dialogue("「好啦，那俺就長話短說：俺在山洞裡出生，所以俺娘給俺取名叫 Mole。」")
                end
                add_dialogue("Mole 聳了聳肩。「俺想說長話短說比較省事嘛。」")
                remove_answer("故事")
            elseif answer == "清靜" then
                add_dialogue("「這日子不賴啊。俺早厭倦了當海盜。厭倦了苦鹹的海水、生肉、甲板上的污水、鸚鵡屎，還有大夥兒動不動就滿嘴喊『哈！』的日子。」")
                remove_answer("清靜")
            elseif answer == "Buccaneer's Den" then
                add_dialogue("「俺平常不是待在遊戲屋，就是去墮落處女酒館。俺愛聽骰子在毛氈桌面上彈跳的聲響，也愛溫熱麥酒滑進喉嚨的滋味！而且……俺還有友誼會。」")
                remove_answer("Buccaneer's Den")
                add_answer("友誼會")
            elseif answer == "友誼會" then
                add_dialogue("「這組織給了俺全新的生命。以前當海盜時，俺以為自己有一幫好哥們，但跟友誼會裡的弟兄一比，他們根本算不上什麼。」")
                if var_0001 then
                    add_dialogue("「嘿，我看你也是會員啊！你的人品肯定端正可靠！」")
                end
                add_dialogue("「俺那些老夥計，像是俺的朋友 Blacktooth，全都漸行漸遠囉。」")
                remove_answer("友誼會")
                add_answer({"老夥計", "Blacktooth"})
            elseif answer == "Blacktooth" then
                add_dialogue("「Blacktooth 就住在這座島上。我們以前就像同一條鐵鍊上的鎖鏈一樣密不可分，你懂俺的意思吧？但自從俺加入友誼會後，他連正眼都不瞧俺一下！他表現得好像俺染上了瘟疫似的。俺真是搞不懂，氣得俺真想找點什麼東西砍成肉醬！」")
                remove_answer("Blacktooth")
            elseif answer == "老夥計" then
                add_dialogue("「Blacktooth 以前就像俺的親兄弟一樣。不是友誼會裡那種弟兄，而是『真正的』兄弟，你懂俺的意思吧？我們『什麼事』都一塊幹！有贓物一起分！有姑娘一起享！啥都一塊來！」")
                remove_answer("老夥計")
                add_answer("兄弟")
            elseif answer == "兄弟" then
                add_dialogue("「哼，現在他可不算啥兄弟了！他恨俺！既然他不想跟俺扯上任何關係，那就隨他去吧！」但 Mole 隨即又補了一句：「他根本不明白俺為他做過多少事。是俺讓他活得像個人樣的！他得壞血病的時候是誰照料他的？是俺！他被那個屠夫 Silverbeard 砍得遍體鱗傷的時候是誰幫他縫合包紮的？也是俺！」")
                remove_answer("兄弟")
                add_answer({"Silverbeard", "生活"})
            elseif answer == "Silverbeard" then
                add_dialogue("「噢，那只是個脾氣暴躁的老海盜罷了。如果他識相的話，現在八成已經死透了！」")
                remove_answer("Silverbeard")
            elseif answer == "生活" then
                add_dialogue("「是啊，那時候的日子可真不一樣……」Mole 回想起往事，眼神一時有些迷離。最後他說道：「也許俺把友誼會那套逼得太緊了，也許是俺太強求他了。俺很抱歉。要是他肯再給俺一次機會，俺八成會退出友誼會。他們並不像俺吹噓的那麼美好，他們比俺以前一起出海的海盜還要奸詐卑劣！」Mole 皺起眉頭。「你害俺心情全壞了。」")
                remove_answer("生活")
                set_flag(679, true)
                if get_flag(677) then
                    add_answer("他很想念你")
                end
            elseif answer == "他很想念你" then
                add_dialogue("你將 Blacktooth 所說的話轉告了 Mole。這名歷盡風霜的老海盜神情頓時一變，彷彿你剛送了他一束鮮花似的。")
                add_dialogue("「你一定是在開玩笑吧！Blackie 想念俺？俺還以為他恨不得把俺生吞活剝呢！俺得出去散散步，說不定正好能碰上那老傢伙！陌生人，多謝你把這消息告訴俺。」")
                add_dialogue("說罷，Mole 轉身離開，腳步輕快地小跑起來。")
                remove_answer("他很想念你")
                set_schedule_type(227, 12)
                return
            elseif answer == "告辭" then
                add_dialogue("「再見了，陌生人。」")
                break
            end
        end
    elseif eventid == 0 then
        var_0004 = get_schedule_type(get_npc_name(227))
        if var_0004 == 11 then
            var_0005 = random2(4, 1)
            if var_0005 == 1 then
                var_0006 = "「哈！」"
            elseif var_0005 == 2 then
                var_0006 = "「且慢！」"
            elseif var_0005 == 3 then
                var_0006 = "「該死！」"
            elseif var_0005 == 4 then
                var_0006 = "「該死的鸚鵡屎……」"
            end
            bark(227, var_0006)
        else
            utility_npc_random_bark_1070(227)
        end
    end
    return
end