--- Best guess: Manages Cairbre's dialogue in a cavern, a sell-sword accompanying Cosmo on a quest to find a unicorn, skeptical of Cosmo's motives and Ophelia's intentions.
function npc_cairbre_0244(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(244)
        var_0000 = npc_id_in_party(253)
        var_0001 = npc_id_in_party(252)
        var_0002 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(712) then
            add_dialogue("這名戰士舉止間流露著自信。")
            set_flag(712, true)
        else
            add_dialogue("「向你致敬， " .. var_0002 .. "，」Cairbre 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「你可以稱我為 Cairbre， " .. var_0002 .. ".\"")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是名拿錢辦事的傭兵。不過眼下，我正設法幫我朋友恢復神智。」")
                remove_answer("職業")
                add_answer({"神智", "朋友"})
            elseif answer == "朋友" then
                add_dialogue("「我總不能讓 Cosmo 獨自一人跑來這地下冒險。於是便主動提出陪他同行，Kallibrus 亦然。」")
                if var_0001 then
                    add_dialogue("他指向那名石像鬼。")
                else
                    add_answer("Kallibrus")
                end
                remove_answer("朋友")
            elseif answer == "Kallibrus" then
                add_dialogue("「他是我的並肩戰友，也是 Cosmo 的好友。我從未見過比他更值得信賴的夥伴，他足以徹底粉碎世人對石像鬼的一切流言。」")
                remove_answer("Kallibrus")
            elseif answer == "神智" then
                add_dialogue("「這說來話長。Cosmo 正在尋找據說棲息在這座洞窟裡的獨角獸。」他直視著你的眼睛，聳了聳肩。")
                add_dialogue("「他就是個傻瓜。」")
                if var_0000 then
                    add_dialogue("*")
                    second_speaker(253, 0, "「我聽到了，Cairbre！」")
                end
                set_flag(736, true)
                remove_answer("神智")
                add_answer({"傻瓜", "獨角獸"})
            elseif answer == "獨角獸" then
                add_dialogue("「傳統上，獨角獸是用來驗證少女貞潔的。然而較鮮為人知的是，它同樣也能顯露一名年輕男子……呃，是否未曾有過……嗯，風流韻事。」")
                remove_answer("獨角獸")
            elseif answer == "傻瓜" then
                add_dialogue("「Ophelia 根本不愛他！她不過是藉這趟差事打發他走罷了。我懷疑她根本沒指望他能找到獨角獸，更別提平安回去見她了。」")
                remove_answer("傻瓜")
                add_answer({"打發", "Ophelia"})
            elseif answer == "Ophelia" then
                add_dialogue("「他在 Jhelom 遇見她的。當時她在『床鋪與板凳』酒館當侍女。依他自己的說法，兩人顯然是『一見鍾情』。」")
                remove_answer("Ophelia")
            elseif answer == "打發" then
                add_dialogue("「她這項要求本身可謂莫大諷刺，因為依我看，獨角獸早在許久以前便會對她避之唯恐不及。我想他並不合她的胃口，而他若真看清了她的為人，她也不會入他的眼。但唉，正所謂愛情使人盲目嘛。」")
                add_answer("俗話說")
                remove_answer("打發")
            elseif answer == "俗話說" then
                add_dialogue("「我也不曉得『俗話』是誰說的話，但人們不都這麼說嗎？」")
                remove_answer("俗話說")
            elseif answer == "告辭" then
                add_dialogue("「後會有期， " .. var_0002 .. ".\"")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_ambient_dialogue_0859()
    end
    return
end