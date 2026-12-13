--- Best guess: Manages dialogue with the Time Lord, providing quest guidance based on flags and player choices.
function object_unknown_0617(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 0 then
        abort()
    end
    switch_talk_to(284)
    var_0000 = utility_party_has_items_1073(0, -359, 839, 1, -357)
    if get_flag(4) and not get_flag(18) then
        add_dialogue("「恭喜你摧毀了球體，聖者。我已從這座天界囚牢中重獲自由，感謝你。但遺憾的是，我必須告訴你，守護者當初設計球體時，便使其一旦毀滅就會永久癱瘓所有的月之門，連你的月之寶珠也一併失效了。你再也無法透過紅色月之門返回家鄉了。」")
        add_dialogue("「當你的使命完成時，要離開不列顛尼亞的唯一希望，便是利用守護者親自用來踏入這片土地的通道——黑月之門。」")
        add_dialogue("「守護者的信徒們正以黑石建造黑月之門，並將藉助魔法與自然元素來啟動它。守護者計畫在即將到來的天文連珠之際踏入不列顛尼亞，那已是迫在眉睫之事。唯有在那個時刻，元素之力才會足夠充沛，使黑月之門得以開啟並通行。你會需要一件能夠克制黑石的器物。若你尚未見過此等器物，不妨前往 Cove 的法師 Rudyom 的工坊尋找能助你一臂之力的東西。」")
        add_dialogue("「在你能尋得黑月之門的下落之前，還有一座發電機必須摧毀。那是個用來向信徒傳達守護者之聲、蠱惑他們順從其意志的裝置。去 Serpent's Hold 附近一帶搜尋藏有這座發電機的地城吧。它極可能呈現立方體的形狀，而且很可能就位於 Serpent's Hold 東方屬於友誼會的島嶼上。」")
        add_dialogue("「當你完成這項任務後，便將心力集中在 Buccaneer's Den 吧。你或許能在那裡找到關於黑月之門下落的線索。」")
        add_dialogue("「若你想再次與我交談，只需使用沙漏即可。後會有期。」")
        set_flag(18, true)
        utility_set_party_quest_prop8_1041(200)
        abort()
    elseif get_flag(5) and not get_flag(19) then
        add_dialogue("「聖者！天文連珠已近在眼前！時間所剩無幾了！絕不能讓守護者穿越黑月之門！」")
        add_dialogue("「立方體能助你找出黑月之門的位置。只要將它帶在身上，那些受守護者蠱惑之人便會更願意向你吐露實情。」")
        add_dialogue("「前往 Buccaneer's Den，尋找名為『Hook』之人。去和所謂的友誼會打交道，你在那裡要打聽他的下落應當不難。我深信你終究會找到黑月之門的所在！祝你好運！」")
        set_flag(19, true)
        utility_set_party_quest_prop8_1041(200)
        abort()
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(468) then
        add_dialogue("你看見一個略感面熟卻又散發著威嚴氣息的身影，被關在某種圓柱形的牢籠之中。他正目不轉睛地注視著你。", "自從我們在 Exodus 之時相會以來，已過了許多年頭！我從未像最近這般迫切地渴望再次見到你！你也總算來了！我可沒有好幾個紀元的時間能浪費在等你身上！一場危機正在爆發，不列顛尼亞需要你的協助！我需要你的協助！整個宇宙都需要你的協助！")
        add_answer({"危機", "總算來了"})
        set_flag(468, true)
        utility_set_party_quest_prop8_1041(200)
    elseif not get_flag(467) then
        add_dialogue("「你決定好是否要協助我了嗎？」")
        var_0001 = select_option()
        if var_0001 then
            add_dialogue("時間領主看起來鬆了一口氣。", "「那麼，我有一項任務要交給你。」")
            add_answer("任務")
        else
            add_dialogue("「那便速速動身吧！」")
            abort()
        end
    else
        add_dialogue("「我能為你效勞嗎，聖者？」時間領主問道。")
    end
    if not get_flag(467) then
        add_answer("守護者")
    end
    if not get_flag(0) then
        add_answer({"乙太防禦", "四面體"})
    end
    if not get_flag(3) then
        remove_answer({"乙太防禦", "四面體"})
    end
    if not get_flag(1) then
        add_answer({"月之門", "球體"})
    end
    if not get_flag(4) then
        remove_answer({"月之門", "球體"})
    end
    if get_flag(18) and not get_flag(5) then
        add_answer("立方體")
    end
    if not get_flag(2) then
        add_answer({"噪音", "立方體"})
    end
    if not get_flag(5) then
        remove_answer({"噪音", "立方體"})
    end
    if not get_flag(529) or var_0000 then
        add_answer("修復魔法")
    end
    if not get_flag(3) then
        remove_answer("修復魔法")
    end
    while true do
        coroutine.yield()
        var_0000 = get_answer()
        if var_0000 == "姓名" then
            add_dialogue("「世人稱我為時間領主。」")
            remove_answer("姓名")
        elseif var_0000 == "職業" then
            add_dialogue("「我負責確保時間在空間中順暢流動。」他聳了聳肩。「別要我解釋箇中道理，這非凡人所能理解。」")
        elseif var_0000 == "總算來了" then
            add_dialogue("「正是我將那道紅色月之門送往你的家鄉，藉此引你前來不列顛尼亞！為了讓它順利運作，我耗盡了每一分氣力，卻仍出了差錯。你最終降臨在 Trinsic，這並非我的本意。因此你花在尋找我身上的時間，遠比我預期的要長得多。」", "「一旦你抵達不列顛尼亞，我唯一能聯繫你的方式便只剩透過光靈。自從開啟那道紅色月之門並經過漫長的休養後，我總算修復了月之寶珠中唯一能將你傳送至我面前的座標。只要我還受困於此，便無法在時空中自由穿梭、履行我的職責。」")
            remove_answer("總算來了")
            add_answer("光靈")
        elseif var_0000 == "危機" then
            add_dialogue("「這片大地正遭受來自異次元的強大邪惡存在所侵襲，而你是唯一能夠阻止他的人！我因守護者施展的巫術詭計而受困於此。守護者打造了一座強大的『發電機』，在時空連續體上撕開了褶皺，致使月之門與你的月之寶珠幾乎無法運作。」", "「你『必須』救我出去，我們必須攜手對抗守護者。你子民的命運就繫於此。你願意接受嗎？」")
            var_0002 = select_option()
            if var_0002 then
                add_dialogue("「那麼，我有一項任務要交給你。」")
                add_answer("任務")
            else
                add_dialogue("「那麼你註定永遠無法完成你的使命。你確定嗎？我再給你一次機會。你願意協助嗎？」")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("「那麼，我有一項任務要交給你。」")
                else
                    add_dialogue("「那便告別了，聖者。現在就離開吧。當你明白協助我正是你的宿命時，你自然會回來的。」")
                    abort()
                end
            end
            remove_answer("危機")
        elseif var_0000 == "任務" then
            add_dialogue("「我就知道你不會令我失望。」", "立刻前往 Serpent's Spine 地區。在 Britain 西北方的某處搜尋一座地城的入口。我想它應該叫做「Dungeon Despise」。那裡將引領你找到引發這場災禍的發電機。若我的直覺沒錯，它的外型會像是一顆巨大的球體。")
            if not get_flag(1) then
                add_dialogue("「你或許已經見過它了。」")
            end
            add_dialogue("「你必須想辦法摧毀它。」")
            if not get_flag(1) then
                add_dialogue("「它或許設有防禦機制。若你無法攻破它，便回到此處向我描述那防禦的模樣，或許我能給你更多指點。使用 Mark 與 Recall 法術會是明智之舉，如此一來，萬一你必須再次前往該處，就能省去重新摸索整座地城的麻煩。」")
                add_answer("球體")
            else
                add_dialogue("「正如你所見，它的防禦是一道異於尋常的月之門。」")
                add_answer({"月之門", "球體"})
            end
            set_flag(467, true)
            remove_answer("任務")
        elseif var_0000 == "光靈" then
            add_dialogue("「一群奇特又孤傲的生靈。過去他們曾是相當稱職的信使。」")
            remove_answer("光靈")
        elseif var_0000 == "守護者" then
            add_dialogue("「他是至高邪惡的化身，必須予以阻止。他以支配與掌控為生。」")
            remove_answer("守護者")
        elseif var_0000 == "球體" then
            add_dialogue("「那是守護者設法從他所處的世界送來的魔法發電機，其目的便是使月之門失效。你必須突破它的外層防禦並進入建築內部，取走懸浮在其中的小型球體。務必妥善保管那顆小球體，日後它將會派上用場。」")
            remove_answer("球體")
        elseif var_0000 == "月之門" then
            add_dialogue("「球體的外層防禦會將你的一行人傳送回空間中的特定位置。在破解這道防禦之前，你無法進入發電機內部。你必須找到 Nicodemus 的沙漏。」", "若我的推測沒錯，球體的內層防禦將會牽涉到月之門。留意視覺上的規律，它能幫你解開這個謎題。")
            set_flag(466, true)
            remove_answer("月之門")
            add_answer({"Nicodemus", "沙漏"})
        elseif var_0000 == "沙漏" then
            if not get_flag(4) then
                add_dialogue("「那是一只附魔的沙漏，在球體所在之處使用它將會助你一臂之力。一旦我擺脫了發電機力量的束縛，你便能透過使用這只沙漏來召喚我。」")
                remove_answer("沙漏")
            else
                add_dialogue("「它現在對你已無用處，除非你想再次召喚我。」")
                remove_answer("沙漏")
            end
        elseif var_0000 == "Nicodemus" then
            add_dialogue("「他是一位居住在 Yew 森林西方的法師。」")
            remove_answer("Nicodemus")
        elseif var_0000 == "修復魔法" then
            if not get_flag(3) then
                add_dialogue("時間領主思索了片刻。", "「必須先修復乙太，不列顛尼亞的法師們才能再度施展魔法。我建議你去 Moonglow 拜訪 Penumbra，她或許能協助你解決這個問題。」")
                add_answer("Penumbra")
            else
                add_dialogue("「如今魔法應當已恢復正常運作了，聖者。請善加運用。」")
            end
            remove_answer("修復魔法")
        elseif var_0000 == "四面體" then
            add_dialogue("「那是守護者從他的世界送來的魔法發電機，它正操控著法師們施法所仰賴的乙太。正如球體一般，你必須穿透它的外層防禦、進入建築內部，並取走懸浮在其中的小型四面體。」")
            remove_answer("四面體")
        elseif var_0000 == "乙太防禦" then
            add_dialogue("「四面體擁有如此防禦並不足為奇。Moonglow 的 Penumbra 應該能為你排解這個難關。顯而易見，你必須先摧毀四面體，才能進而摧毀球體。」", "我不確定四面體內部設有什麼樣的防禦。裡頭可能危機四伏，進入之前務必確保武裝齊全。")
            set_flag(7, true)
            remove_answer("乙太防禦")
        elseif var_0000 == "Penumbra" then
            add_dialogue("「她是一位居住在 Moonglow 的年邁女法師。」")
            remove_answer("Penumbra")
        elseif var_0000 == "立方體" then
            if not get_flag(4) or not get_flag(3) then
                add_dialogue("「那是守護者從他的世界送來的魔法發電機。從你的描述聽來，這似乎正是他用來向信徒『說話』、並迷惑他們聽從其意志的裝置。恐怕在你能摧毀它之前，得先解決守護者放置在不列顛尼亞的其他魔法發電機。」")
            else
                add_dialogue("「那是守護者從他的世界送來的第三座、也是最後一座魔法發電機。它是用來向信徒『說話』並迷惑他們服從其意志的裝置。它位於 Serpent's Hold 附近的一座地城裡。你必須摧毀它的外層防禦、進入其中，並取走懸浮在內部的小型立方體。」")
            end
            remove_answer("立方體")
            if not get_flag(2) then
                add_answer("立方體防禦")
            end
        elseif var_0000 == "噪音" or var_0000 == "立方體防禦" then
            add_dialogue("「只要配戴能遮住雙耳的特殊頭盔，便能克服這道外層防禦。這些頭盔必須以一種名為『Caddellite』的稀有礦石打造，這種礦石存在於隕石之中。去 Lycaeum 附近的天文台尋找 Brion 吧，他能為你提供更多尋覓這種礦石的指引。」", "內層防禦極可能牽涉到守護者本人。無論他對你說些什麼，千萬別聽信他的話。")
            set_flag(8, true)
            remove_answer({"噪音", "立方體防禦"})
        elseif var_0000 == "告辭" then
            add_dialogue("「保重了，聖者。祝你好運。」")
            return
        end
    end
end