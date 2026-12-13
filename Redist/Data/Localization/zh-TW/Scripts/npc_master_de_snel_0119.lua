--- Best guess: Handles dialogue with Master De Snel, the leader of Jhelom's Library of Scars, discussing his fighting school, a dagger linked to Minoc murders, and disputes over the honor flag involving Sprellic.
function npc_master_de_snel_0119(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    start_conversation()
    if eventid == 1 then
        switch_talk_to(119)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(119) --- Guess: Gets object state
        var_0003 = get_npc_name(119) --- Guess: Gets object ref
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(335) then
            add_dialogue("這名男子雖然看似並無敵意，卻以備戰架勢迎接你。")
            set_flag(335, true)
        else
            add_dialogue("「你有何貴幹？」De Snel 問道。")
        end
        var_0004 = is_dead(124) --- Guess: Checks quest status
        if var_0004 then
            add_answer("Sprellic")
        end
        var_0005 = is_dead(125) --- Guess: Checks quest status
        var_0006 = is_dead(126) --- Guess: Checks quest status
        var_0007 = is_dead(127) --- Guess: Checks quest status
        if var_0005 and var_0006 and var_0007 then
            add_answer("決鬥者")
        end
        if get_flag(362) then
            add_answer("榮譽旗")
        end
        while true do
            var_0008 = get_answer()
            if var_0008 == "姓名" then
                add_dialogue("「人稱我為 De Snel 師父。」")
                remove_answer("姓名")
            elseif var_0008 == "職業" then
                add_dialogue("「我在 Jhelom 這裡經營著遠近馳名的武館——傷痕圖書館。若是遇到頗具潛質的戰士，我也會偶爾親自指導訓練。」")
                add_answer({"潛質", "傷痕圖書館", "Jhelom"})
            elseif var_0008 == "潛質" then
                add_dialogue("「我傳授的是我獨創的武藝流派。它能讓人徹底壓制並掌控對手。我可以為你安排一場小小的示範……」")
                add_answer("示範")
                remove_answer("潛質")
            elseif var_0008 == "Jhelom" then
                add_dialogue("「這座城市致力於戰鬥的藝術。不是那種迂腐刻板的軍隊紀律，而是純粹暴烈的正面交鋒。這正是深得我心的地方。」")
                remove_answer("Jhelom")
            elseif var_0008 == "傷痕圖書館" then
                if var_0002 == 7 then
                    add_dialogue("「那是一所歷史悠久、令人自豪的菁英戰士學府。許多偉大的戰士都曾在這高牆之內受訓。本派甚至擁有專屬的獨特兵器。」")
                    add_answer({"兵器", "戰士"})
                else
                    add_dialogue("「我現在沒心情談論正事。改天再說吧。」")
                    abort()
                end
                remove_answer("傷痕圖書館")
            elseif var_0008 == "戰士" then
                add_dialogue("「我將門下弟子訓練成兇猛且毫不留情的戰士！」")
                remove_answer("戰士")
            elseif var_0008 == "兵器" then
                add_dialogue("他拔出自己的長劍展示給你看。劍身上刻有精緻的蛇形紋飾。「你可以憑藉這道紋飾認出傷痕圖書館的兵器。這是靈蛇的印記。出招迅捷、無聲、致命，正如我們一樣！」")
                remove_answer("兵器")
                var_0008 = utility_party_has_items_1073(359, 359, 636, 1, 357) --- Guess: Checks item in inventory
                if var_0008 then
                    add_answer("匕首")
                end
            elseif var_0008 == "匕首" then
                add_dialogue("你拿出在 Minoc 謀殺案現場發現的匕首。上面的蛇形紋飾與傷痕圖書館的印記完全吻合。De Snel 盯著匕首，又抬頭看你，臉上掩飾不住驚訝的神色。")
                add_dialogue("「你究竟是從哪裡弄來這把匕首的？」")
                save_answers()
                var_0009 = ask_answer({"謀殺案現場", "撿到的"})
                if var_0009 == "撿到的" then
                    add_dialogue("De Snel 銳利地盯著你，顯然看穿了你在說謊。")
                elseif var_0009 == "謀殺案現場" then
                    add_dialogue("你直視著 De Snel 的雙眼，告訴他你是在 Minoc 的謀殺案現場發現這把匕首的。他意味深長地看了你一眼。")
                end
                add_dialogue("「那把匕首幾週前就從傷痕圖書館失竊了。除此之外我一無所知。」")
                add_dialogue("「順帶一提，你見識過我的訓練技法示範了嗎？」")
                if select_option() then
                    add_dialogue("「那麼或許你該再體驗一次。」")
                else
                    add_dialogue("「那麼或許你該親身試試看。」")
                end
                restore_answers()
                remove_answer("匕首")
                add_answer("示範")
                set_flag(364, true)
                utility_set_party_quest_prop8_1041(50) --- Guess: Submits item or advances quest
            elseif var_0008 == "示範" then
                if get_flag(364) then
                    add_dialogue("「很好。我們開始吧！」")
                    set_alignment(2, var_0003) --- Guess: Initiates combat
                    set_schedule_type(0, var_0003) --- Guess: Sets object behavior
                    abort()
                else
                    add_dialogue("「恕我失禮，但我這無人能及的絕藝身價非凡，一場訓練示範必須向你收取 40 枚金幣。你願意接受嗎？」")
                    if select_option() then
                        utility_combat_training_feints_0888(40, 4) --- Guess: Trains player
                    else
                        add_dialogue("「那好吧！」他眉頭緊皺，顯露出不悅之色。「如果你不滿意，或許傷痕圖書館並不適合你。」")
                        remove_answer("示範")
                    end
                end
            elseif var_0008 == "Sprellic" then
                add_dialogue("「想來你也看到了，我們幾位成員曾為了榮譽旗而與本地一個惹事生非的傢伙發生爭執。我們傷痕圖書館的門人對本派有著極為狂熱的忠誠。我並不清楚那個不知天高地厚的傢伙究竟遭遇了什麼，只聽說他如今已經死了。當然，我並非暗示傷痕圖書館與此事有任何牽連，只是勸你最好別與我們為敵。」")
                remove_answer("Sprellic")
            elseif var_0008 == "決鬥者" then
                add_dialogue("「我聽說你曾以代理決鬥者之姿，在維護偷走我們榮譽旗的竊賊時，殺了我們好幾名門人。」他雙眼微瞇，死死盯著你。「真是精彩！我這個人最看重的便是武藝的實戰發揮。我為你的勝利致敬。或許你有意加入我們這個團體？」")
                var_000A = select_option()
                if var_000A then
                    if get_flag(364) then
                        add_dialogue("「你和你的同伴們看起來身手挺結實，足以進行一場非正式的實戰切磋。就當作是我武藝流派的示範吧。」")
                        add_answer("示範")
                    else
                        add_dialogue("「既然我的武藝是最為上乘的流派，我便只願教導最頂尖的人才。或許你和你的同伴有這個資格。只要你們有足夠的膽量，我們馬上就能見分曉。」")
                        add_answer("示範")
                    end
                end
                remove_answer("決鬥者")
            elseif var_0008 == "榮譽旗" then
                add_dialogue("「算 Sprellic 走運，我們的榮譽旗已經物歸原主。若非如此，我們也別無選擇，只能用他的鮮血來洗刷這份恥辱。」")
                remove_answer("榮譽旗")
            elseif var_0008 == "告辭" then
                break
            end
        end
        if get_flag(364) then
            add_dialogue("「休想沒見識過示範就這麼輕鬆走掉！你非得領教一下不可！」")
            set_alignment(2, var_0003) --- Guess: Initiates combat
            set_schedule_type(0, var_0003) --- Guess: Sets object behavior
        else
            add_dialogue("「祝你在 Jhelom 過得難忘啊，」De Snel 大笑著轉身離去。")
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(119) --- Guess: Triggers a game event
    end
end