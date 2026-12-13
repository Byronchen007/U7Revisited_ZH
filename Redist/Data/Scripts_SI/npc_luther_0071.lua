--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=71, Luther)
function npc_luther_0071(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(71)
        start_conversation()
        add_dialogue("「我很樂意與你交談，聖者朋友。但現在是 Andral 為我雕塑肖像的時間。」")
        add_dialogue("「你是什麼，一個白痴嗎？你沒看到藝術家正在工作嗎？ Andral 正在為我雕塑。」")
        add_dialogue("「當我的半身像完成後，我的名聲將會完美無瑕，他們肯定會宣布我為冠軍騎士！」")
        add_answer({"叛徒", "棕色瓶子", "姓名", "冠軍騎士", "命運", "職業", "巨熊軍團", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "叛徒" then
                add_dialogue("「哥布林如果沒有內應，是不可能伏擊那支巡邏隊的。如果 Marsten 領主沒有意識到這一點，那他不僅瞎了，而且還沒腦袋。」")
                add_dialogue("「不需要巫師就能解開這個謎團。我們之中是誰行跡可疑，暗中行事，還逃避他的騎士職責？」")
                add_dialogue("「去跟補給官 Krayg 談談。強迫他吐出他那骯髒的秘密。要不是 Marsten 命令我遠離那條可憐蟲，我早就自己動手了。」")
                remove_answer("叛徒")
            elseif answer == "棕色瓶子" then
                add_dialogue("「你在樹林裡找到垃圾干我什麼事？」")
                add_dialogue("「別把它放在我面前！那個瓶子很髒…」")
                add_dialogue("「再說了，我不喝那種酒。那是布恩麥酒( Fawnish ale )。一種苦澀的酒！」")
                add_dialogue("「毫無疑問，那個瓶子屬於叛徒 Krayg 。」")
                remove_answer("棕色瓶子")
            elseif answer == "姓名" then
                add_dialogue("「我是 Luther ！我是巨熊軍團的一員，也是一位擁有無與倫比力量的教練。成為下一任蒙利多城冠軍騎士是我的命運！」")
                remove_answer("姓名")
            elseif answer == "冠軍騎士" then
                add_dialogue("「冠軍騎士是這片土地上最勇敢、最堅強的戰士。既然 Astrid 遭遇了不測，這個位子就空出來了！」")
                add_dialogue("「實際上，她一定是滿腦袋糊塗才會讓哥布林那樣伏擊她。當我成為冠軍的時候，哥布林將會在恐懼中顫抖！」")
                remove_answer("冠軍騎士")
            elseif answer == "命運" then
                add_dialogue("「我是蒙利多城最偉大的戰士！但我感覺你不確定。你不同意嗎？」")
                add_dialogue("「我很樂意向你證明這一點——就在競技場( List Field )！早上在那裡見我…」")
                add_dialogue("「…但別太早。我喜歡睡覺。第九個小時應該夠了。」")
                add_dialogue("「算你好運。」")
                remove_answer("命運")
            elseif answer == "職業" then
                add_dialogue("「身為巨熊騎士團的一名騎士，我隨時都有保衛蒙利多城的責任。」")
                add_dialogue("「 Caladin 經常叫我帶領城牆外的巡邏隊，或者獨自一人去荒野偵察。我非常勇敢。」")
                remove_answer("職業")
            elseif answer == "巨熊軍團" then
                add_dialogue("「我們是蒙利多城的希望，是抵禦哥布林的唯一防線。猛豹軍團沒有希望了，而蒼狼軍團則是聰明反被聰明誤。」")
                add_dialogue("「如果你成為了蒙利多城的騎士——看你的樣子是不太可能——你也不會是巨熊軍團的一員。」")
                add_dialogue("「 Gurnordir的骨灰( Ashes of Gurnordir )不會為我們的軍團挑選弱不禁風的膽小鬼。」")
                remove_answer("巨熊軍團")
            else
                break
            end
        end
        end_conversation()
    end
end
