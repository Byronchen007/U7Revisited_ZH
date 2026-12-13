--- Best guess: Randomly selects an insult from a list, cycling until a different insult is chosen, used for NPC dialogue or confrontation.
function utility_random_insult_1009(var_0000)
    local var_0001, var_0002

    var_0001 = {"懦夫", "癩蛤蟆", "毒蛇", "無賴", "卑鄙小人", "騙子", "蝮蛇"}
    var_0002 = var_0000
    while var_0002 == var_0000 do
        var_0002 = var_0001[math.random(1, #var_0001)]
    end
    return var_0002
end