--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=79, Templar)
function npc_templar_0079(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(79)
        start_conversation()
        add_dialogue("「我能為你做什麼？我是 Templar 。」")
        add_dialogue("「什麼事？」")
        add_answer({"可怕的刷子", "哥布林文物", "Gwani 毛皮", "職責", "巨熊軍團", "顧問", "模式", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "可怕的刷子" then
                add_dialogue("「一個奇特的刷子？我懷疑我已經知道那是什麼了，但讓我看看…」")
                add_dialogue("「那是一個哥布林梳子！傳說是由他們受害者的骨頭製成的。」")
                add_dialogue("「也許是用我的一位老朋友的大腿骨做的。總有一天，你或我也可能成為某個哥布林小屋裡奇怪的家具！」")
                remove_answer("可怕的刷子")
            elseif answer == "哥布林文物" then
                add_dialogue("「哥布林有一些非常奇怪的東西。用人骨做的珠寶。用人皮做的鼓。很多碎玻璃。非常令人毛骨悚然。」")
                add_dialogue("「我懷疑他們自己的村莊一定充滿了這樣的小惡夢。」")
                add_dialogue("「他們幾乎什麼都吃，除了他們自己的同類。哥布林特別喜歡小孩。我們必須建立城牆，以防止他們的斥候偷走我們的嬰兒。」")
                add_dialogue("「哥布林認為 Gwani 的毛皮是偉大的戰利品——你可以從哥布林酋長穿的毛皮認出他來。」")
                remove_answer("哥布林文物")
            elseif answer == "Gwani 毛皮" then
                add_dialogue("「這些毛皮取自 Gwani ，這是一個居住在極北地區的兇猛戰士種族。據說他們比哥布林還要兇殘。」")
                add_dialogue("「 Gwani 的毛皮提供了極佳的保暖性，但它也因其極高的美麗而受到重視——它在光線下會閃閃發光。」")
                remove_answer("Gwani 毛皮")
            elseif answer == "職責" then
                add_dialogue("「這關你什麼事，陌生人？你難道看不出我正在從傷痛中恢復嗎？」")
                add_dialogue("「我不想把我有限的精力花在閒聊上。我是一名戰士，不是職員…」")
                add_dialogue("「我是蒙利多城的騎士，也是巨熊軍團的成員。我也擔任 Marsten 領主的戰術顧問。」")
                remove_answer("職責")
            elseif answer == "巨熊軍團" then
                add_dialogue("「我們是三個軍團中最強大的。巨蛇之島的羨慕對象。」")
                remove_answer("巨熊軍團")
            elseif answer == "顧問" then
                add_dialogue("「軍事事務顧問。有些人認為我是戰術專家。」")
                add_dialogue("「例如，你注意過哥布林傾向於以某種模式攻擊嗎？透過觀察他們，我有時可以預測他們下次攻擊的時間和方式。我喜歡想像他們在村莊的火堆旁擠在一起，制定對付我們的計畫時是什麼樣子。我越了解他們，我就越能防禦他們。」")
                add_dialogue("「但我不能和陌生人談論這些事情。你可能是他們的間諜…」")
                remove_answer("顧問")
            elseif answer == "模式" then
                add_dialogue("「毫無疑問，他們是習慣的生物。如果你了解他們的習俗，那麼你就有擊敗他們的知識。」")
                add_dialogue("「他們總是按照相同的模式設立他們的旅行營地。酋長的小屋是最大的，並且在中心。」")
                add_dialogue("「每一天都以醉酒狂歡結束，然後筋疲力盡的慶祝者蹣跚地回到他們的小屋，睡到天亮很久以後。」")
                add_dialogue("「當突襲哥布林營地時，在早晨太陽剛升起時發動攻擊。這時候警衛最少，成功的機會也最大。」")
                remove_answer("模式")
            else
                break
            end
        end
        end_conversation()
    end
end
