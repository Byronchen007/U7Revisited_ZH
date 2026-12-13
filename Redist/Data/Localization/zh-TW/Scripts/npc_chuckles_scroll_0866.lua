--- Best guess: Manages a dialogue with Chuckles, providing a scroll (item 797) if conditions are met.
function npc_chuckles_scroll_0866()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    var_0000 = check_npc_presence(1) --- Guess: Checks NPC presence
    var_0001 = false
    var_0002 = false
    var_0003 = false
    var_0004 = false
    add_dialogue("「那就證明給我看。跟我說話吧。」")
    clear_answers() --- Guess: Clears conversation answers
    var_0005 = show_dialogue_options({"嗨，Chuck", "嗨，Chuckles", "你好，小丑", "你好，Chuckles"}) --- Guess: Shows dialogue options
    if var_0005 == "嗨，Chuck" then
        add_dialogue("「嗨！你在想些什麼呢？」")
        var_0001 = true
        clear_answers() --- Guess: Clears conversation answers
    else
        utility_game_rules_warning_0865() --- External call to rule warning
    end
    if var_0001 then
        var_0005 = show_dialogue_options({"我需要答案", "許多難題", "太多了", "麻煩事"}) --- Guess: Shows dialogue options
        if var_0005 == "太多了" then
            add_dialogue("「啊，我完全明白你的意思！你需要幫忙，對吧？」")
            var_0002 = true
            clear_answers() --- Guess: Clears conversation answers
        else
            utility_game_rules_warning_0865() --- External call to rule warning
        end
    end
    if var_0002 then
        var_0005 = show_dialogue_options({"那是當然", "你能幫忙嗎？", "絕對沒問題", "是的，我需要"}) --- Guess: Shows dialogue options
        if var_0005 == "是的，我需要" or var_0005 == "你能幫忙嗎？" then
            add_dialogue("「嗯……說不定我能給你一條線索。」")
            if var_0000 then
                switch_talk_to(1) --- Guess: Initiates dialogue
                add_dialogue("「真想賞 Chuckles 一記黑眼圈！」")
                hide_npc(1) --- Guess: Hides NPC
                switch_talk_to(25) --- Guess: Initiates dialogue
            end
            var_0003 = true
            clear_answers() --- Guess: Clears conversation answers
        else
            utility_game_rules_warning_0865() --- External call to rule warning
        end
    end
    if var_0003 then
        var_0005 = show_dialogue_options({"真希望你能這麼做", "那倒挺值得的", "我現在就急著需要", "那你真是太慷慨了"}) --- Guess: Shows dialogue options
        if var_0005 == "那你真是太慷慨了" or var_0005 == "真希望你能這麼做" then
            add_dialogue("「你願意拿什麼來跟我換線索呢？」")
            var_0004 = true
            clear_answers() --- Guess: Clears conversation answers
        else
            utility_game_rules_warning_0865() --- External call to rule warning
        end
    end
    if var_0004 then
        var_0005 = show_dialogue_options({"再看看", "一個微笑", "我的友誼", "金幣", "我不殺你"}) --- Guess: Shows dialogue options
        if var_0005 == "金幣" then
            add_dialogue("「Chuckles 舉起手來。這樣可不行……」")
            var_0006 = add_object_to_inventory(359, 797, 1, 1) --- Guess: Adds item to inventory
            if var_0006 then
                set_flag(111, true)
                utility_set_party_quest_prop8_1041(50) --- Guess: Starts quest
                clear_answers() --- Guess: Clears conversation answers
                add_dialogue("「再會了，我的朋友！別忘……」")
            else
                add_dialogue("「哦！你身上沒有空位放這卷軸了！……」")
            end
        elseif var_0005 == "一個微笑" then
            add_dialogue("「多美好啊！好吧！我就給你一條線索……」")
            var_0006 = add_object_to_inventory(359, 797, 1, 1) --- Guess: Adds item to inventory
            if var_0006 then
                set_flag(111, true)
                utility_set_party_quest_prop8_1041(50) --- Guess: Starts quest
                clear_answers() --- Guess: Clears conversation answers
                add_dialogue("「再會了，我的朋友！別忘……」")
            else
                add_dialogue("「哦！你身上沒有空位放這卷軸了！……」")
            end
        elseif var_0005 == "我不殺你" or var_0005 == "我的友誼" or var_0005 == "再看看" then
            utility_game_rules_warning_0865() --- External call to rule warning
        end
    end
end