--- Best guess: Depicts a Fellowship ceremony led by Elynor, with members sharing testimonials, advancing the Fellowship narrative.
function utility_ship_0891()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    add_dialogue("隨著 Elynor 站在聚集的友誼會成員面前，儀式正式開始。「各位友誼會的兄弟們，我在此向諸位致意，並感謝各位的出席。近日鎮上所發生的種種事件，正威脅著要使我們分崩離析。我不必提醒各位，內在力量三原則的首要信條便是我等必須追求團結。此刻，所有憎恨並畏懼我們的人，極可能正在密謀對付我們。」")
    add_dialogue("「有些人畏懼覺醒，因為那會照見他們自身的侷限；有些人鄙視向善的變革，因為他們一生都在說服自己去安於周遭的平庸。正是這些人，將我們的友誼會視為威脅。」")
    add_dialogue("「此外，還有些人對我們友誼會的價值抱持懷疑。他們既聽信了反對者的言論，卻也親眼目睹友誼會日復一日行善積德、為成員生活帶來的真實改變。那些猶豫不決的人，依然有機會被納入我們的大家庭。我們必須信任尚未加入的兄弟。但更重要的是，我們必須阻止敵人繼續散布對我們的偏見。為此，我們必須以行動證明他們的觀點是錯誤的。」")
    add_dialogue("「我們必須證明自己無愧於同胞所寄予的信任。一旦我們充分展現出這份價值，獲得信任的回報便只是時間早晚的問題。這就如同晝夜更迭般無可避免——正如我們的敵人終有一天也會自食其果，得到他們應得的必然下場。」")
    add_dialogue("「現在，我想聽聽今晚聚集於此的各位成員的心聲。與我們分享一下友誼會是如何幫助你的吧！」")
    var_0000 = check_dialogue_target(-82) --- Guess: Checks if Gregor is present
    if var_0000 then
        switch_talk_to(82) --- Guess: Switches to Gregor
        add_dialogue("「友誼會提升了我經營生意的能力，」Gregor 說道。")
        hide_npc(82) --- Guess: Hides Gregor
    end
    var_0001 = check_dialogue_target(-90) --- Guess: Checks if Owen is present
    if var_0001 then
        switch_talk_to(90) --- Guess: Switches to Owen
        add_dialogue("「友誼會教會了我如何毫不懷疑地面對自己邁向偉大的潛能，」Owen 說道。")
        switch_talk_to(81) --- Guess: Switches to Elynor
        add_dialogue("「感謝你的分享，兄弟！」")
        hide_npc(90) --- Guess: Hides Owen
    end
    var_0002 = check_dialogue_target(-91) --- Guess: Checks if Burnside is present
    if var_0002 then
        switch_talk_to(91) --- Guess: Switches to Burnside
        add_dialogue("你注意到 Burnside 顯然已經打起瞌睡了。在身旁之人的輕推之下，他猛地睜開雙眼。「呃……剛才那個問題是什麼來著……？」他有些窘迫地問道。")
        hide_npc(91) --- Guess: Hides Burnside
    end
    var_0003 = check_dialogue_target(-93) --- Guess: Checks if William is present
    if var_0003 then
        switch_talk_to(93) --- Guess: Switches to William
        add_dialogue("「友誼會幫助我鼓起更大的勇氣，去面對生活中突如其來的種種恐懼，」William 說道。")
        hide_npc(93) --- Guess: Hides William
    end
    var_0004 = check_dialogue_target(-97) --- Guess: Checks if Mikos is present
    if var_0004 then
        switch_talk_to(97) --- Guess: Switches to Mikos
        add_dialogue("「友誼會讓我擁有了身為礦場監工所必須具備的強硬手腕，」Mikos 說道。")
        hide_npc(97) --- Guess: Hides Mikos
    end
    var_0005 = check_dialogue_target(-2) --- Guess: Checks if Spark is present
    if var_0005 then
        switch_talk_to(2) --- Guess: Switches to Spark
        add_dialogue("「這個友誼會的裡裡外外都讓我渾身不自在！」Spark 說道。")
        hide_npc(2) --- Guess: Hides Spark
    end
    var_0006 = check_dialogue_target(-1) --- Guess: Checks if Iolo is present
    if var_0006 then
        switch_talk_to(1) --- Guess: Switches to Iolo
        add_dialogue("「Elynor 顯然是在刻意營造一種他們正遭受迫害的氛圍呢，」Iolo 說道。")
        hide_npc(1) --- Guess: Hides Iolo
    end
    var_0007 = check_dialogue_target(-3) --- Guess: Checks if Shamino is present
    if var_0007 then
        switch_talk_to(3) --- Guess: Switches to Shamino
        add_dialogue("「這些友誼會成員似乎滿腦子只顧著自己的私利，對其他事物根本不感興趣，」Shamino 說道。")
        hide_npc(3) --- Guess: Hides Shamino
    end
    var_0008 = check_dialogue_target(-4) --- Guess: Checks if another NPC is present
    if var_0008 then
        switch_talk_to(4) --- Guess: Switches to NPC
        add_dialogue("「話說回來，這些人究竟為什麼對友誼會如此著迷啊？我真搞不懂。」")
        hide_npc(4) --- Guess: Hides NPC
    end
    switch_talk_to(81) --- Guess: Switches back to Elynor
    add_dialogue("話音剛落，Elynor 再次成為這場集會的焦點。「現在，讓我們開始今晚的冥想吧。」在幾分鐘的靜默之後，你意識到這場冥想還得持續好一段時間，現在或許正是悄然離席的大好時機。")
    abort() --- Guess: Aborts script
end