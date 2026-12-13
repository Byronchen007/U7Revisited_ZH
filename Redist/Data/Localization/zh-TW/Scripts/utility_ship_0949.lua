--- Best guess: Manages Lord British's dialogue, granting the player a ship (Golden Ankh) and a magical crystal for the Castle of Fire, with inventory checks.
function utility_ship_0949()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    add_dialogue("「若你想尋找那座島嶼，可以搭乘我的船隻。它目前停泊在 Vesper 南岸，船名為黃金生命符號。只要你有需要，請儘管放心使用。」")
    var_0000 = create_new_object(797)
    set_object_frame(1, var_0000)
    var_0001 = set_object_quality(44, var_0000)
    var_0002 = give_last_created(get_npc_name(356))
    var_0003 = false
    if var_0002 then
        add_dialogue("不列顛王將船契交給你。")
    else
        var_0002 = update_last_created(get_object_position(356))
        add_dialogue("不列顛王將船契遞給你，但它卻從你手中滑落，掉在了地上。")
        var_0003 = true
    end
    add_dialogue("「我還將一顆魔法水晶校準至火焰城堡的入口處——那是我在你與 Exodus 一戰之後重新修繕的地方。來，拿著吧，也許它能為你帶來一些啟示。不過要當心，這顆水晶極不穩定，你越接近它所校準的地點，它就越容易碎裂。」")
    var_0004 = create_new_object(760)
    set_object_frame(14, var_0004)
    var_0005 = give_last_created(get_npc_name(356))
    if var_0005 then
        add_dialogue("不列顛王將水晶交給了你。")
    else
        var_0005 = update_last_created(get_object_position(356))
        if not var_0003 then
            add_dialogue("不列顛王將水晶遞給你，但它卻從你手中滑落，掉在了地上。幸好它依然完好無損。")
        else
            add_dialogue("不列顛王將水晶遞給你，而過重的負重再次讓你笨手笨腳起來。幸好經過這小小的墜落，它依然完好無損。")
        end
    end
    set_flag(766, true)
    return
end