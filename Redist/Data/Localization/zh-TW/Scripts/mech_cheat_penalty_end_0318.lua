--- Best guess: Triggers a game-ending event for cheating, displaying accusatory dialogue, applying penalties to the player's stats, and initiating combat or death.
function mech_cheat_penalty_end_0318(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 3 then
        var_0000 = set_last_created(-23)
        if not var_0000 then
            var_0001 = get_object_position(-356)
            var_0000 = update_last_created({var_0001[2] - 4, var_0001[1]})
            get_object_frame(-23, 16)
        end
        var_0000 = delayed_execute_usecode_array(1, {1598, 17493, 7715}, -356)
        var_0000 = set_npc_quality(-356, 0, 2)
        var_0000 = set_npc_quality(-356, 0, 1)
        var_0000 = set_npc_quality(-356, 0, 15)
        var_0000 = set_npc_quality(-356, 15, 3)
        var_0000 = set_npc_quality(-356, 0, 4)
        var_0000 = set_npc_quality(-356, 0, 5)
        var_0000 = set_npc_quality(-356, 0, 6)
        var_0000 = set_npc_quality(-356, 0, 7)
        var_0000 = set_npc_quality(-356, 0, 8)
    elseif eventid == 2 then
        switch_talk_to(23)
        add_dialogue("抓到了，你這偷雞摸狗的無賴混帳！你竟企圖不付出應有的代價就摧毀黑月之門，這行徑已夠可笑；而更荒謬的，恐怕是你待會兒得向一旁圍觀的朋友尷尬解釋這一切的場面吧！")
        add_dialogue("鑒於你違背不列顛尼亞美德、行徑惡劣的作弊罪行，我判處你有罪。")
        play_sound_effect(15)
        add_dialogue("判決已下。刑罰裁定：死刑。")
        var_0000 = execute_usecode_array(21, 14422)
        var_0002 = get_party_members()
        for var_0003 in ipairs(var_0002) do
            set_item_flag(7, var_0005)
        end
        set_weather(2)
        armageddon()
        set_flag(30, true)
        set_alignment(2, -23)
        set_attack_mode(0, -23)
        set_schedule_type(0, -23)
        set_item_flag(25, objectref)
    end
end