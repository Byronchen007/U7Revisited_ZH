--- Best guess: Handles a confrontation with a Trinsic guard, offering options to bribe, surrender, or fight, with outcomes affecting game state.
function npc_trinsic_guard_confront_0293(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016, var_0017, var_0018, var_0019

    start_conversation()
    if eventid == 1 then
        var_0000 = get_object_shape(objectref) --- Guess: Gets item type
        var_0001 = {273, 379}
        var_0002 = {307, 440}
        var_0003 = get_object_position(356) --- Guess: Gets position data
        if is_in_trinsic() then --- Guess: Checks if in Trinsic
            switch_talk_to(259)
            add_dialogue("你看到一名怒氣沖沖的衛兵。")
            add_dialogue("長年累月的嚴格訓誡在他心中灌輸了過度強烈的紀律感")
            add_dialogue("以及對維持秩序的狂熱執著。如今，這股狂熱全數指向了你。")
            add_dialogue(" 「在 Trinsic 高牆庇護的聖域之中，絕不容許此等放肆行徑。")
            add_dialogue("你身上的紅斗篷與一頭金色捲髮，只不過證明了你是個卑劣的冒牌貨，絕非真正的聖者。")
            add_dialogue("決一死戰！」")
            hide_npc(259)
            initiate_combat() --- Guess: Initiates combat
        elseif utility_array_bounds_check_1017(var_0002, var_0001, var_0003) then
            second_speaker(258, 0, "衛兵怒視著你。「不知悔改的惡徒！」")
            initiate_combat() --- Guess: Initiates combat
        else
            switch_talk_to(258)
            var_0004 = count_party_money(359, 359, 644, 357) --- Guess: Counts party money
            if random(1, 2) == 1 and var_0004 then
                add_dialogue("你看到一名憤怒的衛兵。「立刻住手並停止抗拒！~~你可想免去一場冗長審判的苦頭？」")
                var_0005 = select_option()
                if not var_0005 then
                    add_dialogue("「你的自由值多少錢？」")
                    if not utility_ask_number_create_items_0843(var_0004) then --- Guess: Unknown bribe check
                        add_dialogue("衛兵對你這點微薄的出價不以為然。「再多出一點如何？我們的大牢裡可是關了不少兇神惡煞的傢伙。」")
                        if not utility_ask_number_create_items_0843(var_0004) then
                            var_0006 = is_player_female() and "女子" or "男子"
                            var_0007 = {946, 806, 720, 394}
                            var_0008 = {}
                            -- Guess: sloop sets NPC locations
                            for i = 1, 5 do
                                var_000B = ({9, 10, 11, 7, 24})[i]
                                var_0008[i] = find_nearby(0, 30, var_000B, objectref) --- Guess: Sets NPC location
                            end
                            -- Guess: sloop sets NPC behaviors
                            for i = 1, 5 do
                                var_000E = ({12, 13, 14, 8, 13})[i]
                                set_schedule_type(12, var_000E) --- Guess: Sets object behavior
                            end
                            var_000F = find_nearby(8, 30, 359, objectref) --- Guess: Sets NPC location
                            -- Guess: sloop checks NPC schedules
                            for i = 1, 5 do
                                var_0012 = ({16, 17, 18, 15, 27})[i]
                                if get_schedule_type(var_0012) == 0 then --- Guess: Gets schedule
                                    set_schedule_type(12, var_0012) --- Guess: Sets object behavior
                                end
                            end
                            add_dialogue("衛兵眨了眨眼。「很高興看見你是個懂得變通的 " .. var_0006 .. "。這場騷亂就交由我來處理吧。」")
                            play_music(objectref, 255)
                            abort()
                        end
                    end
                end
            end
            add_dialogue("你看到一名憤怒的衛兵。「立刻住手並停止抗拒！~~你願意束手就擒嗎？」")
            if select_option() then
                add_dialogue("「很好。在我們認為適宜釋放你之前，你都得乖乖待在牢裡。」")
                hide_npc(258)
                destroy_object(356) --- Guess: Destroys item
                var_0013 = delayed_execute_usecode_array(2, {5, 17447, 8046, 1573, 7765}, 356) --- Guess: Adds items to container
                abort()
            else
                add_dialogue("「真是個遺憾的決定啊，我的朋友。」")
                initiate_combat() --- Guess: Initiates combat
            end
        end
    elseif eventid == 2 then
        var_0014 = get_party_members()
        -- Guess: sloop updates party member states
        for i = 1, 5 do
            var_0017 = ({21, 22, 23, 20, 22})[i]
            utility_remove_npc_from_party_1087(31, var_0017) --- Guess: Updates object state
            set_object_frame(var_0017, 0)
        end
        var_0018 = {295, 420, 0}
        move_object(356, var_0018) --- Guess: Sets NPC target
        var_0019 = find_nearby(0, 10, 828, 356) --- Guess: Sets NPC location
        if var_0019 and utility_frame_mod4_0795(var_0019) == 1 then
            var_0013 = mech_frame_state_actions_0799(var_0019)
        end
        utility_position_0842() --- Guess: Unknown operation
        var_0013 = add_containerobject_s(356, {1596, 8021, 1, 7719})
    end
end