--- Best guess: Manages Mack's dialogue, discussing his farming, extraterrestrial encounters, and need for help with chicken eggs, with flag-based job offers and an elaborate tale of a tigerlion and enchanted hoe.
function npc_mack_0061(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(61)
        end
        add_dialogue("「感謝你的體面與體諒。」")
        return
    end

    start_conversation()
    switch_talk_to(61)
    var_0000 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(147) then
        add_answer("證據")
    end
    if get_flag(207) then
        add_answer("撿雞蛋")
    end
    if not get_flag(190) then
        add_dialogue("你看到一個農夫，雙眼因興奮而睜得大大的，神情狂熱。")
        set_flag(190, true)
    else
        add_dialogue("「聖者！你回來了！」Mack 驚呼道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我是 Mack。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是個農夫，不過大夥兒都叫我瘋子。」")
            add_answer({"瘋子", "農夫"})
        elseif answer == "農夫" then
            add_dialogue("「我在農場裡養雞、種蔬菜。如果你需要工作，找我談談吧！」")
            remove_answer("農夫")
            add_answer("工作")
        elseif answer == "瘋子" then
            add_dialogue("「連你也這麼覺得，是吧？但我告訴你，我說的都是真的！有生物從星空中的另一個地方來造訪我們了！我親眼見過牠們！」")
            remove_answer("瘋子")
            add_answer({"親眼見過", "另一個地方", "生物"})
        elseif answer == "生物" then
            add_dialogue("「牠們是又大又兇又醜的獅虎獸！還是該叫虎獅獸？牠們兇猛無比，想把我們通通吃掉！」")
            remove_answer("生物")
        elseif answer == "另一個地方" then
            add_dialogue("「我只能說，這世界上絕對沒有這種生物！而且牠們的船也跟不列顛尼亞任何地方見過的船隻都截然不同。」")
            remove_answer("另一個地方")
        elseif answer == "親眼見過" then
            add_dialogue("「我親眼見過星際生物，還有讓牠得以來到不列顛尼亞的那艘難以名狀的飛行器！我向你發誓！我神智完全清醒！我有證據！」")
            remove_answer("親眼見過")
            add_answer("證據")
        elseif answer == "證據" then
            if not get_flag(147) then
                add_dialogue("「去我農場後面的田地中央瞧瞧吧。你親自去看看，就會見到我的證據了。」")
                set_flag(147, true)
                return
            else
                add_dialogue("「我就告訴過你我沒瘋！你見到證據了嗎？」")
                var_0001 = ask_yes_no()
                if not var_0001 then
                    add_dialogue("「你一定要去看看我田裡的那東西！然後再回來找我，因為我急需找個知道我沒瘋的人聊聊這件事！」")
                    remove_answer("證據")
                else
                    add_dialogue("「我不是早說過我沒瘋嗎？不過，我當初遇見這東西的經過，說出來簡直令人難以置信。」")
                    remove_answer("證據")
                    add_answer("經過")
                end
            end
        elseif answer == "經過" then
            if not get_flag(149) then
                add_dialogue("「我喜歡熬夜。有時候我會看到亮光劃過夜空。其他人都沒把這當回事。但有天晚上，我親眼看到一道亮光呼嘯墜落，就掉進我的田裡。」")
                remove_answer("經過")
                add_answer({"墜落", "亮光"})
            else
                add_dialogue("「打從我上次跟你說過之後，我每天晚上都在守候，想再看到那些東西的蹤跡，但一直沒再見過。」")
                remove_answer("經過")
            end
        elseif answer == "亮光" then
            add_dialogue("「我總是仰望夜空尋找移動的亮光。這也是鎮上的人說我是瘋子的原因之一。不過我做的事，跟他們在天文館裡做的有什麼兩樣嗎？」")
            remove_answer("亮光")
        elseif answer == "墜落" then
            add_dialogue("「爆炸與墜毀發生後，我跑到田裡去。我在那兒看到了你也見過的奇怪機器，只是當時它還散發著炙熱的光芒。我嚇壞了。但接著那機器的頂部開始打開了。」")
            remove_answer("墜落")
            add_answer({"打開", "機器"})
        elseif answer == "機器" then
            add_dialogue("「它看起來像隻鳥，但又不是鳥！」")
            remove_answer("機器")
        elseif answer == "打開" then
            add_dialogue("「看著那艘奇怪的船打開，我嚇得動彈不得。從頂端走出來一頭兇惡的虎獅獸。牠眼裡閃爍著野蠻的飢渴。」")
            remove_answer("打開")
            add_answer({"飢渴", "虎獅獸"})
        elseif answer == "飢渴" then
            add_dialogue("「換句話說，牠看起來簡直想把我生吞活剝！」")
            remove_answer("飢渴")
        elseif answer == "虎獅獸" then
            add_dialogue("「牠像猛獸撲向獵物一樣朝我衝來。速度之快，讓我連躲都來不及。我當時以為自己死定了。轉眼間牠就衝到我面前，直視著我的雙眼，然後就死了。」")
            remove_answer("虎獅獸")
            add_answer("死了")
        elseif answer == "死了" then
            add_dialogue("「我和牠都沒注意到，我手裡正拿著我的鋤頭。那把鋤頭曾經意外被路過的法師施了魔法，在田裡幹活好使極了，我什麼活都用它！那頭虎獅獸就這麼一頭撞上鋤頭穿膛而過。在斷氣之前，這傢伙開口說話了。」")
            remove_answer("死了")
            add_answer({"鋤頭", "開口說話"})
        elseif answer == "開口說話" then
            add_dialogue("「牠說了兩個字：『殺了 Wrathy。』我不知道這叫 Wrathy 的人是誰，也不知道那頭虎獅獸為什麼要我殺了他。但我清楚得很，現在只要我看到夜空中有移動的亮光，心裡就毛毛的。」")
            remove_answer("開口說話")
            add_answer("殺了 Wrathy")
        elseif answer == "鋤頭" then
            add_dialogue("「我想你一定知道，世上所有法師都染上了那場瘋癲瘟疫。幾年前，我把斷掉的鋤頭拿去給一位名叫 Mumb 的法師修。那時他也就只剩修東西這點本事了。當時還有個戰士想請 Mumb 為他的劍附魔，把它變成『死亡之劍』。看來可憐的 Mumb 搞混了，那個戰士後來回來殺了他，因為那人拿到的劍居然只適合用來除草。我一直搞不明白當時到底發生了什麼事。似乎是老 Mumb 把我的鋤頭變成了『毀滅之鋤』！可惜的是，那把鋤頭弄丟了。」")
            remove_answer("鋤頭")
            add_answer("弄丟了")
        elseif answer == "弄丟了" then
            add_dialogue("「好吧，其實也不算真的弄丟了。它被鎖在我的小屋裡，真正弄丟的是小屋的鑰匙！我懷疑自己上次在 Lock Lake 岸邊釣魚時，不小心把它當成魚鉤用了。結果現在我進不去自己的小屋。人家還真會以為我是個瘋子呢！」")
            remove_answer("弄丟了")
        elseif answer == "殺了 Wrathy" then
            add_dialogue("「我敢肯定大概就是這樣，或者八九不離十吧。不管怎樣，那頭虎獅獸本身嚐起來倒是挺美味的。」")
            set_flag(149, true)
            remove_answer("殺了 Wrathy")
        elseif answer == "工作" then
            add_dialogue("「我需要找個人來幫我幹活，把母雞下的蛋都收一收！那龐然大物墜落的時候把牠們嚇壞了，結果現在不停地下蛋！你願意幫我工作嗎？每收一顆蛋，我給你 1 枚金幣。」")
            var_0002 = ask_yes_no()
            if var_0002 then
                add_dialogue("「太好了！母雞都在屋子後面。你得在雞窩裡仔細摸索，才能找到裡面的雞蛋。不過當然啦，牠們一天能下的蛋數量是有限的。」")
                set_flag(207, true)
            else
                add_dialogue("「如果你改變主意了，隨時再來問我。」")
            end
            remove_answer("工作")
        elseif answer == "撿雞蛋" then
            utility_eggs_for_gold_0952()
            remove_answer("撿雞蛋")
        elseif answer == "告辭" then
            break
        end
    end
    return
end