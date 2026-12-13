--- Best guess: Concludes Horance's Well of Souls quest in Skara Brae, rewarding the player with a magical staff and expressing intent to restore the town.
function utility_shop_0945()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003

    switch_talk_to(141, 1)
    var_0000 = get_player_name()
    add_dialogue("「聖者，你再次證明了自己始終是不列顛尼亞與無辜百姓的守護者。我的感激之情難以言喻，但仍請收下這份微薄的謝禮。希望它能對你的旅程有所助益。」")
    var_0001 = create_new_object(553)
    if var_0001 then
        var_0002 = set_object_quality(100, var_0001)
        get_npc_name(356)
        if utility_position_1031() then
            add_dialogue("他將自己的隨身法杖遞給你。這把法杖似乎蘊含著魔力。")
        else
            var_0003 = update_last_created(get_object_position(356))
            add_dialogue("他將自己的隨身法杖放在地上。這把法杖似乎蘊含著魔力。~~「聖者，我有件東西要送給你，但看來你現在拿不下了。我先替你放在地上了。」")
        end
        set_flag(427, true)
    end
    add_dialogue("Horance 一時神色黯然。「我覺得這座城鎮所發生的慘劇，有一部分責任在我肩上。只因我為了探尋宇宙真理，竟無意間釋放出摧毀這座城鎮的邪靈。我將用餘生竭力重振這座曾經美麗的城鎮。」~~「我要將這裡打造成靈性美德的光輝典範，一座讓善良之人得以和平共處的聖地。再次感謝你賜予我這個機會。再會了， " .. var_0000 .. ".\"")
    return
end