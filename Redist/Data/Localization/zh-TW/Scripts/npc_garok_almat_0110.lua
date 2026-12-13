--- Best guess: Manages Garok Al-Mat's dialogue, a mage lost in a dungeon, discussing his failing magic, a voice in his head, and his search for the Tetrahedron Generator, with flag-based reagent offerings and teleportation.
function npc_garok_almat_0110(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    if eventid == 0 then
        return
    end

    start_conversation()
    switch_talk_to(110)
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(714) then
        add_answer("Brother Wayne")
    end
    if not get_flag(718) then
        if not get_flag(3) then
            add_dialogue("你看到一位眼神狂亂的法師。")
            set_flag(718, true)
        else
            add_dialogue("你看到一位眼神平和的法師。")
            set_flag(718, true)
        end
    else
        add_dialogue("「你在跟我說話嗎？」Garok 滿臉狐疑地問道。")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("這名法師盯著你看了片刻。「你是從不列顛尼亞稅務委員會派來的嗎？」")
            var_0000 = ask_yes_no()
            if var_0000 then
                if not get_flag(3) then
                    add_dialogue("「算你走運，否則我只好殺了你。我叫 Garok Al-Mat。至少我上次照鏡子的時候，鏡子裡的人還是這麼叫的！」")
                else
                    add_dialogue("「我已經開始喜歡你了！我叫 Garok Al-Mat。」")
                end
            else
                add_dialogue("「那我就是個無名小卒！」")
                return
            end
            remove_answer("姓名")
            add_answer("稅務委員會")
        elseif answer == "職業" then
            if not get_flag(3) then
                add_dialogue("Garok 看起來彷彿隨時會抓狂扯光自己的頭髮，但他還是克制住了。~~「我是……曾經是……一名法師。直到一切都出了差錯。我正設法修正這一切。」")
                add_answer({"修正", "法師"})
            else
                add_dialogue("「我一直都是，也永遠是一名法師。我下到這裡是為了找出乙太波動究竟哪裡出了毛病，不過現在看來已經恢復正常了。」")
                add_answer({"乙太波動", "法師"})
            end
        elseif answer == "法師" then
            if not get_flag(3) then
                add_dialogue("Garok 突然朝自己的腦袋側面猛拍了一下。~~ 「滾出去！該死的傢伙！給我滾出來！沒人請你進我腦子裡！給我滾！」~~Garok 又拍了自己一下，像隻落水狗般猛力搖頭，嘴唇還發出咕噥的震動聲。~~Garok 看著你笑了起來。「這下好多了。剛才說到哪裡……哦對，我想起來了。你不相信我是個法師？哼，我就是。我住在山裡，只不過現在迷失在這座該死的地牢裡了。」")
                add_answer({"迷路", "你的腦袋"})
            else
                add_dialogue("「我平常住在山裡，但現在我迷失在這座地牢裡了。」")
                add_answer("迷路")
            end
            remove_answer("法師")
        elseif (answer == "乙太波動" or answer == "修正") then
            if not get_flag(3) then
                add_dialogue("「我的魔法失靈了！")
            else
                add_dialogue("「我的魔法之前失靈了！")
            end
            add_dialogue("「我斷定這是乙太波動異常造成的！我非得查出究竟發生了什麼事不可。所以我才會跑到這裡來！」")
            remove_answer({"乙太波動", "修正"})
        elseif answer == "你的腦袋" then
            add_dialogue("「我腦子裡有個聲音。不知道是什麼惡魔之類的玩意。它總是在各種事情上恭喜我，有的時候又會對我大聲斥責。我『確定』那不是我的良心。我『知道』『他』聽起來是什麼樣子！這聲音……是另有其人。」")
            remove_answer("你的腦袋")
            add_answer("聲音")
        elseif answer == "聲音" then
            add_dialogue("「大約從我的魔法開始失靈那陣子起，我就聽見那個聲音了。我一點也不覺得這有趣。」")
            remove_answer("聲音")
        elseif answer == "迷路" then
            if not get_flag(3) then
                add_dialogue("「我的水晶球告訴我，所有問題的根源就在某座地牢裡，但它卻沒說是哪一座。這是我生平第一次探索地牢。我什麼能幫上忙的東西都沒找到，而且還找不到出去的路！」")
            else
                add_dialogue("「我下來這裡是為了尋找問題的根源。我的水晶球告訴我就在某座地牢裡，但沒說是哪一座。這是我頭一次地牢探險，結果現在迷路了。」")
            end
            remove_answer("迷路")
            if get_flag(0) then
                add_answer("找錯地牢了")
            end
            add_answer("出路")
        elseif answer == "找錯地牢了" then
            add_dialogue("你向 Garok 解釋，四面體產生器位於 Deceit 地牢之中。~~「嗯……方向對了，地牢找錯了。」")
            remove_answer("找錯地牢了")
        elseif answer == "出路" then
            add_dialogue("「你知道出去的路嗎？」")
            var_0001 = ask_yes_no()
            if var_0001 then
                add_dialogue("你告訴 Garok 如何走出這座地牢。~~「哎呀，聽起來這麼簡單！我一定是神智不清了！~~ 「多謝你！現在我得趕路了。事實上，既然知道了方向，我就能用我這點所剩無幾的魔力施展傳送術了。想要傳送，可必須先知道自己要前往的方向才行！~~「對了，為了報答你的幫助，你想要些沒用的藥材嗎？我說沒用，是指對我來說沒用。那些藥材的品質應該好得很。你要的話儘管拿去。你想要嗎？」")
                var_0002 = ask_yes_no()
                if var_0002 then
                    var_0003 = add_party_items(false, 0, 359, 842, 6)
                    var_0004 = add_party_items(false, 1, 359, 842, 4)
                    var_0005 = add_party_items(false, 4, 359, 842, 8)
                    var_0006 = add_party_items(false, 5, 359, 842, 8)
                    var_0007 = add_party_items(false, 3, 359, 842, 6)
                    var_0008 = add_party_items(false, 2, 359, 842, 7)
                    var_0009 = add_party_items(false, 6, 359, 842, 6)
                    var_000A = add_party_items(false, 7, 359, 842, 8)
                    if var_0003 and var_0004 and var_0005 and var_0006 and var_0007 and var_0008 and var_0009 and var_000A then
                        add_dialogue("「好極了。這樣我就少帶一件東西了。」")
                    else
                        add_dialogue("「哦。你身上沒有空位了啊。真可惜。」")
                    end
                else
                    add_dialogue("Garok 聳了聳肩。「隨你便吧。總之還是謝了。」")
                end
                add_dialogue("你眼看著 Garok 轉過身，吟唱起咒語，隨即憑空消失。")
                utility_spawn_sprite_fx_0306(objectref)
                return
            else
                add_dialogue("「哦。原來你跟我一樣迷路了是吧？那我們這下肯定要死在這裡了。」")
            end
            remove_answer("出路")
        elseif answer == "稅務委員會" then
            add_dialogue("「唔唔唔！他們真是我的眼中釘！過去三年來他們一直在追查我！我漏報了幾筆販售藥材的收入，不知怎麼竟被他們給查出來了。對了，如果你哪天想來山裡拜訪我，我可以算你便宜點賣你藥材！」")
            remove_answer("稅務委員會")
        elseif answer == "Brother Wayne" then
            add_dialogue("「對，我記得他！他也迷路了！你知不知道他找到出路了沒？你見到他的時候，替我向他問好。」")
            remove_answer("Brother Wayne")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「再會。」")
    return
end