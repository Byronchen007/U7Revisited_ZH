--- Best guess: Manages Raymundo's dialogue, handling Royal Theatre operations, auditions for the Avatar role, and sponsorship requests, with flag-based progression.
function npc_raymundo_0027(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid ~= 1 then
        if eventid == 0 then
            var_0000 = get_schedule_time() -- part of the day (0-7)
            var_0001 = get_schedule_type(get_npc_name(27))
            var_0008 = random2(4, 1)
            if var_0001 == 7 then
                if var_0008 == 1 then
                    var_0009 = "「大聲點！我聽不見你的聲音！」"
                elseif var_0008 == 2 then
                    var_0009 = "「請往舞台右側移動。」"
                elseif var_0008 == 3 then
                    var_0009 = "「那一幕重來一遍。」"
                elseif var_0008 == 4 then
                    var_0009 = "「請從頭開始。」"
                end
                bark(-27, var_0009)
            else
                utility_npc_random_bark_1070(27)
            end
        end
        add_dialogue("「要走了？抱歉，我不給人簽名的。」")
        return
    end

    start_conversation()
    switch_talk_to(27)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_schedule_type(get_npc_name(27))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(104) then
        add_answer("試鏡")
    end
    if get_flag(105) then
        add_answer({"Max", "Miranda"})
    end
    if not get_flag(156) then
        add_dialogue("你簡直能看見創意正從這傢伙身上源源不絕地湧出。他饒富興致地打量著你。")
        set_flag(156, true)
    else
        add_dialogue("「有事快說！」Raymundo 不耐煩地喝道。「你想幹嘛？我正忙著呢！」")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我就是 Raymundo。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「哎呀，我可是名揚四海呢！難道你沒聽過我的大名嗎？」")
            var_0002 = ask_yes_no()
            if not var_0002 then
                add_dialogue("「我就說吧！")
            else
                add_dialogue("「——真的嗎——！？真令我意外！不過算了……")
            end
            add_dialogue("「我是 Britain 這座皇家劇院的總監，同時也是駐團劇作家。偶爾我也會譜譜曲子。有時我會親自登台演出，不過自己執導又自己演戲可不是什麼明智之舉。")
            if var_0001 == 7 then
                add_dialogue("「我們目前正在排演一齣新戲。」")
            else
                add_dialogue("「白天時來劇院看看我們新戲的排練吧。」")
            end
            add_answer({"戲劇", "皇家劇院"})
        elseif answer == "戲劇" then
            add_dialogue("「是我隨手寫的小品，劇名為『聖者的試煉』，講述的是一位不列顛尼亞史上的傳奇人物。」這位藝術家上下打量了你一番。")
            add_dialogue("「嗯……你身上確實有種獨特的氣質……你曾在舞台上演出過嗎？」")
            var_0003 = ask_yes_no()
            if var_0003 then
                add_dialogue("「我就知道！")
            else
                add_dialogue("「唔，這倒無妨。我相信你很快就能適應的。")
            end
            add_dialogue("「正式的試鏡已經結束，這齣戲的角色也都定案了。不過，我們需要一位『聖者』角色的替補演員。你想來試鏡嗎？」")
            var_0004 = ask_yes_no()
            if var_0004 then
                add_dialogue("「太好了！你得先去一趟 Gaye 服飾店，買一套聖者戲服。等我看到你穿戴上『像樣』的行頭，就能替你試鏡。快去辦吧，動作麻利點，我可是個大忙人。」")
                set_flag(103, true)
                return
            else
                add_dialogue("「不想？你難道從未夢想過登上舞台？看見自己的名字在火把照耀下閃閃發光？抹上油彩、戴上假髮？在如雷的掌聲中謝幕？哼，那便請回吧，我可沒時間跟閒雜人等閒聊。」")
                return
            end
        elseif answer == "皇家劇院" then
            add_dialogue("「真是個絕佳的場地，你不覺得嗎？這座劇院去年才剛落成啟用，全賴我們這座偉大城市裡幾位富豪市民的贊助。」")
            remove_answer("皇家劇院")
            add_answer({"市民", "贊助"})
        elseif answer == "贊助" then
            add_dialogue("「劇院主體建築的興建費用是由皇家造幣廠出資的，但劇團的營運全仰賴像你這樣的熱心人士支持。不知你是否願意略盡綿薄之力，比如說，捐贈十枚金幣給我們劇團呢？」")
            var_0005 = ask_yes_no()
            if var_0005 then
                var_0006 = remove_party_items(10, 644, -359, -359)
                if var_0006 then
                    add_dialogue("「多謝閣下。你展現了自己身為真正藝術贊助者的高雅風範與人文素養。」")
                else
                    add_dialogue("「你那毫無說服力的演技露餡啦！你根本就沒有十枚金幣！」")
                end
            else
                add_dialogue("「給人一條麵包，僅能飽其一日；給人一齣好戲，或許能滋養其靈魂一生！只要你觀賞過我們的一場演出，我保證你一定會回心轉意。」")
            end
            remove_answer("贊助")
        elseif answer == "試鏡" then
            if var_0001 == 7 then
                var_0007 = utility_party_has_items_1073(359, 359, 838, 1, -356)
                if var_0007 then
                    add_dialogue("「看來你已經準備好了？很好，請站到舞台中央去吧，好嗎？」")
                    npc_raymundo_audition_0977()
                else
                    add_dialogue("「你的戲服呢？沒穿戲服可不能參加試鏡！」")
                    return
                end
            else
                add_dialogue("「請在排練時間再來劇院吧，好嗎？」")
                return
            end
        elseif answer == "Miranda" then
            add_dialogue("Raymundo 深吸一口氣，露出了微笑。")
            add_dialogue("「啊，多麼迷人的女子。可惜她對政治的興趣遠勝過舞台。不過我必須說，我們倆相處得可融洽了！」")
            remove_answer("Miranda")
        elseif answer == "Max" then
            add_dialogue("「這孩子真是個活寶，不是嗎？」Raymundo 的臉上洋溢著驕傲的神采。")
            add_dialogue("「我敢說他完全遺傳了他老爹的風範。他將來肯定會是個偉大的演員，或是作家，或是導演，再不然就是製作人。」")
            remove_answer("Max")
        elseif answer == "市民" then
            add_dialogue("「這個嘛，我實在不便透露贊助者的大名。不過他們當中大多數人都屬於友誼會。」")
            remove_answer("市民")
            add_answer({"友誼會", "贊助者"})
        elseif answer == "贊助者" then
            add_dialogue("「這些都是出錢支持我們劇院的人士。他們來自各行各業，除了對高雅戲劇的熱愛之外，彼此幾乎沒有什麼共通點。」")
            remove_answer("贊助者")
        elseif answer == "友誼會" then
            add_dialogue("「以非藝術界人士而言，他們對劇院的資助可謂慷慨解囊。在我看來，他們都是『頂好』的人！」他高興地搓了搓手。")
            add_dialogue("「不過，我本人並不是會員就是了。」")
            remove_answer("友誼會")
        elseif answer == "告辭" then
            break
        end
    end
    return
end