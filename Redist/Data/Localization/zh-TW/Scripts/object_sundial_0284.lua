--- Best guess: Displays the current time on a sundial, showing hours (6 AM to 8 PM) or noon, with a message if the sun is not visible, likely for a time-based puzzle.
function object_sundial_0284(eventid, objectref)
    local var_0000, var_0001

    if eventid == 1 then
        var_0000 = game_hour()
        if var_0000 >= 6 and var_0000 <= 11 then
            item_say(" " .. var_0000 .. " 點", objectref)
        elseif var_0000 == 12 then
            item_say("正午", objectref)
        elseif var_0000 >= 13 and var_0000 <= 20 then
            var_0000 = var_0000 - 12
            item_say(" " .. var_0000 .. " 點", objectref)
        else
            var_0001 = get_player_name()
            utility_apply_value_action_alt_1023("「" .. var_0001 .. "，我想「日晷」的關鍵字在於「日」吧。」", objectref)
        end
    end
    return
end