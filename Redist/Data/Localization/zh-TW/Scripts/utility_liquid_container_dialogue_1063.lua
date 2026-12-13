--- Best guess: Provides dialogue for liquid containers, suggesting liquids or commenting on use if the frame is non-zero.
function utility_liquid_container_dialogue_1063(arg1)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    if is_object_equipped(arg1) then --- Guess: Checks if item is equipped
        var_0001 = get_object_frame(arg1) --- Guess: Gets item frame
        if var_0001 == 0 then
            say_with_newline({"「我敢說若是你在裡面裝些液體，用起來肯定順手得多……」"})
            add_dialogue("「好比說裝點啤酒之類的。」")
            add_dialogue("「或者來點葡萄酒……」")
        else
            set_object_frame(arg1, 0) --- Guess: Sets item frame
            var_0002 = {"殘餘液體", "液體", "液體", "液體", "液體", "液體", "麥酒", "啤酒", "葡萄酒", "鮮血", "清水"}
            play_sound_effect(90) --- Guess: Unknown function
            var_0003 = random(1, 10) --- Guess: Generates random number
            var_0004 = var_0002[var_0001]
            var_0005 = "「哇，我敢說剛才那 " .. var_0004 .. " 味道肯定挺不錯的……」"
            if var_0003 == 1 then
                var_0006 = "「嗯……我敢說那玩意肯定能讓人潤潤喉。」"
            elseif var_0003 == 2 then
                var_0007 = get_player_name_context() --- Guess: Gets player name
                var_0005 = "「你何不等到晚餐時再喝那 " .. var_0004 .. ", " .. var_0007 .. ".@"
            end
            say_with_newline({var_0005})
        end
    end
end