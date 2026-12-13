--- Best guess: Manages Brother Wayne's dialogue, a lost monk from Empath Abbey, discussing his disorientation, studies with Taylor, and Aimi's garden, with flag-based progression and nature-related topics.
function npc_brother_wayne_0109(eventid, objectref)
    local var_0000

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(109)
        end
        return
    end

    start_conversation()
    switch_talk_to(109)
    var_0000 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(714) then
        add_dialogue("你看到一名修士似乎漫無目的地四處徘徊。")
        set_flag(714, true)
    else
        add_dialogue("「你好， " .. var_0000 .. "。請問有什麼需要我效勞的嗎？」Wayne 問道。")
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
            add_dialogue("「你可以稱呼我為 Wayne 修士， " .. var_0000 .. ".\"")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我的工作嗎？嗯，我，呃，目前其實沒有什麼正職。」他低頭看著自己的雙腳。")
            remove_answer("職業")
            add_answer("目前")
        elseif answer == "目前" then
            add_dialogue("「是的，我……嗯，我迷路了， " .. var_0000 .. "。我來自這裡南邊的修道院……或是北邊……也許是西北邊。」他托著下巴抬頭望去。~~「東南邊嗎？」")
            remove_answer("目前")
            add_answer({"修道院", "迷路"})
        elseif answer == "迷路" then
            add_dialogue("「嗯……我敢肯定這只是暫時的。」他臉紅了起來。「我只是需要重新辨認一下方向罷了，僅此而已。」他毫無說服力地說道。")
            remove_answer("迷路")
        elseif answer == "修道院" then
            add_dialogue("「我是玫瑰兄弟會的修士。我和一位名叫 Taylor 的修道兄弟一同研習地理與自然。」")
            remove_answer("修道院")
            add_answer({"Taylor", "自然", "地理"})
        elseif answer == "地理" then
            add_dialogue("「這個嘛，」他聳了聳肩，「我想我當初應該多用點功才對。」他靦腆地笑了笑。")
            remove_answer("地理")
        elseif answer == "自然" then
            add_dialogue("「在不列顛尼亞有太多美麗的事物值得欣賞了。無論是動物還是植物，都能帶給觀察者莫大的驚喜。」")
            remove_answer("自然")
            add_answer({"植物", "動物"})
        elseif answer == "Taylor" then
            add_dialogue("「嗯，我其實已經有一段時間沒見到他了。我想他應該還在繼續他的研究吧。」")
            remove_answer("Taylor")
        elseif answer == "植物" then
            add_dialogue("「啊，是的， " .. var_0000 .. "，它們真是令人讚嘆的奇景。我強烈建議你隨時留意周遭的一切。否則， " .. var_0000 .. "，你將會錯過生命中許多美好的事物：花朵、樹木、鳥兒……還有地標！」")
            remove_answer("植物")
            add_answer({"鳥兒", "樹木", "花朵"})
        elseif answer == "樹木" then
            add_dialogue("「啊，那是我最不感興趣的課題。我覺得樹木遠不如鳥兒有趣。」")
            remove_answer("樹木")
        elseif answer == "鳥兒" then
            add_dialogue("「那是我最喜愛的動物！鳥兒是如此自由自在，能夠飛越遙遠的距離。我真希望能翺翔於廣闊的天際……尤其是考慮到我現在的處境。從空中一定能看到更多景色，我敢肯定！」")
            remove_answer("鳥兒")
        elseif answer == "花朵" then
            add_dialogue("「非常、非常迷人的植物。擁有彩虹般的所有色彩，甚至更勝一籌。修道院裡的一位修士曾有一座很棒的花園。據我所知，她現在可能還在照料著它呢， " .. var_0000 .. ".\"")
            remove_answer("花朵")
            if get_flag(332) then
                add_answer("她仍在照料。")
            end
        elseif answer == "她仍在照料。" then
            add_dialogue("「太好了， " .. var_0000 .. "。聽到這個消息真令人高興。若是 Aimi 為了她的另一項……嗜好而放棄打理花園，那可就太可惜了。」")
            remove_answer("她仍在照料。")
            add_answer("另一項嗜好")
        elseif answer == "另一項嗜好" then
            add_dialogue("「Aimi 也會畫畫。或者說，做出了相當大膽的嘗試。當然，我必須讚許她這份努力。」")
            remove_answer("另一項嗜好")
        elseif answer == "動物" then
            add_dialogue("「我最喜歡的就是鳥兒，特別是金頰林鶯。我喜歡追隨並觀察牠們。不過，牠們的方向感似乎不太好。」他嘆了口氣。「但這片土地上的物種真是繁多啊。」")
            remove_answer("動物")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「願好運指引你走過人生的道路。」")
    return
end