--- Best guess: Handles dialogue with Gladstone, a glassblower and sculptor in Minoc's Artist's Guild, discussing the Guild's struggles, Owen's monument, the Fellowship, and the murders of Frederico and Tania.
function npc_gladstone_0085(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 1 then
        switch_talk_to(85)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        if not get_flag(272) then
            add_dialogue("你看見一位相貌堂堂的工匠，眼神銳利而專注。")
            set_flag(272, true)
        else
            add_dialogue("Gladstone 與你握手，你能感覺到他掌心仍沾著一絲雕塑黏土。儘管他與你素昧平生，卻待你如老友一般。")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「我名叫 Gladstone， " .. var_0000 .. "。隨時為你效勞。」")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                if get_flag(287) then
                    add_dialogue("「我是名吹製玻璃師兼雕塑家。我主要製作瓶罐和碗皿，不過這輩子我也曾用玻璃打造過各式各樣的雕像。」")
                    add_answer({"Minoc", "藝術家公會", "玻璃"})
                else
                    add_dialogue("這名男子雙眼打量了你片刻。「你還不知道發生了什麼事嗎？我們當地的鋸木工 William 在他的鋸木廠裡發現有兩名吉普賽人遭人殺害了。」")
                    set_flag(287, true)
                    add_answer("謀殺案")
                end
            elseif var_0002 == "Minoc" then
                add_dialogue("「Minoc 這裡的商業相當活絡，原本足以維持藝術家公會的財務收支。但近幾週來，我開始擔心我們恐怕撐不了多久了。不像友誼會或 Owen 的紀念碑，我們沒什麼政治勢力。如今其他事件又讓我們的困境顯得微不足道。」")
                remove_answer("Minoc")
                add_answer({"事件", "勢力", "紀念碑", "友誼會"})
            elseif var_0002 == "勢力" then
                add_dialogue("「藝術家公會遭到不列顛尼亞稅務委員會無情地課徵重稅。哪怕在景氣最好的一年，我們也只能勉強維持收支平衡。看來我們似乎無足輕重，連個公平競爭的機會都得不到。」")
                remove_answer("勢力")
            elseif var_0002 == "事件" then
                add_dialogue("「你總該聽說過 Frederico 與 Tania 的謀殺案吧？！」")
                remove_answer("事件")
                add_answer("謀殺案")
            elseif var_0002 == "藝術家公會" then
                add_dialogue("「藝術家公會是由一群當地工匠組成的。我們在 Minoc 販售各自的作品。雖然公會成員一律平等，但我暫時擔任公會會長。」")
                remove_answer("藝術家公會")
            elseif var_0002 == "謀殺案" then
                add_dialogue("「想到如此惡劣的罪行竟能公然在我們這座美麗的城鎮發生，真令我不寒而慄。你正在調查這件案子嗎？祝你順利追查出真凶。我跟 Frederico 與 Tania 並不算熟識，不過我曾見過他們的兒子 Sasha 一面。」")
                add_answer("Sasha")
                remove_answer("謀殺案")
            elseif var_0002 == "Sasha" then
                add_dialogue("「他曾與 Seara 結為好友，並在我們那裡借宿過一晚。他看起來是個不錯的年輕人，只可惜誤入歧途。」")
                remove_answer("Sasha")
            elseif var_0002 == "友誼會" then
                add_dialogue("「我們和那些人處得不太融洽。自從藝術家公會全體成員都拒絕了 Elynor 的入會邀請後，我想我們就已經私下被友誼會列為敵人了。他們討厭我們，因為他們認定我們對『合一』心懷排斥。」")
                if var_0001 then
                    add_dialogue("「你把我們視為敵人嗎？」")
                    var_0002 = select_option()
                    if var_0002 then
                        add_dialogue("「那就從我眼前消失！我不想跟你說話！」")
                        abort()
                    else
                        add_dialogue("「那我姑且先相信你。但你得明白，為了保護公會，我會不惜採取一切必要行動。」")
                    end
                end
                remove_answer("友誼會")
            elseif var_0002 == "紀念碑" then
                if not get_flag(247) then
                    add_dialogue("「造船匠 Owen 正委託在鎮中心為他自己立一座雕像。藝術家公會自然決定不參與這場鬧劇。但光是這座雕像的消息傳開，各地訂單便從整個不列顛尼亞湧入。商人們都想請這位『名聞遐邇』的 Minoc 造船大師 Owen 為他們造船。」")
                    add_answer("雕像")
                else
                    add_dialogue("「啊，對了，這倒是提醒了我！恐怕我不能多聊了。畢竟鎮中心那塊空蕩蕩的石臺上現在還什麼都沒有，鎮長已委託我們創作一件作品來填補那片空缺。其他的我暫且不透露，只管保證那將會非常精彩。雖然還得花上好一段時間才能完工，但一旦落成，希望你那時能再回到 Minoc 看看。但願屆時已是更好的光景。就此告別吧。」")
                    abort()
                end
                remove_answer("紀念碑")
            elseif var_0002 == "雕像" then
                add_dialogue("「我們原本以為只要抵制那座雕像，它就建不起來，只怕是嚴重錯估情勢了。關於雕像的種種傳聞，似乎已經把 Owen 捧成了這一帶某種荒唐的傳奇人物，而那該死的雕像甚至都還沒動工呢！但恐怕這還不是最糟的情況。」")
                remove_answer("雕像")
                add_answer("最糟的情況")
            elseif var_0002 == "最糟的情況" then
                add_dialogue("「一旦雕像落成，造船訂單勢必會更進一步暴增！不出多久，當地的所有商業都會受其波及。Owen 將會採購更多本地資源，進而推高物價，特別是鋸木廠的木料價格，這必定會把藝術家公會逼上破產一途。」")
                remove_answer("最糟的情況")
            elseif var_0002 == "玻璃" then
                add_dialogue("「很遺憾，我目前沒有任何可供出售的作品。就像其他藝術家一樣，我手頭積壓的訂單在短期內都會讓我忙得不可開交。不過公會大廳裡展示著幾件我最引以為傲的作品，若你有興趣，不妨前去欣賞一番。」")
                remove_answer("玻璃")
            elseif var_0002 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你旅途順遂，我的朋友。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(85) --- Guess: Triggers a game event
    end
end