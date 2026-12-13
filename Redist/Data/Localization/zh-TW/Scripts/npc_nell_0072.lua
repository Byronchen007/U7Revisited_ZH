--- Best guess: Handles dialogue with Nell, a chambermaid at Lord British's castle, discussing her family, fiance Carrocio, and her secret pregnancy, with trust-based dialogue depending on the player's identity.
function npc_nell_0072(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        var_0000 = get_player_name()
        var_0001 = "聖者"
        switch_talk_to(72)
        if not get_flag(120) then
            var_0002 = var_0000
        end
        if not get_flag(121) then
            var_0002 = var_0001
        end
        if get_flag(119) then
            add_dialogue("Nell 不願與你說話。")
            abort()
        end
        if not get_flag(201) then
            add_dialogue("你看見一名女僕正驚奇地打量著你。「你看起來好面熟。請問你是哪位？」")
            var_0003 = ask_answer({var_0001, var_0000})
            if var_0003 == var_0000 then
                add_dialogue("「喔，你好。我是 Nell。」")
                set_flag(120, true)
            else
                add_dialogue("「我就知道！我以前見過你的畫像，也聽說過你要來拜訪的消息！我叫 Nell。」")
                set_flag(121, true)
            end
            if not get_flag(120) then
                var_0002 = var_0000
            end
            if not get_flag(121) then
                var_0002 = var_0001
            end
            set_flag(201, true)
        else
            add_dialogue("「你好， " .. var_0002 .. ".\"")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            coroutine.yield()
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「我告訴過你了，我的名字是 Nell。」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「我是名女僕，負責維持城堡的整潔。說穿了，就只是個打雜的僕役姑娘罷了。」")
                add_answer({"僕役", "城堡"})
            elseif var_0004 == "城堡" then
                add_dialogue("「這座城堡非常寬敞，讓我忙得不可開交。你簡直無法想像這裡有多容易積灰塵。」")
                remove_answer("城堡")
            elseif var_0004 == "僕役" then
                add_dialogue("「我想我這輩子大概都會當僕人吧。我父母是僕人，我哥哥是僕人，我未婚夫也是僕人。將來我的孩子恐怕也會是個僕人。」")
                add_answer({"孩子", "未婚夫", "哥哥", "父母"})
                remove_answer("僕役")
            elseif var_0004 == "父母" then
                add_dialogue("「他們也在城堡裡工作。Boots 是我母親，Bennie 是我父親。他們在這裡服務很多年了。我在這座城堡出生，從小就在育嬰室裡玩耍長大。」")
                remove_answer("父母")
            elseif var_0004 == "哥哥" then
                add_dialogue("「你說不定會遇見他。他也是城堡裡的僕人，名叫 Charles。除了沒有我聰明之外，他這人還算不錯啦。我是說，以一個笨手笨腳的傻瓜而言！」她笑了起來。")
                set_flag(118, true)
                remove_answer("哥哥")
            elseif var_0004 == "未婚夫" then
                add_dialogue("「就是那位可愛的 Carrocio，他在經營潘趣與朱迪木偶戲。他寫的情詩可美了。只要 Carrocio 存夠錢買婚戒，我們就會馬上成親。」")
                set_flag(117, true)
                remove_answer("未婚夫")
            elseif var_0004 == "孩子" then
                add_dialogue("Nell 看起來有些擔心。「噓！我不想讓任何人知道。現在應該還看不出來吧？Carrocio 和我會盡快結婚的。他「確實」是孩子的父親。我想應該是。話說回來，也許是⋯⋯不，大概不是他吧。還是說是⋯⋯？嗯⋯⋯那倒挺耐人尋味的！等等！我在胡說什麼呀？孩子的父親千真萬確就是 Carrocio！請千萬別告訴別人，那太令人難為情了。好嗎？」")
                var_0004 = select_option()
                if var_0004 then
                    add_dialogue("「我就知道我可以信任你， " .. var_0002 .. ".\"")
                else
                    add_dialogue("「但那會毀了我的名聲！拜託——像我這樣一個女僕姑娘，光是維持這點自尊就已經很不容易了，實在承受不起那種流言蜚語！」Nell 轉過身去不再理你。")
                    set_flag(119, true)
                    abort()
                end
                remove_answer("孩子")
                set_flag(122, true)
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「再見了， " .. var_0002 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(72) --- Guess: Triggers a game event
    end
end