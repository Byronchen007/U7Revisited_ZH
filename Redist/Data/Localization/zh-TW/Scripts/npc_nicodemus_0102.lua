--- Best guess: Handles dialogue with Nicodemus, a quirky mage in Yew, discussing his failing magic, selling potions, reagents, and spells, and enchanting an hourglass for the Time Lord, with references to Knight's Bridge games.
function npc_nicodemus_0102(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(102)
    var_0000 = get_player_name()
    add_answer({"告辭", "職業", "姓名"})
    var_0001 = get_party_members()
    var_0002 = count_objects(0, 359, 839, 357) --- Guess: Counts items
    if get_flag(466) then
        add_answer({"時間領主", "沙漏"})
    end
    if var_0002 or get_flag(529) then
        add_answer("附魔")
    end
    if not get_flag(320) then
        add_dialogue("你的老朋友 Nicodemus 眼神顯得有些飄忽恍惚。")
        set_flag(320, true)
    else
        if not get_flag(3) then
            add_dialogue("「你是何人？」Nicodemus 問道。「喔，我想起來了。想起又忘起！哈哈哈！」")
        else
            add_dialogue("「又見面了， " .. var_0000 .. "，」Nicodemus 說道。")
        end
    end
    while true do
        var_0003 = get_answer()
        if var_0003 == "姓名" then
            if not get_flag(3) then
                add_dialogue("「這真是個好問題。有時候我還真記得起來呢。讓我想想……今天嘛……對了！我是 Nicodemus！Nicodomus！Nicodimus！Nico-nico-kukodamus！哈哈哈！」")
            else
                add_dialogue("「你正在跟 Nicodemus 說話。」")
            end
            remove_answer("姓名")
        elseif var_0003 == "職業" then
            if not get_flag(3) then
                add_dialogue("「徹底發瘋啊！因為這正是眼下正在發生的事！我的魔法完全失靈了！每次我試圖把什麼東西變成飛龍，結果都只會變成一隻蠑螈！喔，蠑螈呀小蠑螈，溜呀溜得快！」他對著身旁一個不存在的生物開口。「誰問你了？滾開！」他轉向你。「抱歉。那隻該死的蠑螈老想打斷我的談話。總之……我想我還是可以賣你一些藥材、藥水或法術。我總得想個牛法子餬口才行。我是說想辦法！剛才真是牛啊！哈哈哈！」")
                add_answer({"藥水", "魔法"})
            else
                add_dialogue("「這還用問，當然是施展魔法啊！看來乙太的紊亂已經修復了！我也可以賣你一些藥材或法術。」")
            end
            add_answer({"藥材", "法術"})
        elseif var_0003 == "魔法" then
            if not get_flag(3) then
                add_dialogue("「魔法？什麼魔法！？全世界的魔法都徹底亂了套啦！喔，糊哩糊塗咕哩咕嚕！哈哈哈！這詞兒真傻，不是嗎？可惜它們算不上什麼魔咒！哈哈哈！」")
            else
                add_dialogue("「乙太已經修復了。全世界的法師都欠你一份人情。」")
            end
            remove_answer("魔法")
        elseif var_0003 == "法術" then
            add_dialogue("「你想買些法術嗎？」")
            var_0004 = select_option()
            if var_0004 then
                utility_shop_0963() --- Guess: Purchases spells
            else
                add_dialogue("「那就算了！」")
            end
        elseif var_0003 == "藥材" then
            add_dialogue("「你想買些藥材嗎？」")
            var_0005 = select_option()
            if var_0005 then
                utility_shopreagents_0964() --- Guess: Purchases reagents
            else
                add_dialogue("「那就算了！」")
            end
        elseif var_0003 == "藥水" then
            if not get_flag(3) then
                add_dialogue("「藥水？你怎麼會覺得我有藥水？你確定你要的不是『乳液』嗎？我這裡當然有乳液喔！乳液、滑液、動液、意液！哈哈哈！等等！喔，沒錯！我確實有藥水！我告訴過你的，對吧！讓我瞧瞧……我這裡有這瓶黑藥水。我不太確定它確切有什麼功效，但我非常確定它能讓人隱形。」")
            else
                add_dialogue("「是的，我有藥水。嗯，我有這瓶黑色的。這是一瓶隱形藥水。」")
            end
            add_dialogue("「你要嗎，就算你 75 枚金幣好了？」")
            var_0006 = select_option()
            if var_0006 then
                if get_party_gold() >= 75 then
                    var_0007 = add_party_items(true, 7, 359, 340, 1) --- Guess: Checks inventory space
                    if var_0007 then
                        add_dialogue("「這就是那瓶藥水。」")
                        var_0008 = remove_party_items(true, 359, 359, 644, 75) --- Guess: Deducts item and adds item
                    else
                        add_dialogue("「你身上沒有足夠的空間可以攜帶這瓶藥水！」")
                    end
                else
                    add_dialogue("「你想騙我嗎？你身上的金幣根本不夠！」")
                end
            else
                add_dialogue("「那你幹嘛提起這件事？別煩我！」")
            end
            remove_answer("藥水")
        elseif var_0003 == "時間領主" then
            if not get_flag(3) then
                add_dialogue("「時間滴滴答領主？嗯哼，我不認識他。等等！我認識！他是不是留著一撮黑大鬍子還穿著三條褲子？不對！我知道他是誰。他就是前幾天來修我日晷的那傢伙，對吧？」")
                var_0009 = select_option()
                if var_0009 then
                    add_dialogue("「我就知道！告訴他那該死的東西還是沒修好！它照出了三個影子！影啊響啊呼嗶！哈哈哈！」")
                else
                    add_dialogue("「他不是嗎？嗯哼，那他肯定就是我沒想起來的那個人了！」")
                end
                add_dialogue("「等等！我想起來了！他是跟我下騎士橋棋的對手！我們就在我家北邊的騎士橋棋盤上對弈。」")
            else
                add_dialogue("「我已經好幾個月沒和時間領主說過話了！那老頑固近來可好？代我向他問候。告訴他我很懷念我們對弈騎士橋的日子！」")
            end
            remove_answer("時間領主")
            add_answer("騎士橋")
        elseif var_0003 == "騎士橋" then
            add_dialogue("「那是一種真人大小的棋盤遊戲。我這附近哪兒擺著一本寫有規則的書。」")
            remove_answer("騎士橋")
        elseif var_0003 == "沙漏" then
            if get_flag(301) then
                add_dialogue("「是的，我剛剛才為它附魔。」")
            elseif not get_flag(529) and not var_0002 then
                if not get_flag(3) then
                    add_dialogue("「那個時間領主告訴你什麼？沙漏！我才沒有什麼該死的沙漏！沙呀漏呀嘩啦漏！哈哈哈！等等！一個附魔沙漏？聽起來確實有點耳熟。叮噹叮噹叮！哈哈哈！等等！我想起來了。我以前是有個沙漏。我把它賣掉了。賣給了一個吉普賽人。還是個古董商？我好像把它賣給了一個在 Britain 的吉普賽古董商。或者是在 Paws。就在那片區域的某個地方。不過如果我沒記錯的話，那個沙漏的附魔早就耗盡了，所以我才把它賣掉。我想如果乙太修復了，說不定我就能重新為它附魔。把它拿來給我，到時候再看看怎麼辦吧。我有主意了！我們可以來盤精彩刺激的西洋棋！但前提是我得全程負責發牌。我可信不過你。」")
                else
                    add_dialogue("「我的舊沙漏！我想我把它賣給 Paws 的一位古董商了。如果你能把它帶給我，也許我能重新替它附魔。」")
                end
            else
                if not get_flag(3) then
                    add_dialogue("「這是什麼？某種沙漏嗎？等等！它看起來有點眼熟！小偷！！這是我的沙漏！我找它找了好幾年！你這惡棍是從哪裡偷來的？我要把你變成一隻鴨子！」")
                    add_dialogue("Nicodemus 吟誦了一段咒語並指向你，但什麼事也沒有發生。")
                    add_dialogue("「見鬼了！你跟我一樣半點鴨子聲都叫不出來。什麼咒語都不靈了。嘎嘎叫、懶洋洋、傻呼呼、亂拍翅！哈哈哈！」")
                else
                    add_dialogue("「我的舊沙漏！我想我應該能讓它上面的附魔重煥生機。」")
                end
            end
            remove_answer("沙漏")
        elseif var_0003 == "附魔" then
            if not get_flag(3) then
                add_dialogue("「附魔？你要我替這破玩意兒附魔？你的腦袋大概長得跟蟾蜍一樣！蟾蜍呀、小蟾蜍、大肚蜍、呆瓜蜍！哈哈哈！」")
                add_dialogue("「幫個忙吧，聖者先生。把那該死的乙太修好，行嗎？只要修好了，我就能幫你的傻漏附魔。我是說花漏。我是說沙漏。把這話轉告給你的『時間領主』。你還可以告訴他，他該洗個澡了。」")
            else
                add_dialogue("「我非常樂意替這個沙漏附魔。你解放了乙太，我欠你一份極大的人情。讓我瞧瞧……」")
                if var_0002 then
                    add_dialogue("Nicodemus 接過沙漏端詳了片刻。他將它放在桌上並閉上雙眼，專注凝神。他吟誦了幾句咒語，朝空中撒出一些藥材，並將手掌拂過這件神器。")
                    add_dialogue("「這樣應該就行了。」他將沙漏遞還給你。")
                    var_000A = remove_party_items(false, 0, 359, 839, 1) --- Guess: Deducts item and adds item
                    var_000B = add_party_items(false, 1, 359, 839, 1) --- Guess: Checks inventory space
                    set_flag(301, true)
                    utility_set_party_quest_prop8_1041(100) --- Guess: Submits item or advances quest
                else
                    add_dialogue("「沙漏在哪裡？你身上根本沒有帶著它！」")
                end
            end
            remove_answer("附魔")
        elseif var_0003 == "告辭" then
            break
        end
    end
    if not get_flag(3) then
        add_dialogue("「掰掰呆呆傻傻掰掰！哈哈哈！」")
    else
        add_dialogue("「再見了， " .. var_0000 .. ".\"")
    end
end