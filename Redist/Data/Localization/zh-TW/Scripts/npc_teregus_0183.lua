--- Best guess: Manages Teregus's dialogue in Terfin, a gargoyle caretaker of the altars, concerned about threats to them and Inamo's fate.
function npc_teregus_0183(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(183)
        var_0000 = get_player_name()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(575) then
            add_answer("證據")
        end
        if not get_flag(586) and get_flag(569) then
            add_answer("Inamo")
        end
        if not get_flag(584) then
            add_dialogue("你看見一隻正值壯年的有翼石像鬼。")
            add_dialogue("「你好，人類！歡迎來到祭壇之殿。不知有何能效勞之處？」")
            set_flag(584, true)
        else
            add_dialogue("「你回來了！很高興再次見到你，人類，」Teregus 說：「歡迎來到祭壇之殿。不知有何需要協助？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我名為 Teregus。」")
                set_flag(586, true)
                if get_flag(569) then
                    add_answer("Inamo")
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「負責照料控制、熱情與勤勉祭壇。此職責任重大。於此動盪之時尤為重要。」")
                add_answer({"祭壇", "動盪"})
            elseif answer == "動盪" then
                add_dialogue("「近來城中多有紛爭。祭壇信條之信徒與友誼會信徒之間關係甚為緊張。近聞有人圖謀威脅祭壇之傳言。」")
                add_answer({"傳言", "友誼會"})
                remove_answer("動盪")
            elseif answer == "友誼會" then
                var_0001 = is_dead(get_npc_name(184))
                if var_0001 then
                    add_dialogue("「欣聞現由 Quan 執掌此地分會。雖覺其誤入歧途，但自 Runeb 離去後，彼實為通情達理許多之石像鬼。」")
                else
                    add_dialogue("「對友誼會之理念心存戒慎。彼等追尋和合卻忽視祭壇，且日漸失卻對古道之敬意。雖非惡徒。此地分會乃由 Quan 與 Runeb 掌理。」")
                end
                add_answer({"Runeb", "Quan"})
                remove_answer("友誼會")
            elseif answer == "傳言" then
                var_0001 = is_dead(184)
                if var_0001 then
                    add_dialogue("「痛惜失去 Runeb。然此或許乃是最好的結局。能免於祭壇受損，實令人欣喜萬分。」")
                else
                    add_dialogue("「聞城中有人圖謀毀壞祭壇之實體象徵。此固不同於真正摧毀控制、熱情與勤勉之根本信條，然對我等而言仍是不祥之兆。若時間充裕，盼能為我等查明主謀為何人。待你探明其計謀後，請攜證據回報。若蒙相助，不勝感激。」")
                    set_flag(595, true)
                end
                remove_answer("傳言")
            elseif answer == "證據" then
                add_dialogue("「莫非帶來了關於那些傳言的證據？」")
                var_0002 = ask_yes_no()
                if var_0002 then
                    add_dialogue("「太好了！請讓我一觀。」")
                    add_dialogue("你將你在 Sarpling 店裡找到、來自 Runeb 的紙條交給他。")
                    add_dialogue("「啊，Runeb。早已有所懷疑。他總是不擇最暴力之手段去掠奪更多。」")
                    add_dialogue("他嘆了口氣。")
                    add_dialogue("「懇請你持此證據與之對質。若非如此，恐難揭露真相。人類，請務必做好萬全準備，因無人知曉他會作何反應。」")
                    add_dialogue("他搖了搖頭。")
                    add_dialogue("「對和平解決此事不抱希望。感謝你的協助。」")
                    var_0003 = false
                else
                    add_dialogue("「尚未有所發現？唉，也罷。若有任何異常發現，請再回來。一旦掌握線索，建議立即與嫌疑人對質。盼能在祭壇受損前阻止此人。」")
                end
                remove_answer("證據")
            elseif answer == "Quan" then
                add_dialogue("「痛心 Quan 投身友誼會，人類。他年少時本是良善之石像鬼，然日後誤交損友。近數年來多沉溺於自大與享樂之中。實為可惜。」")
                remove_answer("Quan")
            elseif answer == "Runeb" then
                add_dialogue("「實乃可悲之境。曾盼能挽救於他。他向來桀驁不馴，近數年來更是變本加厲，似乎總想挑起爭端。加入友誼會後，更藉此尋得了以強凌弱的藉口。」")
                remove_answer("Runeb")
            elseif answer == "Inamo" then
                add_dialogue("他哀傷地微笑著，但神情間流露出顯而易見的自豪。")
                if get_flag(570) then
                    add_dialogue("「曾是極為優秀的年輕石像鬼。我等眾人之驕傲。真希望能知曉是誰導致他如此不義的結局。」")
                else
                    add_dialogue("「甚為思念於他。自他尚未破蛋起便將其撫養長大。他對友誼會之分歧向來直言不諱。當時覺得讓他離開較為妥當。」")
                    add_dialogue("他嘆了口氣，隨即滿懷希望地抬起頭。")
                    add_dialogue("「莫非有他的消息？」")
                    var_0002 = ask_yes_no()
                    if var_0002 then
                        add_dialogue("「他可安好？」")
                        var_0004 = ask_yes_no()
                        if var_0004 then
                            add_dialogue("「甚好。盼能早日接獲他的音訊。」")
                        else
                            add_dialogue("「狀況不佳？太糟糕了！可有任何能幫上忙之處？」")
                            add_answer("為時已晚")
                        end
                    else
                        add_dialogue("「唉，真遺憾。苦候他的音訊久矣。」")
                    end
                end
                remove_answer("Inamo")
            elseif answer == "為時已晚" then
                add_dialogue("「為時已晚？何謂為時已晚？快告訴我究竟發生了何事！」")
                add_dialogue("他顯得十分心神不寧。")
                add_answer("遭謀殺")
                remove_answer("為時已晚")
            elseif answer == "遭謀殺" then
                add_dialogue("「遭謀殺？」")
                add_dialogue("他震驚於這噩耗，不禁倒退一步。")
                add_dialogue("「遭謀殺？難以置信。他並無真正的仇敵啊！」")
                add_dialogue("他沉重地嘆了口氣。")
                add_dialogue("「請告訴我，究竟發生了什麼事。」")
                add_dialogue("你向他講述了 Inamo 死亡的詳情。他再度嘆了口氣。")
                add_dialogue("「石像鬼的性命竟如此白白斷送。若你查明究竟是誰欲置他於死地，請務必告知，不勝感激。」")
                add_dialogue("他沉默了片刻，試圖接受這個事實。")
                add_dialogue("「抱歉。需要些時間哀悼。請容後再來。」")
                add_dialogue("他轉過身去。")
                remove_answer("遭謀殺")
                set_flag(570, true)
                return
            elseif answer == "祭壇" then
                remove_answer("祭壇")
                add_dialogue("「吾乃三原則祭壇之看守人兼領袖。不知是否願行奉獻？」")
                var_0002 = ask_yes_no()
                if var_0002 then
                    add_dialogue("「甚好。你想向哪一座祭壇奉獻？」")
                    save_answers()
                    add_answer({"勤勉", "熱情", "控制"})
                else
                    add_dialogue("「啊。或許下回再行奉獻。」")
                end
            elseif answer == "勤勉" or answer == "熱情" or answer == "控制" then
                add_dialogue("「極佳之選。若奉獻 5 枚金幣，吾可為你於神龕前冥想祈福。可願奉獻 5 枚金幣？」")
                var_0002 = ask_yes_no()
                if var_0002 then
                    var_0005 = remove_party_items(true, 359, 644, 359, 5)
                    if var_0005 then
                        add_dialogue("「今夜必為你冥想祈福，人類。祝你旅途順遂。」")
                    else
                        add_dialogue("「身上沒有 5 枚金幣？待你籌得金幣後再行前來。祝你旅途諸事順遂。」")
                        add_dialogue("他慈祥地微笑著。")
                    end
                else
                    add_dialogue("「啊。有所誤會。深感抱歉。若改變主意，請隨時告知。」")
                    add_dialogue("他看起來有些失望。")
                end
                remove_answer({"勤勉", "熱情", "控制"})
                restore_answers()
            elseif answer == "告辭" then
                add_dialogue("「暫且道別了，人類。隨時歡迎再度歸來。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(183)
    end
    return
end