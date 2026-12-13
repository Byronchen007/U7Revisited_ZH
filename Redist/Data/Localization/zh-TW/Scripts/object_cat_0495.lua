--- Best guess: Manages a cat NPC's interaction, displaying a player taunt (“Here kitty, kitty”), a hostile reaction (“I hate cats”) if a specific NPC is in the party, or a meow sound.
function object_cat_0495(eventid, objectref)
    local var_0000

    if eventid == 1 then
        start_conversation()
        add_dialogue("「咪咪，過來」")
        -- calli 001D, 2 (unmapped)
        set_schedule_type(0, objectref)
        -- calli 004B, 2 (unmapped)
        set_attack_mode(7, objectref)
        -- calli 004C, 2 (unmapped)
        set_oppressor(356, objectref)
        if not npc_id_in_party(3) then
            var_0000 = delayed_execute_usecode_array(3, {4, "「我討厭貓。」", {17490, 7715}})
        end
    elseif eventid == 0 then
        bark(objectref, "「喵」")
    end
    return
end