--- Best guess: Handles dialogue with Chuckles, the court jester, who insists on playing “The Game” (a wordplay challenge), discussing topics like jokes, food, and girls if the player engages correctly.
function npc_chuckles_0025(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    start_conversation()
    if eventid == 1 then
        switch_talk_to(25)
        if not get_flag(154) then
            add_dialogue("你對與那位愛捉弄人的 Chuckles 交談頗感戒備，但還是決定試試看。")
            set_flag(154, true)
            add_answer({"告辭", "職業", "姓名"})
        else
            add_dialogue("「朋友，你若肯玩這場遊戲，我便開口，」Chuckles 說道。")
            add_answer({"遊戲", "告辭", "職業"})
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「我可不能說出我的名字，免得壞了這場遊戲的規矩！」")
                remove_answer("姓名")
                add_answer("遊戲")
            elseif var_0000 == "職業" then
                add_dialogue("「我過去是、現在是、將來也是宮廷……弄臣！若我願意，我可以給你一條線索，但眼下我的職責就是玩這場遊戲。」")
                add_answer("遊戲")
            elseif var_0000 == "線索" then
                if not get_flag(111) then
                    add_dialogue("「你確定你會玩這場遊戲嗎？」")
                    var_0000 = select_option()
                    if var_0000 then
                        npc_chuckles_scroll_0866() --- Guess: Initiates gameplay with Chuckles
                    else
                        add_dialogue("「你必須玩這場遊戲才能拿到線索！」")
                    end
                else
                    add_dialogue("「哎呀。我剛才真的給你一條了！」")
                    remove_answer("線索")
                end
            elseif var_0000 == "遊戲" then
                add_dialogue("「你若想與我說話，就得玩這場遊戲。」")
                save_answers()
                add_answer({"解釋玩法", "我懂這遊戲", "規則是什麼？", "我聽不明白"})
                remove_answer("遊戲")
                set_flag(115, true)
            elseif var_0000 == "我聽不明白" then
                utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                remove_answer("我聽不明白")
            elseif var_0000 == "解釋玩法" then
                utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                remove_answer("解釋玩法")
            elseif var_0000 == "規則是什麼？" then
                add_dialogue("「你只要學會這場遊戲，然後直接下場來玩就是了！」")
                remove_answer("規則是什麼？")
            elseif var_0000 == "我懂這遊戲" then
                add_dialogue("「那就直接來玩吧！」")
                remove_answer("我懂這遊戲")
                save_answers()
                var_0001 = ask_answer({"我們要聊什麼？", "咱們談些什麼好？", "我們該談論何事？"})
                if var_0001 == "我們要聊什麼？" then
                    add_dialogue("「聊你想聊的任何事。」")
                    save_answers()
                    add_answer({"講個笑話", "你", "不列顛王", "今天的天氣"})
                else
                    utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                end
            elseif var_0000 == "今天的天氣" then
                utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                remove_answer("天氣")
            elseif var_0000 == "不列顛王" then
                utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                remove_answer("不列顛王")
            elseif var_0000 == "你" then
                add_dialogue("「你為何想聊我呢？難道你想不出什麼更有趣的事情可談嗎？」")
                remove_answer("你")
                save_answers()
                add_answer({"晚餐", "食物", "姑娘", "女人"})
            elseif var_0000 == "講個笑話" then
                add_dialogue("「玩這場遊戲時，我可不覺得自己能講出好笑話！那可難了！嗯。啊！我想到一個！母雞為什麼要過馬路？為了走到她原本不在的那一邊！」")
                remove_answer("講個笑話")
            elseif var_0000 == "女人" then
                utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                remove_answer("女人")
            elseif var_0000 == "姑娘" then
                add_dialogue("「我們這座美麗城鎮裡有許多俊俏的姑娘！還是該說『俏麗城鎮裡有許多美貌的姑娘』？」Chuckles 聳了聳肩。")
                remove_answer("姑娘")
            elseif var_0000 == "食物" then
                add_dialogue("「酒館裡有美味的食物！至於我嘛，我喜歡坐在自己房間的地板上吃！」")
                save_answers()
                var_0002 = ask_answer({"那裡有酒嗎？", "酒館有賣羊肉嗎？", "藍野豬酒館在哪？", "酒館在哪裡？"})
                if var_0002 == "藍野豬酒館在哪？" then
                    add_dialogue("「你在那兒能吃上一頓美餐！不過我也能給你一條好——線索——！」")
                    save_answers()
                    add_answer({"告辭", "職業", "線索"})
                else
                    utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                end
            elseif var_0000 == "晚餐" then
                utility_game_rules_warning_0865() --- Guess: Explains rules of The Game
                remove_answer("晚餐")
            elseif var_0000 == "告辭" then
                break
            end
        end
        if get_flag(115) then
            add_dialogue("「暫且告辭啦！」")
        else
            add_dialogue("「再會了，我的朋友！別忘……我是說，別忘了這場遊戲怎麼玩！」")
        end
    elseif eventid == 0 then
        var_0003 = get_schedule_type(25) --- Guess: Gets object state
        if var_0003 == 4 then
            var_0004 = random(1, 4)
            if var_0004 == 1 then
                var_0005 = "「嗨！」"
            elseif var_0004 == 2 then
                var_0005 = "「想玩這場遊戲嗎？」"
            elseif var_0004 == 3 then
                var_0005 = "「咱們來玩這場遊戲吧！」"
            elseif var_0004 == 4 then
                var_0005 = "「我們共舞一曲好嗎？」"
            end
            bark(25, var_0005)
        end
    end
end