--- Best guess: Similar to func_0927, but uses a modulo check on the item frame for liquid containers.
function utility_liquid_container_mod_1064(arg1)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if is_object_equipped(arg1) then --- Guess: Checks if item is equipped
        var_0001 = get_object_frame(arg1) % 2 --- Guess: Gets item frame with modulo
        if var_0001 == 0 then
            say_with_newline({"「我敢說若是你在裡面裝些液體，用起來肯定順手得多……」"})
            add_dialogue("「好比說裝點啤酒之類的。」")
            add_dialogue("「或者來點葡萄酒……」")
        else
            var_0002 = {"殘餘液體", "液體", "液體", "液體", "液體", "液體", "麥酒", "啤酒", "葡萄酒", "鮮血", "清水"}
            var_0003 = 0
            var_0004 = get_object_quality(arg1) --- Guess: Gets item quality
            for _, var_0007 in ipairs({5, 6, 7, 2}) do
                var_0003 = var_0003 + 1
                if var_0004 == var_0003 then
                    var_0008 = "「哇，我敢說剛才那 " .. var_0002[var_0003] .. " 味道肯定挺不錯的……」"
                end
            end
            play_sound_effect(90) --- Guess: Unknown function
            var_0009 = random(1, 10) --- Guess: Generates random number
            if var_0009 == 1 then
                say_with_newline({"「嗯……我敢說那玩意肯定能讓人潤潤喉。」"})
            elseif var_0009 == 2 then
                var_000A = var_0002[var_0001]
                var_000B = get_player_name_context() --- Guess: Gets player name
                var_0008 = "「你何不等到晚餐時再喝那 " .. var_000A .. ", " .. var_000B .. ".@"
                say_with_newline({var_0008})
            elseif var_0009 > 2 then
                say_with_newline({var_0008})
            end
        end
    end
end