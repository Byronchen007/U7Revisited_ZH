--- Best guess: Manages Erethian's dialogue and sword creation sequence, handling item placement and flag updates when event ID is triggered.
function utility_event_0501(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    switch_talk_to(286, 1)
    add_dialogue("Erethian 的臉色漸漸變得蒼白如灰，但神情卻流露出大功告成般的欣慰。「正如我先前所言，我曾試圖親手打造一件蘊含強大力量的神器。我以一種除非藉助魔法否則永恆不變的幽暗物質鑄造了劍柄；至於劍刃，則是以此物質與不列顛尼亞已知最純淨的金屬熔鑄而成的合金。我的工藝造詣尚足以雕琢這副劍柄，只可惜臂力不足，無法將劍刃焠鍊得剛柔並濟。或許，你能替我完成這件偉大的神器……」他憑空變出一柄劍柄精緻、劍身卻粗糙未成的長劍。「劍刃熾熱時無須畏懼觸碰劍柄，因為熱度似乎極難穿透這種純淨的黑色物質。祝你好運。」")
    var_0000 = create_new_object(668)
    set_object_frame(13, var_0000)
    var_0001 = give_last_created(get_npc_name(356))
    if not var_0001 then
        add_dialogue("他將長劍交到你手中，疲憊地轉過身去。*")
    else
        add_dialogue("他將長劍放在火坑上，疲憊地轉過身去。*")
        var_0002 = find_nearest(10, 739, objectref)
        var_0003 = get_object_position(var_0002)
        var_0004 = {var_0003[2] - 1, var_0003[1] + 2, var_0003[3] + 2}
        update_last_created(var_0004)
    end
    hide_npc(286)
    set_schedule_type(29, objectref)
    clear_item_flag(16, 356)
    var_0005 = execute_usecode_array(objectref, {13, 7719})
    var_0006 = utility_find_items_frames_18_21_0897()
    var_0007 = delayed_execute_usecode_array(13, {17453, 7724}, var_0006)
    var_0008 = execute_usecode_array(get_npc_name(356), {1693, 8021, 11, 7719})
    set_flag(786, true)
    return
end