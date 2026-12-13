--- Best guess: Generates random NPC dialogue for an NPC (ID -244) in a specific state (ID 11), expressing frustration or confusion.
function utility_npc_ambient_dialogue_0859()
    local var_0000, var_0001, var_0002, var_0003

    var_0000 = get_npc_name(-244)
    var_0001 = get_schedule_type(var_0000)
    var_0002 = ""
    var_0003 = random2(4, 1)
    if var_0001 == 11 then
        if var_0003 == 1 then
            var_0002 = "「我們永遠也找不到它的！」"
        elseif var_0003 == 2 then
            var_0002 = "「愛情。哈！」"
        elseif var_0003 == 3 then
            var_0002 = "「我還以為在你那裡！」"
        elseif var_0003 == 4 then
            var_0002 = "「為什麼是我？」"
        end
        bark(-244, var_0002)
    end
end