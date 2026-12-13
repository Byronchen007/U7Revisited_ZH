--- Best guess: Conducts The Fellowship's examination, presenting eight hypothetical questions to assess the player's character, concluding with membership approval.
function utility_ship_0846()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    -- Each question offers its own two answers: ask_multiple_choice saves the
    -- answer list, shows A and B, and puts the list back once one is picked
    -- (the original's push_answers / add_answer / pop_answers helper).
    -- ask_multiple_choice shows its answers in reverse order (as decompiled
    -- usecode lists them), so B is listed first to show A on top.
    switch_talk_to(26)
    var_0000 = get_player_name()
    add_dialogue("這些問題全屬假設，切莫因此感到困惑或煩惱。")
    add_dialogue("第一題：你此刻感到沮喪低落，最有可能是因為——")
    add_dialogue("A：你令一位朋友失望了，或是")
    add_dialogue("B：一位朋友令你失望了？")
    var_0001 = ask_multiple_choice({"", "B：朋友令我失望", "A：我令朋友失望"})
    if var_0001 == "A：我令朋友失望" then
        add_dialogue("「從你的回答可以看出，你是個對他人極具責任感的人，或許也常常為了取悅他人而給自己施加過多壓力。」Batlin 微笑著點了點頭。")
    else
        add_dialogue("「從你的回答可以看出，你是個傾向於信任他人的人，即便對方早已一再證明不值得信任，你仍常願意再給他們一次機會。」Batlin 微笑著點了點頭。")
    end
    clear_answers()
    add_dialogue("「第二題：你受邀參加一位地方高官舉辦的盛宴。你覺得他吩咐端上桌的菜餚簡直與豬食無異，而且你也注意到其他賓客顯然都有同感。當主人詢問你是否喜歡這些菜餚時，你會")
    add_dialogue("A：實話實說，還是")
    add_dialogue("B：對他扯謊？」")
    var_0002 = ask_multiple_choice({"", "B：對他扯謊", "A：實話實說"})
    if var_0002 == "A：實話實說" then
        add_dialogue("「你的回答顯示你是個率直坦誠之人，有時難免會說出他人不愛聽的話，但你的出發點卻是高尚的。」Batlin 揮手做了個大幅度的手勢。")
    else
        add_dialogue("「你的回答顯示你是個深切顧及他人感受的人，對你而言，禮儀與體面是至關重要的事。」Batlin 揮手做了個大幅度的手勢。")
    end
    clear_answers()
    add_dialogue("「第三題：你在客棧租下了最後一間空房。推門進去後，卻發現房裡髒亂不堪。此時已是半夜，既無人手打掃，附近也無別處可以投宿。你會")
    add_dialogue("A：在歇息前自己動手多少整理一下房間，還是")
    add_dialogue("B：乾脆直接睡下，讓房間維持原樣？」")
    var_0003 = ask_multiple_choice({"", "B：讓房間維持原樣", "A：自己打掃房間"})
    if var_0003 == "A：自己打掃房間" then
        add_dialogue("「你展現出自己是個本能地認為凡事出錯皆在己身的人，彷彿拯救這整個世道都是你的責任。」Batlin 嘆了口氣。")
    else
        add_dialogue("「你展現出自己是個每當命運看似不公時，便傾向於逆來順受的人。你理所當然地認定人生本就無情，以此來保護自己免受傷害。」Batlin 嘆了口氣。")
    end
    clear_answers()
    add_dialogue("「第四題：在一場歡慶聚會上，你講了一則風趣的軼事，而且講得繪聲繪影，引得滿堂大笑。你之所以講這則趣事，是因為")
    add_dialogue("A：你享受聽眾給予的熱烈迴響，還是")
    add_dialogue("B：因為你想取悅你的朋友？」")
    var_0004 = ask_multiple_choice({"", "B：我想取悅朋友", "A：我享受那份迴響"})
    if var_0004 == "A：我享受那份迴響" then
        add_dialogue("「你的回答顯示，你本能地將朋友視為滿足自身虛榮與愉悅的工具。」Batlin 微微皺眉。")
    else
        add_dialogue("「你的回答顯示，你本能地覺得自己不配擁有朋友，因此必須不斷逗樂他們來換取關注。」Batlin 微微皺眉。")
    end
    clear_answers()
    add_dialogue("「第五題：倘若你成了一名坐擁驚人財富的清閒富豪，這最可能是因為")
    add_dialogue("A：你發現了一種萬無一失的竊取他人錢財之法，還是")
    add_dialogue("B：你發現了一種萬無一失的私鑄王國錢幣之法？」")
    var_0005 = ask_multiple_choice({"", "B：我私鑄了錢幣", "A：我竊取了錢財"})
    if var_0005 == "A：我竊取了錢財" then
        add_dialogue("「從第五題我們可以得知，你是個本能地認為自己無法憑實力成功的人，覺得自己唯有剝削他人才能獲利。」Batlin 緩緩搖頭。")
    else
        add_dialogue("「從第五題我們可以得知，你是個本能地認為自己無法真正成功的人，充其量只能營造出成功的假象。」Batlin 緩緩搖頭。")
    end
    clear_answers()
    add_dialogue("「第六題：你在旅途中發現一名痛苦萬分的男子，他的手臂受了重傷。一旁照料他的治療師告訴你，這名男子的手臂必須切除，而且需要你的協助才能進行。但這名男子卻說他的傷能痊癒，並請求你別讓治療師截去他的手臂。你會")
    add_dialogue("A：聽從治療師的判斷，還是")
    add_dialogue("B：尊重傷者的意願？」")
    var_0006 = ask_multiple_choice({"", "B：尊重傷者", "A：聽從治療師"})
    if var_0006 == "A：聽從治療師" then
        add_dialogue("「從你的回答來看，你信奉仁慈，哪怕仁慈並非易事；你也是個努力保有勇氣去貫徹信念的人。」Batlin 向你投以心照不宣的眼神。")
    else
        add_dialogue("「從你的回答來看，你深信人命的價值，並且對生命不斷賜予我們的各種可能性懷抱堅定的信念。」Batlin 向你投以心照不宣的眼神。")
    end
    clear_answers()
    add_dialogue("「第七題：你剛才用石頭砸死了一隻小狗。你這麼做更有可能是因為")
    add_dialogue("A：那隻狗正要攻擊你，還是")
    add_dialogue("B：那隻狗正要攻擊別人？」")
    var_0007 = ask_multiple_choice({"", "B：牠要攻擊別人", "A：牠要攻擊我"})
    if var_0007 == "A：牠要攻擊我" then
        add_dialogue("「這道問題顯示出你是個防衛心過重的人。你必須停止認定周遭世界之所以存在，只是為了對你構成潛在的威脅。」Batlin 若有所思地撫著下巴。")
    else
        add_dialogue("「這道問題顯示出你是個過於好鬥的人。你必須停止試圖用暴力來解決你所有的問題。」Batlin 若有所思地撫著下巴。")
    end
    clear_answers()
    add_dialogue("「第八題：你與你的未婚對象及母親同乘一艘小船，小船翻覆了。在洶湧的水波中，你只能救起自己與另一個人。你會從溺水中救誰，")
    add_dialogue("A：你的未婚對象，還是")
    add_dialogue("B：你的母親？」")
    var_0008 = ask_multiple_choice({"", "B：我的母親", "A：我的未婚對象"})
    if var_0008 == "A：我的未婚對象" then
        add_dialogue("「雖然甘冒性命危險去救你的未婚對象令人欽佩，但我不禁要懷疑，你對自己的母親究竟懷有多深的潛藏敵意，竟會任由她溺斃。」Batlin 聳了聳肩。")
    else
        add_dialogue("「雖然甘冒性命危險去救你的母親令人欽佩，但我不禁要懷疑，你在與異性相處上是否有些障礙，竟會任由你的未婚對象溺斃。」Batlin 聳了聳肩。")
    end
    clear_answers()
    add_dialogue("「聖者，你是個性格堅毅之人，卻深受內心深處的難題所苦，阻礙了你發揮真正的偉大潛能。簡而言之，你正是友誼會為之創立的那種人。")
    add_dialogue("「我歡迎你加入我們的大家庭。你要明白，三元之道並不好走，但其回報極為豐厚。當然，我會為你免除成為正式會員前通常必須經過的研習期——畢竟，你可是聖者啊。")
    add_dialogue("「然而，正如我們的一條信條所言：功績先於回報。你必須先為友誼會執行一兩項任務，方能正式受封入會並領取你的徽章。」")
    set_flag(150, true)
    quest_package_to_elynor_0849()
end