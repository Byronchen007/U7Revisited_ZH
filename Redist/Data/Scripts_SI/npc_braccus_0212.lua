--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=212, Braccus)
function npc_braccus_0212(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(212)
        start_conversation()
        add_dialogue("「做得好，我的")
        add_dialogue("。我會把 Yelinda 帶回她該去的地方。」")
        add_dialogue("「噢，謝謝你，善良的僧侶！」")
        add_answer({"姓名", "信仰", "Xenka", "玉米", "職責", "作物", "曼陀羅根", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「我不再相信姓名了。田裡的玉米有名字嗎？你能聽到玉米的哭泣聲嗎？」")
                remove_answer("姓名")
            elseif answer == "信仰" then
                add_dialogue("「有一些看不見的能量充斥著各個世界。 Xenka 宗派的僧侶試圖讓自己與這些虛無的氣體融為一體。」")
                add_dialogue("「就我個人而言——我只是眾師兄弟中最微不足道的一個——我可以利用虛空的力量來促進植物的生長。」")
                add_dialogue("「先知 Xenka 是我們所有人中最偉大的。」")
                add_dialogue("「 Xenka 曾是我們所有人中最偉大的。」")
                remove_answer("信仰")
            elseif answer == "Xenka" then
                add_dialogue("「是她掌握了虛空能量，直到最後她已不再屬於這個世界。」")
                add_dialogue("「 Xenka 是我們的典範——我們都想如她一般駕馭這些力量。」")
                add_dialogue("「我無法再多說了——我無法表達 Xenka 的一切過去與現在。」")
                add_dialogue("「而現在她回來了！先知已經從虛空之外歸來。」")
                remove_answer("Xenka")
            elseif answer == "玉米" then
                add_dialogue("「玉米是蔬菜王國的核心。」")
                add_dialogue("「玉米高大翠綠，是草中之王，烤熟後的果實甜美無比。」")
                add_dialogue("「我尋求與玉米合而為一。我是玉米之子。」")
                remove_answer("玉米")
            elseif answer == "職責" then
                add_dialogue("「為了與土地合而為一，我被賦予了培育作物的任務。」")
                remove_answer("職責")
            elseif answer == "作物" then
                add_dialogue("「我們的收成多種多樣。春天有赭色漿果，夏天有玉米，秋天有核桃。」")
                add_dialogue("「我們也培育許多根莖類作物，並用它們的塊莖磨粉。」")
                add_dialogue("「現在田地正在枯萎，因為枯萎病在整片土地上蔓延。風暴奪走了土地的生機，作物紛紛歉收。」")
                add_dialogue("「但自從奇異的風暴席捲這個島嶼以來，作物就一直很不健康。」")
                remove_answer("作物")
            elseif answer == "曼陀羅根" then
                add_dialogue("「你不是第一個來到這個島上尋找曼陀羅根的人，因為這種植物是強大魔法的來源。」")
                add_dialogue("「如果需要的話，我的小屋裡有一些儲備的根莖。」")
                add_dialogue("「請拿走你需要的一切，因為曼陀羅根只生長在沼澤中，在其他地方極其罕見。」")
                remove_answer("曼陀羅根")
            else
                break
            end
        end
        end_conversation()
    end
end
