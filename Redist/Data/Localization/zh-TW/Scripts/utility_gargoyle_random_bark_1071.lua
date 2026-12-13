--- Best guess: Makes a gargoyle NPC randomly say a context-specific phrase in their syntax (e.g., “To say hello!”), based on their state.
function utility_gargoyle_random_bark_1071(P0)
    local var_0000, var_0001, var_0002, var_0003

    var_0000 = get_npc_name(P0)
    if not utility_npc_eligibility_check_1079(var_0000) then
        return
    end
    var_0001 = get_schedule_type(var_0000)
    var_0002 = ""
    var_0003 = random2(4, 1)
    if var_0001 == 11 then
        if var_0003 == 1 then
            var_0002 = "「謹致問候！」"
        elseif var_0003 == 2 then
            var_0002 = "「向你致意！」"
        elseif var_0003 == 3 then
            var_0002 = "「祝願今日安好！」"
        elseif var_0003 == 4 then
            var_0002 = "「請問近來可好？」"
        end
    elseif var_0001 == 14 then
        var_0002 = "「呼——呼——呼……」"
    elseif var_0001 == 23 then
        if var_0003 == 1 then
            var_0002 = "「建議品嚐此處美酒。」"
        elseif var_0003 == 2 then
            var_0002 = "「敬獻新鮮佳餚。」"
        elseif var_0003 == 3 then
            var_0002 = "「力薦這道羊肉。」"
        elseif var_0003 == 4 then
            var_0002 = "「力薦這杯麥酒。」"
        end
    elseif var_0001 == 28 then
        if var_0003 == 1 then
            var_0002 = "「致力追求團結。」"
        elseif var_0003 == 2 then
            var_0002 = "「信賴你的兄弟。」"
        elseif var_0003 == 3 then
            var_0002 = "「謹言德行先於回報。」"
        elseif var_0003 == 4 then
            var_0002 = "「誠邀加入友誼會！」"
        end
    elseif var_0001 == 26 then
        if var_0003 == 1 then
            var_0002 = "「實乃極佳！」"
        elseif var_0003 == 2 then
            var_0002 = "「甚為可口！」"
        elseif var_0003 == 3 then
            var_0002 = "「極其美味！」"
        elseif var_0003 == 4 then
            var_0002 = "「呼喚侍者前來！」"
        end
    end
    bark(P0, var_0002)
end