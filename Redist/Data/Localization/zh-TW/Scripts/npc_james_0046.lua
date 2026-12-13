--- Best guess: Manages James's dialogue, discussing his role as innkeeper at the Wayfarer's Inn, his marital issues with Cynthia, and his pirate aspirations, with flag-based room transactions and a loop for party members.
function npc_james_0046(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(46)
        end
        add_dialogue("「噢，你等一下肯定又會回來找我要別的東西！我用腳趾頭想也知道！」")
        return
    end

    start_conversation()
    switch_talk_to(46)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_schedule_type(get_npc_name(46))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(146) then
        add_answer("Cynthia 曾說")
    end
    if not get_flag(175) then
        add_dialogue("你看到一位面露苦瓜臉的旅店老闆，他望著你的眼神彷彿他所有的煩惱都是你害的一樣。")
        set_flag(175, true)
    else
        add_dialogue("「現在我又得替你效什麼勞了， " .. var_0000 .. "？」James 問道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我的名字是 James。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是這家旅店的東家。」")
            add_answer({"旅店", "東家"})
        elseif answer == "東家" then
            add_dialogue("「那不過是櫃檯夥計的好聽說法罷了。你或許覺得這是份輕鬆差事，但我敢向你保證，才不是這麼回事。」")
            remove_answer("東家")
            add_answer({"不輕鬆", "櫃檯夥計"})
        elseif answer == "旅店" then
            add_dialogue("「這地方叫做旅人客棧，在 Britain 有著相當悠久且深厚的歷史。如果你的祖父母曾進城來過，多半也是下榻在這裡。」")
            remove_answer("旅店")
        elseif answer == "櫃檯夥計" then
            add_dialogue("「當然，當個櫃檯夥計還不是我全部的工作。我還得一整天聽客人抱怨他們的煩惱，好像我有義務替他們解決似的！」")
            remove_answer("櫃檯夥計")
            add_answer({"解決", "聆聽"})
        elseif answer == "聆聽" then
            add_dialogue("「沒錯， " .. var_0000 .. "。所以如果你也有什麼煩惱，請高抬貴手別說給我聽。對了，我剛才說到哪兒了？」")
            remove_answer("聆聽")
        elseif answer == "解決" then
            add_dialogue("「也許替人排憂解難對其他旅店老闆來說是件輕而易舉的事，但我不僅不擅長此道，連我自己都還有一堆煩惱呢。」")
            remove_answer("解決")
            add_answer("煩惱")
        elseif answer == "煩惱" then
            add_dialogue("「我不喜歡這份工作！我從來沒想過要當旅店老闆，當初只是為了在父親過世後保住這間店罷了。現在我娶了 Cynthia，更是被綁得比以前還死！」")
            remove_answer("煩惱")
            add_answer({"Cynthia", "旅店老闆"})
        elseif answer == "旅店老闆" then
            add_dialogue("「比起當什麼旅店老闆，我一直私心想當一名海盜！不出海航行的時候，我就住在 Buccaneer's Den。」")
            remove_answer("旅店老闆")
            add_answer({"Buccaneer's Den", "海盜"})
        elseif answer == "Buccaneer's Den" then
            add_dialogue("「據我所知，那兒有一座絕佳的博弈館，還有豪華氣派的浴場。至少我是聽賣炸魚薯條的 Gordon 這麼說的。」")
            remove_answer("Buccaneer's Den")
        elseif answer == "Cynthia" then
            add_dialogue("「別誤會我的話， " .. var_0000 .. "。我是全心全意愛著 Cynthia 的。但有時候我覺得自己實在太年輕就結婚了。更何況，我知道自己沒辦法成為她的好丈夫。」")
            remove_answer("Cynthia")
            add_answer("好丈夫")
        elseif answer == "海盜" then
            add_dialogue("「你肯定也清楚，幾乎不會有人跑去向海盜傾訴煩惱。要是我當了海盜，我還可以把這條瘸腿換成一根木腿呢！」")
            remove_answer("海盜")
        elseif answer == "好丈夫" then
            add_dialogue("「Cynthia 整天在鑄幣廠裡數著大把大把的鈔票，靠著我當旅店老闆賺的這點微薄收入，我怎麼可能讓她幸福呢？我知道自己辦不到。」")
            remove_answer("好丈夫")
            add_answer({"鑄幣廠", "幸福"})
        elseif answer == "鑄幣廠" then
            add_dialogue("「我太了解人心了，我的好朋友。在見識過那樣鉅額的財富之後，她遲早會開始貪圖錢財。既然我給不起，她就會離開我，把芳心許配給某個有錢人——或許是個富商或貴族。一想到這件事就讓我怒火中燒。」")
            remove_answer("鑄幣廠")
        elseif answer == "不輕鬆" then
            add_dialogue("「當旅店老闆得整天忙得團團轉。無論誰需要什麼，全都得由你去替他們張羅打點！」")
            remove_answer("不輕鬆")
            add_answer({"房間", "團團轉"})
        elseif answer == "團團轉" then
            add_dialogue("「我就是整天跑來跑去忙得團團轉，才搞得落下一隻瘸腳。」")
            remove_answer("團團轉")
        elseif answer == "幸福" then
            add_dialogue("「我已經感覺得出她對我們的婚姻感到憂慮了。我知道我們之間出了問題。」")
            remove_answer("幸福")
        elseif answer == "房間" then
            if var_0002 == 7 then
                add_dialogue("「噢，我猜你現在是想訂房間了吧！瞧，這正是我說的意思！每人每晚十枚金幣。你想要一間房，對吧？」")
                if ask_yes_no() then
                    var_0003 = get_party_members()
                    var_0004 = 0
                    for i = 1, #var_0003 do
                        var_0004 = var_0004 + 1
                    end
                    var_0008 = var_0004 * 10
                    var_0009 = get_party_gold()
                    if var_0009 >= var_0008 then
                        var_000A = add_party_items(true, 359, 255, 641, 1)
                        if not var_000A then
                            add_dialogue("「你身上攜帶的物品太重了，拿不動房間鑰匙！」")
                        else
                            add_dialogue("「這是你的房間鑰匙。只有在你離開旅店之前才有效。」")
                            var_000B = remove_party_items(var_0008, 644, -359, -359)
                        end
                    else
                        add_dialogue("「你身上的金幣不夠在這裡訂房。現在我猜你大概又要跟我訴苦，說自己怎麼會落魄成這副德性了。哼，我才不聽呢！」")
                    end
                else
                    add_dialogue("James 擦了擦額頭上的汗水。「呼！真是好險！」")
                end
            else
                add_dialogue("「拜託， " .. var_0000 .. "。請留給我一點獨處的時間吧！我現在沒在打理旅店的生意，也希望能保持這樣。住店的事請在營業時間再來。」")
            end
            remove_answer("房間")
        elseif answer == "Cynthia 曾說" then
            add_dialogue("你把 Cynthia 託你轉告他的話複述了一遍。他的臉上隨即綻開了笑容。「哎呀，誰真的想當海盜啊？那種日子我才討厭呢！」說完他便轉身繼續擦拭吧檯，但你注意到他嘴角的那抹微笑依然沒有散去。")
            remove_answer("Cynthia")
        elseif answer == "告辭" then
            break
        end
    end
    return
end