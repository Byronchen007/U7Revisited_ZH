--- Best guess: Manages a gargoyle healer's services (heal, cure poison, resurrect), selecting a target and applying effects based on gold and conditions.
---@param resurrect_cost integer The gold cost for resurrection service
---@param cure_poison_cost integer The gold cost for cure poison service
---@param heal_cost integer The gold cost for healing service
function utility_gargoyle_healer_services_0925(resurrect_cost, cure_poison_cost, heal_cost)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012

    add_dialogue("「可施行治療、解毒與復活之術。對此等服務可有需求？」")
    save_answers()
    var_0003 = ask_yes_no()
    if var_0003 then
        add_dialogue("「需吾之何種服務？」")
        var_0004 = {"復活", "解毒", "治療"}
        var_0005 = var_0004[utility_select_option_string_1035(var_0004)]
        if var_0005 == "治療" or var_0005 == "解毒" then
            var_0006 = var_0005 == "治療" and "治療" or "解毒"
            var_0007 = var_0005 == "治療" and heal_cost or cure_poison_cost
            add_dialogue("「欲施行 " .. var_0006 .. " 於何人？」")
            var_0008 = utility_select_party_member_1038()
            if var_0008 == 0 then
                add_dialogue("「無需吾之治療。」")
                restore_answers()
                return
            end
        elseif var_0005 == "復活" then
            var_0009 = get_avatar_ref()
            var_000A = find_nearest(25, 400, var_0009)
            if var_000A == 0 then
                var_000A = find_nearest(25, 414, var_0009)
                if var_000A == 0 then
                    add_dialogue("「未見有需要復活之人。須得見其遺體，方能挽回靈魂。請將同伴置於地上，好讓吾將其帶回此世。」")
                    restore_answers()
                    return
                end
            end
            add_dialogue("「傷勢甚重。當試圖將其召回此世。」")
            var_0007 = resurrect_cost
        end
        add_dialogue("「收費 " .. var_0007 .. " 枚金幣。仍願接受吾之服務？」")
        var_000B = ask_yes_no()
        if not var_000B then
            var_000C = count_objects(-359, -359, 644, -357)
            if var_000C >= var_0007 then
                if var_0005 == "治療" then
                    var_000D = utility_get_training_level_1040(0, var_0008)
                    var_000E = utility_get_training_level_1040(3, var_0008)
                    if var_000D > var_000E then
                        var_000F = var_000D - var_000E
                        utility_set_training_level_1042(var_000F, 3, var_0008)
                        var_0010 = remove_party_items(true, -359, -359, 644, var_0007)
                        add_dialogue("「傷勢已癒。」")
                    elseif var_0008 == -356 then
                        add_dialogue("「看來頗為健朗！」")
                    else
                        add_dialogue("「本就健康無恙！」")
                    end
                elseif var_0005 == "解毒" then
                    var_0011 = get_npc_name(var_0008)
                    if not get_item_flag(var_0011, 8) then
                        clear_item_flag(var_0011, 8)
                        var_0010 = remove_party_items(true, -359, -359, 644, var_0007)
                        add_dialogue("「傷勢已癒。」")
                    else
                        add_dialogue("「無須解毒！」")
                    end
                elseif var_0005 == "復活" then
                    var_0012 = resurrect(var_000A)
                    if var_0012 == 0 then
                        add_dialogue("「無力回天。當為爾等妥善安葬。」")
                    else
                        add_dialogue("「已重拾呼吸。復生矣！」")
                        var_0010 = remove_party_items(true, -359, -359, 644, var_0007)
                    end
                end
            else
                add_dialogue("「所持金幣不足！或可備足金幣後再行前來求醫。」")
            end
        else
            add_dialogue("「抱歉。既如此，請另尋他處求醫吧。」")
        end
    else
        add_dialogue("「若日後有需要，吾仍在此處。」")
    end
    restore_answers()
end