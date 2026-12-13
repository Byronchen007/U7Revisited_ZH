--- Best guess: Manages Erethian's spell-casting sequence in a dungeon, creating a well and tools, relocating items to a chest, and adjusting the environment based on flags.
function spell_manages_erethian_s_spell_casti_0416(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013, var_0014, var_0015, var_0016

    var_0000 = find_nearby(16, 10, 275, objectref)
    var_0001 = false
    var_0002 = false
    var_0003 = false
    var_0004 = false
    for i = 1, 5 do
        var_0005 = get_object_quality(var_0000)
        var_0006 = get_object_frame(var_0000)
        var_0007 = get_object_position(var_0000)
        if var_0006 == 6 then
            if var_0005 == 3 then
                var_000B = find_nearest(1, 675, var_0000)
                var_000C = get_object_frame(var_000B)
                if var_000B and var_000C == 16 then
                    var_0001 = var_000B
                    var_0002 = var_0007
                end
            end
            if var_0005 == 7 then
                var_000B = find_nearest(1, 999, var_0000)
                var_000C = get_object_frame(var_000B)
                if var_000B and var_000C == 1 then
                    var_0003 = var_000B
                    var_0004 = var_0007
                end
            end
        end
    end
    if var_0001 and var_0003 then
        switch_talk_to(1, 286)
        add_dialogue("在低聲咒罵著乙太是多麼派不上用場、跨界異物又是何等煩人的同時，Erethian 吟誦起魔法咒語：")
        add_dialogue("「An Vas Ailem!   Kal Bet Ailem!」")
        var_000D = execute_usecode_array(1697, {8021, 3, 17447, 8033, 3, 17447, 8048, 4, 17447, 7791}, objectref)
        remove_item(var_0001)
        remove_item(var_0003)
        sprite_effect(1, 0, 0, 0, var_0002[2] - 2, var_0002[1] - 2, 5)
        sprite_effect(1, 0, 0, 0, var_0004[2] - 2, var_0004[1] - 1, 4)
        play_sound_effect(8)
    else
        var_000E = false
        var_0000 = find_nearby(16, 10, 275, objectref)
        for i = 1, 5 do
            var_000F = get_object_quality(var_0000)
            var_0010 = get_object_frame(var_0000)
            var_0011 = get_object_position(var_0000)
            if var_0010 == 6 and var_000F == 10 then
                var_0012 = find_nearby(0, 1, 800, var_0000)
                if var_0012 then
                    for j = 1, 5 do
                        var_0014 = get_object_position(var_0012)
                        if var_0014 == var_0011 then
                            var_000E = var_0014
                            break
                        end
                    end
                end
            end
        end
        switch_talk_to(1, 286)
        add_dialogue("老法師緊鎖的眉頭滲出細密的汗珠。「這比我預想的還要費勁些。」他停下來，用袖口拭去額上的汗水：「我得改道一條小地下河，才能讓這口井引到水源。好了，接下來。你想用這套器具，少不得要幾件工具吧，是不是？」他的自問自答無人應和，而他也再度蓄勢待發，準備將意志施展於世間。")
        if var_000E and get_object_quality(var_000E) == 100 then
            add_dialogue("他頓了片刻，說道：「倘若你原本在這地上放了什麼物件，去那邊的箱子裡找便是。」他朝地上的箱子示意了一下，接著繼續施法。")
        end
        if not get_flag(3) then
            var_000D = execute_usecode_array(1697, {8021, 2, 17447, 8033, 2, 17447, 8048, 2, 7719}, objectref)
        else
            var_000D = execute_usecode_array(1698, {8021, 4, 17447, 8048, 3, 17447, 8033, 2, 17447, 8044, 3, 17447, 8045, 2, 17447, 8044, 2, 7719}, objectref)
        end
    end
    return
end