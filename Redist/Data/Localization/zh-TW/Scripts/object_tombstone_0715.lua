function object_tombstone_0715(eventid, objectref)
    local var_0000, var_0001

    if eventid ~= 1 then
        return
    end
    var_0000 = get_player_name()
    var_0001 = get_object_quality(objectref)
    if var_0001 > 102 then
        display_sign(50, {"零號墓碑", "此為"})
    elseif var_0001 == 0 then
        display_sign(50, {"", "他斷氣處", "就葬在", "長眠於此", "無名氏"})
    elseif var_0001 == 1 then
        display_sign(50, {"深表遺憾", "大拇指", "對你的", "Garth"})
    elseif var_0001 == 2 then
        display_sign(50, {"", "永伴其身", "青春芳華", "M 夫人："})
    elseif var_0001 == 3 then
        display_sign(50, {"", "直到永遠", "安息長眠", "願其英靈", "Julius"})
    elseif var_0001 == 4 then
        display_sign(50, {"", "中士之職", "卒時官拜", "長眠於此", "Argent"})
    elseif var_0001 == 5 then
        display_sign(50, {"", "屈指算盡", "早已被人", "他的時日", "Darek"})
    elseif var_0001 == 6 then
        display_sign(50, {"", "我們心中", "永遠留存", "他的話語", "Malc"})
    elseif var_0001 == 7 then
        display_sign(50, {"", "", "展翅高飛", "願其靈魂", "Nina"})
    elseif var_0001 == 8 then
        display_sign(50, {"沒講完", "他始終", "那個笑話", "Bart"})
    elseif var_0001 == 9 then
        display_sign(50, {"之花", "嬌嫩柔美", "一朵", "Ann"})
    elseif var_0001 == 10 then
        display_sign(50, {"", "共存亡", "一同沉沒", "誓與船艦", "Dallas"})
    elseif var_0001 == 11 then
        display_sign(50, {"帥氣極了", "粉紅色真是", "他穿起", "Alan"})
    elseif var_0001 == 12 then
        display_sign(50, {"", "一枝筆下", "竟殞命於", "長眠於此", "Ken"})
    elseif var_0001 == 13 then
        display_sign(50, {"一枝鉛筆", "仍緊握著", "至死手中", "Jeff D."})
    elseif var_0001 == 14 then
        display_sign(50, {"太銳利了", "實在是", "那些音符", "Martin"})
    elseif var_0001 == 15 then
        display_sign(50, {"", "光耀名單", "無愧其名", "Tony B."})
    elseif var_0001 == 16 then
        display_sign(50, {"", "徹底駕馭", "反被法術", "Philip"})
    elseif var_0001 == 17 then
        display_sign(50, {"最後一刻", "直到生命", "一路歡笑", "Chuckles"})
    elseif var_0001 == 18 then
        display_sign(50, {"屁股一口", "大惡獸 Gump", "狠咬了", "Art D."})
    elseif var_0001 == 19 then
        display_sign(50, {"奇才", "眾人眼中的", "他是我們", "Jim G."})
    elseif var_0001 == 20 then
        display_sign(50, {"兼飛毛腿", "叛逆者", "生前是個", "Will"})
    elseif var_0001 == 21 then
        display_sign(50, {"Gump 的苦戰", "敗於與", "早早陣亡", "Mike 先生"})
    elseif var_0001 == 22 then
        display_sign(50, {"", "如此清醒", "長眠竟讓他", "真奇特", "Paul"})
    elseif var_0001 == 23 then
        display_sign(50, {"", "原子級死法", "來一場", "他曾要求", "Zack"})
    elseif var_0001 == 24 then
        display_sign(50, {"", "犧牲品", "手底下的", "惡毒命運", "Phil S."})
    elseif var_0001 == 25 then
        display_sign(50, {"輻射外洩", "危險警告：", "Jeff W."})
    elseif var_0001 == 26 then
        display_sign(50, {"來源", "的上佳", "Gump 素材", "Tony Z."})
    elseif var_0001 == 27 then
        display_sign(50, {"受了點輕傷", "他只是", "我們原以為", "Bill B."})
    elseif var_0001 == 28 then
        display_sign(50, {"受害者", "特邀客串", "Charles C."})
    elseif var_0001 == 29 then
        display_sign(50, {"就此封筆", "敬愛之人", "Danny"})
    elseif var_0001 == 30 then
        display_sign(50, {"更加翠綠", "墳頭的青草", "有他長眠", "Bob"})
    elseif var_0001 == 31 then
        display_sign(50, {"真的完了", "這下她是", "Donna"})
    elseif var_0001 == 32 then
        display_sign(50, {"", "長眠於此", "如畫卷般", "才華洋溢", "Karl"})
    elseif var_0001 == 33 then
        display_sign(50, {"角色", "極具爆發力的", "一個", "Chris D."})
    elseif var_0001 == 34 then
        display_sign(50, {"", "安然離去", "帶著微笑", "Glen"})
    elseif var_0001 == 35 then
        display_sign(50, {"結局", "精彩絕倫的", "迎來了", "Bruce L."})
    elseif var_0001 == 36 then
        display_sign(50, {"", "最後一口氣", "他嚥下了", "Loubet"})
    elseif var_0001 == 37 then
        display_sign(50, {"不復返", "終究一去", "盼了許久", "Micael P."})
    elseif var_0001 == 38 then
        display_sign(50, {"散場了", "已經", "這場派對", "Jake"})
    elseif var_0001 == 39 then
        display_sign(50, {"", "臉孔的男人", "擁有千張", "Gary W."})
    elseif var_0001 == 40 then
        display_sign(50, {"一生", "充實飽滿的", "它度過了", "The Beast"})
    elseif var_0001 == 41 then
        display_sign(50, {"過勞而死", "皆因工作", "長眠於此", "Kirk"})
    elseif var_0001 == 42 then
        display_sign(50, {"對手", "可敬的", "一位", "Targ"})
    elseif var_0001 == 43 then
        display_sign(50, {"", "閃耀動人", "曾如水晶般", "長眠於此", "Mystral"})
    elseif var_0001 == 44 then
        display_sign(50, {"", "又有何不可", "長眠於此", "Marc"})
    elseif var_0001 == 45 then
        display_sign(50, {"", "音樂締造者", "那位", "Nenad"})
    elseif var_0001 == 46 then
        display_sign(50, {"", "永遠做不完", "他的工作", "長眠於此", "John"})
    elseif var_0001 == 47 then
        display_sign(50, {"", "親手殺了他", "正是我們", "Bruce A."})
    elseif var_0001 == 48 then
        display_sign(50, {"", "載入上膛", "遊戲早已被", "渾然不知", "Eric"})
    elseif var_0001 == 49 then
        display_sign(50, {"", "遠遠不夠", "區區世界", "Raymond"})
    elseif var_0001 == 50 then
        display_sign(50, {"", "Garriot 之手", "殞命於", "Beth"})
    elseif var_0001 == 51 then
        display_sign(50, {"吞食", "澳洲野犬", "慘遭", "Jack"})
    elseif var_0001 == 52 then
        display_sign(50, {"", "被處絞刑", "因毒殺情人", "Michelle"})
    elseif var_0001 == 53 then
        display_sign(50, {"", "", "明朝亦逝", "今日已逝", "Scott H."})
    elseif var_0001 == 54 then
        display_sign(50, {"", "吞下肚", "巨獸魔怪", "慘遭", "Brian"})
    elseif var_0001 == 55 then
        display_sign(50, {"最後一刻", "管理直到", "一路撐持", "Sherry C."})
    elseif var_0001 == 56 then
        display_sign(50, {"第一要務", "永遠是她的", "品質至上", "Karen"})
    elseif var_0001 == 57 then
        display_sign(50, {"仍四處漫遊", "此處之地", "吾雖長眠", "J. Shelton"})
    elseif var_0001 == 58 then
        display_sign(50, {"長眠地下", "槍口高壓", "食不果腹", "Marco"})
    elseif var_0001 == 59 then
        display_sign(50, {"優雅儀態", "天鵝般的", "她曾擁有", "Lynn"})
    elseif var_0001 == 60 then
        display_sign(50, {"快燒起來了", "我的白髮", "淨化我吧", "Chenault"})
    elseif var_0001 == 61 then
        display_sign(50, {"Cocopuff", "與 TC", "敬 Dizzy", "J. Crippen"})
    elseif var_0001 == 62 then
        display_sign(50, {"墓碑", "這座無名的", "Tim"})
    elseif var_0001 == 63 then
        display_sign(50, {"炸飛了", "火球術", "被 Grog 的", "Nathan"})
    elseif var_0001 == 64 then
        display_sign(50, {"「什麼」？", "我剛才喝了", "最後遺言：", "James N."})
    elseif var_0001 == 65 then
        display_sign(50, {"也累垮了", "全都測完了", "長眠於此", "Ben"})
    elseif var_0001 == 66 then
        display_sign(50, {"一把戰斧", "埋進了", "腦袋裡", "Scott"})
    elseif var_0001 == 67 then
        display_sign(50, {"我走了", "我看過", "我來過", "Duke"})
    elseif var_0001 == 68 then
        display_sign(50, {"", "皆適宜付印", "一切內容", "Mike H."})
    elseif var_0001 == 69 then
        display_sign(50, {"溫暖陽光", "眾人帶來了", "她為我們", "Robin"})
    elseif var_0001 == 70 then
        display_sign(50, {"", "一頭霧水", "搞懂線索", "始終沒能", "Andrew M."})
    elseif var_0001 == 71 then
        display_sign(50, {"極了", "真是美味", "這頓飯", "Wayne S."})
    elseif var_0001 == 72 then
        display_sign(50, {"送達彼岸", "已被妥善", "Craig C."})
    elseif var_0001 == 73 then
        display_sign(50, {"親口進食", "卻從未", "被人餵飽", "Jeff F."})
    elseif var_0001 == 74 then
        display_sign(50, {"", "精神食糧", "發人深省的", "W. Hagy"})
    elseif var_0001 == 75 then
        display_sign(50, {"翩然抵達", "滿懷禮物", "攜帶著", "M. Stevens"})
    elseif var_0001 == 76 then
        display_sign(50, {"", "之人", "帶來晚餐", "為眾人", "Michelle G."})
    elseif var_0001 == 77 then
        display_sign(50, {"食物", "就是那份", "他本人", "Brian S."})
    elseif var_0001 == 78 then
        display_sign(50, {"", "晚餐的 D", "正是代表", "此處的 D", "Jackie D."})
    elseif var_0001 == 79 then
        display_sign(50, {"", "一道傷痕", "上留下了", "在完美紀錄", "B. Adams"})
    elseif var_0001 == 80 then
        display_sign(50, {"地底之下", "如今眠於", "的好夥伴", "為人良善", "Hal"})
    elseif var_0001 == 81 then
        display_sign(50, {"始終如一", "翻來覆去", "的好夥伴", "人類最忠實", "Rover"})
    elseif var_0001 == 82 then
        display_sign(50, {"", "永不消逝", "摯愛", "亙古不變的", "Felcore"})
    elseif var_0001 == 83 then
        display_sign(50, {"", "已經掛了", "他當然", "正是此人", "Tony Morse"})
    elseif var_0001 == 84 then
        display_sign(50, {"", "實在太噁心", "這位在此", "Salamon", "Larry"})
    elseif var_0001 == 85 then
        display_sign(50, {"Faltran", "此人便是", "McDonald", "Darren"})
    elseif var_0001 == 86 then
        display_sign(50, {"", "客死他鄉", "Chilton 一家", "遠離了", "Kevin B."})
    elseif var_0001 == 87 then
        display_sign(50, {"", "蟲豸食糧", "雙雙化作", "Michael", "Beth 與"})
    elseif var_0001 == 88 then
        display_sign(50, {"英勇成仁", "光榮赴死", "A. H."})
    elseif var_0001 == 89 then
        display_sign(50, {"一去不返", "去了又去", "就這樣", "John T."})
    elseif var_0001 == 90 then
        display_sign(50, {"", "於此處", "已安裝", "Rey"})
    elseif var_0001 == 91 then
        display_sign(50, {"", "受此一死者", "比他更應", "世上再無", "Rhoode"})
    elseif var_0001 == 92 then
        display_sign(50, {"", "深深懷念", "她都令人", "時時刻刻", "Jasner"})
    elseif var_0001 == 93 then
        display_sign(50, {"長躺於此", "死後如今", "滿口謊言", "生前在此", "Wampol"})
    elseif var_0001 == 94 then
        display_sign(50, {"", "無情拒絕", "戀人的", "受創於", "Destra"})
    elseif var_0001 == 95 then
        display_sign(50, {"", "入土下葬", "腳穿戰靴", "Mendar"})
    elseif var_0001 == 96 then
        display_sign(50, {"", "如此動人", "從未顯得", "蒼老歲月", "Greghim"})
    elseif var_0001 == 97 then
        display_sign(50, {"追思不已", "如今卻讓人", "受人懷念", "往昔未曾", "Sarnan"})
    elseif var_0001 == 98 then
        display_sign(50, {"", "附魔宗師", "偉大的", "當代最為", "Erlemar"})
    elseif var_0001 == 99 then
        display_sign(50, {"", "我被征服了", "我看過", "我來過", "Galler"})
    elseif var_0001 == 100 then
        display_sign(50, {"蟲豸食糧", "卻永世化作", "一日女王", "只當了", "Elgeleth"})
    elseif var_0001 == 101 then
        display_sign(50, {"停歇", "永遠不會", "這裡的歌聲", "Pantor"})
    elseif var_0001 == 102 then
        display_sign(50, {"", "", "長眠於此", "父親與尊師", "敬愛的"})
    end
    return
end