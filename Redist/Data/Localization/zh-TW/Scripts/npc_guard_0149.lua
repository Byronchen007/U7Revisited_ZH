--- Best guess: Handles dialogue with a three-headed hydra (Shandu, Shanda, Shando) guarding Caddellite in Ambrosia, discussing their names, role, and growing hostility toward the player.
function npc_guard_0149(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(280)
    var_0000 = 0
    var_0001 = get_party_members()
    var_0002 = 0
    -- Guess: sloop iterates over party members (data bytes unclear, assuming counter loop)
    for i = 1, 10 do
        var_0002 = var_0002 + 1
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(711) then
        add_dialogue("你看到一頭三頭九頭蛇。左邊的頭開口說道。")
        add_dialogue("「醒醒，這裡有東西來了。」")
        second_speaker(282, 0, "右邊的頭抬起頭看著你。")
        second_speaker(282, 0, "「不知道這東西好不好吃。」")
        second_speaker(281, 0, "中間的頭猛然驚醒，看見你後大為警覺，開始興奮地噴著鼻息。")
        add_dialogue("「別怕，兄弟；我們知道牠在那裡。」")
        second_speaker(282, 0, "「不知道牠會不會說話？」")
        set_flag(711, true)
    else
        add_dialogue("「我們不是在跟你說話！我們是想吃掉你！」")
        set_alignment(2, get_npc_name(149)) --- Guess: Sets object state
        set_schedule_type(149, 0) --- Guess: Sets object behavior
        abort()
    end
    while true do
        var_0003 = get_answer()
        if var_0003 == "姓名" then
            add_dialogue("「我叫 Shandu。我旁邊的兄弟是 Shanda。他旁邊的兄弟是 Shando。」")
            second_speaker(282, 0, "「我們叫什麼名字根本不重要！」")
            second_speaker(281, 0, "Shanda 搖了搖頭，怒視著你。")
            remove_answer("姓名")
            add_answer({"Shando", "Shanda", "Shandu"})
        elseif var_0003 == "Shandu" then
            add_dialogue("「那就是我。」")
            add_dialogue("Shandu 微笑著舔了舔嘴唇。")
            add_dialogue("「我最喜歡食物叫我的名字了！」")
            remove_answer("Shandu")
        elseif var_0003 == "Shanda" then
            second_speaker(281, 0, "Shanda 翻了翻白眼，從鼻孔呼出一縷濃煙。")
            second_speaker(282, 0, "「Shanda 說你最好別直呼他的名字。他不喜歡食物叫他的名字。」")
            remove_answer("Shanda")
        elseif var_0003 == "Shando" then
            second_speaker(282, 0, "「那就是我。我是最年長的兄長。」")
            add_dialogue("「我們全連在一起呢，Shando！你不可能比較年長！」")
            second_speaker(282, 0, "「我的頭可是第一個呼吸到空氣的。」")
            add_dialogue("Shandu 啐了一口。")
            add_dialogue("「這有什麼關係？我們的食物才不在乎誰是老大呢！」")
            remove_answer("Shando")
        elseif var_0003 == "職業" then
            add_dialogue("「職業？」")
            second_speaker(281, 0, "Shanda 張大嘴巴，噴出一股烈焰。")
            second_speaker(282, 0, "「他覺得這是個笑話。職業！哈！我也覺得挺逗趣的。我從沒聽過食物會講笑話。」")
            add_dialogue("「啊，不過兄弟們，我們『確實』有份差事。」")
            second_speaker(282, 0, "「我們有嗎？」")
            add_dialogue("「我們不是在守護卡德萊石嗎？我們活著的使命就是守護卡德萊石！」")
            add_answer("卡德萊石")
        elseif var_0003 == "卡德萊石" then
            if var_0000 == 0 then
                second_speaker(281, 0, "Shanda 變得激動起來，連連噴著鼻息，彷彿說了好幾句話似的。")
                remove_answer("卡德萊石")
                add_answer("他說了什麼？")
                var_0000 = 1
            else
                add_dialogue("「你想知道關於卡德萊石的事？好吧，我這就告訴你卡德萊石的事。」")
                add_dialogue("九頭蛇稍微挪動了一下身軀，隨即露出陰險的笑容。")
                add_dialogue("「我們正在守衛著它。」")
                remove_answer("卡德萊石")
                add_answer("守衛")
            end
        elseif var_0003 == "他說了什麼？" then
            add_dialogue("「他才不是在跟你說話！」")
            remove_answer("他說了什麼？")
            add_answer("卡德萊石")
        elseif var_0003 == "守衛" then
            second_speaker(282, 0, "「這傢伙似乎一直在學我們說話，Shandu。」")
            second_speaker(281, 0, "Shanda 發出一陣駭人的低吼。")
            add_dialogue("「Shanda 說他餓了！」")
            second_speaker(282, 0, "「我也是！」")
            add_dialogue("「經你這麼一提，我也感到有些飢腸轆轆了。若不是得保護卡德萊石，我真想一口就把這傢伙吞了！」")
            remove_answer("守衛")
            add_answer({"保護", "學舌"})
        elseif var_0003 == "學舌" then
            add_dialogue("「聽這傢伙一直重複我們說的話，害我都餓起來了！」")
            second_speaker(282, 0, "「這倒挺有趣的！顯然這是個智力極為有限的生物！」")
            second_speaker(281, 0, "Shanda 發出一聲低沉的咆哮。")
            add_dialogue("「Shanda 說他想找點東西來吃！」")
            remove_answer("學舌")
        elseif var_0003 == "保護" then
            add_dialogue("「我想我們必須保護卡德萊石，提防像你這樣每隔千年左右就會跑來妄圖奪取它的傢伙。」")
            second_speaker(281, 0, "Shanda 的吼聲比方才更響亮了，接著噴出些許火花。")
            second_speaker(282, 0, "「喂，那傢伙！你惹怒 Shanda 了！他以為你企圖偷走卡德萊石！當心點！」")
            remove_answer("保護")
            add_answer("偷竊")
        elseif var_0003 == "偷竊" then
            add_dialogue("Shandu 勃然大怒。")
            add_dialogue("「我就知道！牠想偷走我們的卡德萊石！」")
            add_dialogue("Shandu 對他的兄弟們說道。")
            add_dialogue("「我們不能再拖延了。」")
            second_speaker(281, 0, "Shanda 憤怒地咆哮起來！")
            add_dialogue("「這主意不錯，我的兄弟！」")
            add_dialogue("「這傢伙隱約有點像巨魔，只是聞起來好聞了點。你覺得牠嘗起來會比巨魔更美味嗎，Shando？」")
            second_speaker(282, 0, "「不試試看怎麼會知道呢！」")
            second_speaker(281, 0, "Shanda 猛力點頭，舔著嘴唇。")
            add_dialogue("「很好！咱們吃掉牠吧！」")
            set_alignment(2, get_npc_name(149)) --- Guess: Sets object state
            set_schedule_type(149, 0) --- Guess: Sets object behavior
            abort()
        elseif var_0003 == "告辭" then
            add_dialogue("「你怎麼能對我們說『告辭』呢！真沒禮貌！」")
            remove_answer("告辭")
        end
    end
    add_dialogue("「這麼快就要走了嗎？」")
end