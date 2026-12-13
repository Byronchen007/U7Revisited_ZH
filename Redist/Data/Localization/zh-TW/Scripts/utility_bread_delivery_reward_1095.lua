--- Best guess: Manages bread delivery, counting loaves and rewarding gold if sufficient.
function utility_bread_delivery_reward_1095()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    add_dialogue("「太好了！你帶了些麵包給我嗎？」")
    var_0000 = get_dialogue_choice() --- Guess: Gets dialogue choice
    if not var_0000 then
        add_dialogue("「沒有？那你整天都在做什麼？像塊『麵包』一樣遊手好閒嗎？哈哈哈！」")
    else
        add_dialogue("「很好！讓我看看你有多少條……」")
        var_0001 = set_npc_location(0, 25, 377, 356) --- Guess: Sets NPC location
        var_0002 = get_party_members() --- Guess: Gets party members
        for _, var_0005 in ipairs({3, 4, 5, 2}) do
            var_0001 = get_containerobject_s(var_0005, 377, 0, 25, 356) --- Guess: Gets container items
        end
        var_0006 = 0
        var_0007 = {}
        for _, var_000A in ipairs({8, 9, 10, 1}) do
            if get_object_frame(var_000A) == 0 and check_object_flag(var_000A, 11) and compare_object_attribute(var_000A, -52) <= 25 then --- Guess: Checks item frame and flag
                var_0006 = var_0006 + 1
                table.insert(var_0007, var_000A)
            end
        end
        var_000B = math.floor(var_0006 / 5) * 5
        if var_000B == 0 then
            add_dialogue("「你做的麵包數量太少，根本不值任何報酬。」")
        else
            add_dialogue("「真香甜！ " .. var_0006 .. " 條麵包！這表示我欠你 " .. var_000B .. " 枚金幣。拿去吧！這些麵包我現在就收下了！」")
            var_000C = add_object_to_inventory(true, 359, 644, var_000B, 359) --- Guess: Adds item to inventory
            if var_000C then
                for _, var_000E in ipairs({13, 14, 10, 7}) do
                    if get_object_container(var_000E) then
                        set_object_flag(var_000E, 11, false) --- Guess: Sets item flag
                    else
                        utility_item_quantity_adjust_1061(var_000E) --- External call to func_0925
                    end
                end
                add_dialogue("「隨時歡迎回來為我效力！」")
                abort() --- Guess: Aborts script
            else
                add_dialogue("「如果你身上的行囊輕便些，就有空手來拿我的金幣了！」")
            end
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end