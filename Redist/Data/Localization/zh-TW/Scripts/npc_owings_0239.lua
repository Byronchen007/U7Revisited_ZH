--- Best guess: Manages Owings's dialogue in a mine, a clumsy miner working with Malloy, discussing helmets, cave-ins, and their comedic mishaps, with a focus on safety concerns.
function npc_owings_0239(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 0 then
        return
    end
    switch_talk_to(239)
    var_0000 = get_lord_or_lady()
    var_0001 = npc_id_in_party(243)
    var_0002 = npc_id_in_party(1)
    var_0003 = npc_id_in_party(3)
    var_0004 = npc_id_in_party(4)
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(700) then
        add_dialogue("站在你面前的是一個瘦骨如柴的男子，臉上掛著傻笑。他一手拿著提燈，另一手拿著一把髒兮兮的湯匙。")
        set_flag(700, true)
    else
        add_dialogue("「又見面了，」Owings 說道。他露出笑容，朝你輕輕掀了掀他的礦工帽。")
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫 Owings，」他一邊說著，一邊握住你的手上下飛快地搖晃。「很高興認識你。」")
            if not var_0001 then
                if not get_flag(701) then
                    add_dialogue("「我搭檔的名字叫 Malloy。」")
                else
                    add_dialogue("「你已經認識我的搭檔 Malloy 了。」")
                end
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            if var_0001 then
                add_dialogue("「他做什麼，我就做什麼。」Owings 朝著身旁正在賣力挖掘的 Malloy 豎起大拇指比了比。那名胖子正試圖只用一把湯匙鑿穿岩壁。Owings 的大拇指正好戳到了他的背。")
                second_speaker(243, 0, "Malloy 朝你看了過來，起身想對你友善地揮揮手。就在他站起來時，一頭撞上了頭頂，發出一聲巨響。他大聲哀號道：「喔喔喔喔喔！」他的叫聲沿著整條礦道迴盪不絕。你能感覺到天花板裂縫掉落的灰塵灑落在了你的肩上。")
                add_dialogue("Owings 頓時顯得十分緊張，急忙舉起雙臂護住頭頂。一陣可怕的隆隆聲響起，你感覺到腳下的大地開始晃動。過了片刻，震動終於平息。兩人都如釋重負。")
                second_speaker(243, 0, "Malloy 一隻手捂著撞腫的腦袋，另一隻手在地上摸索著。他終於摸到並撿起一頂金屬礦工頭盔，小心翼翼地戴到似乎還在隱隱作痛的頭上。你可以看出 Malloy 的頭頂幾乎快塞不進這頂頭盔裡。")
                add_dialogue("「容我換個說法。他做什麼，我就做什麼，只不過我總是戴著我的頭盔。」說完，Owings 大力地點了點頭，腦袋上下猛甩。這一下讓他的頭盔滑了下來，蓋住了他的雙眼。")
                second_speaker(243, 0, "Malloy 看了看你，又看了看 Owings，對著你們倆露出一個難以置信又嘟嘴苦惱的鬼臉。")
                add_answer({"眼睛", "頭盔", "震動"})
            else
                add_dialogue("「平時我都是在挖礦，但最近好像找不到我的搭檔 Malloy 了。所以我想我的工作就是找他吧。真不知道他跑哪兒去了？」")
            end
        elseif answer == "震動" then
            add_dialogue("Owings 把手搭在你的肩上，將一根手指豎在唇邊。「噓——！千萬別出聲！這是條老舊的坑道。工頭 Mikos 說，任何突如其來的巨響都可能引發塌方！」")
            second_speaker(243, 0, "Malloy 繼續回去挖礦。幹活時的動作讓他的頭盔掉了下來。他嘆了口氣，撿起頭盔重新戴好，繼續幹活。幾乎就在下一秒，頭盔又掉了。他再戴上去。又掉了。他再戴上去。Malloy 悶哼一聲，嘆了口氣。頭盔又掉了。他沮喪地再次戴回去。這樣反覆發生了好多次，簡直讓人不忍卒睹。最後，Malloy 乾脆任由頭盔躺在地上，氣得原地發起脾氣。他渾身發抖，咬住自己的手，免得挫敗地大叫出聲。")
            add_dialogue("Owings 走到 Malloy 身旁，把手指放在唇邊。「噓——！」Owings 低頭看見地上 Malloy 的頭盔。「難道你忘了 Mikos 叮囑過我們要隨時戴著頭盔嗎？」他說。Owings 撿起頭盔拍掉灰塵，用力往 Malloy 疼痛的頭頂上一壓，痛得 Malloy 整張臉皺成一團。「不用謝我！」Owings 說道。接著他上下點了點頭，結果自己頭盔的前緣又滑下來遮住了眼睛。他只好盲目地伸出雙臂四處摸索。")
            second_speaker(243, 0, "Malloy 看了看 Owings，又看了看你，對你們倆露出一副噘嘴苦瓜臉。")
            set_flag(728, true)
            remove_answer("震動")
            add_answer("眼睛")
        elseif answer == "眼睛" then
            add_dialogue("你伸手把 Owings 的頭盔往後推正，讓它不再遮住眼睛。他感激地對你笑了笑。接著他摘下頭盔抓了抓頭頂，再戴回去時，頭盔立刻又歪下來遮住了他的雙眼。")
            second_speaker(243, 0, "Malloy 看著這一幕，露出得意的冷笑，緩緩搖了搖頭。")
            remove_answer("眼睛")
            if get_flag(728) then
                add_answer("Owings 的頭盔")
            end
        elseif answer == "頭盔" then
            add_dialogue("「這座礦坑的工頭 Mikos 叮囑我們隨時都要戴著頭盔。這非常重要。我們倆甚至還寄了一頂礦工頭盔給不列顛王呢。有個打扮得跟聖者一模一樣的滑稽男子告訴我們，不列顛王曾經被高處墜物砸中過腦袋——足足兩次！所以我們就寄了一頂頭盔給他。」")
            second_speaker(243, 0, "看來 Malloy 再也受不了被冷落在對話之外了。「寄頭盔給不列顛王是『我』的主意，」他得意洋洋地說道。「雖然我們還沒收到他的回音，但我確信他一定會想辦法答謝我們的。」Malloy 的頭盔掉了下來，他在那兒呆站了好一會兒，才恢復鎮定重新把它撿起來。")
            remove_answer("頭盔")
        elseif answer == "Owings 的頭盔" then
            add_dialogue("「你幫我扶正頭盔真是個好心人，」Owings 說道，對你露齒大笑。")
            second_speaker(243, 0, "你看見 Malloy 一臉狐疑地盯著 Owings 的頭盔。「你戴的是我的帽子！」他低吼了一聲「哼！」，一把從 Owings 頭上搶過頭盔。Malloy 摘下自己的頭盔隨手扔到地上，然後戴上 Owings 的頭盔。竟然嚴絲合縫，戴得剛剛好。Malloy 對著你們倆露出一個居高臨下的大微笑，傲慢地點了點頭便轉身回去幹活。")
            add_dialogue("Owings 看看 Malloy，又轉回來看著你，一臉困惑。「這可太不友善了，Malloy！你搶走了我的帽子！」Owings 眉頭深鎖，下嘴唇開始微微顫抖。")
            remove_answer({"眼睛", "Owings 的頭盔"})
            add_answer("我的帽子")
        elseif answer == "我的帽子" then
            add_dialogue("Owings 伸出手，小心翼翼地從 Malloy 頭上取下礦工頭盔，動作輕得連 Malloy 都沒察覺。Owings 戴回頭盔，得意地偷笑了一聲。他指了指帽子，拍拍 Malloy 的背，好讓他知道自己幹了什麼好事。")
            switch_talk_to(243)
            add_dialogue("Malloy 停下挖掘站起身來。這一站又把頭撞到了天花板，再次發出一聲悶響。Malloy 喊了一聲「喔喔喔！」他甩了甩頭讓自己清醒些，隨即緩步走向 Owings。他氣壞了——氣到沒發現自己一腳踩進了另一頂頭盔裡，頭盔卡在了腳上。他舉起湯匙，朝著 Owings 的鼻子狠狠敲了下去。")
            play_sound_effect(83)
            set_flag(729, true)
            switch_talk_to(239)
            add_dialogue("鼻子挨了一記後，Owings 猛地向後仰頭，頭盔隨之掉落。「喔！我的頭盔！」他大叫道。")
            second_speaker(243, 0, "Malloy 氣得再也按捺不住。「那不是你的頭盔！那是我的頭盔！」他大吼道。這聲怒吼在礦道裡激起雷鳴般的回音。你能感覺到頭頂落下一陣塵土與碎石。大地傳來低沉的轟鳴與不祥的震動。Owings 和 Malloy 嚇壞了，驚慌之中一頭撞在一起。Malloy 的腳——就是卡著頭盔的那隻腳——猛地一滑，整個人重重摔坐在地上。兩人都抱緊腦袋，等著迎接一場大塌方。")
            remove_answer("我的帽子")
            add_answer("塌方")
        elseif answer == "塌方" then
            add_dialogue("在提心吊膽地等了片刻後，震動平息了。坑道依然穩固，安然無恙。「我還以為這次完蛋了！」Owings 說道。話音剛落，一塊大石頭從天花板墜落，不偏不倚砸在 Owings 頭上，發出一聲清脆的敲擊聲。Owings 開始嘟起嘴，像個孩子一樣哭了起來。")
            play_sound_effect(83)
            switch_talk_to(243)
            add_dialogue("Malloy 指著 Owings 大笑，笑得眼淚都流了出來。他抬頭瞥了眼天花板，開始摸索自己的頭盔。最後，他在自己屁股底下摸到了頭盔——他剛才正好一屁股坐在上頭！Malloy 看著帽子，發現自己的體重已經把它壓扁了。頭盔毀了。他還是硬把它戴在頭上，模樣滑稽透頂，笑出來的眼淚瞬間變成了傷心的淚水。現在，兩人都像孩子般放聲大哭起來。Malloy 看著 Owings 說：「看看你又把我們捲進什麼樣的爛攤子裡了！」")
            set_flag(730, true)
            hide_npc(243)
            switch_talk_to(239)
            remove_answer("塌方")
        elseif answer == "告辭" then
            if var_0001 then
                add_dialogue("Owings 和 Malloy 兩人都止不住哭泣，一邊抹淚一邊揮手道別。")
            else
                add_dialogue("「祝你今日順遂， " .. var_0000 .. ".\"")
            end
            break
        end
    end
    return
end