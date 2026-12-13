--- Best guess: Manages Liana's dialogue in Vesper, the mayor's clerk critical of certain residents and wary of gargoyles.
function npc_liana_0210(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(210)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(655) then
            add_dialogue("你看見一位個子嬌小的女子，臉上帶著心不在焉的神情。")
            set_flag(655, true)
        else
            add_dialogue("「你有什麼事嗎？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("這名女子從工作中抬起頭，轉過身看著你，簡短地應道：「我叫 Liana。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是鎮長的書記官，負責管理 Vesper 的官方紀錄與公文檔案。」")
                add_answer({"鎮長", "Vesper"})
            elseif answer == "Vesper" then
                add_dialogue("「我喜歡這座城鎮，只不過它離 Britain 太遠了，因此引來了一些實在……古怪的人。」")
                add_answer({"古怪", "居民"})
                remove_answer("Vesper")
            elseif answer == "鎮長" then
                add_dialogue("「私底下我還算敬重 Auston。但是，」她挑起眉毛補充道，「作為一名鎮長，他實在太沒骨氣了。遇上任何事都不敢表明立場。我真不覺得他當初該主動出來參選。」")
                remove_answer("鎮長")
            elseif answer == "古怪" then
                add_dialogue("「嗯，有幾個特別怪的傢伙：Mara 和 Yongi。還有 Blorn——那是個刻薄的傢伙，以及……嗯……當然還有 Eldroth。另外，」她打了個寒顫說道，「還有那些石像鬼。」")
                add_answer({"石像鬼", "Eldroth", "Blorn", "Yongi", "Mara"})
                remove_answer("古怪")
            elseif answer == "Mara" then
                var_0003 = is_dead(get_npc_name(204))
                if var_0003 then
                    add_dialogue("「她人都不在了，我對之前說過的那些話感到有點過意不去。真遺憾她在那場酒館鬥毆中喪命了。」")
                else
                    add_dialogue("「Mara？她真該學學怎麼表現得像個女人。她那副粗獷漢子的做派可騙不了任何人。」")
                end
                remove_answer("Mara")
            elseif answer == "Yongi" then
                add_dialogue("「Yongi 根本就是個酒鬼。他開酒館的唯一理由，就是為了找藉口用批發價大量買酒。還有，除非你想被他唸到耳朵長繭，否則千萬別向他提起石像鬼。他痛恨石像鬼的程度幾乎快跟 Blorn 一樣了！」")
                remove_answer("Yongi")
            elseif answer == "Eldroth" then
                add_dialogue("「他這人算和善吧，但我看也是個老糊塗了。我看他少說有十幾年沒動過腦子了吧。」")
                remove_answer("Eldroth")
            elseif answer == "Blorn" then
                add_dialogue("「要說我見過的惹事精和小偷，那就非他莫屬了。他最好趁早考慮滾出鎮子——要是他識相的話，越快越好。不過他倒有一點合我胃口——他比任何人都痛恨那些石像鬼！」")
                add_answer("石像鬼")
                remove_answer("Blorn")
            elseif answer == "石像鬼" then
                add_dialogue("「那可真是令人作嘔的生物。我看從前我們管牠們叫惡魔的時候還更貼切些！」")
                if not var_0002 then
                    var_0004 = add_party_items(true, 359, 2, 797, 1)
                    if var_0004 then
                        add_dialogue("「事實上……」她遞給你一張紙條。")
                        var_0002 = true
                    end
                end
                remove_answer("石像鬼")
            elseif answer == "居民" then
                add_dialogue("「嗯，還有 Cador、Yvella 和 Zaksam——他們幾個倒是挺正常的。」")
                add_answer({"Zaksam", "Yvella", "Cador"})
                remove_answer("居民")
            elseif answer == "Zaksam" then
                add_dialogue("「他是鎮上的訓練師。聽說身手相當不錯。」")
                remove_answer("Zaksam")
            elseif answer == "Cador" then
                var_0005 = is_dead(get_npc_name(203))
                if var_0005 then
                    add_dialogue("「真遺憾他過世了。我聽過很多人讚賞他在礦場裡的領導才能。」")
                    add_answer("死亡")
                else
                    add_dialogue("「Cador 是不列顛尼亞礦業公司在 Vesper 分部的主管。」")
                end
                remove_answer("Cador")
            elseif answer == "死亡" then
                add_dialogue("「他在 Yongi 的酒館裡遭人殘忍殺害。沒人真正清楚當時發生了什麼事，但我想許多人喝醉了就是這麼送命的吧。」她聳了聳肩。")
                remove_answer("死亡")
            elseif answer == "Yvella" then
                add_dialogue("「她是 Cador 的妻子。」")
                remove_answer("Yvella")
            elseif answer == "告辭" then
                add_dialogue("她朝你點了點頭，便又回去忙自己的公務了。")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end