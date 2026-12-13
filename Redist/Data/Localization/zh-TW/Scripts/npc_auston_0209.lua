--- Best guess: Manages Auston's dialogue in Vesper, the mayor grappling with human-gargoyle tensions and Fellowship activities.
function npc_auston_0209(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(209)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        var_0003 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(136) then
            add_answer("Elizabeth 與 Abraham")
        end
        if not get_flag(654) then
            add_dialogue("你看見一名眉頭深鎖的中年男子，彷彿時時刻刻都憂心忡忡。")
            set_flag(654, true)
        else
            add_dialogue("「我能如何協助你，\" .. var_0001 .. \"？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「請叫我 Auston 就好。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("他先是嘆了口氣，隨後回答：「我是 Vesper 的鎮長。」")
                add_answer("Vesper")
            elseif answer == "Vesper" then
                add_dialogue("「昔日此地曾是個宜人之地。但如今，\" .. var_0001 .. \"，我們鎮民與那些石像鬼之間的紛爭引發了諸多問題。」")
                add_answer({"鎮民", "問題"})
                remove_answer("Vesper")
            elseif answer == "問題" then
                add_dialogue("「我擔心那些石像鬼會按捺不住而襲擊我們。Blorn 更是火上加油。」他指了指自己的胸口。「這裡的治安秩序由我負責維持。倘若秩序失控，責任都在我身上。我已經問過 Eldroth 萬一發生暴動該如何應對，正試著據此擬定對策。」")
                add_answer("石像鬼")
                if not var_0003 then
                    add_answer("Eldroth")
                end
                if not var_0002 then
                    add_answer("Blorn")
                end
                remove_answer("問題")
            elseif answer == "石像鬼" then
                add_dialogue("「我和你一樣不信任牠們，\" .. var_0000 .. \"，但就名義上而言，牠們也是公民。我擔心有朝一日牠們會企圖以武力奪取這座城鎮的控制權。」")
                remove_answer("石像鬼")
            elseif answer == "Liana" then
                add_dialogue("「她是我的書記，辦事極為幹練。沒有她，我可治理不好 Vesper。」")
                remove_answer("Liana")
            elseif answer == "鎮民" then
                var_0004 = is_dead(get_npc_name(203))
                if var_0004 then
                    add_answer("遺憾")
                    var_0005 = " —— 他的遭遇真是遺憾 —— "
                else
                    var_0005 = " "
                end
                add_dialogue("「我盡可能與越多鎮民保持聯繫，但並非每個人我都那麼熟識。我知道 Cador\" .. var_0005 .. \"自從不列顛尼亞礦業公司當地分部開設以來，就一直由他負責。他娶了 Yvella。我相信他們都是那個友誼會組織的成員。」")
                add_dialogue("「當然還有 Eldroth、一名訓練師，另外還有 Yongi。以及，」他在補上最後一個名字時沉下了臉，「Blorn。對了，你還應該去找 Liana 談談。她認識幾個我並不熟的人。恐怕我對大家的了解還遠遠不夠。」")
                add_answer({"Liana", "Yongi", "訓練師"})
                if not var_0003 then
                    add_answer("Eldroth")
                end
                if not var_0002 then
                    add_answer("Blorn")
                end
                remove_answer("鎮民")
            elseif answer == "遺憾" then
                add_dialogue("「我還以為你應該早就知道了呢。」他輕撫著自己的鬍鬚。")
                add_dialogue("「Cador 在鍍金蜥蜴酒館的一場衝突中被殺害了。這在 Vesper 還是頭一遭發生這種事。實在蹊蹺得很。」")
                remove_answer("遺憾")
            elseif answer == "Eldroth" then
                add_dialogue("「Eldroth 擔任我們的顧問。他為我們鎮民出謀劃策已經……嗯，久到我都不記得有多久了。他還經營著一家雜貨鋪。」")
                var_0003 = true
                remove_answer("Eldroth")
            elseif answer == "訓練師" then
                add_dialogue("「Zaksam 是我們的訓練師。他能教你如何更好地保護自己。萬一石像鬼鬧起事來，有他站在我們這邊守衛，我也安心不少。」")
                remove_answer("訓練師")
            elseif answer == "Yongi" then
                add_dialogue("「他在酒館裡端酒侍客。許多人都稱讚他是沙漠這一側最出色的酒保。來自全不列顛尼亞各地的人們都會特地前來找他攀談，」他自豪地說道。")
                remove_answer("Yongi")
            elseif answer == "Blorn" then
                add_dialogue("「我拿不準該怎麼看他。我不知道他靠什麼營生，但我知道石像鬼痛恨他甚於痛恨我們其他人。我很害怕會出什麼事，因為很明顯，他對牠們也抱持著同樣的敵意。」")
                var_0002 = true
                remove_answer("Blorn")
            elseif answer == "Elizabeth 與 Abraham" then
                if not get_flag(495) then
                    add_dialogue("「他們是友誼會的成員。剛才還在這兒商討在 Vesper 設立分會的事宜。我想我們會批准的。這對男女現在應該已經動身前往 Moonglow 了。他們說正趕著去那邊為當地的分會領袖舉辦培訓。不過我確實知道，他們出城前還打算先去一趟不列顛尼亞礦業公司的分部。至於原因我就不得而知了。」")
                    set_flag(644, true)
                else
                    add_dialogue("「我已經好多、好多天沒見過那對友誼會男女了。我完全不知道他們現在人在哪裡。」")
                end
                remove_answer("Elizabeth 與 Abraham")
            elseif answer == "告辭" then
                add_dialogue("「再會了，\" .. var_0001 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end