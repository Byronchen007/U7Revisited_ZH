--- Best guess: Manages an Emp NPC's dialogue, greeting the player, discussing food preferences (fruits, milk, cheese), and handling honey offers, with gender-specific names.
function npc_emp_dialogue_0479(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006
    local var_0007, var_0008, var_0009

    if eventid == 1 then
        -- call [0000] (0931H, unmapped)
        var_0000 = utility_party_has_items_1073(359, 359, 772, 1, 357)
        switch_talk_to(283)
        if get_flag(340) ~= true then
            if not var_0000 then
                start_conversation()
                add_dialogue("那隻生物完全無視你。")
                return
            else
                -- call [0001] (087CH, unmapped)
                npc_emp_honey_request_0892()
            end
            start_conversation()
            if get_flag(316) ~= true then
                add_dialogue("那隻宛如猿猴的生物謹慎地向你靠近。過了幾分鐘，牠開口說道：「致上問候，人類。」")
                set_flag(316, true)
            else
                add_dialogue("這名森靈謹慎地向你靠近。過了幾分鐘，牠開口說道：「致上問候，人類。」")
            end
            add_dialogue("「更多的蜂蜜，可被你所擁有？」森靈滿懷期待地問道。")
            -- call [0002] (090AH, unmapped)
            var_0001 = ask_yes_no()
            if not var_0001 then
                if var_0000 then
                    -- call [0001] (087CH, unmapped)
                    npc_emp_honey_request_0892()
                else
                    add_dialogue("「沒有蜂蜜為你所擁有，」森靈說道，顯得十分失望。")
                end
            else
                add_dialogue("森靈顯然大感失望，說道：「此事甚是遺憾。你有何所求？」")
            end
            add_answer({"告辭", "職業", "姓名"})
            while true do
                start_conversation()
                local answer = get_answer()
                if answer == "姓名" then
                    var_0002 = get_npc_property(objectref, 5)
                    var_0003 = {1, 2, 3, 4}
                    if not is_int_in_array(var_0002, var_0003) then
                        var_0004 = check_flag_location(4, 80, 479, 356)
                        while true do
                            var_0005 = var_0004
                            var_0006 = var_0005
                            var_0007 = var_0006
                            var_0008 = get_npc_property(objectref, 5)
                            if is_int_in_array(var_0008, var_0003) then
                                var_0003 = utility_array_exclude_element_1084(var_0003, var_0008)
                            end
                            if var_0003 then
                                var_0002 = random2(4, 1)
                                if not is_int_in_array(var_0002, var_0003) then
                                    break
                                end
                            end
                        end
                        if var_0002 == 1 then
                            add_dialogue("「Terandan，乃吾之名。」")
                            var_0009 = "他"
                        elseif var_0002 == 2 then
                            add_dialogue("「Sendala，乃吾之名。」")
                            var_0009 = "她"
                        elseif var_0002 == 3 then
                            add_dialogue("「Tvellum，乃吾之名。」")
                            var_0009 = "他"
                        elseif var_0002 == 4 then
                            add_dialogue("「Simrek，乃吾之名。」")
                            var_0009 = "她"
                        end
                        remove_answer("姓名")
                    end
                elseif answer == "職業" then
                    add_dialogue("「並無職業為吾所司。唯食物為吾所採集。」")
                    add_answer("食物")
                elseif answer == "食物" then
                    add_dialogue("「果實、乳汁、乳酪，皆為森靈所食。")
                    add_answer({"乳酪", "乳汁", "果實"})
                elseif answer == "乳汁" or answer == "乳酪" then
                    add_dialogue("「乳酪與乳汁皆受森靈喜愛，然甚難尋得。唯有自人類處，方能取得此等食物。」")
                    remove_answer({"乳汁", "乳酪"})
                elseif answer == "果實" then
                    add_dialogue("「果實於林間隨處可得，」 " .. var_0009 .. " 說道。「此乃森靈最常食用之糧食。」")
                elseif answer == "告辭" then
                    add_dialogue("「向你道出告別之語。」")
                    break
                end
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end