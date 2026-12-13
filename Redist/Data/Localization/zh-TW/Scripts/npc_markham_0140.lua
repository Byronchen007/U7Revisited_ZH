--- Best guess: Manages Markham's dialogue, a ghostly barkeep at the Keg O' Spirits in Skara Brae, discussing the town's destruction, Horance's control, and refusing to be a sacrifice, with flag-based interactions and banter with other ghosts.
function npc_markham_0140(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid ~= 1 then
        if eventid == 0 then
            return
        end
        return
    end

    start_conversation()
    switch_talk_to(140)
    if not get_flag(436) then
        add_dialogue("這個亡靈男子直直看著你，目光卻彷彿穿透了你。雖然他顯然能察覺周遭環境，但你十分確定他根本沒看見你。")
        return
    end
    if get_flag(458) then
        var_0000 = "Paulette"
    else
        var_0000 = "女侍"
    end
    var_0001 = "這不全是他的錯"
    var_0002 = false
    if get_flag(408) then
        add_answer("犧牲")
    end
    var_0003 = get_schedule_time() -- part of the day (0-7)
    var_0004 = get_schedule_type(140)
    if not get_flag(426) and (var_0003 == 0 or var_0003 == 1) then
        if var_0004 == 14 then
            add_dialogue("你試著與這位發福的幽靈攀談，但他似乎與你及周遭的一切都格格不入。")
            return
        elseif var_0004 ~= 16 then
            add_dialogue("這個體格魁梧的幽靈看起來有些動搖，口齒也略顯含糊地說道：「失陪了，大人。我現在頭痛得要裂開了，不介意的話，咱們晚點再聊吧？」~~說完，他便用雙手揉起太陽穴。")
            return
        end
    end
    var_0005 = npc_id_in_party(144)
    if var_0005 then
        add_dialogue("「哦，你好啊，Rowena 夫人。真高興又見到妳了。看到妳那張美麗的臉龐，真是給老頭子我心裡帶來一縷陽光啊。」他笑著說道。")
        switch_talk_to(144)
        add_dialogue("她優雅地屈膝行禮，微笑回應。~~「你好，Markham。看到這一切可怕的遭遇也沒能讓你忘記稱讚女士，真是太好了。」")
        _hide_npc(144)
        switch_talk_to(140)
    end
    var_0006 = npc_id_in_party(147)
    if var_0006 then
        add_dialogue("「哦，呃，市長你好啊。我還以為你一直待在市政廳裡頭呢。嗯，呃，很高興再見到你。」")
        switch_talk_to(147)
        add_dialogue("「是啊，嗯，我也很高興再見到你。」")
        _hide_npc(147)
        switch_talk_to(140)
        set_flag(445, true)
    end
    if not get_flag(452) then
        add_dialogue("這位肥胖的亡靈酒保咧嘴露出一個駭人的大笑容向你招呼道：「來吧，外鄉人。坐到老 Markham 這兒來，跟我說說你的旅途見聞。這地方現在可不常有客人上門了。」")
        set_flag(452, true)
    else
        add_dialogue("Markham 向你招呼，隨即一口飲盡一大杯店裡的烈酒。「歡迎啊，我的朋友。來坐會兒，用你那妙趣橫生的機智，替我這永恆的歲月添點樂子吧。」他露出只有半腐爛的亡靈才擠得出來的迷人微笑。")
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
            add_dialogue("這位壯碩的殭屍用手背擦了擦嘴。「俺就是 Markham，『酒桶』Markham。」他拍了拍自己扛著的大酒桶。")
            var_0007 = npc_id_in_party(145)
            if var_0007 and get_flag(441) and not get_flag(420) then
                if not var_0002 then
                    _hide_npc(146)
                end
                switch_talk_to(145)
                add_dialogue("可愛的 " .. var_0000 .. " 漫步走過來，拍了拍 Markham 那頗具份量的肚子。「沒錯，他就是『酒桶』Markham。」她低頭對著這位年長的男子甜美地笑了笑。")
                _hide_npc(145)
                switch_talk_to(140)
                add_dialogue("「鬧夠了沒！」Markham 拍了一下那位漂亮年輕女子幽靈般的臀部。~~「去做點正事，幫我拿一塊鹿腿肉來。」她咯咯笑著轉身離去。他帶著愉快的神情看向你說道：「我真拿這丫頭沒辦法。」")
            end
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「這還用說，我經營著這家氣派的酒館——『靈酒桶』。」他神情忽然嚴肅了起來，「以前這兒可是吸引全不列顛尼亞的人上門，無論是石像鬼還是人類都一樣。直到那場大火發生為止。」")
            add_answer({"大火", "靈酒桶"})
        elseif answer == "大火" then
            add_dialogue("他露出一副不太自在的神情：「Caine 把整座鎮子炸得四分五裂，如今我們全都被困在這裡，成了 Horance 那混帳的奴隸。」他呆滯的瞳孔中閃現出微小的藍色火焰，隨即在他恢復鎮定後熄滅。")
            add_answer({"Horance", "Caine"})
            var_0008 = npc_id_in_party(146)
            if var_0008 and get_flag(442) then
                switch_talk_to(146)
                add_dialogue("「拜託，Markham，對 Caine 抱持一點憐憫吧。他當時是想創造什麼來拯救這座城鎮，才犯下了那個致命的錯誤。」這位蒼白的幽靈顯得十分苦惱。")
                _hide_npc(146)
                switch_talk_to(140)
                var_0002 = true
                var_0001 = "你說得對，Quen，"
            end
            add_dialogue("「喔，我想 " .. var_0001 .. " 他當時的確是想幫我們，結果卻引來了地獄之火。只是想到自己在壯年時期就這樣死去，實在令我耿耿於懷。」他那副狡黠的笑容再度點亮了幽靈般的面容。")
            remove_answer("大火")
        elseif answer == "Caine" then
            add_dialogue("他那張毀容的臉上浮現出厭惡的神情。「那個受苦的靈魂至今仍在他自己愚蠢的錯誤所炸出的坑洞裡徘徊。不過我勸你別靠近他，他腦子有點瘋瘋癲癲的，你懂的。」他從身旁的大酒桶重新斟滿酒杯，一口氣灌下了大半杯酒。")
            add_answer("受苦的靈魂")
            remove_answer("Caine")
        elseif answer == "受苦的靈魂" then
            add_dialogue("「那是我們 Skara Brae 其他人給他取的外號——『受苦者』，」他有些尷尬地咧嘴一笑。")
            remove_answer("受苦的靈魂")
            add_answer("Skara Brae")
        elseif answer == "Skara Brae" then
            add_dialogue("「這就是你腳下這座島的名字。」他搖了搖頭。")
            remove_answer("Skara Brae")
        elseif answer == "Horance" then
            add_dialogue("「打從我來到 Skara Brae 的這許多年來，他一直是個胡言亂語的瘋子，整天唸些荒唐的順口溜、發出瘋狂的大笑。~~「後來有天晚上，星空萬里無雲，我們卻全都聽見了雷鳴，我記得那天好像還是滿月……」他露出若有所思的神情，「總之，就像我說的，先是傳來那陣雷聲，接著從北邊岬角的高塔——也就是 Horance 的黑暗之塔——傳出了深沉陰暗的笑聲。」說到這兒，他沉默了片刻。")
            if not var_0002 then
                switch_talk_to(146)
                add_dialogue("這位蒼白的幽靈湊上前來低聲說道：「那些事發生的時候，我早就活在亡者的半生半死世界裡了。打那之後，我就一直感覺到那座高塔傳來一股詭異的牽引力。」")
                _hide_npc(146)
                switch_talk_to(140)
            end
            add_dialogue("他抿了一口酒後繼續說道：「接著，更糟的事發生了……當時我正出去巡視牛群，忽然聽見一陣彷彿呻吟般的聲響。聲音是從東邊傳來的，於是我往那邊望去，就是墓園那方向，你知道的。結果你猜我看到了什麼？~~「我告訴你我看到了什麼。那些墳墓一個個裂開，裡頭的人就像趕著要去哪裡似的爬了出來。」他瞪大雙眼，仰頭又喝了一口酒。")
            remove_answer("Horance")
        elseif answer == "靈酒桶" then
            add_dialogue("他看起來流露出真切的哀傷，說道：「這地方曾經是我的驕傲與喜悅。『靈酒桶』的名號響遍整個不列顛尼亞，甚至還傳到其他幾個地方。唉，雖然現在看起來不怎麼樣，但在全盛時期，貴族、騎士、吟遊詩人和商賈都曾是這裡的座上賓。當然啦，也少不了一些三教九流之輩。」他向你眨了眨眼，精氣神看起來依舊不減當年。")
            remove_answer("靈酒桶")
        elseif answer == "犧牲" then
            if not get_flag(410) then
                add_dialogue("你向他說明必須有人做出犧牲，才能進入靈魂之井。聽完後，Markham 似乎陷入了長長的深思。~~「所以說，你是想叫我像三月野兔一樣發瘋，直接跳進那個……什麼靈魂之井裡？」他難以置信地看著你。~~「聽好了。打從我還是個年輕小夥子以後，我就再也沒有過那種勇氣了。打那時起我也學會了點分寸。你的犧牲者還是另請高明吧。」")
                set_flag(410, true)
            else
                add_dialogue("「行了行了，我都已經告訴過你了，我沒興趣。」他對你的死纏爛打顯得有些不悅。")
                return
            end
            remove_answer("犧牲")
        elseif answer == "告辭" then
            add_dialogue("「哦，你要走了嗎？好吧，路上小心。還有，當心外頭那些行屍走肉。它們當中有些傢伙對自己現在這副德行很不滿意，而且找人發洩起來可不會挑對象。」")
            return
        end
    end
end