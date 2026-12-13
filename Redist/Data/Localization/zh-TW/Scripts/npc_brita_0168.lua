--- Best guess: Manages dialogue with Brita, who runs the Fellowship shelter in Paws, covering her role, Feridwyn's dedication, and the venom theft involving her son Garritt.
function npc_brita_0168(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_BRITA)
        var_0000 = get_lord_or_lady()

        -- Greeting first so the dialogue box always has text.
        if not get_flag(FLAG_MET_BRITA) then
            add_dialogue("一名神情嚴肅、毫無笑意的女子回望著你。")
            set_flag(FLAG_MET_BRITA, true)
        else
            add_dialogue("「向你問安， " .. var_0000 .. "，」你聽見 Brita 說道。")
        end

        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if heard of theft and not solved
        if get_flag(FLAG_STOLEN_VENOM) and not get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("竊賊")
        end
        -- usecode: venom found if case solved or player has venom
        if get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("尋獲毒液")
        end
        var_0001 = is_object_in_party_inventory(SHAPE_SILVER_SERPENT_VENOM)
        if var_0001 then
            add_answer("尋獲毒液")
        end
        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我是 Brita。」")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「我協助我的丈夫 Feridwyn 經營友誼會在 Paws 的收容所。」")
                add_answer({"Paws", "收容所", "友誼會", "Feridwyn"})
            elseif var_0003 == "Feridwyn" then
                if not get_flag(FLAG_GARRITT_PARENTS_SECRET) then
                    add_dialogue("「我的丈夫是個好人，他無私地奉獻自己來幫助這座鎮上的窮人，儘管那些人並不懂得感恩。他是個好人，也是位盡忠職守的友誼會成員。」")
                else
                    add_dialogue("「我的丈夫是我這輩子見過最高尚的人。」")
                    var_0002 = npc_id_in_party(NPC_FERIDWYN)
                    if var_0002 then
                        switch_talk_to(NPC_FERIDWYN)
                        bark(NPC_FERIDWYN, "「別把妻子驕傲的誇讚太當真了，善良的聖者。我只是個平凡人，盡己所能罷了。」")
                        hide_npc(NPC_FERIDWYN)
                        switch_talk_to(NPC_BRITA)
                    end
                end
                remove_answer("Feridwyn")
            elseif var_0003 == "友誼會" then
                if not get_flag(FLAG_JOIN_FELLOW) then
                    add_dialogue("「你應該找我的丈夫談談友誼會的事。我敢肯定，他對你說的話一定會讓你深感佩服。」")
                else
                    add_dialogue("「得知你已加入友誼會，正好印證了我早已確信的事實：友誼會正是我們引領不列顛尼亞邁向美好新未來的道路。你加入我們的消息正傳遍四方！」")
                end
                remove_answer("友誼會")
            elseif var_0003 == "收容所" then
                add_dialogue("「經營這座收容所對我和丈夫來說十分辛勞，但能減輕那些比我們不幸之人的苦痛，這一切努力都是值得的。」")
                remove_answer("收容所")
            elseif var_0003 == "Paws" then
                add_dialogue("「Paws 裡發生的大小事我們都略有所聞。如果我不知道，那我丈夫也一定清楚。你有特別想打聽誰的消息嗎？」")
                var_0003 = ask_yes_no()
                if var_0003 then
                    add_dialogue("「我知道這些人的情況：」")
                    add_answer({"Polly", "Camille", "Alina"})
                else
                    add_dialogue("「自己去觀察並判斷他人也是件好事。」")
                end
                remove_answer("Paws")
            elseif var_0003 == "Alina" then
                add_dialogue("「Alina 和她的嬰兒一起住在收容所裡，真是可憐。她的丈夫是個卑劣的竊賊，此刻還在大牢裡蹲著呢。不過等我們說服她加入友誼會後，我們就會幫她把生活步上正軌。你也知道，她不夠聰明，看不出這麼做對自己有什麼好處，必須好好地教導一番才行。」")
                remove_answer("Alina")
            elseif var_0003 == "Camille" then
                add_dialogue("「Camille 是個務農的寡婦。她總愛活在過去，恪守舊時的美德，還質疑友誼會的行事之道。你也知道，這些鄉下人就是這麼迷信，這都是他們才智低劣所致。她甚至沒察覺到她那兒子 Tobias 長大後成了多麼頑劣的小混混！一點都不像我們的兒子 Garritt。」")
                add_answer({"Garritt", "Tobias"})
                remove_answer("Camille")
            elseif var_0003 == "Tobias" then
                add_dialogue("「簡直是個可悲的小頑童，整天悶悶不樂地生悶氣。不過話說回來，也得體諒他沒有父親能好好管教他。」")
                remove_answer("Tobias")
            elseif var_0003 == "尋獲毒液" then
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「你是說在 Garritt 的隨身物品裡搜出了那瓶毒液？我不相信！難道你在說我兒子是個騙子兼小偷嗎？我絕不相信！慢走不送！」")
                    clear_answers()
                    abort()
                else
                    add_dialogue("「原來 Garritt 承認是他偷了那瓶毒液。我真不敢相信！我實在不知該說什麼才好。」")
                    add_answer("Garritt")
                end
                remove_answer("尋獲毒液")
            elseif var_0003 == "Garritt" then
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("Brita 眉開眼笑。「Garritt 是個很棒的兒子。我們從小就教導他遵循友誼會的價值觀，他的優異品德也得到了回報。」")
                    add_answer("回報")
                else
                    add_dialogue("Brita 的眉頭皺得比剛才更緊了。「要我說，這全是一場存心陷害我寶貝兒子的陰謀。要不是你來到這座鎮上，整件事根本就不會發生！」")
                end
                remove_answer("Garritt")
            elseif var_0003 == "回報" then
                add_dialogue("「Garritt 吹奏排笛可真是天賦異稟！那簡直是天賜的才華！」")
                remove_answer("回報")
            elseif var_0003 == "Polly" then
                add_dialogue("「Polly 經營當地的小酒館是為了能多接近人群。她是個孤單的靈魂，總覺得世上沒有任何人真心渴望她的愛。一想到她我就難過不已。其實只要她肯加入友誼會，就能找到她夢寐以求的所有情誼。」")
                remove_answer("Polly")
            elseif var_0003 == "竊賊" then
                add_dialogue("「我們的一位成員，名叫 Morfin 的當地商人，有一批銀蛇毒液被人偷走了。倒不是我在意那毒液本身，但這難道不令人震驚嗎？」")
                set_flag(FLAG_MORFIN_TAUNTED_AVATAR, true)
                remove_answer("竊賊")
                add_answer("蛇毒")
            elseif var_0003 == "蛇毒" then
                add_dialogue("「我個人從沒見過那東西，也不曉得它對人會有什麼作用，但絕對不可能是什麼好東西！」")
                remove_answer("蛇毒")
            elseif var_0003 == "告辭" then
                add_dialogue("「願你與友誼會同行，聖者。」")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_BRITA)
    end
end
