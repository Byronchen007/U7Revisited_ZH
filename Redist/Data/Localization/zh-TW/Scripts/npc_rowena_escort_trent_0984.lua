--- Best guess: Manages a dialogue with Rowena in Skara Brae, where she asks to be escorted to Trent, joining the party if space is available, with options to discuss Trent or end the conversation.
function npc_rowena_escort_trent_0984()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    var_0000 = get_lord_or_lady()
    var_0001 = get_party_list2()
    var_0002 = get_npc_name(-144)
    if var_0002 and table.contains(var_0001, var_0002) then
        remove_from_party(144)
        add_dialogue("這對苦命戀人衝進彼此幽魂般的懷抱中。一時間難以分辨兩個靈魂的界線，隨後兩人緩緩轉身面向你。「你為我們做了這麼多，希望在幫助我們的同時，你自己的旅程也得到了助益。」Rowena 行了一個屈膝禮，接著轉頭凝望她英俊的丈夫。")
        set_schedule_type(144, 15)
        set_flag(422, true)
        return
    end
    add_dialogue("「我能如何幫你， " .. var_0000 .. "？我必須趕快去見 Trent。」她看起來迫不及待想回到丈夫身邊。")
    while true do
        add_answer({"告辭", "Trent"})
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local lower = string.lower(answer)
        if lower == "trent" then
            add_dialogue("當你說出她丈夫的名字時，她的臉龐亮了起來。「他是鎮上的鐵匠。你用來喚醒我、讓我脫離 Horance 黑暗力量的那個音樂盒，就是他親手打造的。」")
            remove_answer("Trent")
        elseif lower == "犧牲" then
            add_dialogue("「我不能那樣對待我可憐的 Trent，至少在再見他一面之前不行。」她搖了搖頭表示拒絕。")
            set_flag(413, true)
        elseif lower == "告辭" then
            add_dialogue("「是的，我們得趕去鐵匠鋪了。Trent 一定很擔心我。」")
            return
        end
    end
    add_dialogue("「這地方太可怕了。你願意好心帶我去找我的丈夫 Trent 嗎？他總是很容易為我擔心。」")
    var_0004 = ask_yes_no()
    if var_0004 then
        var_0005 = false
        add_dialogue("Rowena 燦爛地微笑著說：「謝謝你， " .. var_0000 .. "。你的心靈真是慷慨。」")
        var_0006 = 0
        var_0001 = get_party_list2()
        for _, _ in ipairs(var_0001) do
            var_0006 = var_0006 + 1
        end
        if var_0006 < 8 then
            add_dialogue("她站進隊伍中，示意由你帶路。")
            add_to_party(144)
            var_0005 = true
            return
        else
            add_dialogue("「你現在的隊伍人數太多了，我無法與你同行。」")
            return
        end
    end
    add_dialogue("「那麼我就在這裡等待一位有德之士，願意保護我的安危，並幫我回到丈夫身邊。」她轉過身去，顯得有些疏離。")
    return
end