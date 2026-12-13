--- Best guess: Displays various signs and messages based on item quality, ranging from location names to gravestones and warnings, used for world-building and navigation.
function object_sign_0379(eventid, objectref)
    local var_0000, var_0001
    var_0000 = get_player_name()
    var_0001 = get_object_quality(objectref)
    if var_0001 > 151 then
        open_book(1, {"", "告示牌", "有效之", "此非"})
    elseif var_0001 == 0 then
        open_book(1, {"", "", "鍍金蜥蜴酒館", "來此暢飲"})
    elseif var_0001 == 1 then
        open_book(1, {"", "", "人口：47", "斯卡拉布雷"})
    elseif var_0001 == 2 then
        open_book(1, {"特林西克"})
    elseif var_0001 == 3 then
        open_book(1, {"", "酒館", "榮耀獵犬"})
    elseif var_0001 == 4 then
        open_book(1, {"會堂", "友誼會"})
    elseif var_0001 == 5 then
        open_book(1, {"不列顛"})
    elseif var_0001 == 6 then
        open_book(1, {"", "《聖者試煉》", "Raymundo 鉅獻", "即將獻映："})
    elseif var_0001 == 7 then
        open_book(1, {"", "", "您的座位", "立即預訂"})
    elseif var_0001 == 8 then
        open_book(1, {"博物館", "皇家"})
    elseif var_0001 == 9 then
        open_book(1, {"", "", "音樂廳"})
    elseif var_0001 == 11 then
        open_book(1, {"", "", "旅人客棧"})
    elseif var_0001 == 12 then
        open_book(1, {"", "Iolo 弓箭鋪"})
    elseif var_0001 == 13 then
        open_book(1, {"", "酒館", "藍野豬"})
    elseif var_0001 == 14 then
        open_book(1, {"", "Gaye 服飾店"})
    elseif var_0001 == 15 then
        open_book(1, {"", "軍械庫", "北極星"})
    elseif var_0001 == 16 then
        open_book(1, {"", "酒館", "橡木槳"})
    elseif var_0001 == 17 then
        open_book(1, {"麵包坊"})
    elseif var_0001 == 18 then
        open_book(1, {"珠寶店"})
    elseif var_0001 == 19 then
        open_book(1, {"市集", "農夫"})
    elseif var_0001 == 20 then
        open_book(1, {"藥劑鋪"})
    elseif var_0001 == 21 then
        open_book(1, {"鑄幣廠", "皇家"})
    elseif var_0001 == 22 then
        open_book(1, {"", "", "治療師 Csil"})
    elseif var_0001 == 23 then
        open_book(1, {"雜貨鋪"})
    elseif var_0001 == 24 then
        open_book(1, {"果園", "皇家"})
    elseif var_0001 == 25 then
        open_book(1, {"爾乃聖者乎？", "——", "力量考驗"})
    elseif var_0001 == 26 then
        open_book(1, {"", "木偶戲", "潘趣與茱蒂"})
    elseif var_0001 == 27 then
        open_book(1, {"炸魚薯條"})
    elseif var_0001 == 28 then
        open_book(1, {"科夫"})
    elseif var_0001 == 29 then
        open_book(1, {"", "翡翠館"})
    elseif var_0001 == 30 then
        open_book(1, {"出入客棧"})
    elseif var_0001 == 31 then
        open_book(1, {"", "戀人步道"})
    elseif var_0001 == 32 then
        open_book(1, {"", "海盜灣"})
    elseif var_0001 == 33 then
        open_book(1, {"大浴場"})
    elseif var_0001 == 34 then
        open_book(1, {"", "", "博弈之家"})
    elseif var_0001 == 35 then
        open_book(1, {"", "酒館", "墮落處女"})
    elseif var_0001 == 36 then
        open_book(1, {"Budo 商行"})
    elseif var_0001 == 37 then
        open_book(1, {"靜修院", "冥想"})
    elseif var_0001 == 44 then
        open_book(1, {"由此前進"})
    elseif var_0001 == 52 then
        open_book(1, {"萊西姆"})
    elseif var_0001 == 53 then
        open_book(1, {"", "", "神聖碼頭"})
    elseif var_0001 == 54 then
        open_book(1, {"", "酒館", "友善無賴"})
    elseif var_0001 == 55 then
        open_book(1, {"", "酒館", "鍍金蜥蜴"})
    elseif var_0001 == 56 then
        open_book(1, {"治療所"})
    elseif var_0001 == 57 then
        open_book(1, {"", "Eldroth 雜貨鋪"})
    elseif var_0001 == 58 then
        open_book(1, {"", "", "百貨之家"})
    elseif var_0001 == 59 then
        open_book(1, {"", "礦業公司", "不列顛尼亞"})
    elseif var_0001 == 60 then
        open_book(1, {"分部", "米諾克"})
    elseif var_0001 == 61 then
        open_book(1, {"訓練師"})
    elseif var_0001 == 62 then
        open_book(1, {"學者居"})
    elseif var_0001 == 63 then
        open_book(1, {"市政廳"})
    elseif var_0001 == 64 then
        open_book(1, {"", "Wis-Sur 魔法屋"})
    elseif var_0001 == 65 then
        open_book(1, {"天文台"})
    elseif var_0001 == 66 then
        open_book(1, {"維斯珀"})
    elseif var_0001 == 67 then
        open_book(1, {"月光鎮"})
    elseif var_0001 == 68 then
        open_book(1, {"特爾芬"})
    elseif var_0001 == 69 then
        open_book(1, {"", "巨蛇堡"})
    elseif var_0001 == 70 then
        open_book(1, {"修道院", "共情"})
    elseif var_0001 == 71 then
        open_book(1, {"傑洛姆"})
    elseif var_0001 == 72 then
        open_book(1, {"米諾克"})
    elseif var_0001 == 73 then
        open_book(1, {"殯儀館"})
    elseif var_0001 == 74 then
        open_book(1, {"", "", "高等法院", "不列顛尼亞"})
    elseif var_0001 == 75 then
        open_book(1, {"監獄"})
    elseif var_0001 == 76 then
        open_book(1, {"", "酒館", "端莊少女"})
    elseif var_0001 == 77 then
        open_book(1, {"軍械庫"})
    elseif var_0001 == 78 then
        open_book(1, {"鐵匠鋪"})
    elseif var_0001 == 79 then
        open_book(1, {"", "娛樂中心"})
    elseif var_0001 == 80 then
        open_book(1, {"", "", "知識殿堂"})
    elseif var_0001 == 81 then
        open_book(1, {"", "聖者", "你好啊，"})
    elseif var_0001 == 82 then
        open_book(1, {"親臨現場", "聖者們", "今晚 9-12 時"})
    elseif var_0001 == 83 then
        open_book(1, {"為何？", "要問", "為何"})
    elseif var_0001 == 84 then
        open_book(1, {"", "", "榮譽街"})
    elseif var_0001 == 85 then
        open_book(1, {"", "聖騎士路"})
    elseif var_0001 == 86 then
        open_book(1, {"", "", "大道", "友誼會"})
    elseif var_0001 == 87 then
        open_book(1, {"", "寡婦步道"})
    elseif var_0001 == 88 then
        open_book(1, {"", "Harold 迴廊"})
    elseif var_0001 == 89 then
        open_book(1, {"愚者路"})
    elseif var_0001 == 90 then
        open_book(1, {"", "白刃路"})
    elseif var_0001 == 91 then
        open_book(1, {"濱海街"})
    elseif var_0001 == 92 then
        open_book(1, {"", "聖杯大道"})
    elseif var_0001 == 93 then
        open_book(1, {"", "雙灣街"})
    elseif var_0001 == 94 then
        open_book(1, {"", "", "西城牆路"})
    elseif var_0001 == 95 then
        open_book(1, {"", "", "東城牆路"})
    elseif var_0001 == 96 then
        open_book(1, {"", "", "北城牆路"})
    elseif var_0001 == 97 then
        open_book(1, {"", "", "南城牆路"})
    elseif var_0001 == 98 then
        open_book(1, {"", "英雄大道"})
    elseif var_0001 == 99 then
        open_book(1, {"", "Iolo 南路"})
    elseif var_0001 == 100 then
        open_book(1, {"波茲"})
    elseif var_0001 == 101 then
        open_book(1, {"", "鹹狗酒館"})
    elseif var_0001 == 102 then
        open_book(1, {"收容所", "友誼會"})
    elseif var_0001 == 103 then
        open_book(1, {"分部", "維斯珀"})
    elseif var_0001 == 104 then
        open_book(1, {"", "酒館", "格紋木塞"})
    elseif var_0001 == 105 then
        open_book(1, {"公會", "藝術家"})
    elseif var_0001 == 106 then
        open_book(1, {"", "客棧", "木床板凳"})
    elseif var_0001 == 107 then
        open_book(1, {"", "", "圖書館", "傷痕"})
    elseif var_0001 == 108 then
        open_book(1, {"", "Carlyn 服飾店"})
    elseif var_0001 == 109 then
        open_book(1, {"", "Richard 大師", "長眠著", "此牆之內"})
    elseif var_0001 == 110 then
        open_book(1, {"城堡路"})
    elseif var_0001 == 111 then
        open_book(1, {"", "", "不列顛王巷"})
    elseif var_0001 == 112 then
        open_book(1, {"貴族路"})
    elseif var_0001 == 113 then
        open_book(1, {"", "西端大道"})
    elseif var_0001 == 114 then
        open_book(1, {"榛樹巷"})
    elseif var_0001 == 115 then
        open_book(1, {"", "北側", "公園廣場"})
    elseif var_0001 == 116 then
        open_book(1, {"", "南側", "公園廣場"})
    elseif var_0001 == 117 then
        open_book(1, {"", "市集街"})
    elseif var_0001 == 118 then
        open_book(1, {"", "黃金大道"})
    elseif var_0001 == 119 then
        open_book(1, {"", "中央大道"})
    elseif var_0001 == 120 then
        open_book(1, {"", "尖刺巷"})
    elseif var_0001 == 121 then
        open_book(1, {"", "聖者大道"})
    elseif var_0001 == 122 then
        open_book(1, {"", "馬廄巷"})
    elseif var_0001 == 123 then
        open_book(1, {"", "", "東端大道"})
    elseif var_0001 == 124 then
        open_book(1, {"", "農莊路"})
    elseif var_0001 == 125 then
        open_book(1, {"", "金塊街"})
    elseif var_0001 == 126 then
        open_book(1, {"", "清涼灣"})
    elseif var_0001 == 127 then
        open_book(1, {"", "", "北端大道"})
    elseif var_0001 == 128 then
        open_book(1, {"", "", "金眼大道"})
    elseif var_0001 == 129 then
        open_book(1, {"", "", "黑暗高塔", "通往"})
    elseif var_0001 == 130 then
        open_book(1, {"", "山崩落石", "小心"})
    elseif var_0001 == 131 then
        open_book(1, {"", "進入", "切勿", "危險："})
    elseif var_0001 == 132 then
        open_book(1, {"", "", "老一號"})
    elseif var_0001 == 133 then
        open_book(1, {"", "巫妖", "釋放", "切勿"})
    elseif var_0001 == 134 then
        open_book(1, {"", "內有怪物", "當心"})
    elseif var_0001 == 135 then
        open_book(1, {"墓區", "貧民"})
    elseif var_0001 == 136 then
        open_book(1, {"", "靈魂", "靈魂中之", "Manrik"})
    elseif var_0001 == 137 then
        open_book(1, {"筆墨難書", "哀慟之情", "Jules", "長眠於此"})
    elseif var_0001 == 138 then
        open_book(1, {"悲劇", "實乃一場", "她的離世", "Morgan"})
    elseif var_0001 == 139 then
        open_book(1, {"", "眾人之摯友", "Kethian", "長眠於此"})
    elseif var_0001 == 140 then
        open_book(1, {"更為深邃", "較其身軀", "其靈魂", "Wadley"})
    elseif var_0001 == 141 then
        open_book(1, {"", "契合之靈", "Jenna", "長眠於此"})
    elseif var_0001 == 142 then
        open_book(1, {"", "此路不通"})
    elseif var_0001 == 143 then
        open_book(1, {"", "斯卡拉布雷", "前往"})
    elseif var_0001 == 144 then
        open_book(1, {"", "", "王座", "守護者"})
    elseif var_0001 == 145 then
        open_book(1, {"", "往不列顛", "向北"})
    elseif var_0001 == 146 then
        open_book(1, {"拉桿", "拉下"})
    elseif var_0001 == 147 then
        open_book(1, {"", "又一圈", "一圈"})
    elseif var_0001 == 148 then
        open_book(1, {"", "出口"})
    elseif var_0001 == 149 then
        open_book(1, {"", "門扉開啟", "請保持"})
    elseif var_0001 == 150 then
        open_book(1, {"", "Selwyn 高塔"})
    elseif var_0001 == 151 then
        open_book(1, {"", "火焰前進", "循著"})
    end
end