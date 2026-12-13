--- Best guess: Manages a dialogue with Rowena in Skara Brae, where she is under Horance's control until awakened by a music box, then asks the player to deliver a ring to Trent.
function utility_music_0983()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004

    var_0000 = is_player_female()
    var_0001 = get_lord_or_lady()
    if not get_flag(440) then
        switch_talk_to(144)
        add_dialogue("這名美麗的幽靈眼神空洞地望穿了你。無論你做什麼，似乎都無法引起她的注意。")
        set_flag(423, false)
        return
    end
    if not get_flag(425) then
        var_0002 = npc_id_in_party(141)
        if var_0002 then
            add_dialogue("小音樂盒傳出的樂聲讓 Rowena 將頭轉向你這邊。她眨了幾下眼睛，彷彿剛從夢境中甦醒——或者在這種情況下，是從惡夢中醒來。當她看見那名巫妖時，她假裝依然被魅惑著，但只要他一不往這邊看，她便示意要你走近些。")
        else
            add_dialogue("小音樂盒傳出的樂聲讓 Rowena 將頭轉向你這邊。她眨了幾下眼睛，彷彿剛從夢境中甦醒——或者在這種情況下，是從惡夢中醒來。")
        end
        add_dialogue("「我暫時恢復了清醒，但不知能維持多久。告訴我外頭的城鎮究竟發生了什麼事。」你將你在鎮上聽聞的一切事變轉告給她。")
        if get_flag(455) then
            add_dialogue("「我可憐的 Trent 。一想到他因傷心過度而忘了我們的愛，我就痛不欲生。」她悲傷地絞著雙手，忽然注意到其中一隻手上的東西。")
        else
            add_dialogue("「我可憐的 Trent 怎麼樣了？他一定心碎欲絕。我必須想辦法傳個口信給他。」她手上有樣東西閃耀著璀璨的光芒。")
        end
        add_dialogue("「拜託， " .. var_0001 .. "，你願意將這枚戒指帶給他，告訴他我依然深愛著他嗎？或許這能讓他變回我所熟知的那個深情的 Trent 。」")
        var_0003 = create_new_object(295)
        get_npc_name(-356)
        if utility_position_1031() then
            add_dialogue("她從纖細的手指上褪下一枚戒指，放進你的手中。你本以為戒指會直接穿透手掌，沒想到它竟穩穩地落在你的掌心。")
        else
            var_0004 = update_last_created(get_object_position(-356))
            add_dialogue("她從纖細的手指上褪下一枚戒指，放進你的手中。你本以為戒指會直接穿透手掌，而它確實穿過去了。幸好它掉在地上，撞擊石板時發出清脆的輕響。")
        end
        if var_0000 then
            add_dialogue("「多謝妳，仁慈的女士。我真不知該如何報答妳。」")
        else
            add_dialogue("「多謝你，仁慈的先生。我真不知該如何報答你。」")
        end
        add_dialogue("Rowena 的眼神開始變得有些迷茫，她緩緩眨著眼，彷彿正陷入深沉的恍惚之中。")
        set_flag(425, true)
    end
    add_dialogue("她緩緩眨眼。「多麼動人的樂曲。我的領主…… Horance ，也曾送過我一個像那樣的音樂盒。」 Rowena 轉過身去，神思恍惚。")
    return
end