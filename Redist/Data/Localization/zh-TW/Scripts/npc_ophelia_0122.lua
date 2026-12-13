--- Best guess: Manages Ophelia's dialogue, a barmaid at The Bunk and Stool in Jhelom, discussing her job, Sprellic's duels, and betting, with flag-based interactions, room rentals, and banter with Daphne.
function npc_ophelia_0122(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016, var_0017, var_0018, var_0019

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(122)
        end
        return
    end

    start_conversation()
    switch_talk_to(122)
    var_0000 = get_lord_or_lady()
    var_0001 = is_player_female()
    var_0002 = get_schedule_time() -- part of the day (0-7)
    var_0003 = get_schedule_type(get_npc_name(122))
    add_answer({"告辭", "職業", "姓名"})
    var_0004 = npc_id_in_party(123)
    if not get_flag(372) then
        add_dialogue("一名俏麗的女子給了你一個友善的微笑，隨後羞怯地將目光從你身上移開。")
        set_flag(372, true)
    else
        add_dialogue("「再次歡迎你的到來， " .. var_0000 .. "，」Ophelia 說道。")
    end
    if get_flag(727) then
        add_answer("Cosmo")
    end
    if get_flag(366) then
        add_answer("Sprellic")
    end
    var_0005 = is_dead(get_npc_name(125))
    var_0006 = is_dead(get_npc_name(126))
    var_0007 = is_dead(get_npc_name(127))
    var_0008 = is_dead(get_npc_name(124))
    if not get_flag(357) and var_0005 and var_0006 and var_0007 then
        add_answer("彩金")
    end
    if var_0008 then
        add_answer("Sprellic 已死")
        remove_answer("Sprellic")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我叫 Ophelia， " .. var_0000 .. ".\"")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是名酒館女侍。這家位在 Jhelom 的鋪位與板凳旅店，大部分的活兒都是我在做的。」")
            add_answer({"Jhelom", "鋪位與板凳", "工作"})
        elseif answer == "工作" then
            add_dialogue("「自從店主 Sprellic 被傷痕武館的三名門徒下戰帖決鬥以來，他就一直忙著備戰。這家店一直都是我一個人在打理……好吧，我想 Daphne 倒也幫了點忙。」")
            set_flag(366, true)
            remove_answer("工作")
            add_answer({"Daphne", "傷痕武館", "Sprellic"})
        elseif answer == "Daphne" then
            add_dialogue("「老實說，我真無法想像你為何會對她感興趣。」她發出一陣低沉的笑聲。")
            var_0004 = npc_id_in_party(123)
            if var_0004 then
                second_speaker(123, 0, "「我都聽見了，Ophelia。妳這個刻薄的丫頭！」")
                add_dialogue("「好啦，好啦，Daphne。別動氣、別動氣！我們可不想讓長得不怎麼樣的人，連脾氣也差到把客人都嚇跑了！」")
                switch_talk_to(123)
                add_dialogue("「巫婆！」")
                _hide_npc(123)
                switch_talk_to(122)
            end
            remove_answer("Daphne")
        elseif answer == "鋪位與板凳" then
            add_dialogue("「人們都說這家酒館確實發生過許多怪事。近來這裡除了是能讓你買到美酒佳餚的旅店與酒館外，還變成了一處賭坊。」")
            remove_answer("鋪位與板凳")
            add_answer({"下注", "房間", "食物", "怪事"})
        elseif answer == "Jhelom" then
            add_dialogue("「在這種地方工作是挺粗野的，不過，」她壓低聲音偷偷對你說：「我得承認，這裡住著的那種男人確實很吸引我。」")
            remove_answer("Jhelom")
        elseif answer == "傷痕武館" then
            add_dialogue("「你現在肯定早就聽過我們這座著名的戰士武館了吧！你究竟算哪門子的四海旅人啊？別回答，那只是反問罷了。」她輕哼一聲。")
            remove_answer("傷痕武館")
        elseif answer == "食物" then
            add_dialogue("「這件事你得去找 Daphne 才行。你該不會指望我還得親自下廚房吧？」Ophelia 笑道。")
            remove_answer("食物")
        elseif answer == "房間" then
            if var_0003 == 16 then
                add_dialogue("「只要區區 5 枚金幣，你就能擁有一間舒適的客房。你想在此過夜嗎？」")
                if ask_yes_no() then
                    var_0009 = get_party_members()
                    var_000A = 0
                    for var_000B in ipairs(var_0009) do
                        var_000A = var_000A + 1
                    end
                    var_000E = var_000A * 5
                    var_000F = get_party_gold()
                    if var_000F >= var_000E then
                        var_0010 = add_party_items(true, 359, 255, 641, 1)
                        if var_0010 then
                            add_dialogue("「這是你的鑰匙。提醒你一句，它只在本店有效，而且只能使用一次。」")
                            var_0011 = remove_party_items(var_000E, 644, -359, -359)
                        else
                            add_dialogue("「抱歉， " .. var_0000 .. "，你得先減點重量——呃，卸下幾個行囊，我才能把房間鑰匙交給你。」")
                        end
                    else
                        add_dialogue("「實在很抱歉， " .. var_0000 .. "，但這房間的價錢比你身上的金幣還多呢。」")
                    end
                else
                    add_dialogue("「我想我們的房間大概入不了你的眼吧。」她板起臉說道。")
                end
            else
                add_dialogue("「我現在可沒在當班，所以請別把我當成侍應生那樣使喚。」")
            end
            remove_answer("房間")
        elseif answer == "Sprellic" then
            add_dialogue("「沒有人比我更了解老 Sprellic 了。雖然他看起來不像，但他很可能是全不列顛尼亞最致命的格鬥大師。」")
            remove_answer("Sprellic")
            add_answer("格鬥大師")
        elseif answer == "格鬥大師" then
            add_dialogue("「在他擊敗傷痕武館的戰士後，他或許會開辦自己的武館，傳授他獨門的戰鬥流派。」")
            remove_answer("格鬥大師")
            add_answer("武館")
        elseif answer == "武館" then
            add_dialogue("「那將會是一座偉大的武館。如今已經有許多男女戰士慕名來到 Jhelom，想拜入 Sprellic 門下。他們全都渴望知道那個我現在就能告訴你的秘密。」")
            remove_answer("武館")
            add_answer("秘密")
        elseif answer == "秘密" then
            if not var_0001 then
                add_dialogue("Ophelia 示意你靠過去。她低聲對你說：「其實 Sprellic 就是睽違多年重返我們身邊的聖者。」她神情莊重地點了點頭。")
            else
                add_dialogue("Ophelia 示意你靠過去。她低聲對你說：「Sprellic 能夠請出聖者親自前來擔任他的代戰勇士。」她神情莊重地點了點頭。")
            end
            remove_answer("秘密")
        elseif answer == "怪事" then
            add_dialogue("「如果你還沒察覺的話，這裡可是個民風剽悍的城鎮。我們在這裡什麼古怪人物都見過。」她仔細地上下打量著你。")
            remove_answer("怪事")
        elseif answer == "下注" then
            if var_0006 or var_0005 or var_0007 or var_0008 then
                add_dialogue("「抱歉，由於……呃，牽涉其中的一方或多方不幸過世，所有賭局一律取消。」")
            else
                add_dialogue("「我正接受對 Sprellic 決鬥的下注。你想壓一筆嗎？」")
                var_0012 = ask_yes_no()
                if var_0012 then
                    add_dialogue("「你想下注多少，賭 Sprellic 能擊敗那三名挑戰者呢？」")
                    var_0012 = ask_number(0, 10, 200, 0)
                    if var_0012 == 0 then
                        add_dialogue("「或許你對自己的判斷也沒那麼有信心吧。說不定 Daphne 會願意接你的注。」")
                    else
                        add_dialogue("「你想下注 " .. var_0012 .. " 枚金幣賭 Sprellic 會贏嗎？」")
                        var_0013 = ask_yes_no()
                        if not var_0013 then
                            add_dialogue("「那好。你想下注多少？」")
                            goto betting_start
                        end
                        var_000F = get_party_gold()
                        if var_000F >= var_0012 then
                            add_dialogue("「那好。我給你換成賭注憑證。每張價值 10 枚金幣。若是 Sprellic 贏了，你可以來向我領取兩倍金額的金幣。~~「要是他輸了， " .. var_0000 .. "，你的賭注憑證當然就一文不值了。」")
                            var_0014 = add_party_items(false, 0, 359, 921, var_0012 // 10)
                            if var_0014 then
                                var_0015 = remove_party_items(true, 359, 359, 644, var_0012)
                                set_flag(357, true)
                                add_dialogue("「我們很快就會再見面的， " .. var_0000 .. "。」你注意到她正強忍著一絲竊笑。「等你回來領取彩金的時候。」有那麼一瞬間，她似乎不敢與你四目相交。")
                            else
                                add_dialogue("「你得等行囊裡騰出足夠的空間來裝這些憑證，再回來找我。」")
                            end
                        else
                            add_dialogue("「你身上根本沒有你想下注的這麼多金幣！難道你想騙我不成？」")
                        end
                    end
                else
                    add_dialogue("「那如果你想押 Sprellic 會輸，可以去找 Daphne，不過我先警告你，那簡直是把錢往水裡丟！」")
                end
            end
            remove_answer("下注")
        elseif answer == "彩金" then
            if not get_flag(367) then
                var_0016 = count_objects(0, 359, 921, 357)
                var_0017 = var_0016 * 20
                var_0018 = add_party_items(true, 359, 359, 644, var_0017)
                if var_0018 then
                    var_0019 = remove_party_items(false, 0, 359, 921, var_0016)
                    add_dialogue("「看來你是回來領取彩金的了。」她聳了聳肩，將金幣付給了你。")
                    set_flag(367, true)
                else
                    add_dialogue("「你身上拿不動這麼多金幣！等你能夠一次帶走所有彩金時再回來吧！」")
                end
            else
                add_dialogue("「你早就領過你的彩金了！」")
            end
            remove_answer("彩金")
        elseif answer == "Cosmo" then
            add_dialogue("「誰？喔，他只是個偶爾會跑來這裡對我癡迷發呆的當地小子。別去理會他，我自己都不在意了。」")
            if var_0004 then
                second_speaker(123, 0, "「哎呀，怎麼能這樣談論即將成為妳未婚夫的人呢！我總算能把妳趕出我家門了！跟妳一起生活的每一刻都讓我難以忍受！」")
                add_dialogue("「別高興得太早了，我親愛的 Daphne！我對這門婚事開了一個條件，可憐的 Cosmo 永遠也不可能辦到的！」")
                switch_talk_to(123)
                add_dialogue("「那可說不準！一想到妳披上婚紗、身旁站著新郎 Cosmo 的模樣，就教人痛快極了！說不定他正是那個最終能教會妳什麼是淑女的男人呢！」")
                _hide_npc(123)
                switch_talk_to(122)
            end
            remove_answer("Cosmo")
        elseif answer == "Sprellic 已死" then
            add_dialogue("「哼！如果你當時押他會輸，那我想你這下可發財了！我甚至敢賭，殺了他的人就是你！」")
            add_dialogue("她冷笑一聲，轉過身不再看你。")
            remove_answer("Sprellic 已死")
            return
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「請務必再來光顧我們這兒， " .. var_0000 .. ".\"")

::betting_start::
end