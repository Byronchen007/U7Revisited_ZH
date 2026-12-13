--- Best guess: Manages Batlin's dialogue, handling Fellowship membership, package delivery, chest retrieval missions, and philosophical discussions, with flag-based progression and inventory checks.
function npc_batlin_0026(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(26)
        end
        return
    end

    start_conversation()
    switch_talk_to(26)
    -- Schedule 28 is preaching: he is leading a Fellowship ceremony.
    var_0001 = get_schedule(26)
    var_0000 = utility_party_has_items_1073(1, 981, 1, 357, 359)
    if var_0000 then
        add_dialogue("Batlin 的雙眼瞇成紅色的細縫，眼神彷彿要將你看穿。")
        add_dialogue("「你竟持有立方體！你休想用它來對付──我──！」")
        add_dialogue("話音剛落，Batlin 瀟灑地一轉身，便在你眼前憑空消失了！")
        set_flag(218, true)
        remove_npc(get_npc_name(26))
        return
    end
    if get_flag(30) then
        add_dialogue("Batlin 看了你一眼，隨後又將目光移回那場末日寒冬的風暴。「多年前，聖者，我曾前往鬼城 Skara Brae。如今這世界的模樣，讓我想起了那片死寂之地。在 Skara Brae，我曾有過一次極其深邃的靈性體驗，我從未對任何人提起過。現在，我想與你分享那段經歷，聖者。")
        add_dialogue("「在那 Skara Brae 之中，我見到了一位被稱為『受折磨者』的男子。我問這位亡者：請告訴我，生死問題的答案究竟為何？他沒有回答我，於是我又問了一次。我懇求他賜予我哪怕一丁點的智慧。生死問題的答案究竟為何？！他依然一言不發，但在他的雙眼中……聖者，我在他的雙眼中看見了，他之所以無法回答我，是因為根本沒有答案可言。生死問題根本沒有答案！就在那一刻，我頓悟了。沒有意義！沒有美德！沒有價值！！！……聖者，我讚賞你，因為你也達到了同樣令人解脫的覺悟！」")
        return
    end
    if get_flag(56) then
        add_dialogue("「你準備好回答《友誼會之書》中的問題了嗎？」")
        if ask_yes_no() then
            mech_britannian_lore_quiz_0850(objectref)
            if not get_flag(56) then
                if var_0001 == 28 then
                    add_dialogue("「太好了，聖者！」")
                    add_dialogue("你強忍著一絲猶豫的顫抖，接過高腳杯深飲了一大口。Batlin 走到你面前。「願這個消息傳遍四方：我們最新的成員，正是聖者本人！」")
                    add_dialogue("其他的友誼會成員欣喜地歡呼起來。")
                else
                    add_dialogue("「非常好，聖者。」")
                end
                var_0002 = add_party_items(false, 1, 359, 955, 1)
                set_flag(145, true)
                set_flag(6, true)
                utility_set_party_quest_prop8_1041(500)
                if var_0002 then
                    add_dialogue("「請容我將你的友誼會徽章授予你。」Batlin 將徽章交給了你。「請務必──時時刻刻佩戴著你的徽章，因為它將向所有看見它的人象徵著你與友誼會同行。請立刻將它佩掛在頸間！喔，還有……歡迎加入友誼會，聖者。」")
                    set_flag(144, true)
                else
                    add_dialogue("「你身上的負重過多，無法收下你的友誼會徽章。你必須先減輕身上的負擔。」")
                end
                execute_usecode_array(objectref, {23, 17494, 7715})
                return
            else
                add_dialogue("「我親愛的聖者。你必須明白，在我正式引薦你入會之前，你必須徹底了解關於友誼會的一切。請研讀你的《友誼會之書》，然後再回來找我。")
                add_dialogue("你的思緒似乎有些混亂。如果你連與你交談之人的話都聽不明白，我也不會感到驚訝。")
                set_item_flag(objectref, 25)
                return
            end
        else
            add_dialogue("「等你準備好時再回來吧。」")
            return
        end
    end
    var_0004 = get_lord_or_lady()
    var_0005 = is_player_wearing_fellowship_medallion()
    var_0006 = get_schedule(26)
    var_0007 = get_player_name()
    if var_0006 == 28 then
        if get_flag(141) and not get_flag(145) then
            utility_ship_0847()
        else
            utility_ship_0848()
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(65) then
        add_answer("Elizabeth 與 Abraham")
    end
    if get_flag(150) and not get_flag(6) then
        add_answer("入隊")
    end
    if get_flag(215) or (get_flag(214) and not get_flag(265)) then
        add_answer("包裹")
    end
    if get_flag(265) then
        add_answer("已送達包裹")
        remove_answer("包裹")
    end
    if get_flag(258) then
        add_answer("包裹已送達")
    end
    if get_flag(286) then
        add_answer("包裹已送達")
    end
    if get_flag(142) then
        remove_answer({"包裹已送達", "已送達包裹"})
        if get_flag(151) then
            add_answer("箱子")
        end
    end
    if get_flag(141) then
        remove_answer("箱子")
    end
    if get_flag(145) then
        if not get_flag(144) then
            add_answer("徽章")
        end
    end
    if get_flag(148) then
        add_answer("蘋果")
    end
    if get_flag(138) or get_flag(140) or get_flag(10) then
        add_answer("聲音")
    end
    if get_flag(139) then
        add_answer("冥想靜修院")
    end
    if not get_flag(155) then
        add_dialogue("你眼前站著一位身材圓潤的長者，舉止既謙遜又不失威嚴。他那雙溫和的眼眸中流露出對世人的關懷。")
        set_flag(155, true)
        if var_0005 and not get_flag(6) then
            add_dialogue("男子的目光聚焦在你頸間的友誼會徽章上。")
            add_dialogue("「我親愛的朋友，你正在冒充友誼會的成員！立刻把那枚徽章取下來！」")
            return
        end
    else
        if var_0005 and not get_flag(6) then
            add_dialogue("「除非你取下那枚友誼會徽章，否則我不會與你交談。你正在冒充友誼會的成員！」")
            return
        else
            add_dialogue("\"" .. var_0007 .. "，我親愛的好朋友！能再次見到你真是太好了！」Batlin 說道。")
        end
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我的名字是 Batlin，好朋友。能親眼見到聖者本人，實乃莫大的榮幸。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我曾是一名德魯伊。如今我是友誼會的領袖與創始人。友誼會正迅速在不列顛尼亞各地壯大，正如你所能想像的，這讓我忙得不可開交。哈！哈！哈！」")
            add_answer("友誼會")
        elseif answer == "友誼會" then
            add_dialogue("「友誼會創立於二十年前，並獲得了不列顛王的全力認可與支持。這是一個由靈性追尋者組成的團體，致力於發掘人類潛能的最高境界，並將這份知識無私地分享給所有人。」")
            remove_answer("友誼會")
            add_answer("靈性")
        elseif answer == "靈性" then
            add_dialogue("「友誼會提倡『正向認知』的哲學，亦即透過所謂的『內在力量三位一體』，將積極有序的思維方式運用於日常生活之中。」")
            remove_answer("靈性")
            add_answer({"三位一體", "正向認知"})
        elseif answer == "正向認知" then
            add_dialogue("「我們致力於避免自太古以來神秘主義者與賢哲們所犯的錯誤。他們總是套用過去的標準——例如美德——來衡量當下，因此無法正確地看待現實。我們追求的是以各自的角度去審視當下的生活，並看清這個世界本來的面貌。」")
            remove_answer("正向認知")
            add_answer("美德")
        elseif answer == "美德" then
            add_dialogue("「對於那些無論出於何種原因、仍覺得自己需要美德的人來說，美德自然是再合適不過了。但聖者，你也不得不承認，沒有人——就連你自己也一樣——能夠完美地實踐所有的美德。因此，美德歸根結底是一種建立在『失敗』之上的哲學。我們從未聲稱我們的教義能取代美德。然而，我們的信仰是建立在『成功』之上，而非失敗。」")
            remove_answer("美德")
        elseif answer == "三位一體" then
            add_dialogue("「『內在力量三位一體』簡而言之就是三項基本價值觀；只要將它們融會貫通並付諸實踐，就能使人在生命中變得更具創造力、更感滿足，也更為成功。」")
            remove_answer("三位一體")
            add_answer("價值觀")
        elseif answer == "價值觀" then
            add_dialogue("「『內在力量三位一體』的三項價值觀分別是：『追求團結』、『信任你的兄弟』與『先求配得，方獲回報』。」")
            remove_answer("價值觀")
            add_answer({"配得", "信任", "團結"})
        elseif answer == "團結" then
            add_dialogue("「當我們說『追求團結』時，這只是我們用來表達不列顛尼亞的所有人民都應當同心協力、攜手合作的一種方式。這是一個極具價值的信念，我相信你一定也會認同。」")
            remove_answer("團結")
            add_answer("入隊")
        elseif answer == "信任" then
            add_dialogue("「友誼會所要表達的是，世人皆是一樣的，而大體而言，這個世界也是一個充滿支持與滋養的地方。我們彼此之間付出的信任，就像是將我們整個社會緊密維繫在一起的齒輪。這話說得一點也沒錯，你說是吧？」")
            remove_answer("信任")
            add_answer("入隊")
        elseif answer == "配得" then
            add_dialogue("「請容我解釋『先求配得，方獲回報』的涵義。我們每個人都在生命中追尋著自己渴望之物，而我們必須努力讓自己配得上所追尋的目標。我敢肯定，你很難不同意這番道理。」")
            remove_answer("配得")
            add_answer("入隊")
        elseif answer == "Elizabeth 與 Abraham" then
            -- Separate checks, as in the original (more than one can apply).
            if not get_flag(261) then
                add_dialogue("「啊，我的好同僚 Elizabeth 與 Abraham 剛剛才在這裡。他們今天早上動身前往 Minoc 處理友誼會的事務了。他們負責資金的分配與募集。」")
                set_flag(135, true)
            end
            if get_flag(261) and not get_flag(363) then
                add_dialogue("「自從上次他們離開這裡之後，我就沒再見過我的同僚們了。他們可是大忙人。」")
            end
            if get_flag(535) and not get_flag(363) then
                add_dialogue("「自從上次他們離開這裡之後，我就沒再見過我的同僚們了。他們可是大忙人。」")
            end
            if get_flag(363) and not get_flag(644) then
                add_dialogue("Batlin 微笑著搖了搖頭。「看來你追蹤他們的運氣不太好，是嗎？他們先前在 Jhelom 辦完了一些事後有回來過，但現在又動身前往 Vesper，去商議在那裡設立分會的事宜了。」")
                set_flag(136, true)
            end
            if get_flag(644) then
                add_dialogue("「自從上次他們離開這裡之後，我就沒再見過我的同僚們了。他們可是大忙人。」")
            end
            remove_answer("Elizabeth 與 Abraham")
        elseif answer == "入隊" then
            if get_flag(6) then
                add_dialogue("「但你已經是成員了啊，聖者！一個人只能加入一次！」")
            elseif get_flag(150) and not get_flag(151) then
                add_dialogue("「你尚未完成你的任務。切記『先求配得，方獲回報』。一旦你完成了這些差事，便可以加入我們。」")
            else
                utility_ship_0845()
            end
            remove_answer("入隊")
        elseif answer == "包裹" then
            if get_flag(215) and not get_flag(143) then
                add_dialogue("「啊！真希望你的雙手沒有拿滿東西，騰不出空來接過這個包裹。」")
                var_0008 = find_object(-26, 798, -359, -359)
                if var_0008 then
                    var_0009 = set_last_created(var_0008)
                else
                    var_0009 = create_new_object(798)
                end
                var_000A = give_last_created(-356)
                if var_000A then
                    add_dialogue("「太好了！就在這裡。你現在必須立刻動身了！」")
                    set_flag(143, true)
                    return
                else
                    var_000A = give_last_created(-26)
                    add_dialogue("「聖者！我受夠了！請在你的行囊裡騰出空間來放這個包裹！」")
                    return
                end
            else
                quest_package_to_elynor_0849()
            end
        elseif answer == "已送達包裹" then
            add_dialogue("「恭喜你，聖者，也感謝你成功將我們的包裹送交給 Minoc 的 Elynor。現在，在你能正式加入友誼會之前，我們手頭上還有另一項任務。由於你順利送達了包裹，你已證明自己有資格執行下一項任務。」")
            remove_answer("已送達包裹")
            add_answer("任務")
        elseif answer == "包裹已送達" then
            add_dialogue("「聖者，你是否已經將包裹送交給 Minoc 的 Elynor 了？」")
            var_000B = ask_yes_no()
            if var_000B then
                add_dialogue("「你是不是打開過那個包裹？」")
                var_000C = ask_yes_no()
                if var_000C then
                    add_dialogue("「你明明知道我們曾交代過不得拆封。我們信任你會一字不差地遵照指示行事，但這份信任卻遭到了辜負。」")
                    add_answer("任務")
                else
                    add_dialogue("「Minoc 的 Elynor 可不是這麼告訴我們的。我們信任你會一字不差地遵照指示行事，但這份信任卻遭到了辜負。」")
                end
                if get_flag(286) then
                    add_dialogue("「據我所知，包裹裡面的東西也都不翼而飛了，這件事確實極為嚴重！」")
                end
                add_dialogue("「恐怕你必須為我們執行一項任務作為信任的考驗，才能真正開始與友誼會同行。」")
                add_answer("任務")
            else
                add_dialogue("Batlin 驚訝地瞪大了雙眼。")
                add_dialogue("「究竟發生了什麼事？你把包裹弄丟了嗎？」")
                var_000D = ask_yes_no()
                if var_000D then
                    add_dialogue("「嘖、嘖、嘖。這真是太遺憾了。我們信任你能把包裹送達，而這份信任卻遭到了辜負。恐怕你必須為我們執行一項任務作為信任的考驗，才能真正開始與友誼會同行。」")
                    add_answer("任務")
                else
                    add_dialogue("「請把我們的包裹送達，聖者。等你完成之後，我們還有更多正事要商談。」")
                    return
                end
            end
            remove_answer("包裹已送達")
        elseif answer == "任務" then
            add_dialogue("「你必須前往位於 Trinsic 西方山脈中的 Destard 地城。別擔心，那裡早已荒無人煙。幾天前，有一箱友誼會的資金被藏在那裡妥善保管，你會找到它的。要辨認那個箱子很簡單，因為裡面除了金幣之外，還放有兩枚友誼會徽章。那個地點極可能也插著一根友誼會法杖作為記號。只要把這筆資金分毫不差地帶回來給我們，就算圓滿完成任務了。箱子不必帶回來，帶回金幣即可。現在，你快動身吧！」")
            set_flag(142, true)
            utility_set_party_quest_prop8_1041(100)
            remove_answer("任務")
            return
        elseif answer == "箱子" then
            add_dialogue("「啊，沒錯，你從 Destard 地城回來了！但且慢！我怎麼沒見到你該帶回來的友誼會資金！究竟發生了什麼事？！」")
            add_answer({"船隻沉沒", "海盜", "怪物", "攔路強盜"})
            remove_answer("箱子")
        elseif answer == "攔路強盜" then
            add_dialogue("「真是的，你這番說詞簡直荒誕不經！我絕不相信！」Batlin 惱怒地哼了一聲。")
            remove_answer("攔路強盜")
            add_answer("入隊")
        elseif answer == "怪物" then
            add_dialogue("「怪物！Destard 地城裡竟然潛伏著怪物？！既然如此，那造成你的不便，我深感抱歉。」")
            remove_answer({"海盜", "船隻沉沒", "攔路強盜", "怪物"})
            add_answer("入隊")
        elseif answer == "海盜" then
            add_dialogue("「你肯定能編出比這更好的理由吧！如果你只是不想回答我的問題，為何不直說呢？」")
            remove_answer("海盜")
            add_answer("入隊")
        elseif answer == "船隻沉沒" then
            add_dialogue("Batlin 緩緩地翻了個白眼。「你真該去當個吟遊詩人，居然編出這等故事來逗我！」")
            remove_answer("船隻沉沒")
            add_answer("入隊")
        elseif answer == "徽章" then
            var_0002 = add_party_items(false, 1, 359, 955, 1)
            if var_0002 then
                add_dialogue("「請容我將你的友誼會徽章授予你。」Batlin 將徽章交給了你。「請務必──時時刻刻佩戴著這枚徽章。立刻將它佩掛在頸間吧！喔，還有……歡迎加入友誼會，聖者。」")
                set_flag(144, true)
                remove_answer("徽章")
            else
                add_dialogue("「你無法收下你的友誼會徽章。你身上的負重過多了！」")
                break   -- the original ends the conversation here
            end
        elseif answer == "蘋果" then
            add_dialogue("「既然來了這裡，請隨意享用蘋果吧。我敢保證，你會發現這是全不列顛尼亞最上等的蘋果。它們是由皇家果園專門供應給友誼會的。」")
            remove_answer("蘋果")
        elseif answer == "聲音" then
            if get_flag(150) then
                add_dialogue("「一個人只要與友誼會同行夠久，並將『內在力量三位一體』實踐於生活之中，他便能滌淨心中一切互相衝突、徒勞無益的雜念，進而真正聽見自己內在的理性之聲。這道理性之聲正是你內心深處的核心，它會透過純粹的直覺、智慧與無可挑剔的邏輯來指引你。一旦有人開始傾聽它並跟隨它的引導，便達到了開悟的最高境界。或許有朝一日，你也能聽見這道聲音。」")
                utility_set_party_quest_prop8_1041(20)
            else
                add_dialogue("「唯有現任或潛在的友誼會成員，才有資格知曉『那道聲音』的奧秘。等你參加友誼會的測驗時，我會告訴你更多。」")
                add_answer("測驗")
            end
            remove_answer("聲音")
        elseif answer == "測驗" then
            add_dialogue("「喔，你準備好要加入友誼會了嗎？」")
            if ask_yes_no() then
                utility_ship_0845()
            else
                add_dialogue("「在你準備好加入之前，我無法再告訴你更多關於測驗的事。」")
                add_answer("入隊")
            end
            remove_answer("測驗")
        elseif answer == "冥想靜修院" then
            add_dialogue("「那是一處遠離日常生活壓力與紛擾的靜修之地，友誼會的新進成員可以前往那裡研習友誼會的哲理。它位於 Serpent's Hold 東方的一座島嶼上。」")
            remove_answer("冥想靜修院")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「後會有期，聖者。」")
end