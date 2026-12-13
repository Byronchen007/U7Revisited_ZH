--- Best guess: Manages a Fellowship meeting dialogue led by Klog in Trinsic, with multiple NPCs giving testimonials and player reactions, advancing a narrative sequence.
function utility_ship_0939()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    var_0000 = npc_id_in_party(14)
    var_0001 = npc_id_in_party(236)
    var_0002 = npc_id_in_party(18)
    var_0003 = npc_id_in_party(22)
    var_0004 = npc_id_in_party(1)
    var_0005 = npc_id_in_party(2)
    switch_talk_to(16)
    add_dialogue("Klog 正在主持鎮民的友誼會集會。")
    add_dialogue("「感謝各位 Trinsic 的友誼會成員，今晚撥冗前來參加我們的集會。」~~「我相信各位都深切知曉這座城市近來發生的罪行。現在正是哀悼逝者的時刻。我們將永遠銘記我們的鐵匠 Christopher，他不僅是鎮上備受敬重的居民，更是我們摯愛的朋友。Inamo 則是一位和善又勤奮的石像鬼。正如他們的離去所昭示的，不列顛尼亞如今比以往任何時候都更需要友誼會。」")
    add_dialogue("「友誼會的創立，旨在宏揚一套理念——一種將樂觀秩序的思維融入日常生活的法門。諸位當如何實踐此法？唯有將『內在力量三原則』體現於生命之中。此三原則一旦相輔相成地落實於你的生活，便能撫平這教人甘於失敗的社會躁動，並將毀滅性的虛妄念頭與情緒從你的心靈中徹底驅除。」")
    add_dialogue("「第一條原則是『致力團結』。這意味著我們應當摒棄分裂，放下彼此的分歧，為了眾人的福祉攜手合作。」")
    add_dialogue("「第二條原則是『信任弟兄』。信任至關重要，試想若是彼此終日猜忌提防、離心離德，你們又能成何大事？」")
    add_dialogue("「第三條、也是最後一條原則，便是『德行先於回報』。人必須努力修為，好配得上自己所求的回報；試問若一個人德不配位，又憑什麼指望他能得到獎賞？」")
    add_dialogue("「我們必須將這套理念傳播給每一位聽得見的人。因為在這分崩離析、彼此猜忌又失卻德行的不列顛尼亞，除了我們友誼會之外，還有誰能將她從這般悲慘的境地拯救起來呢？」")
    add_dialogue("「現在，我們要請每一位成員高聲分享見證，訴說與友誼會同行如何改變了他們的人生。」")
    if var_0001 then
        second_speaker(236, 0, "「友誼會讓我得以伸出援手去幫助他人，過去的我總是忙得無暇顧及這些。」")
    end
    if var_0000 then
        second_speaker(14, 0, "「友誼會讓我在執行 Trinsic 守衛的職務時變得更加機警且一絲不苟。」")
    end
    if var_0002 then
        second_speaker(18, 0, "「友誼會讓我成為了一個更快樂、更隨和的人。」")
        add_dialogue("「感謝你的分享，弟兄！」")
    end
    if var_0003 then
        second_speaker(22, 0, "「身為友誼會的一員，我覺得自己彷彿正在為不列顛尼亞貢獻一份心力。」")
    end
    if var_0005 then
        second_speaker(2, 0, "Spark 沒對誰特別地低聲咕噥道：「這簡直是我這輩子見過最無聊透頂的一堆馬糞，還得硬著頭皮泡在裡頭！」")
    end
    if var_0004 then
        second_speaker(1, 0, "Iolo 拍了拍自己的臉頰好讓自己別打瞌睡。~~「聖者，我看我們聽這些已經夠久了。」")
    end
    switch_talk_to(16)
    add_dialogue("顯然這場集會還會持續好一段時間……你決定自己還有更重要的事情要去處理。")
    return
end