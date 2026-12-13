--- Best guess: Manages a healer's dialogue offering services (heal, cure poison, resurrect), handling service selection, pricing, and application to party members.
---@param resurrect_cost integer The gold cost for resurrection service
---@param cure_poison_cost integer The gold cost for cure poison service
---@param heal_cost integer The gold cost for healing service
function utility_healer_services_dialogue_0940(resurrect_cost, cure_poison_cost, heal_cost)
    start_conversation()
    local var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012

    add_dialogue("「我精通治療、解毒與復活之術。你有需要其中任何一項服務嗎？」")
    save_answers()
    var_0003 = ask_yes_no()
    if not var_0003 then
        add_dialogue("「你需要我提供哪一項服務？」")
        var_0004 = {"復活", "解毒", "治療"}
        var_0005 = utility_select_option_string_1035(var_0004)
        if var_0005 == "治療" or var_0005 == "解毒" then
            if var_0005 == "治療" then
                var_0006 = "治療"
                var_0007 = heal_cost
            elseif var_0005 == "解毒" then
                var_0006 = "解毒"
                var_0007 = cure_poison_cost
            end
            add_dialogue("「你想讓誰接受" .. var_0006 .. "?\"")
            var_0008 = utility_select_party_member_1038()
            if var_0008 == 0 then
                add_dialogue("「太好了，你並未受傷！」")
                return
            end
        elseif var_0005 == "復活" then
            var_0009 = get_avatar_ref()
            var_0010 = find_nearest(25, 400, var_0009)
            if var_0010 == 0 then
                var_0010 = find_nearest(25, 414, var_0009)
                if var_0010 == 0 then
                    add_dialogue("「看來這裡沒有人需要這類協助。若是我有所遺漏，或許你可以將他或她帶到我面前來。」")
                    return
                end
            end
            var_0007 = resurrect_cost
            add_dialogue("「確實，這個人急需救治復原！」")
        end
        add_dialogue("「我的收費是 " .. var_0007 .. " 枚金幣。你願意嗎？」")
        var_0011 = ask_yes_no()
        if not var_0011 then
            var_0012 = get_party_gold()
            if var_0012 >= var_0007 then
                if var_0005 == "治療" then
                    utility_heal_wounds_1053(var_0007, var_0008)
                elseif var_0005 == "解毒" then
                    utility_cure_poison_1054(var_0007, var_0008)
                elseif var_0005 == "復活" then
                    utility_resurrect_1055(var_0007, var_0010)
                end
            else
                add_dialogue("「你的金幣不夠！或許等你湊足了再回來吧。」")
            end
        else
            add_dialogue("「那你只好另請高明了。」")
        end
    else
        add_dialogue("「若你日後需要我的服務，我隨時都在這裡。」")
    end
    restore_answers()
    return
end