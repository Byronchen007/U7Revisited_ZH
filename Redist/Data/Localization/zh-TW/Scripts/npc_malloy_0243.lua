--- Best guess: Manages Malloy's dialogue in a mine, a pompous miner working with Owings on a secret Britannian Mining Company tunnel project, misled by a fake map.
function npc_malloy_0243(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 0 then
        return
    end
    switch_talk_to(243)
    var_0000 = get_lord_or_lady()
    var_0001 = npc_id_in_party(239)
    var_0002 = npc_id_in_party(1)
    var_0003 = npc_id_in_party(3)
    var_0004 = npc_id_in_party(4)
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(701) then
        add_dialogue("你眼前站著一個矮小圓滾的男子，臉上掛著自命不凡的得意笑容。他一手提著燈籠，另一手握著一把沾滿泥垢的湯匙。")
        set_flag(701, true)
    else
        add_dialogue("「你好啊，好朋友，」Malloy 說道。「很高興再次見到你。」")
    end
    if get_flag(729) then
        add_answer("腳上的頭盔")
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            if not get_flag(730) then
                add_dialogue("「我叫 Malloy。幸會幸會。」Malloy 禮貌地鞠了一躬。")
                if var_0001 then
                    if not get_flag(700) then
                        add_dialogue("Malloy 臉上掛著一絲無奈的假笑。「那邊那位是我的搭檔 Owings，」他指著身旁正賣力挖掘的瘦削男子說道。「你的禮貌呢？！快跟我們的訪客打聲招呼！」")
                    else
                        add_dialogue("「你早就認識那邊那位我的搭檔了，」他指著 Owings 說道。")
                    end
                    second_speaker(239, 0, "「哈囉，你好啊！」Owings 說道，朝你露出一個燦爛的笑容。就在這時，他採礦頭盔的前緣滑落下來遮住了雙眼。眼前一黑的他，只能在半空中胡亂摸索。")
                    add_dialogue("Malloy 無奈地搖了搖頭。")
                end
            else
                add_dialogue("Malloy 重新整理了一下儀態。「你好啊，我是 Malloy。我為我搭檔幼稚的舉止向你致歉。」")
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            if not var_0001 then
                add_dialogue("「平時我的工作是挖土，但既然我的搭檔 Owings 似乎不見了，我想我現在的工作就是去找他。希望這小傢伙沒出什麼事才好。」")
            else
                add_dialogue("「Owings 和我目前擔任採礦工程師，這是我們最近有幸獲得的職位。我們正在為不列顛尼亞礦業公司執行一項特別計畫。」")
                switch_talk_to(239)
                if get_flag(730) then
                    add_dialogue("Owings 用力地點了個大頭，先將頭往後仰，再猛地往下一頓。「一點也沒錯，Malloy。」")
                else
                    add_dialogue("「一點也沒錯，Malloy，」Owings 說道。他用力點了個大頭，結果又讓頭盔滑下來遮住了眼睛。")
                end
                hide_npc(239)
                switch_talk_to(243)
            end
            add_answer({"特別計畫", "採礦工程師"})
        elseif answer == "採礦工程師" then
            add_dialogue("「其實我和我的搭檔嚴格來說並不算是採礦工程師，雖然我們確實是為了成為礦工而來到 Minoc。我們當時帶著一張地圖來到這兒……」")
            second_speaker(239, 0, "「就是那個打扮得像聖者的滑稽傢伙賣給我們的地圖！」")
            add_dialogue("「沒錯。但我們抵達這兒後才發現，這片土地的開採權早就被不列顛尼亞礦業公司買下了！」")
            second_speaker(239, 0, "「那個打扮得像聖者的滑稽傢伙騙了我們。」Owings 若有所思地抓了抓頭。「不列顛尼亞礦業公司原本想以越界採礦的罪名，把我們關進 Yew 的大牢裡呢！」")
            add_dialogue("「幸虧我成功說服了他們，讓他們明白若我們能為不列顛尼亞礦業公司效力，對他們會更有價值。」Malloy 得意地容光煥發。")
            remove_answer("採礦工程師")
            add_answer({"滑稽傢伙", "地圖"})
        elseif answer == "地圖" then
            add_dialogue("「那張地圖花了我們將近一百枚金幣。據說它能指引人找到一百多年前發現的珍貴礦脈。這筆投資真是太划算了。那張地圖可是件古董，但看起來卻像是才畫好沒幾年的樣子！這種保存狀況可不是每天都能見到的！」")
            remove_answer("地圖")
        elseif answer == "滑稽傢伙" then
            add_dialogue("「有人告訴過我們他的名字。讓我想想還記不記得……好像是叫 Sullivan 吧。這對一位聖者來說真是個古怪的名字，不過世事就是如此！」")
            remove_answer("滑稽傢伙")
        elseif answer == "特別計畫" then
            add_dialogue("「Owings 和我現在正參與一項極為重要的特別計畫，但這是個機密。我們能信任你嗎？」")
            var_0005 = ask_yes_no()
            if not var_0005 then
                add_dialogue("「既然如此，我感謝你的坦誠。我其實並不在意別人值不值得信任。但一個既不值得信任、對此又撒謊的人，那可就叫我無法容忍了。」")
                second_speaker(239, 0, "你看見 Owings 滿腔熱情地點著頭。但才過了一秒，他臉上便露出了萬分困惑的表情。")
            else
                add_dialogue("「不列顛尼亞礦業公司託付我們挖一條通往 New Magincia 的地道！這將會徹底革新整個採礦業。」")
                second_speaker(239, 0, "「他們不想讓任何人發現這件事。他們說要是把更多採礦工具運到這兒來會引人起疑，所以叫我們先用這些湯匙開工！」Owings 驕傲地舉起他的湯匙展示給你看，臉上堆滿了笑容。")
                add_dialogue("「是啊，這項計畫實在太特別了，他們說放眼望去，也就只有我們倆會願意嘗試這麼做了！」Malloy 得意洋洋地笑著。「好了，動起來吧，Owings，我們最好趕快回去上工。我們還有進度表要趕呢。」")
                remove_answer("特別計畫")
                add_answer({"進度表", "地道"})
            end
        elseif answer == "地道" then
            add_dialogue("Malloy 望著你，將一根手指豎在唇前。「噓——！！！我不是請你別向任何人提起這件事嗎！」")
            remove_answer("地道")
        elseif answer == "進度表" then
            add_dialogue("「Owings，去看看那份進度表，算算我們現在進度如何。」")
            second_speaker(239, 0, "Owings 彎下腰去撿一卷非常巨大的卷軸。不料他的指尖剛一碰觸到卷軸邊緣，就害它順著礦坑斜坡一路滾了下去。卷軸邊滾邊展開，在身後拖出一條長長的紙帶。Owings 連忙追上去，卻只顧著把自己的雙腿纏進那條長長的紙卷裡。等他好不容易抓住另一頭時，整張卷軸早已成了無法辨認的一團亂麻。")
            add_dialogue("「拿來給我！」Malloy 一把奪過一截卷軸。他端詳了片刻。「照這上頭寫的，我們將在……一百七十三年後完工！Owings，我們手腳得再快點才行！」兩人說罷又拿起湯匙繼續挖了起來。挖著挖著，Malloy 轉頭對 Owings 說：「這又是你給我捅出來的另一個好簍子！」")
            remove_answer("進度表")
        elseif answer == "腳上的頭盔" then
            add_dialogue("Malloy 猛甩著腳，想把卡在上頭的頭盔踢掉。他嘟著嘴看向 Owings：「你怎麼不快點做點什麼來幫我啊？！」")
            switch_talk_to(239)
            add_dialogue("Owings 一把抓住卡在 Malloy 腳上的頭盔，試圖將它拔下來。經過幾番使勁拉扯後，頭盔「啵」地一聲鬆脫了。Owings 順勢把頭盔直接拽進了自己的臉上，發出一聲清脆的撞擊聲。")
            play_sound_effect(83)
            hide_npc(239)
            switch_talk_to(243)
            add_dialogue("Malloy 驚叫著向後倒飛出去，後腦勺狠狠撞在身後的岩壁上。他摘下壓扁的頭盔指著它說道：「幸好我戴著這頂頭盔，否則可就要受傷了！」話音剛落，洞頂一塊鬆動的石塊滾落下來，不偏不倚正砸在他頭頂上。Malloy 呻吟一聲：「喔——！」Owings 隨即咯咯大笑起來。Malloy 則朝你擠出一個既難以置信又憋屈的苦笑。")
            play_sound_effect(15)
            remove_answer("腳上的頭盔")
        elseif answer == "告辭" then
            if var_0001 then
                add_dialogue("Malloy 和 Owings 雙雙停下手邊的工作，友善地向你揮手道別。")
            else
                add_dialogue("「祝你順心， " .. var_0000 .. ".\"")
            end
            break
        end
    end
    return
end