--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=45, Wilfred)
function npc_wilfred_0045(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(45)
        start_conversation()
        add_dialogue("「跟著你是我太蠢了，聖者！現在我要在這個愚蠢的任務中丟掉性命了。」")
        add_dialogue("「我要離開了——別試圖阻止我！」")
        add_dialogue("「我準備好協助你了。你找不到比我更好的同伴了！」")
        add_answer({"歸還我的物品", "加入", "離隊", "姓名", "睡牛客棧", "職責", "兇手", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "歸還我的物品" then
                add_dialogue("「你在開玩笑嗎？它們現在是我的了！我離開時給過你機會。如果你還想要它們，你就得從我手裡搶回去！！」")
                remove_answer("歸還我的物品")
            elseif answer == "加入" then
                add_dialogue("「加入你？拜託，你作為戰鬥領袖太不稱職了——上次跟你一起旅行時我差點被殺死！」")
                add_dialogue("「你給我再多的錢我也不會加入你，")
                add_dialogue("「現在加入你？我之前還不夠資格繼續跟著你的時候？我想還是算了吧！」")
                add_dialogue("「人總得有自己的尊嚴，否則就只是條可憐蟲…」")
                remove_answer("加入")
            elseif answer == "離隊" then
                add_dialogue("「什麼！你把我當成什麼隨便的女人了嗎，隨便找個藉口就想把我拋棄？我不同意離開。」")
                add_dialogue("「該死的，聖者！」")
                add_dialogue("「沒有我你是不會成功的！」")
                remove_answer("離隊")
            elseif answer == "姓名" then
                add_dialogue("「什麼！你沒聽說過我？」")
                add_dialogue("「你這輩子都待在哪裡，冰凍的北方嗎？」")
                add_dialogue("「我是熊之衛隊( Bear Command )的騎士 Wilfred——以前待在睡牛客棧( Sleeping Bull Inn )。」")
                remove_answer("姓名")
            elseif answer == "睡牛客棧" then
                add_dialogue("「嗯，既然你這麼沒禮貌地問了…」")
                add_dialogue("「客棧的老闆 Devra 和 Angus，是我的父母。我是在這裡出生的。」")
                remove_answer("睡牛客棧")
            elseif answer == "職責" then
                add_dialogue("「如你所見…我是蒙利多城( Monitor )的一名騎士。」")
                add_dialogue("「我目前正在尋找謀殺我父親的兇手。」")
                remove_answer("職責")
            elseif answer == "兇手" then
                add_dialogue("「他不久前失蹤了，大家都推測他已經死了。自從我接到通知後，我就一直在尋找線索…」")
                add_dialogue("「不像我那兄弟 Argus，他竟然跑回家來接管客棧。」")
                remove_answer("兇手")
            else
                break
            end
        end
        end_conversation()
    end
end
