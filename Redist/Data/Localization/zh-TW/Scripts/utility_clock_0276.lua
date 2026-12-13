--- Best guess: Handles a complex dialogue tree (states 1-29) with Guardian/Time Lord interactions, guiding the Avatar through choices.
function utility_clock_0276()
    local var_0000

    start_conversation()
    switch_talk_to(277)
    var_0000 = get_speech_track(277) --- Guess: Gets dialogue state
    if var_0000 == 1 then
        add_dialogue("「對，好好休息吧，我的朋友。歇息並療傷，好讓自己強壯起來，足以面對前方的險阻。祝你好夢！」")
        hide_npc(277)
    elseif var_0000 == 2 then
        add_dialogue("「進去吧。告訴他們你就是聖者！」")
        hide_npc(277)
    elseif var_0000 == 3 then
        add_dialogue("「多謝你筆記本裡的情報啊，聖者！真是太有用了！哈哈哈哈哈！」")
        hide_npc(277)
    elseif var_0000 == 4 then
        add_dialogue("「別進去！那是個陷阱！你難道看不出來嗎？那是個陷阱！」")
        hide_npc(277)
    elseif var_0000 == 5 then
        add_dialogue("「你該不會想相信那位時間領主吧？當心點，我的朋友——千萬別信他的鬼話！」")
        hide_npc(277)
    elseif var_0000 == 6 then
        add_dialogue("「別進去！你必死無疑！」")
        hide_npc(277)
    elseif var_0000 == 7 then
        add_dialogue("「聖者，這裡不歡迎你！」")
        hide_npc(277)
    elseif var_0000 == 8 then
        add_dialogue("「你確定嗎？再好好想想！」")
        hide_npc(277)
    elseif var_0000 == 9 then
        add_dialogue("「至少有一塊告示牌說的是真話，也至少有一塊說的是假話。」")
        hide_npc(277)
    elseif var_0000 == 10 then
        add_dialogue("「這些告示牌中有兩塊非真即假！」")
        hide_npc(277)
    elseif var_0000 == 11 then
        add_dialogue("「不、不、不！再想想看！」")
        hide_npc(277)
    elseif var_0000 == 12 then
        add_dialogue("「每一塊告示牌都可能是真的，也可能是假的！」")
        hide_npc(277)
    elseif var_0000 == 13 then
        add_dialogue("「攔住聖者！我這就穿過黑月之門降臨！別讓他靠近！」")
        hide_npc(277)
    elseif var_0000 == 14 then
        add_dialogue("「如何，聖者！決定命運的時刻到了！你可以摧毀黑月之門，但你將永遠無法回到你心愛的地球。又或者，你現在就可以穿過大門回家！全憑你抉擇！」")
        hide_npc(277)
    elseif var_0000 > 17 and var_0000 < 22 then
        add_dialogue("「哈哈哈哈哈哈！」")
        hide_npc(277)
    elseif var_0000 == 22 then
        add_dialogue("「可憐的聖者……真可憐啊，聖者……」")
        hide_npc(277)
    elseif var_0000 == 23 then
        add_dialogue("「幹得好，我的朋友！你真不愧是名副其實的聖者！」")
        hide_npc(277)
    elseif var_0000 == 24 then
        add_dialogue("「你走錯方向了，我的朋友！」")
        hide_npc(277)
    elseif var_0000 == 25 then
        add_dialogue("「滾開！！」")
        hide_npc(277)
    elseif var_0000 == 26 then
        add_dialogue("「正是該這麼做，聖者！」")
        hide_npc(277)
    elseif var_0000 == 27 then
        add_dialogue("「你最好別那麼做，聖者！」")
        hide_npc(277)
    elseif var_0000 == 28 then
        add_dialogue("「聖者，你真的知道自己要往哪裡去嗎？」")
        hide_npc(277)
    elseif var_0000 == 29 then
        add_dialogue("「沒錯，這正是該前進的方向，聖者。」")
        hide_npc(277)
    else
        add_dialogue("「吼吼哈哈嘿嘿嘿！」")
    end
end