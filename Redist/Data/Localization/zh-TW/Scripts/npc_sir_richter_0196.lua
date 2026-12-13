--- Best guess: Manages Sir Richter's dialogue in Serpent's Hold, an armourer suspicious of Sir Horffe and involved in the statue defacement investigation.
function npc_sir_richter_0196(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid == 1 then
        switch_talk_to(196)
        var_0000 = get_lord_or_lady()
        var_0001 = get_player_name()
        var_0002 = "聖者"
        var_0003 = get_schedule_type(get_npc_name(196))
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if not get_flag(621) then
            var_0004 = var_0001
        else
            var_0004 = var_0000
        end
        if not get_flag(623) then
            add_dialogue("你看到一位氣宇軒昂的年輕男子轉過身來向你致意。")
            add_dialogue("「我是 Richter，這座堡壘的騎士。請問閣下尊姓大名？」")
            var_0005 = utility_select_option_string_1035({var_0002, var_0001})
            if var_0005 == var_0001 then
                add_dialogue("「很高興認識你， \" .. var_0001 .. \"。」")
                var_0004 = var_0001
                set_flag(614, true)
            else
                add_dialogue("「原來如此，」他狐疑地打量著你。「那麼，你是回來再撈一筆的嗎？我警告你，別想再耍我一次。」")
                var_0004 = var_0000
                set_flag(615, true)
                add_answer("再撈一筆")
            end
            set_flag(621, true)
        else
            add_dialogue("「你好， \" .. var_0004 .. \"，」Richter 說道。")
        end
        if get_flag(606) and not get_flag(609) then
            add_answer("雕像")
        end
        if get_flag(607) and get_flag(611) and not get_flag(635) then
            add_answer("石像鬼之血")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「正如我告訴過你的，我名叫 Richter。」")
                set_flag(635, true)
                remove_answer("姓名")
                if get_flag(607) and get_flag(611) and not get_flag(635) then
                    add_answer("石像鬼之血")
                end
            elseif answer == "再撈一筆" then
                add_dialogue("他清了清喉嚨，更加仔細地端詳著你。")
                add_dialogue("「啊，別在意我的喃喃自語， \" .. var_0004 .. \"。」")
                add_answer("我很在意")
                remove_answer("再撈一筆")
            elseif answer == "職業" then
                add_dialogue("「我是堡壘的軍械師。」")
                add_answer({"堡壘", "武器", "護甲"})
            elseif answer == "堡壘" then
                add_dialogue("「是的，你所在之處正是 Serpent's Hold，許多高貴英勇騎士的家園。」")
                remove_answer("堡壘")
                add_answer("騎士")
            elseif answer == "騎士" then
                add_dialogue("「John-Paul 閣下負責掌管整座堡壘，不過守衛隊長實際上是 Horffe 爵士。當然，我們其餘人皆在此效力於不列顛王，並滿足不列顛尼亞的各項需求。」")
                remove_answer("騎士")
                add_answer({"需求", "Horffe", "John-Paul"})
            elseif answer == "石像鬼之血" then
                add_dialogue("「我早就該料到是 Horffe。」他瞇起雙眼。「他向來表現出極度缺乏道德觀與團結意識。我會找 John-Paul 談談這件事。」")
                var_0006 = true
                remove_answer("石像鬼之血")
            elseif answer == "John-Paul" then
                add_dialogue("「我對他能力的信任無人能及。當他選我做他的副手時，我簡直無法言喻自己有多麼自豪！」")
                remove_answer("John-Paul")
            elseif answer == "Horffe" then
                add_dialogue("他顯得若有所思。「我知道其他人都信任他，我自己也不懷疑他的武藝。但我總有種感覺，他還需要更多道德上的約束。有時我覺得自己有責任盯著他一點。」")
                remove_answer("Horffe")
                add_answer({"盯著他", "其他人"})
            elseif answer == "盯著他" then
                add_dialogue("「我也不確定自己在防備什麼。不過，我預料他早晚會走上暴力相向或偷雞摸狗的歪路。他顯然並不真心相信堡壘的團結精神。」")
                remove_answer("盯著他")
            elseif answer == "其他人" then
                add_dialogue("「嗯，顯然 John-Paul 很敬重他的本事。Tory 女士也告訴過我，她能感應到他的誠實，但我對此仍有幾分懷疑。」")
                remove_answer("其他人")
                add_answer({"感應", "Tory"})
            elseif answer == "感應" then
                add_dialogue("「Tory 女士有一種神奇的能力，能與他人感同身受。她只要簡單寒暄幾句，就能看透對方的意圖與情緒。」")
                remove_answer("感應")
            elseif answer == "Tory" then
                add_dialogue("「她是堡壘的顧問，經常為騎士們提供指引。」他的神情流露出一絲愛慕與悵然。「而且她非常、非常美麗。」")
                remove_answer("Tory")
            elseif answer == "需求" then
                add_dialogue("「嗯，顯而易見，大陸上的鄉間有許多邪惡魔獸伺機肆虐。保護平民百姓是我們的職責。此外，我們也在此為廣大民眾樹立良好品行的典範。」")
                remove_answer("需求")
            elseif answer == "我很在意" then
                add_dialogue("他低頭看了一眼，雙腳不安地交替換了換重心。隨後他抬起眼來，瞇著雙眼說道：")
                add_dialogue("「不久前有個自稱是聖者的傢伙走進我的軍械庫，就像你剛剛自稱的那樣。當我轉身去拿他要求的武器時，他竟順手牽羊偷走幾件物品逃之夭夭了。」")
                add_dialogue("「我姑且認為，」他謹慎地說道，「你不是那個無賴。」")
                remove_answer("我很在意")
            elseif answer == "護甲" then
                if var_0003 == 7 or var_0003 == 13 then
                    utility_shoparmor_0980()
                else
                    add_dialogue("「很抱歉，等我的店開門營業時再來談這件事吧。」")
                end
                remove_answer("護甲")
            elseif answer == "友誼會" then
                var_0007 = is_player_wearing_fellowship_medallion()
                if var_0007 then
                    add_dialogue("「喔，是的，我看得出你也是會員。」")
                else
                    utility_ship_1049()
                end
                remove_answer("友誼會")
                add_answer("理念")
            elseif answer == "理念" then
                utility_ship_1050()
                remove_answer("理念")
            elseif answer == "武器" then
                if var_0003 == 7 or var_0003 == 13 then
                    utility_shopweapons_0979()
                else
                    add_dialogue("「很抱歉，等我的店開門營業時再來談這件事吧。」")
                end
                remove_answer("武器")
            elseif answer == "雕像" then
                add_dialogue("他臉上浮現出嫌惡的神情。")
                add_dialogue("「顯然是某個不求團結之輩幹的好事！他不配獲得獎賞！」")
                add_dialogue("過了片刻，他冷靜了下來。")
                if not get_flag(601) then
                    add_dialogue("「你正在調查這起針對全人類的罪行嗎？」")
                    var_0008 = ask_yes_no()
                    if var_0008 then
                        add_dialogue("「那讓我把這些東西交給你吧。」他舉起幾塊碎石片。「這是在雕像底座發現的。你會注意到上面有幾處染紅了，我認為那是血跡。」")
                        var_0009 = add_party_items(false, 4, 359, 815, 1)
                        if var_0009 then
                            set_flag(601, true)
                        else
                            add_dialogue("「等你身上騰出多一點空間時，我再拿給你吧。」")
                        end
                    else
                        add_dialogue("「我明白了。」")
                    end
                end
                remove_answer("雕像")
            elseif answer == "告辭" then
                add_dialogue("「祝你旅途愉快。記住，信任你的弟兄。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(196)
    end
    return
end