--- Best guess: Handles dialogue with Robin, a gambler stranded in New Magincia, discussing his gambling profession, his bodyguards Battles and Leavell, a lost locket, and a sinister plan to kidnap Constance for profit in Buccaneer's Den.
function npc_robin_0134(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    start_conversation()
    if eventid == 1 then
        switch_talk_to(134)
        var_0000 = get_lord_or_lady()
        var_0001 = get_npc_name(134) --- Guess: Gets object ref
        var_0002 = get_npc_name(136) --- Guess: Gets object ref
        var_0003 = get_npc_name(135) --- Guess: Gets object ref
        var_0004 = utility_party_has_items_1073(2, 359, 955, 1, 356) --- Guess: Checks item in inventory
        var_0005 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(381) then
            add_answer("墜飾盒")
        end
        if var_0004 then
            add_answer("出示墜飾盒")
        end
        if var_0005 then
            add_answer("友誼會")
        end
        if not get_flag(399) then
            add_dialogue("你看見一名狡黠的男子，身上穿著看似某位貴族施捨下來的破舊舊衣。")
            set_flag(399, true)
            if get_flag(384) then
                add_answer("陌生人")
            end
        else
            add_dialogue("「問候你，請問我有何能為你效勞？」Robin 問道。")
        end
        while true do
            var_0006 = get_answer()
            if var_0006 == "姓名" then
                add_dialogue("「我的名字， " .. var_0000 .. "，叫做 Robin。很高興認識你。我最近才來到 New Magincia。」")
                set_flag(399, true)
                add_answer("New Magincia")
                remove_answer("姓名")
            elseif var_0006 == "職業" then
                add_dialogue("「我父親是一位備受敬重的貴族，為了不玷污他的名聲，我就不提他的名字了——他將我視為私生子並斷絕了父子關係。不過他倒是教會了我這門營生。」")
                add_answer("營生")
            elseif var_0006 == "營生" then
                add_dialogue("「哎呀，那自然是最光鮮體面、最受敬重的一門營生了， " .. var_0000 .. "。在博弈遊戲中贏錢。」")
                remove_answer("營生")
            elseif var_0006 == "New Magincia" then
                add_dialogue("「我並非本地人。我與幾位同夥在與賭場老闆發生爭執後，不得不火速離開 Buccaneer's Den。而且那趟航程可真是驚險萬分。」")
                add_answer({"航程", "爭執", "Buccaneer's Den", "同夥"})
                remove_answer("New Magincia")
            elseif var_0006 == "同夥" then
                add_dialogue("「我的朋友是 Battles 與 Leavell。他們的工作是保護我與我贏來的錢財，作為交換，他們可以分一杯羹。」")
                add_answer({"Leavell", "Battles"})
                remove_answer("同夥")
            elseif var_0006 == "Battles" then
                add_dialogue("「我從他那位正準備逼他走跳板跳海的船長手裡救了他。我與那名船長擲骰子賭這小子的性命。後來，Battles 發動叛變奪下了那艘船，而……嗯，那就是另一個故事了。」")
                remove_answer("Battles")
            elseif var_0006 == "Leavell" then
                add_dialogue("「我從一群憤怒的貴族千金手裡救了他——她們當時剛發現他同時在追求她們所有人。若不是我，他肯定已經小命不保了！不過我扯遠了。」")
                remove_answer("Leavell")
            elseif var_0006 == "Buccaneer's Den" then
                add_dialogue("「我們一年當中大多數時候都住在那裡。那裡有許多凶狠的角色，可不是個適合讓人看見身上帶著大筆錢財的地方。」")
                add_answer("凶狠的角色")
                remove_answer("Buccaneer's Den")
            elseif var_0006 == "爭執" then
                add_dialogue("「我在賭場贏走了一大筆驚人的金幣，而那地方的『先生』Gordy 指控我作弊。他派了手下的打手 Sintag 來追殺我們。海盜可不喜歡輸錢！」")
                remove_answer("爭執")
                add_answer("先生")
            elseif var_0006 == "先生" then
                add_dialogue("「別問我為什麼大家要那樣叫他！不過那裡的人確實全都這麼叫他！」")
                remove_answer("先生")
            elseif var_0006 == "航程" then
                add_dialogue("「我們搭上了第一艘出港的船，但在回到大陸之前船就沉沒了。我們三人好不容易才保住性命逃到 New Magincia。如今我們便受困在此處。」")
                remove_answer("航程")
                add_answer("受困")
            elseif var_0006 == "陌生人" then
                add_dialogue("「我一個也不認識。我自己也才剛到這裡不久。」")
                remove_answer("陌生人")
            elseif var_0006 == "凶狠的角色" then
                add_dialogue("「其中有個特別需要遠離的凶狠角色，是個名叫 Hook 的傢伙。他會為了芝麻綠豆大的小事殺了你。你憑他那隻裝著鐵鉤的手就能認出他來。」")
                add_answer("Hook")
                remove_answer("凶狠的角色")
            elseif var_0006 == "Hook" then
                add_dialogue("「我所知的就這麼多。你若以為我會自願去跟那種人打交道，那你肯定是把我錯認成別人了！」")
                remove_answer("Hook")
            elseif var_0006 == "墜飾盒" then
                add_dialogue("「我們正想辦法回到 Buccaneer's Den。我原本打算賣掉一個落入我手裡的金墜盒來買回程的船票，但恐怕它已經遺失了。若你碰巧找到它，務必告訴我一聲。」")
                remove_answer("墜飾盒")
            elseif var_0006 == "友誼會" then
                add_dialogue("「你是友誼會的成員！多年來我一直看到友誼會的成員在博弈之家贏走巨額賭金。你能告訴我他們的秘訣嗎？」")
                var_0007 = select_option()
                if var_0007 then
                    add_dialogue("「你當然能說，不過我猜你是不會說的。」Robin 聳了聳肩。")
                else
                    add_dialogue("「若我不相信你的話，還請見諒。」")
                end
                remove_answer("友誼會")
            elseif var_0006 == "受困" then
                add_dialogue("「正是如此。我們根本買不起造船匠賣的那艘破船。」")
                add_dialogue("「話說回來，你總得是搭了什麼船才來到這裡的吧！你是否有什麼船隻能載我們離開這座島呢？」")
                var_0008 = select_option()
                if var_0008 then
                    add_dialogue("「若你願意載我們回 Buccaneer's Den，我定會給你豐厚的報酬。」")
                    add_answer("報酬")
                else
                    add_dialogue("「若你找到了離開這座島的方法，請務必准許我們與你同行。」")
                end
                remove_answer("受困")
            elseif var_0006 == "報酬" then
                add_dialogue("「當然，我現在這一刻還付不出錢來。但等我們抵達 Buccaneer's Den，我向你保證，我馬上就能弄到大把錢財。」")
                remove_answer("報酬")
                add_answer("錢財")
            elseif var_0006 == "錢財" then
                add_dialogue("「沒錯，錢財！因為我在這 New Magincia 找到了一樣東西，它在 Buccaneer's Den 的價值可是遠勝黃金。」")
                remove_answer("錢財")
                add_answer("東西")
            elseif var_0006 == "東西" then
                add_dialogue("「在我告訴你那是什麼之前，你願意答應載我跟我的弟兄們回到 Buccaneer's Den 嗎？」")
                var_0009 = select_option()
                if var_0009 then
                    var_000A = true
                    add_dialogue("Robin 直視著你的雙眼。「你真是位熱心腸的朋友。既然如此，我想我也該告訴你我們打算從 New Magincia 帶什麼東西回去了。」")
                    add_answer("帶回去的東西")
                else
                    add_dialogue("「那我可沒辦法信任你到把計畫告訴你的地步。走開吧。」")
                    abort()
                end
                remove_answer("東西")
            elseif var_0006 == "帶回去的東西" then
                if not var_0004 then
                    add_dialogue("「既然你真是我的朋友，那我就知道能請你幫個忙了。何不幫我把那只遺失的墜飾盒找回來，我們再詳談這些事呢？」他朝你露出一抹邪惡的獰笑。")
                else
                    add_dialogue("「既然你把我的墜飾盒帶回來了，我想我是可以信任你的。我打算把 Constance 一起帶回去，把她賣給澡堂的老闆。」")
                end
                remove_answer("帶回去的東西")
            elseif var_0006 == "出示墜飾盒" then
                add_dialogue("「現在我知道可以信任你了，我就能讓你參與我們的計畫。我打算用你的船多載一名乘客跟我們一起回 Buccaneer's Den。她名叫 Constance，澡堂的老闆 Glenno 應該會為她出個好價錢。這筆錢足以還清我的債務、付給你船資，而且還能剩下大把銀兩讓我再去博弈之家大殺四方！」")
                utility_set_party_quest_prop8_1041(100) --- Guess: Submits item or advances quest
                set_flag(388, true)
                add_answer("船隻")
                remove_answer("出示墜飾盒")
            elseif var_0006 == "船隻" then
                add_dialogue("「你必須立刻準備好你的船離開此地。我與我的弟兄們去抓 Constance，隨後便會與你會合。但你能否先告訴我你的船停在哪裡？」")
                var_000A = select_option()
                if var_000A then
                    add_dialogue("你將船隻的位置告訴了 Robin。他緩緩發出陰險的大笑。「謝了，朋友。我們剩下要做的，就是解決最後一個隱患。既然我們已經知道你的船在哪裡，乾脆直接殺了你把船搶走，這樣我們的回報會更豐厚。」")
                else
                    add_dialogue("「你對我們的遊戲膽怯了，是吧？既然如此，我跟我的弟兄們也別無選擇，只好把你滅口以守住我們的秘密了！」")
                end
                set_schedule_type(0, var_0001) --- Guess: Sets object behavior
                set_schedule_type(0, var_0002) --- Guess: Sets object behavior
                set_schedule_type(0, var_0003) --- Guess: Sets object behavior
                abort()
            elseif var_0006 == "告辭" then
                break
            end
        end
        add_dialogue("「很高興與你交談， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(134) --- Guess: Triggers a game event
    end
end