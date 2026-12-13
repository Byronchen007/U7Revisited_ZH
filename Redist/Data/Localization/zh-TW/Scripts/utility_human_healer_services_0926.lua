--- Best guess: Manages a human healer's services (heal, cure poison, resurrect), selecting a party member and applying effects based on gold or party status.
---@param resurrect_cost integer The gold cost for resurrection service
---@param cure_poison_cost integer The gold cost for cure poison service
---@param heal_cost integer The gold cost for healing service
function utility_human_healer_services_0926(resurrect_cost, cure_poison_cost, heal_cost)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016, var_0017

    var_0003 = get_npc_name(-5)
    var_0004 = get_party_members()
    add_dialogue("「我能施展治療、解毒與復活之術。你是否需要其中一項服務？」")
    save_answers()
    var_0005 = select_option()
    if var_0005 then
        add_dialogue("「你需要哪一項服務？」")
        var_0006 = {"復活", "解毒", "治療"}
        var_0007 = var_0006[select_option(var_0006)]
        if var_0007 == "治療" or var_0007 == "解毒" then
            var_0008 = var_0007 == "治療" and "治療" or "解毒"
            var_0009 = var_0007 == "治療" and heal_cost or cure_poison_cost
            add_dialogue("「你想讓誰接受 " .. var_0008 .. "?\"")
            var_000A = get_player_name(get_party_list2())
            var_000B = get_party_list2()
            var_000C = {}
            var_000D = {}
            for var_000E = 1, #var_0004 do
                var_0010 = var_0004[var_000E]
                if var_0010 ~= var_0003 then
                    table.insert(var_000C, get_player_name(var_0010))
                    table.insert(var_000D, var_0010)
                end
            end
            var_0011 = {0, 0}
            var_0012 = _SelectIndex(table.insert(var_000C, "Nobody"))
            var_0013 = var_0011[var_0012]
            var_0014 = var_0013 == 0 and 0 or get_npc_number(var_0013)
            if var_0014 == 0 then
                add_dialogue("「聖者！你先要我準備治療，接著又回答我『無』！你以為這很好笑嗎？治病救人可是嚴肅之事！」")
                restore_answers()
                return
            end
        elseif var_0007 == "復活" then
            var_0015 = get_avatar_ref()
            var_0016 = find_nearest(25, 400, var_0015)
            if var_0016 == 0 then
                var_0016 = find_nearest(25, 414, var_0015)
                if var_0016 == 0 then
                    add_dialogue("「我真懷疑自己是不是眼花了。我看不到任何需要復活的人。你又在戲弄我，還是把傷者藏起來了？我必須親眼看見傷者才能施救。若你把同伴裝在背包裡，煩請將其平放於地上，好讓我依你所託盡醫者之責。」")
                    abort()
                end
            end
            add_dialogue("「的確，你的同伴傷勢極為沉重。請在此騰出些空位，我會盡全力替其醫治。」")
            var_0000 = false
            var_0001 = 1
            while var_0001 <= #var_0004 do
                if var_0004[var_0001] == var_0003 then
                    var_0000 = true
                    break
                end
                var_0001 = var_0001 + 1
            end
            var_0009 = var_0000 and 0 or resurrect_cost
        end
        if var_0000 then
            add_dialogue("「既然我正隨你的隊伍同行，這筆費用便免了吧。」")
            if var_0007 == "治療" then
                utility_heal_wounds_1053(var_0009, var_0014)
                set_flag(41, true)
                set_timer(10)
            elseif var_0007 == "解毒" then
                utility_cure_poison_1054(var_0009, var_0014)
                set_flag(41, true)
                set_timer(10)
            elseif var_0007 == "復活" then
                utility_resurrect_1055(var_0009, var_0016)
                set_flag(41, true)
                set_timer(10)
            end
        else
            add_dialogue("「我的收費是 " .. var_0009 .. " 枚金幣。這價錢你能接受嗎？」")
            var_0005 = select_option()
            if var_0005 then
                var_0017 = count_objects(-359, -359, 644, -357)
                if var_0017 >= var_0009 then
                    if var_0007 == "治療" then
                        utility_heal_wounds_1053(var_0009, var_0014)
                    elseif var_0007 == "解毒" then
                        utility_cure_poison_1054(var_0009, var_0014)
                    elseif var_0007 == "復活" then
                        utility_resurrect_1055(var_0009, var_0016)
                    end
                else
                    add_dialogue("「你身上的金幣不足！或許等你籌夠錢後再來購買這項服務吧。」")
                end
            else
                add_dialogue("「那麼你只好另請高明了。」")
            end
        end
    else
        add_dialogue("「日後若需要我的服務，我隨時都在此候教。」")
    end
    restore_answers()
end