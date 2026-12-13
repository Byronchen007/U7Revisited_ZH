--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=31, Rotoluncia)
function npc_rotoluncia_0031(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(31)
        start_conversation()
        add_dialogue("「在我臨死前，我要將紅女巫的詛咒降在你身上！」")
        add_dialogue("「呃啊…」")
        add_dialogue("「所以，你是來救你的朋友的？好吧，你必須先殺了我——我才有他牢房唯一的鑰匙！」")
        add_answer({"魔法", "議會", "不害怕", "凡夫俗子", "告辭", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "魔法" then
                add_dialogue("「我是這座城市裡最強大的法師，我可以教你很多東西——如果你不是一個凡夫俗子(Mundane)的話。」")
                add_dialogue("「但聖者不是凡夫俗子…」")
                add_dialogue("「他們在說什麼？」")
                add_dialogue("「你的話太多了，")
                remove_answer("魔法")
            elseif answer == "議會" then
                add_dialogue("「所以我的僕人告訴你…我在法師議會？也許我該把他拆了，來治治他那張大嘴巴…」")
                add_dialogue("「沒錯，我是統治這座城市的三人之一，另外還有老朽的 Gustacio ，以及那個意志薄弱的放蕩傢伙 Filbercio 。」")
                remove_answer("議會")
            elseif answer == "不害怕" then
                add_dialogue("「你讓我驚訝。大多數凡夫俗子一聽到巫術這個詞就會嚇得發抖。」")
                remove_answer("不害怕")
            elseif answer == "凡夫俗子" then
                add_dialogue("「看來你確實是來自遙遠的土地，如果連這麼普通的詞都不知道。」")
                add_dialogue("「世界分為兩種人——那些能使用魔法的人，以及普通人。」")
                add_dialogue("「像你")
                add_dialogue("這樣的普通人被稱為凡夫俗子(Mundane)。」")
                remove_answer("凡夫俗子")
            elseif answer == "告辭" then
                add_dialogue("「別急著走！你應該知道我見過你的盟友了，那個又胖又令人討厭、名叫巴特林的智者…」")
                add_dialogue("「他和一個名叫 Palos 的惡魔(Daemon)同行。巴特林是從哪裡獲得這種力量的？如果我有這種力量，我就能統治巨蛇之島！」")
                add_dialogue("「向我揭示控制惡魔的秘密，我將用你無法理解的力量獎勵你。」")
                add_dialogue("「那就向我敞開你的心智，讓我提取我渴望的知識！」")
                remove_answer("告辭")
            else
                break
            end
        end
        end_conversation()
    end
end
