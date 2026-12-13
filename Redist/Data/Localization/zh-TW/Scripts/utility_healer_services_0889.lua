--- Best guess: Offers healing, poison curing, or resurrection services, with cost checks and party member selection.
function utility_healer_services_0889(eventid, objectref, arg1, arg2)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    add_dialogue("「你需要治療、解毒，還是復活呢？」")
    save_answers() --- Guess: Saves dialogue answers
    var_0003 = get_dialogue_choice() --- Guess: Gets dialogue choice
    if var_0003 then
        add_dialogue("「你需要我提供哪一項服務？」")
        var_0004 = {"復活", "解毒", "治療"}
        var_0005 = show_dialogue_options(var_0004) --- Guess: Shows dialogue options
        if var_0005 == "治療" or var_0005 == "解毒" then
            if var_0005 == "治療" then
                var_0006 = "治療"
                var_0007 = arg2
            elseif var_0005 == "解毒" then
                var_0006 = "解毒"
                var_0007 = arg1
            end
            add_dialogue("「你想讓誰接受 " .. var_0006 .. "?@")
            var_0008 = select_party_member() --- Guess: Selects party member
            if var_0008 == 0 then
                add_dialogue("「雖然我也想做生意，但看到你們並不需要我的服務，我還是很欣慰！」")
                return
            end
        elseif var_0005 == "復活" then
            var_0009 = get_avatar_ref() --- Guess: Unknown function, possibly combat status
            var_000A = find_nearest(25, 400, var_0009) --- Guess: Unknown function, possibly resurrection check
            if var_000A == 0 then
                var_000A = find_nearest(25, 414, var_0009) --- Guess: Unknown function, possibly resurrection check
                if var_000A == 0 then
                    add_dialogue("「嗯，我似乎沒看到有誰需要我的協助……」")
                    return
                end
            end
            var_0007 = eventid
        end
        add_dialogue("「我的收費是 " .. var_0007 .. " 枚金幣，你同意嗎？」")
        var_000B = get_dialogue_choice() --- Guess: Gets dialogue choice
        if var_000B then
            var_000C = check_object_ownership(359, 644, 359, 357) --- Guess: Checks item ownership
            if var_000C >= var_0007 then
                if var_0005 == "治療" then
                    heal_character(var_0007, var_0008) --- Guess: Heals character
                elseif var_0005 == "解毒" then
                    cure_poison(var_0008) --- Guess: Cures poison
                elseif var_0005 == "復活" then
                    resurrect_character(var_0007, var_000A) --- Guess: Resurrects character
                end
            else
                add_dialogue("「你身上沒有那麼多金幣！……」")
            end
        else
            add_dialogue("「那麼你只好去別處尋找這項服務了。」")
        end
    else
        add_dialogue("「很好。若你稍後需要我的服務，隨時都能來找我。」")
    end
    restore_answers() --- Guess: Restores dialogue answers
end