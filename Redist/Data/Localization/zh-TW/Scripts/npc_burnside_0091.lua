--- Best guess: Manages Burnside's dialogue, the Mayor of Minoc, discussing the town's commerce, Fellowship membership, Owen's flawed monument plans, and local murders, with flag-based progression and a secret about his skepticism toward The Fellowship.
function npc_burnside_0091(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(91)
        end
        add_dialogue("「幸會，聖者朋友。真是幸會。」")
        return
    end

    start_conversation()
    switch_talk_to(91)
    var_0000 = get_schedule_type(get_npc_name(91))
    var_0001 = get_schedule_time() -- part of the day (0-7)
    if var_0001 == 7 and var_0000 ~= 16 then
        var_0002 = utility_distance_under_20_1020(81, 91)
        if var_0002 then
            add_dialogue("友誼會的集會正在進行中，Burnside 此時無暇與你交談。")
            return
        end
        add_dialogue("「我現在沒空說話！我去友誼會的集會要遲到了！」")
        return
    end
    var_0003 = get_lord_or_lady()
    var_0004 = is_player_wearing_fellowship_medallion()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(253) then
        add_answer("設計圖")
    end
    if not get_flag(278) then
        add_dialogue("你看見一位年邁的男子，正竭力維持著威嚴端莊的儀態。")
        add_dialogue("他一見到你，雙眼頓時睜大。")
        add_dialogue("「我早聽聞你又回到了不列顛尼亞遊歷，但直到親眼所見我才敢相信！歡迎你，聖者！」")
        set_flag(278, true)
    else
        add_dialogue("「啊，聖者。真高興再次見到你。」Burnside 說道。")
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
            add_dialogue("「在下名叫 Burnside。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            if get_flag(287) then
                add_dialogue("「我是 Minoc 的鎮長，在任至今已有二十餘載了。」")
                add_answer("Minoc")
            else
                add_dialogue("「我懇求你， " .. var_0003 .. "，務必對在 William 的鋸木廠裡被發現遭人殺害的那兩位可憐亡魂表達敬意。」")
                set_flag(287, true)
                add_answer("謀殺案")
            end
        elseif answer == "Minoc" then
            add_dialogue("「撇開這樁謀殺案不談，我們是一座以商業為本的城鎮。黃金驅動著這座城鎮的運轉。財源通往何處，Minoc 便走向何方。就拿這座紀念碑的事情為例吧。」")
            remove_answer("Minoc")
            add_answer({"紀念碑", "謀殺案"})
        elseif answer == "謀殺案" then
            add_dialogue("「由於 Frederico 與 Tania 嚴格說來並非 Minoc 的居民，我身為鎮長所能做的，除了增派城鎮守衛之外實在有限。這起調查多少超出了我的管轄範圍。看來兇手——無論是一人還是多人——都是外地來的，恐怕早已遠走高飛了。謝天謝地。」")
            remove_answer("謀殺案")
        elseif answer == "紀念碑" then
            if not get_flag(247) then
                add_dialogue("「我相信你一定聽說過要為造船匠 Owen 修建紀念碑的計畫了。這筆費用是他自己出的。我向來反對這種在公開場合炫耀虛榮的舉動，但友誼會對此卻十分贊成。」")
                add_answer({"友誼會", "虛榮"})
            else
                add_dialogue("「當初我若是任由那座紀念碑建起來，這座城鎮可就毀了，所以我當然立刻下令禁止。」")
            end
            remove_answer("紀念碑")
        elseif answer == "虛榮" then
            add_dialogue("「不過在這樁特例之中，它能為本鎮帶來無可估量的益處。這能提升我們的聲望，全不列顛尼亞的人都會為了揭幕儀式慕名而來。」")
            remove_answer("虛榮")
            add_answer("揭幕儀式")
        elseif answer == "揭幕儀式" then
            add_dialogue("「哎呀，就連不列顛王本人都將親自蒞臨！能獲得單獨晉見的機會，可真是千載難逢啊。」")
            remove_answer("揭幕儀式")
        elseif answer == "友誼會" then
            if var_0004 then
                add_dialogue("「啊，我見你佩戴著友誼會的徽章呢。我的這枚，是幾年前友誼會分部剛在此地成立時由 Elynor 送給我的。」")
            else
                add_dialogue("「沒錯，我戴著 Elynor 贈予我的友誼會徽章。別擔心，我不會硬拉你入會的！」他對自己開的小玩笑緊張地笑了笑。")
            end
            remove_answer("友誼會")
            add_answer("Elynor")
        elseif answer == "Elynor" then
            if var_0004 then
                add_dialogue("「Elynor 告訴我，友誼會將來會在此地大行善舉。我很榮幸能成為貴會的一員，雖說我得承認，對於你們……呃，我們的教義哲學，我其實所知甚少。」")
                add_answer("會員")
            else
                add_dialogue("「Elynor 說友誼會能為 Minoc 帶來大筆財富，這對貿易發展再好不過了。我絕不會讓自己的個人好惡妨礙本鎮的福祉。」")
                add_answer("個人好惡")
            end
            remove_answer("Elynor")
        elseif answer == "會員" then
            add_dialogue("「友誼會分部剛在 Minoc 開設時，他們便授予了我榮譽會員的身分。平時的例行集會我並不會參加。希望你不會對我感到失望吧？」")
            var_0005 = ask_yes_no()
            if var_0005 then
                add_dialogue("「抱歉，聖者。我會努力做好本分，成為友誼會更有價值的成員。懇求你，千萬別向 Elynor 提起這件事。」")
            else
                add_dialogue("「謝天謝地！我佩戴這枚徽章主要只是出於禮儀場合的需要，我猜你也是如此吧。不管我們個人感受如何，咱們都看得出來，在當前局勢下支持友誼會是最明智的政治抉擇。」")
                add_answer("個人好惡")
            end
            remove_answer("會員")
        elseif answer == "個人好惡" then
            add_dialogue("「聖者，我可以告訴你一個秘密嗎？」")
            var_0005 = ask_yes_no()
            if var_0005 then
                add_dialogue("「聖者，我必須向你坦白，我覺得友誼會所宣揚的那套哲學充其量也令人生疑，而它的成員似乎主要是由一群蠢蛋與情感脆弱之輩組成的。」")
            else
                add_dialogue("「哼！那麼，還請把在下方才思慮不周的言詞忘了吧！」")
            end
            remove_answer("個人好惡")
        elseif answer == "設計圖" then
            add_dialogue("你向鎮長展示了 Owen 繪製的設計圖，並特地仔細指出了 Julia 所發現的缺陷。鎮長見狀大驚失色。~~「這太糟糕了！絕不能讓任何人看見這東西！要是傳出去說是我們鎮上的造船匠害死了那些人，不僅會毀了 Owen，還會對我們城鎮造成無法彌補的損害！」")
            remove_answer("設計圖")
            add_answer({"死傷", "損害"})
        elseif answer == "損害" then
            add_dialogue("「可是幾乎沒人懷疑那些死傷與 Owen 的造船手藝有關啊！我們大可以把設計圖銷毀，真相就永遠不會洩漏出去！這樣就能免去城鎮蒙羞，甚至免於毀滅！」")
            remove_answer("損害")
        elseif answer == "死傷" then
            add_dialogue("「話又說回來，Owen 造的船還會繼續沉沒。要是 Minoc 因為製造『死亡之船』而惡名昭彰，對本鎮的傷害豈不是更大？一座竟為無能之輩立起紀念碑的城鎮……」")
            remove_answer({"損害", "死傷"})
            add_answer("雕像")
        elseif answer == "雕像" then
            add_dialogue("「這件事沒有第二條路可走。必須阻止這座雕像落成。我在此正式取消修建雕像的計畫。」")
            add_dialogue("「哦，還有……呃，聖者……能不能勞駕你替我去把這個壞消息轉告 Owen 呢？我這會兒手頭正忙呢。再說，我想由你親自向他開口，他應該比較能接受。」")
            set_flag(247, true)
            remove_answer("雕像")
        elseif answer == "告辭" then
            break
        end
    end
    return
end