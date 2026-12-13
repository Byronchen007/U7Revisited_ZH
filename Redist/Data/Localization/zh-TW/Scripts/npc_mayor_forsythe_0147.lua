--- Best guess: Handles dialogue with Mayor Forsythe, a cowardly ghost in Skara Brae, discussing the Liche Horance, the fire caused by Caine, and the plan to trap the Liche. Includes conditional sacrifice dialogue and leading Forsythe to the Well of Souls.
function npc_mayor_forsythe_0147(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(147)
        var_0000 = false
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(147) --- Guess: Gets schedule
        if not get_flag(443) then
            add_dialogue("你看見一個幽靈般的男子蜷縮在角落。他以自衛的姿態高舉著一枚生命十字架，驚慌失措地環顧四周，卻絲毫沒有注意到你。")
            abort()
        end
        if npc_id_in_party(147) then
            add_answer("離隊")
            var_0005 = find_nearby(0, 30, 748, 356) --- Guess: Checks well interaction
            if var_0005 then
                add_dialogue("他望進井裡那片漩渦般翻騰的受困靈魂之池，剛剛重拾的決心似乎又動搖了。「或許這並不是什麼好主意。你確定我非得這麼做不可嗎？」")
                add_dialogue("你點了點頭。他的決心再次堅定起來。")
                add_dialogue("「是的，你說得太對了。沒時間多說廢話，沒時間猶豫不決，沒時間……」他發現你並不買帳他拖延時間的把戲。")
                add_dialogue("「好吧，就是現在了。」他朝井邊走去。「我想我生前並不是個稱職的好市長。」 Forsythe 雙頰沉重地垂了下來。")
                add_dialogue("「至少在死後，我能為自己留下名聲，好好盡一次職責。」話音剛落，他便消失了身影。")
                add_dialogue("井中的靈魂紛紛衝出禁錮，只留下那件強大神器焦黑的殘骸。")
                mech_sacrifice_well_0907() --- Guess: Frees souls from well
            else
                add_dialogue("「你只需引領我前往那口井，我便會履行我的職責。」他似乎已經坦然接受了自己的命運。")
            end
            abort()
        end
        var_0006 = get_lord_or_lady()
        if get_flag(408) then
            add_answer("犧牲")
        end
        if not get_flag(409) then
            if not get_flag(410) then
                if not get_flag(411) then
                    if not get_flag(412) then
                        if not get_flag(416) then
                            if not get_flag(414) then
                                if not get_flag(413) then
                                    if not get_flag(417) then
                                        set_flag(418, true)
                                    else
                                        var_0007 = "Caine"
                                        var_0008 = "Caine"
                                    end
                                else
                                    var_0007 = "Rowena"
                                    var_0008 = "Rowena"
                                end
                            else
                                var_0007 = "Trent"
                                var_0008 = "Trent"
                            end
                        else
                            var_0007 = "Mordra 女士"
                            var_0008 = "Mordra 女士"
                        end
                    else
                        var_0007 = "Quenton"
                        var_0008 = "Quenton"
                    end
                else
                    var_0007 = "女侍 Paulette"
                    var_0008 = "Paulette"
                end
            else
                var_0007 = "烈酒桶的 Markham"
                var_0008 = "Markham"
            end
        else
            var_0007 = "那名擺渡人"
            var_0008 = "擺渡人"
        end
        if not get_flag(426) then
            if var_0001 == 0 and var_0001 == 1 then
                if var_0002 == 14 then
                    add_dialogue("這名男子顯得異常放鬆，甚至放鬆得有些詭異。他對你的搭話也毫無反應，看來他並無法掌控自己的行動。")
                    abort()
                elseif var_0002 ~= 10 then
                    add_dialogue("「不！退後！求你離我遠一點！」市長看起來驚恐萬分。看來你暫時只能放棄從他口中套出什麼有用情報了。")
                    abort()
                end
            end
        end
        if not get_flag(460) then
            if not get_flag(426) then
                add_dialogue("你看見一個中年幽靈蜷縮在這間燒毀房間的角落。他從頭到腳抖個不停，當你走近時，他猛然跳出來，對著你的臉揮舞著生命十字架。")
                add_dialogue("「休想抓到我，骯髒的孽畜！退後，我叫你退後！以美德之名，退後！」他逐漸察覺這舉動除了讓你吃驚之外毫無作用，於是更加仔細地朝你望來。他看看你，又看看牆上你的畫像，來回端詳了好幾遍，瞇起雙眼，直到他如釋重負地睜大眼睛。")
                add_dialogue("「喔，感謝你的到來。不列顛王終於召來你幫助我們了。」他顯然正陷入某種妄想之中。「我是市長 Forsythe。你覺得打敗那個巫妖需要花很久嗎？」")
            else
                add_dialogue("「啊，你好， " .. var_0006 .. "。請問有什麼我可以效勞的嗎？」")
            end
            set_flag(460, true)
        else
            if get_flag(418) then
                if get_flag(426) then
                    add_dialogue("那個巫妖已經被消滅了嗎？ ")
                end
                add_dialogue("「啊，是的，尊貴的聖者。很高興能再次見到你。 " .. var_0006 .. " 我能為像你這樣偉大的人物效什麼勞呢？」他深深鞠了一躬。")
            else
                add_dialogue("「向你致意， " .. var_0006 .. "。」市長心不在焉地對你笑了笑。")
            end
        end
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(426) then
            add_answer("巫妖")
        end
        while true do
            var_0009 = get_answer()
            if var_0009 == "姓名" then
                add_dialogue("「正如我告訴過你的，我的名字是 Forsythe。」")
                remove_answer("姓名")
            elseif var_0009 == "職業" then
                add_dialogue("他似乎對你的問題感到困惑。「我不是已經說過了嗎？我是這座城鎮的市長。」")
                if get_flag(380) then
                    add_answer("受苦者")
                end
            elseif var_0009 == "巫妖" then
                add_dialogue("「唉呀，是的，那巫妖一直是我們可憐城鎮的駭人災禍。起初他喚醒亡靈，趕走了所有訪客。接著為了阻止他，整座城鎮又在一場可怕的大火中付之一炬。好吧，嚴格來說這並不全是他的錯，但總之，當時總得想辦法對付他啊。」 Forsythe 看起來有些慌亂。")
                remove_answer("巫妖")
                add_answer("他的錯")
                if not var_0000 then
                    add_answer("火災")
                end
            elseif var_0009 == "他的錯" then
                add_dialogue("「這個嘛，這場火災其實是那位煉金術士引起的！」")
                remove_answer("他的錯")
            elseif var_0009 == "受苦者" then
                add_dialogue("「這就是我們對 Caine 的稱呼。他正是引發那場大火的煉金術士。」")
                if not var_0000 then
                    add_answer("火災")
                end
                remove_answer("受苦者")
            elseif var_0009 == "火災" then
                add_dialogue("他把手搭在你的肩上低聲說道：「我們的治療師 Mordra 女士以為她找到了徹底除掉 Horance 的辦法。我們只需要打造一個金籠子……還是舊籠子來著？唉，無所謂了。」")
                add_dialogue("「我們做好這個籠子後，得有人……」他對你露出一抹微笑，「……把它降進靈魂之井裡做些什麼處置。完成之後，你只需在深夜趁巫妖不備時，迅速將籠子緊緊扣住他。聽起來很簡單吧，是不是？」")
                add_dialogue("「嗯，接下來，你只要把那位煉金術士調製的魔法藥液澆在他身上就行了。」他說到這裡停頓了一下，神情略顯尷尬。")
                add_dialogue("「看來我把配方告訴煉金術士的時候，把比例記錯了一點。總之，這對你來說肯定易如反掌。我想你還是趕緊動身吧， Mordra 女士能告訴你的遠比我多得多。不過可得小心些，她是個危險的老太婆。」")
                var_0000 = true
                remove_answer("火災")
                if get_flag(426) then
                    add_dialogue("「當然，這些事你如今全都已經妥善解決了！」他優雅地微笑著。")
                else
                    add_answer({"比例", "Mordra 女士", "Horance"})
                end
            elseif var_0009 == "比例" then
                add_dialogue("「那是好久以前的事了，我幾乎記不太清楚。一點點治療藥水、少許隱形藥水，還有……對了，『整整一噸』的曼陀羅根精華！」")
                remove_answer("比例")
            elseif var_0009 == "Horance" then
                add_dialogue("「嗯，如果我對這些巫妖的傳聞沒搞錯的話，原本仁慈善良的法師 Horance，如今已經變成了一名陰險、駭人的不死法師。」他居高臨下地微笑道。「快去吧。要是你需要更多消息，儘管去問 Mordra。」")
                remove_answer("Horance")
            elseif var_0009 == "Mordra 女士" then
                add_dialogue("「她就住在對街，能為你提供除掉巫妖所需的一切協助。真是萬分感謝你。很高興能與你交談。再見。」他急忙縮回角落，再度舉起生命十字架護在身前。")
                remove_answer("Mordra 女士")
                abort()
            elseif var_0009 == "犧牲" then
                if not get_flag(415) then
                    if not get_flag(418) then
                        add_dialogue("「喔，天哪，不。我想我並不是這件差事的合適人選。對，絕對不是我。也許你該先去問問所有鎮民。要是他們誰都不肯做，我或許才會考慮看看。沒錯，就這樣，你先去問問其他人，再回來告訴我那位可憐的冤大頭是誰吧。」他為自己的機智得意地笑了起來。")
                        set_flag(415, true)
                    else
                        npc_forsythe_sacrifice_0906() --- Guess: Progresses quest
                    end
                else
                    if not get_flag(418) then
                        add_dialogue("當你請求市長為了子民的福祉而自我犧牲時，他的雙眼焦躁地四處張望。「還有一個人你漏了去問。去找到 " .. var_0007 .. "。然後再回來，到時再看情況。」幽靈般的冷汗從他虛幻的額頭滴落。")
                        add_answer(var_0008)
                    else
                        npc_forsythe_sacrifice_0906() --- Guess: Progresses quest
                    end
                end
                remove_answer("犧牲")
            elseif var_0009 == "Caine" then
                add_dialogue("「只要往東北岸附近尋找那個隕石坑，你就能在那裡找到他了。」")
                remove_answer(var_0008)
            elseif var_0009 == "Rowena" then
                add_dialogue("「鎮上的治療師提過， Rowena 正坐在西北角黑暗之塔裡的王座上。」")
                remove_answer(var_0008)
            elseif var_0009 == "離隊" then
                add_dialogue("「如你所願！」")
                remove_from_party(147) --- Guess: Sets object state
                set_schedule_type(147, 11) --- Guess: Sets object behavior
            elseif var_0009 == "Trent" then
                add_dialogue("「Trent 就在鐵匠鋪裡，離這兒不遠，就在馬路對面。」")
                remove_answer(var_0008)
            elseif var_0009 == "Mordra 女士" then
                add_dialogue("「她在自己家裡就能找到，就在馬路正對面。」")
                remove_answer(var_0008)
            elseif var_0009 == "Quenton" then
                add_dialogue("「Quen 幾乎整天都待在渡口附近的烈酒桶酒館裡。」")
                remove_answer(var_0008)
            elseif var_0009 == "Paulette" then
                add_dialogue("「啊，那位可愛的姑娘正是渡口旁烈酒桶酒館的女侍。」")
                remove_answer(var_0008)
            elseif var_0009 == "Markham" then
                add_dialogue("「那個脾氣古怪的傢伙經營著烈酒桶酒館。你在渡口附近就能找到。」")
                remove_answer(var_0008)
            elseif var_0009 == "擺渡人" then
                add_dialogue("「這個嘛，你究竟是怎麼來到這座島上的？沒錯，就是『那位』擺渡人。他就在東南方 Skara Brae 的渡船上。」")
                remove_answer(var_0008)
            elseif var_0009 == "告辭" then
                add_dialogue("「喔，對了。要是我有什麼漏說的事，你隨時可以回來問我，好嗎。」見你準備離去，他深深嘆了口氣，隨即又回到角落裡繼續守望。")
                abort()
            end
        end
    elseif eventid == 0 then
        abort()
    end
end