--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=181, Rabindrinath)
function npc_rabindrinath_0181(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(181)
        start_conversation()
        add_dialogue("「汝是否目睹過鳳凰之死，或追隨夢境尋覓力量？汝是否能觸碰那以枯骨之爪抓緊汝的夢幻之臉？汝又如何了解那從夢到夢、吞噬死亡而過的力量？」")
        add_dialogue("「汝是否持有勇氣的庇護，以面對汝之夢境？汝之頭盔能否承受那力量，並吻上甜蜜死亡的嘴唇？」")
        add_dialogue("「詛咒那汝所謂勇氣的廢鐵護甲！汝不曾在夢境締造者的冰冷石墓上翩翩起舞，踏入力量的殿堂…」")
        add_answer({"這裡是什麼地方", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "這裡是什麼地方" then
                add_dialogue("「你現在正身處巨蛇之島上，旅途務必小心。」")
                remove_answer("這裡是什麼地方")
            else
                break
            end
        end
        end_conversation()
    end
end
