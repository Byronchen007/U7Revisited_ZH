--- Best guess: Manages a dialogue with a healer offering resurrection, curing, or healing services, with gold checks and party member selection.
function utility_healer_resurrect_dialogue_0978(var_0000, var_0001, var_0002)
    start_conversation()
    local var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0003 = get_lord_or_lady()
    add_dialogue("「你需要我的協助嗎？」")
    save_answers()
    var_0004 = ask_yes_no()
    if not var_0004 then
        add_dialogue("「那真是太好了， " .. var_0003 .. " 。我樂於幫助需要救治的人，但若是世上從不需要這樣的協助，我會更加欣慰！」")
        restore_answers()
        return
    end
    add_dialogue("「你需要什麼協助？」")
    var_0005 = {"復活", "解毒", "治療"}
    var_0006 = utility_select_option_string_1035(var_0005)
    if var_0006 == "治療" or var_0006 == "解毒" then
        if var_0006 == "治療" then
            var_0007 = "治療"
            var_0008 = var_0002
        elseif var_0006 == "解毒" then
            var_0007 = "解毒"
            var_0008 = var_0001
        end
        add_dialogue("「誰需要接受" .. var_0007 .. "?\"")
        var_0009 = utility_select_party_member_1038()
        if var_0009 == 0 then
            add_dialogue("「你們之中似乎無人需要我的協助。」~~她看起來頗為欣慰。")
            restore_answers()
            return
        end
    elseif var_0006 == "復活" then
        var_0010 = get_avatar_ref()
        var_0011 = find_nearest(25, 400, var_0010)
        var_0008 = var_0000
        if var_0011 == 0 then
            var_0011 = find_nearest(25, 414, var_0010)
            if var_0011 == 0 then
                add_dialogue("「很抱歉，你並未帶任何需要我協助的人來見我。若是真有人需要我的醫術，我必須近距離仔細檢視才行。」")
                restore_answers()
                return
            end
        end
    end
    add_dialogue("「我必須向你收取 " .. var_0008 .. " 枚金幣。這個價格你能接受嗎？」")
    var_0012 = ask_yes_no()
    if var_0012 then
        var_0013 = get_party_gold()
        if var_0013 >= var_0008 then
            if var_0006 == "治療" then
                utility_heal_wounds_1053(var_0008, var_0009)
            elseif var_0006 == "解毒" then
                utility_cure_poison_1054(var_0008, var_0009)
            elseif var_0006 == "復活" then
                utility_resurrect_1055(var_0008, var_0011)
            end
        else
            add_dialogue("「很抱歉， " .. var_0003 .. " ，但你身上的金幣不夠。或許下次我就能幫上你的忙了。」")
        end
    else
        add_dialogue("「那我也幫不了你了， " .. var_0003 .. " 。實在非常抱歉，但我的收費向來如此。」")
    end
    restore_answers()
    return
end