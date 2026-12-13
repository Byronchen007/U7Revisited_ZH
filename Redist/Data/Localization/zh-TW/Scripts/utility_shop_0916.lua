--- Best guess: Initiates the quest to restore Adjhar, offering a book and discussing golem creation.
function utility_shop_0916(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(289) --- Guess: Initiates dialogue
        if get_flag(804) and not get_flag(796) then
            add_dialogue("「我「必須」讓他重獲生命。他「一定會」擁有一顆新的心臟！⋯⋯」")
        end
        if not get_flag(808) then
            npc_bollux_lost_duty_0918() --- External call to Bollux dialogue
        end
        if not get_flag(795) then
            npc_bollux_restored_0917() --- External call to Bollux dialogue
        end
        if not get_flag(789) then
            set_flag(789, true)
            add_dialogue("「那尊石像低垂著頭靜靜佇立⋯⋯」")
            say_with_newline("「天啊，我想這竟然是個生物！」") --- Guess: Says with newline
            add_dialogue("「彷彿用盡了全身力氣，它緩緩抬起了頭。」")
            var_0001 = get_object_frame(select_party_member(40, 414, 356)) --- Guess: Selects party member
            if var_0001 == 4 or var_0001 == 5 then
                add_dialogue("「你……想怎樣？」它緩慢地問道。」")
            else
                add_dialogue("「幫幫他？」它謹慎地問道，手指著身旁倒臥在地上的雕像。」")
                add_answer("幫助") --- Guess: Adds dialogue option
            end
            add_answer("生物") --- Guess: Adds dialogue option
        else
            add_dialogue("「我有何能幫得上忙之處？」")
        end
        add_answer({"告辭", "職業", "姓名"}) --- Guess: Adds dialogue options
        var_0002 = false
        var_0003 = false
        while true do
            switch_talk_to(289) --- Guess: Initiates dialogue
            if compare_answer("name", 1) then
                remove_answer("姓名") --- Guess: Removes dialogue option
                if not get_flag(797) then
                    add_dialogue("「他歪著頭，疑惑地凝視著你⋯⋯」")
                else
                    add_dialogue("「我的主人為我取名為 Bollux。」")
                    set_flag(797, true)
                end
                if not var_0003 then
                    add_answer("主人") --- Guess: Adds dialogue option
                end
            elseif compare_answer("job", 1) then
                add_dialogue("「我是原則神殿的守護者。」")
                add_answer("守護者") --- Guess: Adds dialogue option
            elseif compare_answer("guardian", 1) then
                remove_answer("守護者") --- Guess: Removes dialogue option
                add_dialogue("「我們是為了……保護原則神殿而被創造出來的⋯⋯」")
            elseif compare_answer("Creature?", 1) then
                remove_answer("生物") --- Guess: Removes dialogue option
                add_dialogue("「我們被稱為石魔像……因為我們是由石頭與岩石所製成的。」")
                if not var_0002 then
                    add_answer("製成") --- Guess: Adds dialogue option
                    var_0002 = true
                end
                add_answer("石頭") --- Guess: Adds dialogue option
            elseif compare_answer("master", 2) or compare_answer("Astelleron", 2) then
                remove_answer({"主人", "Astelleron"}) --- Guess: Removes dialogue options
                var_0003 = true
                add_dialogue("「是 Astelleron 創造了我們。他是我們的主人。」")
                if not var_0002 then
                    add_answer("製成") --- Guess: Adds dialogue option
                    var_0002 = true
                end
            elseif compare_answer("stone", 1) then
                remove_answer("石頭") --- Guess: Removes dialogue option
                add_dialogue("「我們是……用這座小島採石場裡的岩石……雕塑而成的。」")
            elseif compare_answer("made", 1) then
                var_0002 = true
                remove_answer("製成") --- Guess: Removes dialogue option
                add_dialogue("「我對其中的過程一無所知，但 Astelleron 曾告訴我，他使用了一種名叫……魔法的東西⋯⋯」")
                add_answer({"孤單", "魔法"}) --- Guess: Adds dialogue options
                if not var_0003 then
                    add_answer("Astelleron") --- Guess: Adds dialogue option
                end
            elseif compare_answer("magic", 1) then
                remove_answer("魔法") --- Guess: Removes dialogue option
                add_dialogue("「我不知道那……是什麼，不過他屋子裡有很多書⋯⋯」")
                add_answer("書籍") --- Guess: Adds dialogue option
            elseif compare_answer("books", 1) then
                remove_answer("書籍") --- Guess: Removes dialogue option
                if not get_flag(803) then
                    add_dialogue("「我這裡有本書，Adjhar 曾說裡面記載了關於……我們……誕生之謎的內容⋯⋯」")
                    var_0004 = add_object_to_inventory(359, 144, 642, 1) --- Guess: Adds item to inventory
                    if var_0004 then
                        add_dialogue("「他遞給你一本極為古老的典籍⋯⋯」")
                        add_answer("鮮血") --- Guess: Adds dialogue option
                        set_flag(803, true)
                    else
                        add_dialogue("「你身上……攜帶了太多東西。先放下一些東西，我才能把這個交給你。」")
                    end
                else
                    add_dialogue("「屋子裡還散落著好幾本……其他的書⋯⋯」")
                end
            elseif compare_answer("lonely", 1) then
                remove_answer("孤單") --- Guess: Removes dialogue option
                add_dialogue("「Astelleron 說，那是當身邊沒有任何人的時候……一個人的感受⋯⋯」")
            elseif compare_answer("help", 1) then
                remove_answer("幫助") --- Guess: Removes dialogue option
                add_dialogue("「我的同伴……Adjhar……他快要死了。你必須幫忙修復他⋯⋯」")
                if not get_flag(803) then
                    add_dialogue("「我這裡有本書，Adjhar 曾說裡面記載了關於……我們……誕生之謎的內容⋯⋯」")
                    var_0004 = add_object_to_inventory(359, 144, 642, 1) --- Guess: Adds item to inventory
                    if var_0004 then
                        add_dialogue("「他遞給你一本極為古老的典籍⋯⋯」")
                        add_answer("鮮血") --- Guess: Adds dialogue option
                        set_flag(803, true)
                    else
                        add_dialogue("「你身上……攜帶了太多東西。先放下一些東西，我才能把這個交給你。」")
                    end
                end
                add_answer("Adjhar") --- Guess: Adds dialogue option
            elseif compare_answer("Adjhar", 1) then
                remove_answer("Adjhar") --- Guess: Removes dialogue option
                add_dialogue("「他是我的兄弟……也是我的摯友。我們曾一起守護……神殿⋯⋯」")
            elseif compare_answer("blood", 1) then
                remove_answer("鮮血") --- Guess: Removes dialogue option
                add_dialogue("「我讀不太懂……那本書，但我記得……鮮血⋯⋯」")
            elseif compare_answer("bye", 1) then
                add_dialogue("「再……見。」")
                return
            end
        end
    end
end