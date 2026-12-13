--- Best guess: Handles dialogue with Karl, a reclusive mountain man near Minoc, discussing his disdain for Minoc, the Fellowship, Owen's monument, the murders, and his brother's death due to Owen's faulty ship designs, offering Owen's stolen plans to investigate with Julia.
function npc_karl_0089(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(89)
    var_0000 = get_lord_or_lady()
    var_0002 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
    var_0001 = false
    if not get_flag(276) then
        add_dialogue("你看見一名看來在荒野獨居許久的山野漢子。他上下打量了你一番，隨即冷哼一聲把頭別過去。")
        set_flag(276, true)
    else
        add_dialogue("「你想幹嘛？別來煩我！」")
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(248) and get_flag(276) then
        add_answer({"兄弟"})
        var_0001 = true
    end
    while true do
        var_0003 = get_answer()
        if var_0003 == "姓名" then
            add_dialogue("「我向來沒興趣跟陌生人搭話，不過看你一副不太機靈的樣子，姑且就陪你說幾句吧。我叫 Karl，以前住在 Minoc。」")
            set_flag(292, true)
            if not get_flag(248) and not var_0001 then
                add_answer({"兄弟"})
            end
            remove_answer("姓名")
            add_answer("Minoc")
        elseif var_0003 == "職業" then
            add_dialogue("「職業？！你瘋了嗎， " .. var_0000 .. "？！第一，要是你想給老子找份差事，我沒興趣。第二，要是你想為了任何鳥事雇用我，我乾脆俐落地回絕你。第三，要是你好奇我的職業是什麼，別猜了，我根本沒工作。第四也是最後一點，要是你還想問我為什麼沒工作，現在就給我閉嘴，這不關你的事！」")
            abort()
        elseif var_0003 == "Minoc" then
            add_dialogue("「別跟我提 Minoc，那座滿是友誼會蠢貨、動不動就發生謀殺案、還為無能之輩立紀念碑的骯髒小鎮。我根本不住在這鬼地方，就算你付錢給我也不會住這兒！」")
            remove_answer("Minoc")
            add_answer({"友誼會", "紀念碑", "謀殺案"})
        elseif var_0003 == "謀殺案" then
            add_dialogue("「哼，那關我什麼事？這世道每天都在殺人。喔，你在調查這起命案啊！那我可不敢耽擱你了。等抓到兇手之後，你大可再替他雕座像。」")
            remove_answer("謀殺案")
        elseif var_0003 == "友誼會" then
            if var_0002 then
                add_dialogue("「見鬼！你還想拉我入會不成！滾遠點，蠢材！」")
            else
                add_dialogue("「我看起來像是友誼會的成員嗎？我連友誼會是什麼玩意兒都不知道！而且我也不在乎！」")
            end
            abort()
        elseif var_0003 == "紀念碑" then
            add_dialogue("「造船匠 Owen 確實該有一座屬於他的紀念碑。最好是做成絞刑架的樣子，上頭再把他給吊上去。」")
            abort()
        elseif var_0003 == "兄弟" then
            add_dialogue("「我兄弟——我在這世上唯一的親人——就在 Owen 造的一艘船上服役。三年前，那艘船跟另外幾艘船一樣，頭一次遇上暴風雨就沉了。我兄弟隨著船沉入海底，從此音訊全無。」")
            remove_answer("兄弟")
            add_answer({"幾艘船", "Owen"})
        elseif var_0003 == "Owen" then
            add_dialogue("「我找 Owen 對質這件事，他卻矢口否認這跟他的造船手藝有任何關係。當晚我折返並偷走了他繪製的藍圖，至少這樣一來，世上不會再有照那種設計造出來的船。但這件事讓我對世道徹底失望憤慨，我知道自己再也無法在人群中生活了。於是我搬到山裡隱居。唯一會下山的時候，就是來採買點補給品，偶爾再喝上一杯 Rutherford 釀的好麥酒。」")
            remove_answer("Owen")
            add_answer({"好麥酒", "藍圖"})
        elseif var_0003 == "幾艘船" then
            add_dialogue("「另外三艘依照 Owen 基本設計圖建造的船，全都在下水後頭一年內沉沒了。十幾條人命就這麼葬送在那個自大狂混蛋手裡！」")
            remove_answer("幾艘船")
        elseif var_0003 == "好麥酒" then
            add_dialogue("「要不是為了 Rutherford 的好麥酒，這所謂的文明根本沒有存在的意義。」")
            remove_answer("好麥酒")
        elseif var_0003 == "藍圖" then
            add_dialogue("「那些藍圖我還收在山上的小屋裡。我偶爾也會試著研究看看。我猜鎮上除了 Owen 本人之外，沒人看得懂吧。或許修補匠 Julia 能從中看出些端倪。不過她怎麼可能聽我這種山野老粗說話。」")
            var_0003 = npc_id_in_party(8) --- Guess: Checks player status
            if var_0003 then
                second_speaker(8, 0, "「我會的，Karl！你太看輕自己了！請打起精神來！」")
            end
            set_flag(267, true)
            remove_answer("藍圖")
            add_answer({"山野漢子", "Julia"})
        elseif var_0003 == "山野漢子" then
            add_dialogue("「遠離當今世道這個泥淖的地方，才是我該待的所在。在荒野之中，是非黑白才分得清楚。」")
            remove_answer("山野漢子")
        elseif var_0003 == "Julia" then
            add_dialogue("「你若想拿藍圖去給 Julia 看，我可以給你。它們就放在 BMC 辦事處東南方我的小屋裡。」")
            set_flag(288, true)
            remove_answer("Julia")
        elseif var_0003 == "跟隨" then
            add_dialogue("「拿定主意！你到底跟不跟我走？！要跟就閉上嘴、邁開腿，快走吧。」")
            abort()
        elseif var_0003 == "告辭" then
            break
        end
    end
    if get_flag(247) then
        add_dialogue("「我知道自己有時脾氣臭得很難相處。大概天生就是這副倔強脾性吧。但我很珍惜為數不多的朋友，而我知道你就是其中之一。多保重了，聖者。」")
    else
        add_dialogue("「那就給我安靜點，免得惹我發火！」")
    end
end