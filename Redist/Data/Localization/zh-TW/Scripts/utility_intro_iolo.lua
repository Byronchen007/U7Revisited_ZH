--- 處理 Trinsic 開場與 Iolo 的相遇對話
function utility_intro_iolo()
    local player_name, pronoun

    set_flag(20, true)
    player_name = get_player_name()
    pronoun = is_player_female() and "她" or "他"
    start_conversation()
    switch_talk_to(1)
    add_dialogue(
        "一位體格微胖、面容熟悉的男子抬起頭看見了你。他呆愣的表情上的震驚迅速化為欣喜，露出了燦爛的笑容。")
    add_dialogue("「" ..
        player_name ..
        "！若非我完全信任自己的雙眼，我簡直不敢相信！我剛才還在心裡想著：『要是聖者此刻也在這裡該有多好！』結果……」")
    add_dialogue("「你瞧！誰說魔法正在消逝！這不就是魔法依然存在的活生生證明嗎！」")
    add_dialogue("「" .. player_name .. " ，你可知道，距離我們上次相見， Britannia 已經過了兩百年嗎？天啊，你竟然一點也沒有變老！」")
    add_dialogue(
        "Iolo 神秘地眨了眨眼，低聲說道：「這毫無疑問是因為我們原本的家鄉與 Britannia 的時間結構不同吧？」")
    add_dialogue(
        "他接著恢復正常音量說道：「你看得出我稍微老了一點。畢竟這段期間我一直都留在 Britannia 。」")
    add_dialogue("「噢，聖者！等我告訴其他人這件事！他們見到你一定會高興壞的！歡迎來到 Trinsic ！」")
    second_speaker(11, 0,
        "一旁心神不寧的農夫打斷了 Iolo 。「大人，快帶" .. pronoun .. "去看看馬廄吧。太可怕了！」")
    add_dialogue(
        "Iolo 點了點頭，想起自己原本站在這裡的原因，臉上的喜悅很快褪去。")
    add_dialogue(
        "「啊，沒錯。我們的朋友 Petre 今天早上發現了非常駭人的東西。快進馬廄裡看看吧，我會陪你一起去。」")
    end_conversation()
end
