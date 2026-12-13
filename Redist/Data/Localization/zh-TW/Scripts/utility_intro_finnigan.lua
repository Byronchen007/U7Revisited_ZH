--- 處理在 Trinsic 與市長 Finnigan 的初次相遇對話
function utility_intro_finnigan()
    local player_name, player_member_names, party_member_1_name, lord_or_lady, player_female, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012

    debug_print("Started Finnigan's conversation")
    set_flag(20, true)
    player_name = get_player_name()
    player_female = is_player_female()
    start_conversation()
    switch_talk_to(12)
    add_dialogue("你看見一位中年貴族。")
    set_flag(76, true)
    add_dialogue("「 Iolo ！這位陌生人是誰？」")
    second_speaker(1, 0,
        "「啊，這位正是聖者！」 Iolo 自豪地宣布。「你敢相信嗎？容我為兩位介紹——這位是本鎮市長 Finnigan ，而這位正是聖者 " ..
        player_name .. " ！」")
    if player_female then
        second_speaker(1, 0, "「我簡直不敢相信她真的來到這裡了！」")
    else
        second_speaker(1, 0, "「我簡直不敢相信他真的來到這裡了！」")
    end
    add_dialogue("市長上下打量著你，似乎還不確定該不該相信 Iolo 的話。他狐疑地望向 Iolo 。")
    second_speaker(1, 0, "「我向你發誓，這真的是聖者！」")
    add_dialogue("市長再次審視著你，彷彿要看清你臉上的每一寸細節。終於，他露出了微笑。")
    add_dialogue("「歡迎你，聖者。」")
    add_dialogue("但轉瞬之間， Finnigan 的神情變得嚴肅起來。")
    add_dialogue(
    "「鎮上發生了一起駭人聽聞的謀殺案。倘若你真是聖者，或許能協助我們偵破此案。若能由你接手調查這件事，我會安心許多。")
    var_0005 = ask_yes_no(
    "只要你能查出兇手的姓名，定當重重有賞。你願意接受委託嗎？」")
    if var_0005 then
        set_flag(90, true)
        add_dialogue("「這裡的 Petre 知道一些與此案有關的情況。」")
        second_speaker(11, 0,
            "農夫插話說道：「我今天一大早發現了可憐的 Christopher 與石像鬼 Inamo 。」")
        var_0006 = ask_yes_no("市長繼續問道：「你已經搜查過馬廄了嗎？」")
        if var_0006 then
            var_000D = ask_multiple_choice({ "「你在裡面發現了什麼？」", "一具屍體", "一個水桶", "再看看" })
            if var_000D == "一具屍體" then
                add_dialogue("「這我知道！我是問你『還』發現了什麼？你應該再去仔細看看，聖者！」")
            elseif var_000D == "一個水桶" then
                add_dialogue(
                "「沒錯，裡面顯然裝滿了可憐的 Christopher 的鮮血。但現場一定還有其他能指引我們追查兇手的線索——你應該再去仔細搜查一遍，聖者。」")
            elseif var_000D == "再看看" then
                add_dialogue("「那你應該再去仔細看看，『聖者』！」")
            end
        else
            add_dialogue("「那麼快去看看吧，看完再來找我說話！」")
        end
    else
        add_dialogue("「哼，看來你不可能是真正的聖者！」")
        set_flag(89, true)
    end
    end_conversation()
end
