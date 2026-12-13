--- Best guess: Manages Tobias's dialogue in Paws, a young boy accused of theft, defending his innocence and expressing distrust of The Fellowship.
function npc_tobias_0178(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_TOBIAS)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_type(get_npc_name(NPC_TOBIAS))
        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if heard of theft (530) and not solved (536)
        if get_flag(FLAG_STOLEN_VENOM) and not get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("竊賊")
        end
        -- usecode: venom if framed by Feridwyn (540) and not solved (536)
        if get_flag(FLAG_TOBIAS_FRAMED) and not get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("毒液")
        end
        if not get_flag(FLAG_MET_TOBIAS) then
            add_dialogue("你看見一個悶悶不樂的少年，似乎不太敢正眼看你。")
            add_dialogue("「真是求之不得啊，又一個聖者。」他壓低聲音嘀咕著。")
            set_flag(FLAG_MET_TOBIAS, true)
            utility_paws_check_frame_ready()
        else
            -- usecode: after case solved (536) he greets you as Avatar
            if get_flag(FLAG_VENOM_CASE_SOLVED) then
                add_dialogue("「有什麼事嗎，聖者？」Tobias 問道。")
            else
                add_dialogue("「你想幹嘛？」Tobias 問道。")
            end
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                if get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「我還是 Tobias！」")
                else
                    add_dialogue("「我叫 Tobias。我看你大概是想讓我相信你是什麼大人物吧。」")
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我年紀還小，沒有正式工作。只是在農場幫母親幹活罷了。」")
                add_answer({"農場", "母親"})
            elseif answer == "母親" then
                add_dialogue("「她叫 Camille。她常提起你——應該說她常提起聖者才對。鎮上有些人覺得她瘋了，因為她至今依然信奉八大美德。」")
                if get_flag(FLAG_MET_CAMILLE) then
                    add_dialogue("「你已經見過她了。」")
                end
                if get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「不過託你的福，我對她的信仰多了幾分敬意。」")
                end
                remove_answer("母親")
                add_answer({"八大美德", "聖者"})
            elseif answer == "聖者" then
                add_dialogue("「你真的是聖者嗎？」")
                var_0002 = ask_yes_no()
                if var_0002 then
                    if get_flag(FLAG_VENOM_CASE_SOLVED) then
                        add_dialogue("「沒錯，我相信你就是真正的聖者。」Tobias 露出一抹短暫的微笑。")
                    else
                        add_dialogue("「你根本不是聖者！」Tobias 皺起眉頭。")
                    end
                else
                    if get_flag(FLAG_VENOM_CASE_SOLVED) then
                        add_dialogue("「我想你身上或許真有幾分聖者的風範。我母親說過，每個人心中都多少有一點聖者的影子。」")
                    else
                        add_dialogue("「我就知道你不過是個冒牌貨。」")
                    end
                end
                remove_answer("聖者")
            elseif answer == "八大美德" then
                add_dialogue("「我小時候母親曾帶我去過犧牲神殿。那是在父親過世後不久的事，所以我已經記不太清楚了。」")
                add_dialogue("「我想那座神殿大概已經不在了吧，因為她從未提過要再回去。」")
                add_dialogue("「我想也許她不想提起這件事，是因為鎮上有太多人都加入了友誼會。況且那也會讓她傷心。」")
                remove_answer("八大美德")
                add_answer("友誼會")
            elseif answer == "農場" then
                add_dialogue("「我母親種植穀物。」")
                if var_0001 == 6 then
                    add_dialogue("「你連看到一座農場都認不出來嗎？」")
                end
                if var_0001 == 26 then
                    add_dialogue("「你一定找得到那座農場的，就在收容所正北方。」")
                end
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("Tobias 看著你，眼神彷彿覺得你腦筋不太靈光。")
                end
                remove_answer("農場")
                add_answer({"收容所", "穀物"})
            elseif answer == "穀物" then
                add_dialogue("「她偶爾會把穀物賣給磨坊主 Thurston，好讓我們能偶爾去一趟酒館，或到乳品坊買點牛奶；不過平常我們種的作物也就夠糊口而已。」")
                add_answer({"乳品坊", "Thurston"})
                remove_answer("穀物")
            elseif answer == "收容所" then
                add_dialogue("「就是這裡正南方的那個地方，由友誼會負責經營。」")
                remove_answer("收容所")
                add_answer("友誼會")
            elseif answer == "Thurston" then
                add_dialogue("「他是鎮上少數我喜歡的人之一，他對我們很友善。」")
                remove_answer("Thurston")
            elseif answer == "乳品坊" then
                add_dialogue("「乳品坊在收容所南方。經營乳品坊的 Andrew——他的父親曾是我父親的朋友。」")
                remove_answer("乳品坊")
            elseif answer == "友誼會" then
                add_dialogue("他頭一次正眼看向你。「我恨透了友誼會！鎮上唯一跟我同年紀的只有 Garritt 那個蠢貨，而他成天嘴裡就只會講這個！他老是想說服我母親入會。」他憤怒地握緊拳頭。「請別再提起他們了。」")
                add_answer({"母親入會？", "Garritt"})
                remove_answer("友誼會")
            elseif answer == "母親入會？" then
                add_dialogue("「那些該死的友誼會傢伙很清楚，這裡每個人離身無分文都只差一頓飯的距離。他們說希望我們立刻入會，因為收容所只打算幫助友誼會成員。萬一哪天我們需要去那裡落腳，他們可能會為了優先照顧其他會員而把我們拒於門外。」")
                remove_answer("母親入會？")
            elseif answer == "竊賊" then
                add_dialogue("「Paws 現在有個竊賊逍遙法外！他從屠宰場老闆 Morfin 那裡偷走了銀蛇毒液。沒人知道他是誰。」")
                set_flag(FLAG_STOLEN_VENOM, true)
                remove_answer("竊賊")
            elseif answer == "毒液" then
                add_dialogue("「被偷走的毒液我一概不知，我是遭到冤枉的！」")
                remove_answer("毒液")
                add_answer("遭到冤枉")
            elseif answer == "遭到冤枉" then
                add_dialogue("「沒錯！就是 Garritt 幹的，我敢肯定。前幾天我從田裡回來的時候，他就在我房裡。他嘴上說是來找球的，但我根本不信。信不信由你，我不在乎。但如果你真是聖者，就一定能看出我說的是實話。」")
                remove_answer("遭到冤枉")
            elseif answer == "Garritt" then
                if get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("你告訴 Tobias 你是如何發現 Garritt 才是真凶。「謝謝你， " .. var_0000 .. "，沒有認定我就是犯人。我不確定你是不是真正的聖者，但你身上確實有聖者的風範。」")
                elseif not get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
                    add_dialogue("「他是鎮上唯一年紀跟我差不多的男孩。他父母不准他跟我玩，說什麼『跟那種人混在一起』會『妨礙他的教育』之類的鬼話。我真受不了那個小混蛋，更討厭他吹那破排笛的調調！」")
                else
                    add_dialogue("「一定是 Garritt 那個被寵壞的小鬼把毒液栽贓藏進我房裡的！就算他父母不准他跟我玩，他也常在附近晃來晃去。我知道他肯定在打什麼壞主意！你應該去搜搜他的房間！」")
                end
                remove_answer("Garritt")
            elseif answer == "告辭" then
                if get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「再見了，聖者。祝你好運。」")
                else
                    add_dialogue("「那就請便吧，喔，偉大又英明的聖者。」")
                end
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_TOBIAS)
    end
end
