--- Best guess: Manages a daemon interaction, restoring magical reserves if conditions are met, with dialogue feedback.
function npc_daemon_mana_restore_0837(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    var_0001 = get_npc_property(5, 356) --- Guess: Gets NPC property
    var_0002 = get_npc_property(6, 356) --- Guess: Gets NPC property
    var_0003 = eventid and "劍刃" or "寶石"
    if var_0001 == var_0002 then
        add_dialogue("「你的力量無需補充，主人。」這隻惡魔聽起來有些不悅。")
    else
        var_0004 = set_npc_property(5, var_0002, 356) --- Guess: Sets NPC property
        if var_0004 then
            add_dialogue("能量從 " .. var_0003 .. " 湧入你的體內，恢復了你的魔力儲備，「完成了，主人。」")
        else
            add_dialogue("「我擔心出了什麼差錯，主人。」這隻惡魔聽起來幾乎有些憂心。")
        end
    end
end