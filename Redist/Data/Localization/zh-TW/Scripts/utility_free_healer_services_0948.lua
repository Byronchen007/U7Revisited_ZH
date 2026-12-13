--- Best guess: Manages a free healer's dialogue offering services (heal, cure poison, resurrect), handling service selection and application to party members.
---@param resurrect_cost integer The gold cost for resurrection service (free in this case)
---@param cure_poison_cost integer The gold cost for cure poison service (free in this case)
---@param heal_cost integer The gold cost for healing service (free in this case)
function utility_free_healer_services_0948(resurrect_cost, cure_poison_cost, heal_cost)
    start_conversation()
    local var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011

    add_dialogue("「我依然能夠進行治療、解毒，有時還能復活死者。你需要其中哪一項服務嗎？」")
    save_answers()
    var_0003 = ask_yes_no()
    if not var_0003 then
        add_dialogue("「你需要哪一項服務？」")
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
            add_dialogue("「你想讓誰接受 " .. var_0006 .. "?\"")
            var_0008 = utility_select_party_member_1038()
            if var_0008 == 0 then
                add_dialogue("「得知你身體安康真是太好了。若日後需要任何治療，千萬別客氣，隨時來找我。」")
                return
            end
        elseif var_0005 == "復活" then
            var_0009 = get_player_name()
            var_0010 = get_avatar_ref()
            var_0011 = find_nearest(25, 400, var_0010)
            if var_0011 == 0 then
                var_0011 = find_nearest(25, 414, var_0010)
            end
            if var_0011 == 0 then
                add_dialogue("「實在非常抱歉， " .. var_0009 .. "，但我並沒有看到需要復活的人。我必須親眼看見遺體才行。若你正揹著那位不幸的同伴，請將他平放在地上。」")
                return
            end
            add_dialogue("「確實，這個人受了重傷。我會設法讓他恢復健康。」")
            var_0007 = resurrect_cost
        end
        add_dialogue("「當然，使用我的治療服務向來是不收取任何費用的。」")
        if var_0005 == "治療" then
            utility_heal_wounds_1053(var_0007, var_0008)
            add_dialogue("「完成了！」")
        elseif var_0005 == "解毒" then
            utility_cure_poison_1054(var_0007, var_0008)
            add_dialogue("「完成了！」")
        elseif var_0005 == "復活" then
            utility_resurrect_1055(var_0007, var_0011)
            add_dialogue("「完成了！」")
        else
            add_dialogue("「若你稍後還需要我的服務，我就在這裡。」")
        end
    else
        add_dialogue("「若你稍後還需要我的服務，我就在這裡。」")
    end
    restore_answers()
    return
end