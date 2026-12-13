--- Best guess: Manages Caine's dialogue in Skara Brae, the Tortured One, a ghostly alchemist tormented by his failure to destroy the Liche, providing potion instructions and answers to life and death questions if freed.
function npc_caine_0247(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(247)
        if not get_flag(434) then
            add_dialogue("這名沒有實體的男子目光穿過了你，彷彿望向了這座建築之外，甚至超脫了這個世界。接著，他突然猛地一顫，彷彿正承受著劇痛。")
            return
        end
        var_0000 = false
        var_0001 = false
        var_0002 = false
        var_0003 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(450) then
            add_dialogue("這名幽靈般的男子臉上滿是痛苦之色。")
            set_flag(450, true)
        else
            add_dialogue("「向你問好， " .. var_0003 .. "。」Caine 深吸了一口氣，顯然正強行壓抑著自己的折磨。")
            if get_flag(380) and not get_flag(406) then
                add_answer("疑問")
                var_0002 = true
            end
            if not get_flag(447) then
                if not get_flag(448) then
                    add_answer("需要配方")
                    var_0001 = true
                end
            end
            if not get_flag(464) then
                if not get_flag(465) then
                    add_answer("調製方法")
                end
            end
            if not get_flag(408) then
                if not get_flag(417) then
                    add_answer("犧牲")
                end
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我，」他倒抽一口氣，「名叫 Caine。但我的……同鄉鎮民們也給了我一個別號。在他們口中，我被稱為『受苦者』。」他揮手比劃了一個大動作，卻似乎什麼也沒有指向。「而你也能看出原因所在。」")
                if not get_flag(380) and not get_flag(406) and not var_0002 then
                    add_answer("疑問")
                end
                remove_answer("姓名")
                add_answer("為何？")
                if not var_0001 and not get_flag(447) and not get_flag(448) then
                    add_answer("需要配方")
                end
            elseif answer == "為何？" then
                add_dialogue("「是烈焰啊，蠢貨！烈焰！」他又一次痛苦地喘息起來。")
                remove_answer("為何？")
            elseif answer == "職業" then
                add_dialogue("他對你的評論冷笑了一聲。")
                add_dialogue("「你想知道我的職業是什麼？那我就告訴你我的職業！」他大吼道。")
                add_dialogue("「為了我對美麗的 Skara Brae 所犯下的罪孽，在此受永恆烈焰焚身之苦！那，」他頓了一下以示強調，「就是我的職業！」")
                add_dialogue("過了片刻，他冷靜了下來。")
                add_dialogue("「我向你致歉， " .. var_0003 .. "。我明白你的問題並非有意要加深我的折磨，」他嘆了口氣，將臉轉開不再看你。「我曾經是這裡的鍊金術士。」")
                add_answer({"Skara Brae", "烈焰"})
                if not var_0001 and not get_flag(447) and not get_flag(448) then
                    add_answer("需要配方")
                end
            elseif answer == "烈焰" then
                add_dialogue("他低頭望向地面，臉上浮現出悔恨的神情。")
                add_dialogue("「這場烈焰便是對我的懲罰。數年前，當邪惡的巫妖初度將死亡的統治降臨於 Skara Brae 時，治療師 Mordra 構思了一個除掉這卑劣怪物的計畫。」")
                add_dialogue("「她設計了一種能摧毀構成巫妖之魔法束縛的藥劑。這份配方交給了我們的鎮長，隨後由他轉交給我。」")
                add_dialogue("「但是，」他怒容滿面地說，「當我配製藥水時出了差錯。比例調配不當，還是……我不知道！」他緊握雙拳嘶吼道。")
                add_dialogue("「我只記得整間店炸開了，還有那場大火！那場大火！那麼多人都死了……全都是因為我……因為我的過錯……」")
                remove_answer("烈焰")
                if not var_0000 then
                    add_answer("鎮長")
                end
            elseif answer == "Skara Brae" then
                add_dialogue("「那曾是一座繁榮的小鎮——在我親手毀掉它之前！」他咬緊牙關，臉部肌肉扭曲。「為什麼？為什麼，為什麼，為什麼！」他再次痛苦地喘息，但隨即迅速恢復了克制。")
                add_dialogue("「有那麼多無辜的百姓，」他直視著你說道。「我簡直不敢相信，他們的死全都是我一手造成的。」")
                add_answer("鎮民")
                remove_answer("Skara Brae")
            elseif answer == "犧牲" then
                add_dialogue("「我很抱歉， " .. var_0003 .. "，但我必須在永恆的時光裡留在此地，不斷緬懷那些因我而喪命的人。」")
                set_flag(417, true)
                remove_answer("犧牲")
            elseif answer == "鎮長" or answer == "Forsythe" then
                add_dialogue("「Forsythe 就是鎮長。倘若你想找他談談，或許能在市政廳裡找到他。」")
                var_0000 = true
                remove_answer({"鎮長", "Forsythe"})
            elseif answer == "需要配方" then
                add_dialogue("「你竟然敢信賴我來告訴你這份配方！在我對這座城鎮做出那種事之後？你瘋了嗎？我只希望你至少有向 Mordra 確認過正確的比例，對吧？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    add_dialogue("他難以置信地搖了搖頭。")
                    add_dialogue("「你真是徹底瘋了。不過，」他聳了聳肩，「反正你會失去的也不過是你自己的性命罷了……」")
                    add_answer("調製方法")
                    set_flag(447, true)
                else
                    add_dialogue("「那還差不多。你剛才可真是令我懷疑。」他的語氣中交雜著寬慰與失望。")
                end
                remove_answer("需要配方")
            elseif answer == "調製方法" then
                add_dialogue("「首先你需要備齊這三種藥劑。接著，你必須將它們分別置於三根連接導管的下方——順序無關緊要。再拿一個空小瓶——我實驗室裡應該還有一個——放在噴嘴底下。然後點燃燃燒器。不出幾分鐘，混合藥劑便會成形，裝滿的小瓶也就為你準備就緒了。」")
                remove_answer("調製方法")
            elseif answer == "鎮民" then
                add_dialogue("「你想知道我都害死了誰嗎？我只能推測所有人都葬身於那場烈焰之中：Markham 和他的酒館女侍 Paulette；Trent 與 Forsythe；當然，還有治療師 Mordra。」")
                add_answer("Trent")
                if not var_0000 then
                    add_answer("Forsythe")
                end
                remove_answer("鎮民")
            elseif answer == "Trent" then
                add_dialogue("「他現在是——曾經是——鎮上的鐵匠。我唯一的慰藉便寄託在他身上，因為我原以為他的死至少還算有一樁好處。可惜的是，」他急促地吸了口氣，「連這件事也沒能成真。」")
                add_answer({"好處", "鐵匠"})
                remove_answer("Trent")
            elseif answer == "鐵匠" then
                add_dialogue("「他曾經是精於一切金屬工藝的大師。據我聽說，如今他整天所做的，就只是無休止地敲打著那個該死的牢籠！」")
                remove_answer("鐵匠")
                add_answer("牢籠")
            elseif answer == "牢籠" then
                add_dialogue("「除了必須先將巫妖關進那個牢籠裡，我的……藥水才能對他起效之外，我對它一無所知。」")
                remove_answer("牢籠")
            elseif answer == "好處" then
                add_dialogue("「巫妖從 Trent 手中奪走了這名鐵匠生命中最珍貴的事物——他的妻子 Rowena。我原本希望他的死亡至少能平息他的痛苦。」他冷嘲熱諷地笑了笑。")
                add_dialogue("「好吧，從某種意義上來說，確實是結束了他的痛苦。」")
                remove_answer("好處")
                add_answer({"結束", "Rowena"})
            elseif answer == "結束" then
                add_dialogue("「痛苦是消失了，但取而代之的卻是他執迷不悟的怒火。那可憐的蠢貨甚至沒意識到自己已經死了！他就靠著這股憤怒活著。」")
                remove_answer("結束")
            elseif answer == "Rowena" then
                add_dialogue("「她曾是他活下去的全部意義。當巫妖企圖從他身邊奪走她時，他就被她逝去所帶來的空虛給吞噬了。但在他自己殞命之後，」他直勾勾地盯著你，「他那股怨恨之情卻變得更加扭曲。」")
                add_dialogue("「我猜現在已經沒有辦法與他講道理了。」")
                remove_answer("Rowena")
                add_answer("講道理")
            elseif answer == "講道理" then
                add_dialogue("「我懷疑他連自己已死這件事都不會相信，更別提在乎了。」")
                remove_answer("講道理")
            elseif answer == "疑問" then
                if not get_flag(444) then
                    add_dialogue("這名幽靈帶著一絲玩味的眼神看著你。「你在尋找關於生死疑問的解答嗎？」")
                    if ask_yes_no() then
                        add_dialogue("受苦者緊緊地盯著你。片刻後，他開口說道：「只要你答應幫我，我就把我知道的告訴你。解放我，解放我們所有人，將我們從邪惡的巫妖手中解放出來。」")
                        add_answer("巫妖")
                        remove_answer("疑問")
                    else
                        add_dialogue("「那麼我也無話可答了。」")
                        return
                    end
                elseif not get_flag(426) then
                    add_dialogue("「你已經將我們從巫妖手中解放出來了。你有權得到我這一半的約定回報。」")
                    add_dialogue("「那麼，你真的想知道關於生死疑問的答案嗎？」")
                    if ask_yes_no() then
                        add_dialogue("受苦者緊緊地盯著你，接著微笑著搖了搖頭。「我沒有任何秘密，我愚蠢的朋友。你真是個傻瓜。世上根本『沒有』答案，只有無盡的疑問。」")
                        add_dialogue("他看起來彷彿隨時要痛呼出聲，隨即 Caine 轉過身背對著你。「現在走吧，讓我獨自面對我的永恆。」")
                        set_flag(406, true)
                        utility_set_party_quest_prop8_1041(700)
                        return
                    else
                        add_dialogue("「那你又何必浪費時間？滾開，蠢貨！」")
                        return
                    end
                else
                    add_dialogue("「你還尚未為我們除去那邪惡的巫妖。依照你的約定完成這項任務，我便會把你尋求的答案交給你。」")
                end
                remove_answer("疑問")
            elseif answer == "巫妖" then
                add_dialogue("「他是一個佔據了可憐已逝的 Horance 軀殼的惡靈。他掌控了這座鎮上的每一個靈魂——甚至包括我在內。他不斷吸取著我們靈魂中僅存的那一點生命之力。拜託了，你必須將我們從他的魔掌中解救出來。你願意一試嗎？」")
                if ask_yes_no() then
                    add_dialogue("受苦者的雙眼微微亮了起來，彷彿在漫長黑暗的隧道盡頭看見了一絲曙光。「那麼你給了我希望。首先，去與 Mordra 夫人談談。她能告訴你如何達成這項壯舉。」")
                    remove_answer("巫妖")
                    set_flag(444, true)
                else
                    add_dialogue("「那麼你將永遠無法得知生死疑問的解答。一報還一報，我的朋友。」")
                    return
                end
                remove_answer("巫妖")
            elseif answer == "告辭" then
                add_dialogue("「再見了， " .. var_0003 .. "。」當你離去時，他強忍住了一聲痛苦的尖叫。")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end