--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=170, Zhelkas)
function npc_zhelkas_0170(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(170)
        start_conversation()
        add_dialogue("「要告訴你去尋找火之柱。要握住它並進入古人試煉( Test of the Ancients )。」")
        add_dialogue("「不要再耽擱了。」")
        add_dialogue("「發現你陷入了猶豫！」")
        add_answer({"吊橋", "你的同類", "惡魔", "財寶", "無知", "失落之城", "夢", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "吊橋" then
                add_dialogue("「這是為了抵禦我們的敵人。透過古老的拉桿來升降。」")
                add_dialogue("「你要知道只有石像鬼才有足夠的力量拉動拉桿！」")
                remove_answer("吊橋")
            elseif answer == "你的同類" then
                add_dialogue("「悲傷地說，人類總是來傷害我們。不明白他們為什麼叫我們惡魔…」")
                add_dialogue("「他們是穿著厚重盔甲、肌肉發達的戰士。以讓我們流血為樂。極其痛恨我們。」")
                add_dialogue("「遺憾的是我們無法與他們和平相處。」")
                remove_answer("你的同類")
            elseif answer == "惡魔" then
                add_dialogue("「告訴你沒有惡魔這種東西。確信惡魔只是故事中的生物，用來嚇唬小孩的。」")
                add_dialogue("「不相信人類竟然把我們當成惡魔。我們是石像鬼( Gargoyles )。」")
                remove_answer("惡魔")
            elseif answer == "財寶" then
                add_dialogue("「想說有很多人類來到這裡，偷走失落之城( Lost City )的財富。」")
                add_dialogue("「我們願意分享…但很憤怒那些穿著盔甲的人類不想分享。他們只想殺了我們。」")
                add_dialogue("「他們的無知與貪婪並駕齊驅。」")
                remove_answer("財寶")
            elseif answer == "無知" then
                add_dialogue("「要說這些入侵者無法忍受這裡的炎熱！很快就會死去。」")
                add_dialogue("「看著他們一次又一次地來送死，覺得很有趣。能在死前用武器騷擾我們夠久了。」")
                remove_answer("無知")
            elseif answer == "失落之城" then
                add_dialogue("「想說好幾代石像鬼都在這裡居住。向你保證，在我們來到之前這個地方就已經很古老了。」")
                add_dialogue("「四處看看，並知道過去住在這裡的人崇敬巨蛇。要說他們也遭遇了一場大災難。」")
                add_dialogue("「想知道曾經住在這裡的人發生了什麼事…」")
                remove_answer("失落之城")
            elseif answer == "夢" then
                add_dialogue("「告訴你，我們的沉睡中充滿著一個夢，那是來自另一個世界的英雄幻象…」")
                add_dialogue("「想說這位英雄非常像你…」")
                add_dialogue("「想說這位英雄是一個人類，非常像你。」")
                add_dialogue("「想知道你是否就是那位英雄。」")
                remove_answer("夢")
            else
                break
            end
        end
        end_conversation()
    end
end
