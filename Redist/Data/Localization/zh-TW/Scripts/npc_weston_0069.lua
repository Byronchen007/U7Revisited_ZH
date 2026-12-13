--- Best guess: Handles dialogue with Weston, a prisoner in Britain's jail, discussing his theft of apples, poverty in Paws, and social inequities, asking the player to appeal to Lord British for his release.
function npc_weston_0069(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(69)
    var_0000 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    var_0001 = find_nearest(1, 394, 356) --- Guess: Checks player identity
    if not get_flag(198) then
        add_dialogue("你看見一個徹底心灰意冷的年輕男子，正淒慘地被囚禁在鐵欄杆後面。")
        set_flag(198, true)
    else
        add_dialogue("「又見面了， " .. var_0000 .. "，」Weston 說道。")
    end
    while true do
        coroutine.yield()
        var_0002 = get_answer()
        if var_0002 == "姓名" then
            add_dialogue("「我叫 Weston。」")
            remove_answer("姓名")
        elseif var_0002 == "職業" then
            add_dialogue("「只要我還被關在這座大牢裡等死，我就沒有什麼職業可言。」")
            if var_0001 then
                second_speaker(258, 0, "「你的差事就是為自己犯下的罪行付出代價。」")
            end
            add_answer("牢獄")
        elseif var_0002 == "牢獄" then
            add_dialogue("「我的罪名是從皇家果園偷竊蘋果。這事我確實做了，我也坦然承認。倘若重來一次、處境依舊如此，我還是會這麼做。」")
            if var_0001 then
                second_speaker(258, 0, "「啊哈！這傢伙不但是個不知悔改的罪犯，簡直還是個潛在的慣竊！看來把他關進這兒真是關對地方、又關得正是時候啊。」")
            end
            remove_answer("牢獄")
            add_answer({"處境", "偷竊蘋果"})
        elseif var_0002 == "偷竊蘋果" then
            add_dialogue("「我原本是想花錢買的，但果園管理員 Figg 開出了一個天價，我敢肯定他打算把那筆錢中飽私囊。所以，沒錯，我承認是我偷了蘋果。」")
            if var_0001 then
                second_speaker(258, 0, "「瞧瞧這些尋常罪犯，總是把自己不道德的行徑怪罪到別人頭上，卻對自身的過錯矢口否認！這小子真是無藥可救。」")
            end
            remove_answer("偷竊蘋果")
            add_answer({"承認", "Figg"})
        elseif var_0002 == "Figg" then
            add_dialogue("「我十分確定，他未經不列顛王的同意，就擅自將一籃籃的水果免費送給友誼會。」")
            set_flag(148, true)
            if var_0001 then
                second_speaker(258, 0, "「你不該聽信這種顯而易見的誹謗， " .. var_0000 .. "！這純屬道聽塗說！」")
            end
            remove_answer("Figg")
        elseif var_0002 == "承認" then
            add_dialogue("「我唯一後悔的，就是當初沒試著偷點更值錢的東西，而且沒能順利逃之夭夭。」")
            remove_answer("承認")
        elseif var_0002 == "處境" then
            add_dialogue("「我並不是 Britain 人， " .. var_0000 .. "。我來自 Paws，這也是他們覺得可以隨意欺負我的另一個原因。」")
            if var_0001 then
                second_speaker(258, 0, "「這名囚犯來自 Paws！我他媽早猜到了！說起來還算難得，他進城將近一整天才動手偷東西。以 Paws 的居民來說，這已經算是最老實的了！」")
            end
            remove_answer("處境")
            add_answer("Paws")
        elseif var_0002 == "Paws" then
            add_dialogue("「Paws 是個會讓你感受到貧窮如寒冰般緊緊揪住心頭的城鎮。」")
            remove_answer("Paws")
            add_answer({"貧窮", "城鎮"})
            if var_0001 then
                second_speaker(258, 0, "「噢，見鬼了！我猜他接下來又要開始向我們細數他那悲慘的一生了吧！能不能等我掏出手帕再講，免得我哭天搶地打斷了你啊！」")
            end
        elseif var_0002 == "城鎮" then
            add_dialogue("「不久之前，Paws 還是一座繁榮純樸的濱海村落。但隨著 Britain 規模不斷擴大，我們當地大多數的商號都搬去了那裡。我們變成了一個務農小鎮，而長達七年的乾旱更是重創了我們，至今仍未恢復元氣。」")
            remove_answer("城鎮")
        elseif var_0002 == "貧窮" then
            add_dialogue("「我無意怨天尤人，但我的家人都住在 Paws——我的妻子 Alina 與我的孩子 Cassie。他們當時快餓死了，我才來到 Britain 為他們尋找食物。」")
            if var_0001 then
                second_speaker(258, 0, "「喂，少來這套！別拿貧窮當作你走上犯罪之路的藉口！我父親當年窮得全家都快吃土了，可他照樣把我教養得正正派派。我告訴你，只要他稍微懷疑我做了什麼壞事，準把我揍得屁滾尿流！」")
            end
            remove_answer("貧窮")
            add_answer({"飢餓", "家人"})
        elseif var_0002 == "家人" then
            add_dialogue("「我不奢求替自己博取任何憐憫，我已經認罪了。但我的性命並不只屬於我一個人，也屬於我的妻子與家人。少了我的話，他們將承受難以忍受的苦難，甚至可能活不下去。」")
            remove_answer("家人")
        elseif var_0002 == "飢餓" then
            add_dialogue("「雖然有些蠢貨會持相反意見，但不列顛尼亞的百姓正被階級制度的殘酷暴政壓得喘不過氣來。少數人坐擁享之不盡的財富，卻有許多人夜夜餓著肚子入睡。我的妻子和女兒便是其中之二。」")
            if var_0001 then
                second_speaker(258, 0, "「哦，這倒提醒了我，快到我的放飯時間了！聽說今天農夫市集的鱒魚特別美味呢。」")
            end
            remove_answer("飢餓")
            add_answer({"階級制度", "蠢貨"})
        elseif var_0002 == "蠢貨" then
            add_dialogue("「像我們這位守衛好朋友一樣的蠢貨，總想叫我們相信不列顛尼亞兩百多年來從未改變，彷彿我們可以假裝所有問題都不存在般過日子。我告訴你，打從一開始造成這些問題的，正是這種人。」")
            remove_answer("蠢貨")
        elseif var_0002 == "階級制度" then
            add_dialogue("「雖然我深信不列顛王是位公正賢明的君主，但他肯定對王國內發生的種種實情一無所知。他絕不可能容忍如此不公之事。」")
            if var_0001 then
                second_speaker(258, 0, "「夠了！你廢話說太多了！整天喋喋不休地扯什麼該死的階級制度！哼，照這樣下去，你下一句大概就要說是社會逼你犯罪的了。從來沒聽誰感謝過我們維持法律與秩序，沒有，當然沒有！反倒把全天下的同情都給了那些真正威脅社會的危險法外之徒。」")
            end
            add_dialogue("「你願意替我向不列顛王陳情嗎？我敢打賭他根本不知道我的案子！拜託你！你願意去跟他說一聲嗎？」")
            var_0002 = select_option()
            if var_0002 then
                add_dialogue("「哦，太感謝你了，聖者！我與我妻子、女兒的命運，如今全掌握在你手中了！」")
                set_flag(205, true)
            else
                add_dialogue("Weston 低下頭來。「那你還跟我說話做什麼？走開吧，留我一個人自生自滅好了。」")
                abort()
            end
            remove_answer("階級制度")
        elseif var_0002 == "告辭" then
            break
        end
    end
    add_dialogue("「感謝你前來探望我。」")
end