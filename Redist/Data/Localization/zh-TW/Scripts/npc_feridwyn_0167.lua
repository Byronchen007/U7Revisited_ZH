--- Best guess: Manages Feridwyn's dialogue in Paws, discussing a snake venom theft, The Fellowship shelter, and townspeople, with a focus on Tobias and Garritt's involvement.
function npc_feridwyn_0167(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_FERIDWYN)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion()
        var_0002 = false
        -- Inventory probe is safe (never throws); done after greeting setup below.
        var_0003 = false

        -- usecode: framing cutscene after met key townsfolk and not yet accused Tobias
        if get_flag(FLAG_PAWS_FRAME_READY) and not get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
            if not get_flag(FLAG_STOLEN_VENOM) then
                add_dialogue("「聖者！你可知商人 Morfin 遭竊了一批銀蛇毒液？這起竊案令鎮上眾人深感不安。」")
            else
                add_dialogue("「聖者！噢，聖者！我有消息要稟報！」")
            end
            add_dialogue("「犬子 Garritt 告訴我，Tobias 手中持有銀蛇毒液。我前去查探，果真在 Tobias 身上搜出了毒液！」")
            var_0004 = npc_id_in_party(NPC_MERRICK)
            if var_0004 then
                second_speaker(170, 0, "「沒錯！我可以作證，Feridwyn 所言句句屬實！」")
            end
            add_dialogue("「我早說過 Tobias 不是什麼好東西，如今證據確鑿。他就是那個一直加害我們誠實商人的竊賊！真不敢相信我竟然讓他接觸我的兒子！但願他會受到應有的懲處，好警戒這等引誘青年誤入歧途、背離友誼會正道之輩。」")
            add_dialogue("「我建議你立刻去與他母親談談！Camille 實在該好好管教她的孩子了！」")
            set_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS, true)
            set_flag(FLAG_TOBIAS_FRAMED, true)
            set_schedule_type(NPC_CAMILLE, 3)
            set_schedule_type(NPC_FERIDWYN, 11)
            utility_paws_check_frame_ready()
            clear_answers()
            return
        end

        if not get_flag(FLAG_MET_FERIDWYN) then
            add_dialogue("你看見一個身形矮小、駝背歪斜的男子。他將你上下打量了一番，才決定開口與你說話。")
            add_dialogue("「我早耳聞你將造訪我們小鎮，一直在等候你的到來。不過我必須坦白，我實在難以相信你就是真正的聖者。」")
            set_flag(FLAG_MET_FERIDWYN, true)
            utility_paws_check_frame_ready()
        else
            add_dialogue("「聖者，你又想與我談談了嗎？」Feridwyn 說道。")
        end

        add_answer({"告辭", "職業", "姓名"})
        if get_flag(FLAG_HEARD_ELIZABETH_ABRAHAM) then
            add_answer("Elizabeth 與 Abraham")
        end
        var_0003 = is_object_in_party_inventory(SHAPE_SILVER_SERPENT_VENOM)
        if var_0003 then
            var_0002 = true
            add_answer({"案件已破", "找到毒液"})
        end
        if get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer({"案件已破", "Tobias", "採取行動", "逮住 Garritt", "找到毒液"})
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我的名字是 Feridwyn。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我在這 Paws 鎮上，與內人 Brita 及犬子 Garritt 一同經營友誼會庇護所。」")
                add_answer({"Paws", "Garritt", "Brita", "庇護所", "友誼會"})
            elseif answer == "友誼會" then
                if not var_0001 then
                    add_dialogue("「你可有意加入？」")
                    var_0005 = ask_yes_no()
                    if var_0005 then
                        add_dialogue("「那你必須前去拜會 Britain 的 Batlin。他正是友誼會的創始人。」")
                    else
                        add_dialogue("「你尚未領悟，在友誼會的引領之下，你的生命能獲得多大的昇華。」")
                    end
                else
                    add_dialogue("「仁慈的聖者，感念你屈尊來到我們這座簡樸的小鎮。你也看得出，友誼會若要減輕不列顛尼亞不幸之人的苦難，仍有許多事要做。」")
                end
                remove_answer("友誼會")
            elseif answer == "庇護所" then
                add_dialogue("「這是全不列顛尼亞唯一專為救濟與照料窮苦之人而設的地方。這差事著實辛苦，但人總得努力讓自己配得上所期盼得到的回報。」")
                remove_answer("庇護所")
            elseif answer == "Brita" then
                if not get_flag(FLAG_MET_BRITA) then
                    add_dialogue("「她是位了不起的女性。你真該見見她。」")
                    var_0006 = npc_id_in_party(NPC_BRITA)
                    if var_0006 then
                        second_speaker(168, 0, "「我夫君真是嘴甜。其實是我們為友誼會效力的這份志業，使我們夫妻倆的心更緊密地連在一起。」")
                    end
                else
                    add_dialogue("「既然你已經見過內人 Brita，我相信你定會同意，世上再也找不到比她更虔誠踐行友誼會教誨的人了。」")
                end
                remove_answer("Brita")
            elseif answer == "Garritt" then
                add_dialogue("「所幸我們得以透過強調友誼會的教誨，好好教養兒子。Garritt 絕不會被困在這周遭的貧困之中。他在智識、靈性與道德上都將出類拔萃。而且他還很有才華呢！」")
                remove_answer("Garritt")
                add_answer("才華")
            elseif answer == "才華" then
                add_dialogue("「以他這年紀的少年而言，他的排笛吹得極好！Brita 和我都引以為傲。等他再長大些，說不定能進入 Britain 的音樂廳深造呢！」")
                remove_answer("才華")
            elseif answer == "Paws" then
                add_dialogue("「這小鎮地方不大，沒什麼特權也少有隱私，因此我們一家對 Paws 的每個人都瞭若指掌。你想打聽誰的消息嗎？我與鎮上諸人都頗為熟稔。」")
                remove_answer("Paws")
                add_answer({"乞丐", "庇護所住民", "農夫", "商人"})
            elseif answer == "商人" then
                add_dialogue("「那就是 Morfin、Andrew、Thurston 與 Beverlea。」")
                add_answer({"Beverlea", "Thurston", "Andrew", "Morfin"})
                remove_answer("商人")
            elseif answer == "Beverlea" then
                add_dialogue("「她是位雙目幾近失明的老婦人，在河東岸經營著一間古董店。」")
                remove_answer("Beverlea")
            elseif answer == "農夫" then
                add_dialogue("「那就是 Camille 和她的兒子 Tobias。」")
                add_answer({"Tobias", "Camille"})
                remove_answer("農夫")
            elseif answer == "乞丐" then
                add_dialogue("「喔，他們啊。Komor 和 Fenn。」Feridwyn 翻了個白眼。")
                add_answer({"Fenn", "Komor"})
                remove_answer("乞丐")
            elseif answer == "庇護所住民" then
                add_dialogue("「我們庇護所的住民有 Alina 和她的孩子，還有 Merrick。」")
                add_answer({"Merrick", "Alina"})
                remove_answer("庇護所住民")
            elseif answer == "Alina" then
                add_dialogue("「她丈夫目前人就在 Britain 某處，詳情我也不清楚。她還帶著一個年幼的孩子。」")
                remove_answer("Alina")
            elseif answer == "Elizabeth 與 Abraham" then
                if not get_flag(FLAG_EA_LEFT_JHELOM) then
                    add_dialogue("「真抱歉！你剛巧與他們擦身而過！Elizabeth 和 Abraham 方才還在此發放救濟金，但如今已動身前往 Jhelom 了。那裡目前還沒有友誼會分會，所以他們正把內在力量三聖道傳播至西方諸地！」")
                    set_flag(FLAG_EA_LEFT_PAWS_FOR_JHELOM, true)
                else
                    add_dialogue("「我已經好些日子沒見過 Elizabeth 和 Abraham 了。」")
                end
                remove_answer("Elizabeth 與 Abraham")
            elseif answer == "Thurston" then
                add_dialogue("「Thurston 是磨坊的主人。他若能多把心思放在營利上，生意本可以做得更好。」")
                remove_answer("Thurston")
            elseif answer == "Camille" then
                add_dialogue("「她是個可憐的寡婦——始終活在過去。說來真是遺憾。好在她丈夫留給她那座農莊，倒也還算能賺點錢。」")
                remove_answer("Camille")
            elseif answer == "Merrick" then
                add_dialogue("「他是友誼會扭轉人生的絕佳典範。目前他正棲身於我們的庇護所中。」")
                remove_answer("Merrick")
            elseif answer == "Morfin" then
                add_dialogue("「Morfin 是友誼會裡一名精明又勤勉的成員。他經營著鎮上的屠宰場，同時也是位蛇毒商人。」")
                add_answer("蛇毒")
                remove_answer("Morfin")
            elseif answer == "Andrew" then
                add_dialogue("「Andrew 是個如此樂天的年輕人，絲毫沒有察覺自身纏身的種種難題。」")
                remove_answer("Andrew")
            elseif answer == "Tobias" then
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「鎮上的一個小混混。平時我絕不會讓 Garritt 與這等惹事精來往，但友誼會教導我成為一名寬容的父親。況且，和我兒子結交或許對那小子也有點好處，誰曉得呢？」")
                else
                    add_dialogue("「就算 Tobias 沒有親手偷走毒液又如何？這起竊案正是因他對我兒子的不良影響而起。雖說他的行徑差一點才構成犯罪，但我依然歸咎於 Tobias。」")
                end
                remove_answer("Tobias")
            elseif answer == "Fenn" then
                add_dialogue("「Fenn 是個拒絕友誼會一切援助的乞丐，真是可悲至極。就連他昔日的朋友 Merrick 如今也勸不動他了。」")
                remove_answer("Fenn")
            elseif answer == "Komor" then
                add_dialogue("「Komor 是我這輩子見過最令人厭惡的男人，簡直滿腹怨懟。在我認識他的這段日子裡，Komor 對我說過的每一句話，充其量都只是毫不掩飾的冷嘲熱諷。」")
                remove_answer("Komor")
            elseif answer == "案件已破" then
                if get_flag(FLAG_VENOM_CASE_SOLVED) or var_0002 then
                    add_dialogue("「幸虧你追查到底，我們總算能將這樁蛇毒竊案拋諸腦後了。我會親自處置我兒子的。此事就別再提了。」")
                else
                    add_dialogue("「謝天謝地，多虧我那明察秋毫的兒子 Garritt，這樁蛇毒竊案終於水落石出。老實說，我自個兒早就懷疑 Tobias 了。」")
                end
                remove_answer("案件已破")
            elseif answer == "蛇毒" then
                add_dialogue("「鎮上的商人 Morfin 告訴我，他有一批銀蛇毒液遭竊了。竊賊至今逍遙法外，務必多加提防！當然，我實在不懂怎麼會有人想要那種卑劣的毒物，那東西對健康肯定沒好處。」")
                set_flag(FLAG_STOLEN_VENOM, true)
                remove_answer("蛇毒")
            elseif answer == "採取行動" then
                add_dialogue("「我向你保證，我定會對犬子施以必要的管教，確保他從鎮上地痞那裡學來的這身惡習，絕不會再驚擾這個社區。」")
                remove_answer("採取行動")
            elseif answer == "找到毒液" then
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「你是在 Garritt 的私物裡找到那個毒液小瓶的？我真是震驚！我簡直難以置信！我——非常抱歉。」")
                else
                    add_dialogue("「你真是個足智多謀的人。遺憾的是，你的發現令我深感痛心。」")
                end
                remove_answer("找到毒液")
            elseif answer == "逮住 Garritt" then
                add_dialogue("「你說我兒子已經承認偷了毒液？！我真不知該說什麼才好。多謝你，聖者，替我揭開了真相。」")
                remove_answer("逮住 Garritt")
            elseif answer == "告辭" then
                add_dialogue("「願你與友誼會同行。」")
                if var_0003 then
                    add_dialogue("你意識到，真相立方體並沒有揭露出任何連 Feridwyn 自己都不相信的事。他不過是守護者旗下眾多無辜盲從的追隨者之一。")
                end
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_FERIDWYN)
    end
end
