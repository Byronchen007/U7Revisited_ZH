--- Best guess: Handles dialogue with Jergi, the King of the Gypsies in Minoc, discussing the gypsies' persecution, the murders of his brother Frederico and sister-in-law Tania, Sasha's involvement with the Fellowship, and his wife Margareta's foresight.
function npc_jergi_0096(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(96)
    var_0000 = get_lord_or_lady()
    var_0001 = npc_id_in_party(83) --- Guess: Checks player status
    if var_0001 then
        add_answer("Margareta")
    end
    if get_flag(466) then
        add_answer("沙漏")
    end
    if not get_flag(283) then
        add_dialogue("你看見一位膚色黝黑、眼神深邃動人的吉普賽人，身穿色彩鮮豔的服飾。他神情沉重，彷彿肩負著全世界的重擔。")
        set_flag(283, true)
    else
        add_dialogue("「再次向你問好，」Jergi 鞠躬致意，手腕優雅地畫了個圈。")
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        var_0002 = get_answer()
        if var_0002 == "姓名" then
            add_dialogue("「我乃 Jergi。很榮幸能結識閣下。」")
            remove_answer("姓名")
        elseif var_0002 == "職業" then
            add_dialogue("「我是吉普賽人之王。」")
            add_answer("吉普賽人")
        elseif var_0002 == "吉普賽人" then
            add_dialogue("「我的族人在這世上幾乎已凋零殆盡。如今身為他們的領袖，我將族人的安危視為我唯一的職責。很快我便會決定我們是否要離開 Minoc。」")
            remove_answer("吉普賽人")
            add_answer({"Minoc", "凋零殆盡"})
        elseif var_0002 == "凋零殆盡" then
            add_dialogue("「我們吉普賽人天生便是為流浪而生的民族。然而歡迎我們的地方卻越來越少。自上古索沙利亞時代以來，這股針對我族的古老仇恨便如影隨形，使我們飽受迫害。」")
            remove_answer("凋零殆盡")
        elseif var_0002 == "Minoc" then
            add_dialogue("「我族當初來到此地，是以為能夠獲得接納。長久以來，看起來也的確如此。但在這幾起殘暴的謀殺案發生之後，看來又是我們再度踏上流浪之途的時候了。」")
            remove_answer("Minoc")
            add_answer({"謀殺案", "接納"})
        elseif var_0002 == "接納" then
            add_dialogue("「我們向來飽受世人的偏見！他們罵我們是竊賊，甚至說得更難聽！但我們只是一群渴望奏樂、起舞、平靜度日的民族罷了。我原以為這裡的人明白這一點的。」")
            remove_answer("接納")
        elseif var_0002 == "謀殺案" then
            add_dialogue("「Frederico 是我唯一的兄弟，除了他本人之外，世上再沒有人比我更愛 Tania。發生在他們身上的慘劇簡直令人難以啟齒。我真希望能告訴你更多。若你願意，可以去和 Sasha 談談，但切記長話短說。現在是他哀悼的時刻。」")
            remove_answer("謀殺案")
            add_answer({"Sasha", "Tania", "Frederico"})
        elseif var_0002 == "Frederico" then
            add_dialogue("「有些人認為我兄弟 Frederico 為人嚴厲，但熟悉他的人都明白，他只是被支配著所有吉普賽人的那份驕傲與熱情所驅使罷了。」")
            remove_answer("Frederico")
        elseif var_0002 == "Tania" then
            add_dialogue("「她是這輩子我見過最美麗的女子。我與兄弟都深深愛慕著她，也都曾試圖贏得她的芳心。最終我敗下陣來，原以為自己將孤獨終老。直到去年，我與妻子 Margareta 成婚，我那顆暗自破碎的心才終於得以撫平。」")
            remove_answer("Tania")
        elseif var_0002 == "Sasha" then
            add_dialogue("「他是 Frederico 與 Tania 的兒子。他曾離開我們去深入認識友誼會。想當然耳，他對發生的一切深感自責……」")
            remove_answer("Sasha")
            add_answer({"友誼會", "自責"})
        elseif var_0002 == "自責" then
            add_dialogue("「我們並不怪罪 Sasha 發生了這件事，也不會懲罰他。」")
            remove_answer("自責")
        elseif var_0002 == "友誼會" then
            add_dialogue("「Sasha 必須自己決定是要留在族人身邊，還是回到友誼會。我相信他會做出正確的選擇。」")
            remove_answer("友誼會")
        elseif var_0002 == "Margareta" then
            add_dialogue("「我的妻子是位智者，擁有幾分預見未來的天賦。你應該去和她談談。」")
            remove_answer("Margareta")
        elseif var_0002 == "沙漏" then
            add_dialogue("「我不明白你在說些什麼。我既不認識什麼名叫 Nicodemus 的法師，也對他的沙漏一無所知。千萬當心——這年頭法師們可都瘋得不輕！」")
            remove_answer("沙漏")
        elseif var_0002 == "告辭" then
            break
        end
    end
    add_dialogue("「願你諸事順遂，一切如願。」")
end