--- Best guess: Manages Horance's dialogue, a powerful liche in Skara Brae plotting to rule Britannia with an undead army, discussing his plans, Rowena, and a mysterious ore, with flag-based warnings from companions.
function npc_horance_0141(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid ~= 1 then
        return
    end

    start_conversation()
    if not get_flag(437) then
        switch_talk_to(141)
        add_dialogue("你試圖與這隻亡靈生物交談，但牠沒有——或者說無法——做出回應。")
        return
    end
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    var_0002 = npc_id_in_party(144)
    var_0003 = false
    if not get_flag(419) then
        utility_shop_0945()
    elseif get_flag(427) then
        npc_horance_post_quest_0946()
    end
    if not get_flag(408) then
        npc_horance_well_of_souls_0943()
    end
    if not get_flag(426) then
        npc_horance_dialogue_0941()
    else
        switch_talk_to(141)
    end
    var_0004 = get_schedule_time() -- part of the day (0-7)
    var_0005 = get_schedule_type(141)
    if var_0004 == 0 or var_0004 == 1 then
        if var_0005 == 14 then
            utility_liche_status_dialogue_0944()
        else
            var_0003 = true
        end
    end
    if not get_flag(453) then
        if var_0003 then
            add_dialogue("這名巫妖簡直渾身散發著光芒，力量肉眼可見地在牠那不死的血管中奔流。")
        end
        add_dialogue("你踏上前去與這副面目可憎的生物對峙，他緩緩轉過身來面對你。當他那銳利的目光鎖定你的身形時，你幾乎開始後悔自己方才竟如此大膽。~~「" .. var_0000 .. "。」他那不死的臉龐上浮現出一抹冷嘲的神情。「請問我有何效勞之處？」你隱約有種強烈的感覺，從這名巫妖口中聽到的『效勞』，恐怕是最不可信的事。")
        var_0006 = npc_id_in_party(3)
        var_0007 = npc_id_in_party(1)
        if var_0006 then
            second_speaker(3, 0, "Shamino 走到你身旁，壓低聲音說道。~~「千萬別信任這傢伙， " .. var_0001 .. "。我看他只會帶來災禍。」")
        elseif var_0007 then
            second_speaker(1, 0, "Iolo 走到你身旁，壓低聲音說道。~~「千萬別信任這傢伙， " .. var_0001 .. "。我看他只會帶來災禍。」")
        end
        var_0008 = npc_id_in_party(2)
        if var_0008 then
            second_speaker(2, 0, "「呃， " .. var_0001 .. "？我現在準備好要走了，」他畏縮著躲避那隻亡靈生物，對你說道。")
        end
        set_flag(453, true)
    else
        add_dialogue("這名巫妖擠出一個近似微笑的表情，語帶譏諷地開口說道。~~「啊，了不起的聖者回來了。我究竟何德何能，竟能獲得如此殊榮？」『殊榮』這個詞從這隻生物嘴裡吐出，顯得格外刺耳。")
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("巫妖乾枯的面容露出一副傲慢的神態。「你大可稱我為 Horance 領主。這才是最明智之舉，因為有朝一日，我將統治整個不列顛尼亞。~~「很驚訝嗎，聖者？別這樣嘛。你該不會真以為不列顛王能阻擋我的去路吧？我自有辦法對付他那一類的人。」")
            remove_answer("姓名")
            add_answer({"不列顛王", "Horance 領主"})
        elseif answer == "Horance 領主" then
            add_dialogue("「啊，能聽見聖者如此屈膝臣服真是令人欣喜。或許你在我的新秩序之中能有一席之地。」巫妖看著你，臉上的神情介於惡意與戲謔之間。")
            remove_answer("Horance 領主")
            add_answer({"新秩序", "臣服"})
        elseif answer == "臣服" then
            add_dialogue("「怎麼，不然你還要怎麼稱呼它？你肯定是對我這『威嚴』的氣勢感到由衷折服了吧。」")
            remove_answer("臣服")
        elseif answer == "新秩序" then
            add_dialogue("狂熱的神情點亮了巫妖死氣沉沉的臉龐。~~「沒錯， " .. var_0000 .. "。亡者將會統治世界！我將成為他們的領袖，而你可以成為聖者……效忠於我的聖者！」")
            remove_answer("新秩序")
            save_answers()
            add_answer({"好吧！", "除非踏過我的屍體！"})
        elseif answer == "除非踏過我的屍體！" then
            add_dialogue("「哎呀， " .. var_0000 .. "。我還以為這早已是不言而喻的事呢。我很樂意親自送你踏入亡者的國度。」")
            restore_answers()
        elseif answer == "好吧！" then
            add_dialogue("「正是如此，我早就知道你會明白我遠見中的智慧。」他望著你的眼神，宛如貓咪在戲弄一隻老鼠。")
            restore_answers()
        elseif answer == "不列顛王" then
            add_dialogue("巫妖乾裂的雙唇上揚起一抹冷笑，用『邪惡』來形容都還嫌太輕。「我近來注意到，在不列顛尼亞地表發現的某種礦石，若加以妥善鍛造，便能成為那位備受吹捧的不列顛王的剋星。~~「我認得這種礦石，過去也曾將它用於其他用途。如今我要再次動用它，徹底毀滅那位所謂的國王。」")
            add_answer({"其他用途", "礦石"})
            remove_answer("不列顛王")
        elseif answer == "其他用途" then
            if not get_flag(3) then
                add_dialogue("他朝高塔的牆壁比劃了一下。「不然你以為我的高塔是靠什麼，才能抵禦以太紊亂對我魔法造成的毀滅性侵蝕？」")
            else
                add_dialogue("他朝塔牆比劃了一下。「它曾作為一道有效的屏障，抵禦紊亂以太所帶來的毀滅性影響。」")
            end
            remove_answer("其他用途")
        elseif answer == "職業" then
            add_dialogue("他乾涸的喉嚨裡發出一陣刺耳的狂笑。「我乃赫赫有名的亡者之主，不久後也將成為全不列顛尼亞的君王。你可曾想過這世上的亡魂與死屍究竟有多少？量你也不清楚。~~「歷代所有的亡者都任我召喚與驅使。摯愛先祖的墳墓將會吐出其中的骸骨，匯聚成一支大軍。我手下的不死怪物，將會是送給生者的一份特別大禮。想像一條無法被殺死的骸骨巨龍吧。再想像一群永生不死的法師，永遠受我奴役的景象。~~「而我這盤大計最美妙的地方在於，當生者在這場戰役中死去——而他們必定會死——他們的屍身又會壯大我的亡靈大軍。我將君臨天下——統治一個屬於亡者的世界！」窺見他那病態又扭曲的未來藍圖，令你不禁微微打了個寒顫。~~「而且我還將擁有一位王后，也就是美麗動人的 Rowena。」")
            add_answer("Rowena")
            if var_0002 then
                switch_talk_to(144)
                add_dialogue("「是的，我的領主。我定是這片大地上最幸福的女子。」她的目光始終沒有離開過巫妖那張駭人的臉龐。")
                _hide_npc(144)
                switch_talk_to(141)
            end
        elseif answer == "Rowena" then
            if var_0002 then
                add_dialogue("「難道她不是你見過最美麗的女子嗎？~~「她將在我身旁享有永恆的美貌，而我們將共同統治這片土地。」")
            else
                add_dialogue("「她是我生平見過最美麗的女子。她將在我身旁享有永恆的美貌，而我們將共同統治這片土地。」在聽完他對未來的種種計畫後，你覺得這番話實在令人難以置信。")
            end
            remove_answer("Rowena")
        elseif answer == "礦石" then
            add_dialogue("「別急，別急，聖者，這可就洩漏天機了。那樣一來，我在你面前不就毫無秘密可言了嗎？」")
            remove_answer("礦石")
        elseif answer == "告辭" then
            add_dialogue("「看著你離去，真是令人惋惜啊。」他帶著一抹冷笑說道。")
            var_0009 = npc_id_in_party(4)
            var_0007 = npc_id_in_party(1)
            if var_0009 then
                second_speaker(4, 0, "「說得真好聽。」")
            elseif var_0007 then
                second_speaker(1, 0, "「說得真好聽。」")
            end
            add_dialogue("「請隨意參觀我這簡陋的居所吧。不過可得當心了，我手下的守衛不太聰明，極可能會攻擊任何活著的東西。」他咧開骷髏般的嘴露出獰笑。")
            return
        end
    end
end