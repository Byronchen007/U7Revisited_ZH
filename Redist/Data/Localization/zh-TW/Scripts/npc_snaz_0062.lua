--- Best guess: Manages Snaz's dialogue, a beggar who tells jokes for gold coins, covering topics like The Fellowship, Lord British, and Weston, with flag-based progression and inventory checks for payments.
function npc_snaz_0062(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012

    if eventid ~= 1 then
        if eventid == 0 then
            var_000F = get_schedule_time() -- part of the day (0-7)
            var_0010 = get_schedule_type(get_npc_name(62))
            var_0011 = random2(4, 1)
            if var_0010 == 12 then
                if var_0011 == 1 then
                    var_0012 = "「行行好，施捨點零錢吧？」"
                elseif var_0011 == 2 then
                    var_0012 = "「身上有零錢可以賞給我嗎？」"
                elseif var_0011 == 3 then
                    var_0012 = "「賣笑話囉！」"
                elseif var_0011 == 4 then
                    var_0012 = "「歡迎打賞！」"
                end
                bark(62, var_0012)
            else
                utility_npc_random_bark_1070(62)
            end
        end
        add_dialogue("「我真心希望能博你一笑。」")
        return
    end

    start_conversation()
    switch_talk_to(62)
    var_0000 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(191) then
        add_dialogue("你看見一個邋遢的乞丐，對你咧嘴露齒一笑，彷彿你是他這輩子最好的朋友似的。")
        set_flag(191, true)
    else
        add_dialogue("「又見面了， " .. var_0000 .. "，」Snaz 說道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫作 Snaz。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我沒有工作，因為我是個乞丐。只要給一枚金幣，我就說個笑話給你聽。」")
            add_answer({"說個笑話", "乞丐"})
        elseif answer == "乞丐" then
            add_verses("「我還只是個小男孩的時候就成了孤兒，無家可歸又身無分文。那是老天爺跟我開的玩笑。這笑話挺好笑的吧？~~不過這一個嘛，我就不收你金幣啦。」")
            remove_answer("乞丐")
        elseif answer == "說個笑話" then
            add_dialogue("「你想聽一個嗎？」")
            var_0001 = ask_yes_no()
            if var_0001 then
                var_0002 = remove_party_items(1, 644, -359, -359)
                if var_0002 then
                    add_dialogue("「好嘞，聽好囉……」")
                    add_answer("友誼會笑話")
                else
                    add_dialogue("「如果你想聽笑話，就得先付錢給我， " .. var_0000 .. "。等你荷包滿滿的時候再回來吧。你越有錢，我的笑話就越好笑！」")
                end
            else
                add_dialogue("「行行好，發發慈悲吧！我家裡還有一個妻子和六個嗷嗷待哺的孩子要養呢。」他感受到你盯著他的目光。「喔，好吧。那你信不信我養了一隻貓，而且牠剛生了一窩小貓？」")
            end
            remove_answer("說個笑話")
        elseif answer == "友誼會笑話" then
            add_verses("「前幾天我和一個友誼會成員討論哲學，他問我：『依你之見，什麼才是愚蠢的頂點？』~~於是我回答：『這我可不知道，你有多高啊？』~~不，說真的，我平常愛拿友誼會開玩笑，但這句我可是真心誠意的……」")
            remove_answer("友誼會笑話")
            add_answer({"不列顛王笑話", "友誼會"})
        elseif answer == "友誼會" then
            add_verses("「這就是我最喜歡友誼會的地方。他們總是很開得起玩笑！~~而且據我聽說，他們自己也很會開有趣的玩笑呢！就像他們在 Trinsic 開的那場玩笑一樣！」")
            remove_answer("友誼會")
        elseif answer == "不列顛王笑話" then
            add_dialogue("「再給我一枚金幣，我就再說一個。你想聽嗎？」")
            var_0003 = ask_yes_no()
            if not var_0003 then
                add_dialogue("「看來我已經試探出你幽默感的極限了。」")
                remove_answer("不列顛王笑話")
            else
                var_0004 = remove_party_items(1, 644, -359, -359)
                if var_0004 then
                    add_verses("「前幾天我在不列顛王的城堡時，注意到那裡有三座大泳池。於是我問他為什麼要有三座泳池。~~他指著第一座說，第一座是用來在冷水裡游泳的。~~第二座則是給朋友們在溫水裡游泳的。~~我發現第三座池子是空的，便問他是為什麼。~~他說那是給不會游泳的人用的！」")
                    remove_answer("不列顛王笑話")
                    add_answer({"Weston 笑話", "不列顛王"})
                else
                    add_dialogue("「你比我還要窮酸呢！現在要是再多說幾個笑話給你聽，你該不會要搶我的飯碗吧！」")
                    remove_answer("不列顛王笑話")
                end
            end
        elseif answer == "不列顛王" then
            add_verses("「可憐的不列顛王！面對威脅整個王國的巨大危機時，他是個極為精明能幹的統治者。~~但當有成千上萬件雞毛蒜皮的小事，全都在間接危害他子民的福祉時，又會怎麼樣呢？~~這就是留給你去參透的謎題囉！」")
            remove_answer("不列顛王")
        elseif answer == "Weston 笑話" then
            add_dialogue("「再給我一枚金幣，我就再說一個。你想聽嗎？」")
            var_0005 = ask_yes_no()
            if not var_0005 then
                add_dialogue("「好吧。要是你連前面兩個都沒聽懂，那我現在也沒什麼理由繼續說下去了。」")
                remove_answer("Weston 笑話")
            else
                var_0006 = remove_party_items(1, 644, -359, -359)
                if var_0006 then
                    add_verses("「有個叫 Weston 的男人滿臉愁容地來找我。~~他告訴我，他想去皇家果園偷幾顆蘋果，但如果真偷了，隔天早上肯定會感到良心不安。~~於是我給了他這個建議——那就睡到中午再起床吧！」")
                    remove_answer("Weston 笑話")
                    add_answer({"法師笑話", "Weston"})
                else
                    add_dialogue("「你的口袋空空如也呀， " .. var_0000 .. "。或許現在該收起笑容，開始發愁囉！」")
                    remove_answer("Weston 笑話")
                end
            end
        elseif answer == "Weston" then
            add_verses("「Weston 如今正被關在城堡地牢裡，想來這輩子都要爛在裡頭囉。嘿嘿嘿！~~我再怎麼想破頭，也編不出比這更好笑的段子了！」")
            remove_answer("Weston")
        elseif answer == "法師笑話" then
            add_dialogue("「再給我一枚金幣，我就再說一個。你想聽嗎？」")
            var_0007 = ask_yes_no()
            if not var_0007 then
                add_dialogue("「你很明智。你確實該省下金幣去請個治療師，治好你笑到岔氣的側腹。」")
                remove_answer("法師笑話")
            else
                var_0008 = remove_party_items(1, 644, -359, -359)
                if var_0008 then
                    add_verses("「有次我在路上趕路時，遇見了一名法師。~~他看起來像是好幾天沒吃東西了，嘴裡抱怨著肚子痛得要命。~~於是我告訴他，那是因為他肚子裡空空如也，只要塞點東西進去就會好多了。~~後來他又向我抱怨頭疼。我便說，他的頭疼跟肚子痛是同一個毛病引起的。~~會那麼痛肯定是因為身為法師的他，腦袋裡早就不剩半點東西了！」")
                    remove_answer("法師笑話")
                    add_answer({"Sullivan 笑話", "法師們"})
                else
                    add_dialogue("「現在換你拿我開玩笑了。你根本身無分文嘛！」")
                    remove_answer("法師笑話")
                end
            end
        elseif answer == "法師們" then
            add_dialogue("「所有的法師都變得瘋瘋癲癲的了！在這樣一個滑稽得要命的世界裡，還能有什麼更恰當的反應呢？！」")
            remove_answer("法師們")
        elseif answer == "Sullivan 笑話" then
            add_dialogue("「你真是位勇敢的聖者！還想再聽一個嗎？」")
            var_0009 = ask_yes_no()
            if not var_0009 then
                add_dialogue("「啊哈！原來不像我想像中那麼勇敢嘛！」")
                remove_answer("第五個笑話")
            else
                var_000A = remove_party_items(1, 644, -359, -359)
                if var_000A then
                    add_verses("「你可知道那位惡名昭彰的詭術師 Sullivan 最近當了父親嗎？~~千真萬確！聽說那嬰兒長著父親的眼睛和母親的鼻子，結果他們硬是逼著嬰兒還了回去。」")
                    remove_answer("Sullivan 笑話")
                    add_answer({"金幣笑話", "Sullivan"})
                else
                    add_dialogue("「你嘴上也許在笑，但你的錢袋肯定笑不出來，因為它空空如也。」")
                end
            end
        elseif answer == "Sullivan" then
            add_verses("「沒錯，我認識那個外號叫詭術師 Sullivan 的傢伙！事實上，你還真讓我想起了他！~~還是說，他讓我想起了你呢？~~他實在太狡猾了，光只是談起他，就讓我把自己都給繞糊塗了！嘿嘻哈！」")
            remove_answer("Sullivan")
        elseif answer == "金幣笑話" then
            add_dialogue("「到目前為止我可讓你樂開懷了吧！想再聽一個嗎？這是個關於金幣的笑話！」")
            var_000B = ask_yes_no()
            if var_000B then
                var_000C = remove_party_items(1, 644, -359, -359)
                if var_000C then
                    play_sound_effect(23)
                    add_dialogue("「非常感謝你！那麼，後會有期囉！」")
                    add_dialogue("「你聽懂了嗎？哈！哈！哈！哈！如果沒聽懂，我很樂意再說一次。」")
                    add_dialogue("「你想再聽一次那個金幣笑話嗎？」")
                    var_000D = ask_yes_no()
                    if var_000D then
                        add_dialogue("「現在仔細聽好囉……」")
                        var_000E = remove_party_items(1, 644, -359, -359)
                        if var_000E then
                            goto gold_joke_repeat
                        else
                            add_dialogue("「喔，真是抱歉。我沒辦法再說一次那個笑話了，因為你已經沒錢啦。」")
                        end
                    else
                        add_dialogue("「我看你已經摸透這行賣藝的門道了， " .. var_0000 .. "。祝你有個美好的一天！」")
                        return
                    end
                else
                    add_dialogue("「我看得出你窮到連幽默感都買不起了！」")
                end
            else
                add_dialogue("「喔，你不想聽真是太可惜了！那可是至今最爆笑的一個，也是我個人最喜歡的段子呢！」")
            end
            remove_answer("金幣笑話")
        elseif answer == "告辭" then
            break
        end
    end

::gold_joke_repeat::
    play_sound_effect(23)
    add_dialogue("「非常感謝你！那麼，後會有期囉！」")
    add_dialogue("「你聽懂了嗎？哈！哈！哈！哈！如果沒聽懂，我很樂意再說一次。」")
    add_dialogue("「你想再聽一次那個金幣笑話嗎？」")
    var_000D = ask_yes_no()
    if var_000D then
        add_dialogue("「現在仔細聽好囉……」")
        var_000E = remove_party_items(1, 644, -359, -359)
        if var_000E then
            goto gold_joke_repeat
        else
            add_dialogue("「喔，真是抱歉。我沒辦法再說一次那個笑話了，因為你已經沒錢啦。」")
        end
    else
        add_dialogue("「我看你已經摸透這行賣藝的門道了， " .. var_0000 .. "。祝你有個美好的一天！」")
        return
    end
end