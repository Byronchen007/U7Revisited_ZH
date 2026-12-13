--- Best guess: Offers healing, poison curing, or resurrection services, with cost checks and party member selection.
function utility_healer_services_0864(eventid, objectref, arg1, arg2)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    var_0003 = get_player_name() --- Guess: Gets player name
    add_dialogue("「我能施展治療、解毒與復活術。你需要其中哪一項服務嗎？」")
    save_answers() --- Guess: Saves dialogue answers
    var_0004 = get_dialogue_choice() --- Guess: Gets dialogue choice
    if var_0004 then
        add_dialogue("「你需要我的哪一項服務？」")
        var_0005 = {"復活", "解毒", "治療"}
        var_0006 = show_dialogue_options(var_0005) --- Guess: Shows dialogue options
        if var_0006 == "治療" or var_0006 == "解毒" then
            if var_0006 == "治療" then
                var_0007 = "治療"
                var_0008 = arg2
            elseif var_0006 == "解毒" then
                var_0007 = "解毒"
                var_0008 = arg1
            end
            add_dialogue("「你想讓誰接受 " .. var_0007 .. "?@")
            var_0009 = select_party_member() --- Guess: Selects party member
            if var_0009 == 0 then
                add_dialogue("「原來你們都很健康？這真是個好消息……」")
                return
            end
        elseif var_0006 == "復活" then
            var_000A = get_avatar_ref() --- Guess: Unknown function, possibly combat status
            var_000B = find_nearest(25, 400, var_000A) --- Guess: Unknown function, possibly resurrection check
            if var_000B == 0 then
                var_000B = find_nearest(25, 414, var_000A) --- Guess: Unknown function, possibly resurrection check
                if var_000B == 0 then
                    add_dialogue("「抱歉， " .. var_0003 .. "，但我並沒有看到誰需要復活……」")
                    return
                end
            end
            add_dialogue("「確實，你的同伴已經離開人世了……」")
            var_0008 = eventid
        end
        add_dialogue("「我的收費是 " .. var_0008 .. " 枚金幣，這個價格可以接受嗎？」")
        var_000C = get_dialogue_choice() --- Guess: Gets dialogue choice
        if var_000C then
            var_000D = check_object_ownership(359, 644, 359, 357) --- Guess: Checks item ownership
            if var_000D >= var_0008 then
                if var_0006 == "治療" then
                    heal_character(var_0008, var_0009) --- Guess: Heals character
                elseif var_0006 == "解毒" then
                    cure_poison(var_0009) --- Guess: Cures poison
                elseif var_0006 == "復活" then
                    resurrect_character(var_0008, var_000B) --- Guess: Resurrects character
                end
            else
                add_dialogue("「你身上沒有任何金幣……」")
            end
        else
            add_dialogue("「那麼我真是深感遺憾……」")
        end
    else
        add_dialogue("「好吧，若你日後決定需要我的服務……」")
    end
    restore_answers() --- Guess: Restores dialogue answers
end