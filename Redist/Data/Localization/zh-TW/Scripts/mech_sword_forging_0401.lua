--- Best guess: Manages sword forging with random quality checks and dialogue feedback for the player.
function mech_sword_forging_0401(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 2 then
        var_0000 = set_object_type_at(668, 356, 2) --- Guess: Sets item type at position
        var_0001 = get_object_position(var_0000) --- Guess: Gets position data
        var_0002 = add_containerobject_s(objectref, {45, 7768})
        var_0002 = add_containerobject_s(objectref, {1680, 8021, 1, 17447, 7715})
    elseif eventid == 1 then
        var_0003 = generaterandom_value(100) --- Guess: Generates random value
        if not get_flag(813) then
            if var_0003 > 66 then
                set_flag(813, true)
                is_player_female() --- Guess: Checks player gender
                switch_talk_to(356, 1) --- Guess: Initiates dialogue
                add_dialogue("過了一會兒，你注意到劍刃確實變得更加鋒利了。")
                hide_npc(356) --- Guess: Hides NPC
            end
        elseif not get_flag(814) then
            if var_0003 > 66 then
                set_flag(814, true)
                is_player_female() --- Guess: Checks player gender
                switch_talk_to(356, 1) --- Guess: Initiates dialogue
                add_dialogue("你覺得自己已經盡了最大的努力，但這把劍的手感還是不對勁。作為武器揮舞起來實在太過沉重笨拙了。")
                set_flag(823, true)
                hide_npc(356) --- Guess: Hides NPC
            elseif var_0003 < 20 then
                set_flag(813, false)
                is_player_female() --- Guess: Checks player gender
                switch_talk_to(356, 1) --- Guess: Initiates dialogue
                add_dialogue("剛才那一擊力道或許重了些，得花點時間才能把這些瑕疵敲平。")
                hide_npc(356) --- Guess: Hides NPC
            end
        else
            is_player_female() --- Guess: Checks player gender
            switch_talk_to(356, 1) --- Guess: Initiates dialogue
            add_dialogue("這把劍坯已經鍛造到了極限。必須藉助某種魔法，才能將這塊劍坯化為實用的武器。")
            hide_npc(356) --- Guess: Hides NPC
        end
    end
end