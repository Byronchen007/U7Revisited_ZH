--- Best guess: Manages Komor's dialogue in Paws, a bitter beggar discussing his past as a farmer, his friendship with Fenn, and disdain for The Fellowship.
function npc_komor_0174(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_KOMOR)
        var_0000 = get_lord_or_lady()
        var_0001 = npc_id_in_party(NPC_FENN)
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(FLAG_MET_KOMOR) then
            add_dialogue("你看見一名倚著枴杖的乞丐。他的雙眼因滿腔苦楚而如鑽石般閃著寒光。")
            set_flag(FLAG_MET_KOMOR, true)
        else
            add_dialogue("「美好的一天， " .. var_0000 .. "？」Komor 問道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Komor。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是個舞者， " .. var_0000 .. "。」他實在繃不住臉，笑得差點從枴杖上摔下來。")
                add_answer("乞丐")
                if var_0001 then
                    second_speaker(175, 0, "「哈！哈！哈！哈！哈！哈！這笑話可真夠絕的，Komor！」")
                end
            elseif answer == "乞丐" then
                add_dialogue("「我並非生來就是乞丐。就像 Fenn 和 Merrick 一樣，我也曾是個農夫。但世道越變越糟，而在 Paws 的日子總是這般艱難。」")
                add_answer({"施捨", "Paws", "Merrick", "Fenn"})
                remove_answer("乞丐")
            elseif answer == "Fenn" then
                add_dialogue("「我和 Fenn 是死黨，直到進棺材的那天都會是。我們共享著彼此那片一望無際的『鉅額財富』。」")
                remove_answer("Fenn")
                add_answer({"財富", "死黨"})
                if var_0001 then
                    second_speaker(175, 0, "「哈！哈！哈！哈！憑你這張利嘴，真該上戲台表演去！」")
                end
            elseif answer == "死黨" then
                add_dialogue("「我和 Fenn 打從在襁褓裡起就是好朋友了。」")
                if var_0001 then
                    add_dialogue("「我敢打賭，你肯定沒料到我們會落得這步田地吧。對吧，Fenn？」")
                    second_speaker(175, 0, "「作夢都想不到啊，Komor。」")
                end
                remove_answer("死黨")
            elseif answer == "財富" then
                add_dialogue("「沒錯，Fenn 和我共享我們擁有的一切。全部加起來，就是身上的這身破衣裳，還有喉嚨裡的濃痰！」")
                remove_answer("財富")
            elseif answer == "Merrick" then
                add_dialogue("「他是個徹頭徹尾的混帳東西。Merrick 背棄了我們，現在每晚都能睡在溫暖舒適的床上。那可是我們倆好久都沒享受到的福氣了。」")
                add_answer({"床", "背棄"})
                remove_answer("Merrick")
            elseif answer == "Paws" then
                add_dialogue("「簡直是人間仙境，不是嗎？」")
                remove_answer("Paws")
            elseif answer == "背棄" then
                add_dialogue("「比這副悲慘苟活的模樣更叫人噁心的，就是看 Merrick 在我們身邊嗅來嗅去，還想拉我們入夥！這該死的寄生蟲！」")
                remove_answer("背棄")
            elseif answer == "床" then
                add_dialogue("「Merrick 睡在友誼會開辦的收容所裡。他們還管他吃喝呢。不過他得先入會，他們才肯施以援手。」")
                add_answer({"友誼會", "收容所"})
                remove_answer("床")
            elseif answer == "收容所" then
                add_dialogue("「收容所？就是那棟塞滿了搖尾乞憐的偽君子的大房子。你應該不難找到！」")
                remove_answer("收容所")
            elseif answer == "友誼會" then
                add_dialogue("「我們本也可以加入的，但那幫人實在噁心透頂。表現得這麼假惺惺的親切，背後一定沒安好心。有些底線我們死也不會妥協，哪怕是為了活命。」")
                remove_answer("友誼會")
            elseif answer == "施捨" then
                add_dialogue("「你能施捨我一點錢嗎？」")
                if ask_yes_no() then
                    add_dialogue("要給多少？")
                    save_answers()
                    var_0002 = ask_multiple_choice({"要給多少？", "5", "4", "3", "2", "1", "0"})
                    var_0002 = tonumber(var_0002) or 0
                    var_0003 = count_objects(-357, 644, -359, -359)
                    if var_0003 >= var_0002 and var_0002 ~= 0 then
                        var_0004 = remove_party_items(true, 359, 644, 359, var_0002)
                        if var_0004 then
                            add_dialogue("「謝謝你， " .. var_0000 .. ".\"")
                        else
                            add_dialogue("「不知怎麼的，我拿不到你的錢。」")
                        end
                    else
                        add_dialogue("「哼！你根本沒那麼多金幣！你簡直跟我一樣窮！」")
                    end
                    restore_answers()
                else
                    add_dialogue("「好吧。走吧，去過你安寧幸福的日子吧。」")
                end
                remove_answer("施捨")
            elseif answer == "告辭" then
                add_dialogue("「抬頭挺胸， " .. var_0000 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        var_0006 = get_schedule_type(get_npc_name(NPC_KOMOR))
        var_0007 = random2(4, 1)
        if var_0006 == 11 then
            if var_0007 == 1 then
                var_0008 = "「行行好，賞個銅板給可憐人吧？」"
            elseif var_0007 == 2 then
                var_0008 = "「好心人，施捨一點吧？」"
            elseif var_0007 == 3 then
                var_0008 = "「行善積德會給你帶來好運的！」"
            elseif var_0007 == 4 then
                var_0008 = "「朋友，能給點錢嗎？」"
            end
            bark(NPC_KOMOR, var_0008)
        else
            utility_npc_random_bark_1070(NPC_KOMOR)
        end
    end
end
