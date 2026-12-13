--- Best guess: Manages a scripted Fellowship play performance, promoting their philosophy through a theatrical narrative, with NPC interactions and flag setting.
--- " ~~" in BG dialogue strings marks a new add_dialogue bubble (split so text fits the box).
function utility_ship_0967()
    -- Called from Paul's conversation (already start_conversation()'d).
    -- Just queue dialogue into the active conversation; do not push another.
    local var_0000, var_0001

    -- Split BG " ~~" verse markers into separate dialogue entries.
    local function add_verses(text)
        local start = 1
        while true do
            local i, j = string.find(text, " ~~", start, true)
            if not i then
                local rest = string.sub(text, start)
                if rest ~= "" then
                    add_dialogue(rest)
                end
                break
            end
            local part = string.sub(text, start, i - 1)
            if part ~= "" then
                add_dialogue(part)
            end
            start = j + 1
        end
    end

    switch_talk_to(233)
    -- Companions comment only when actually in the party (Iolo=1, Spark=2).
    var_0000 = npc_id_in_party(1) or npc_id_in_party(1)
    var_0001 = npc_id_in_party(2) or npc_id_in_party(2)
    add_dialogue("隨著演員們各就各位並戴上面具，你也坐定準備觀賞這場戲劇。")
    if var_0001 then
        second_speaker(2, 0, "Spark 在你耳邊低語：「真希望這裡有賣糖蘋果的糖果商！」")
    end
    add_dialogue("樂聲響起，拉開了戲劇序幕， Paul 站上舞台中央向觀眾致意。")
    add_verses("「歡迎觀賞這齣戲， ~~人生百態盡在其中。 ~~這是一則悲慘的故事， ~~一名男子失去了愛妻。")
    add_verses("「但故事不必如此哀傷， ~~只要有友誼會在此相伴。 ~~內在力量三位一體， ~~教人再無畏懼之憂。」")
    hide_npc(233)
    switch_talk_to(235)
    add_dialogue("Paul 退到一旁， Dustin 隨即登台。 Meryl 躺在他面前的地上，擺出一副宛如死去的姿態。")
    add_verses("「毀滅降臨！絕望深淵！死神無情！ ~~我摯愛的妻子已撒手人寰！ ~~惡疾無情地奪走了她， ~~只留給我一曲哀歌相伴。」")
    add_dialogue("Dustin 雙手掩面，做出啜泣的動作。就在他哭泣時， Meryl 如鬼魅般從「死亡」中起身，向 Dustin 說起話來。")
    switch_talk_to(234)
    add_verses("「我的夫君，我的摯愛！ ~~切莫絕望！絕境並未降臨！ ~~你必將振作起來，超越這一切， ~~擺脫這般憂鬱與陰霾！」")
    switch_talk_to(235)
    add_verses("「是誰在對我說話？ ~~難道真的是她嗎？ ~~抑或我真已陷入瘋狂？ ~~可除了她，又『還能』是誰呢？」")
    switch_talk_to(234)
    add_verses("「我的夫君，你務必傾聽。 ~~慰藉就在你觸手可及之處。 ~~你只需前去尋訪他們—— ~~唯有他們能伸出援手——那就是友誼會！」")
    hide_npc(234)
    switch_talk_to(235)
    add_dialogue("Meryl 飄然退場，留下 Dustin 獨自一人。")
    add_verses("「她說的是友誼會？ ~~可我哪裡需要它呢？ ~~我有八大美德與諸位治療師， ~~有這些相伴，旁人何足道哉！」")
    switch_talk_to(233)
    add_dialogue("Paul 與 Meryl 一同重返舞台，此時 Meryl 換上了另一副面具。")
    add_verses("「這正是你大錯特錯之處！ ~~友誼會正是為了助你而存在！ ~~內在力量三位一體就在這裡， ~~賜予你眾志成城的歸屬感！」")
    add_verses("「現在就加入我們，你必將親眼見證。 ~~與眾位兄弟攜手並進，共襄盛舉， ~~弘揚本會的崇高信條—— ~~你將成為更臻完美之人。」")
    add_dialogue("接著是一段精心編排的啞劇橋段，演繹著 Dustin 如何加入友誼會，從 Paul 飾演的「分會長」手中領取徽章，並接受 Meryl 的祝賀。")
    add_verses("「時刻致力於團結一心， ~~歷經百般磨難仍要信賴你的兄弟， ~~因為唯有功德在先，方能換得回報， ~~聆聽我們的箴言——這一切必將應驗！」")
    switch_talk_to(235)
    add_verses("「我願將半數家財獻予你們！ ~~我將遵從你們的旨意並靜候佳音。 ~~我的回報終有一日會降臨， ~~將我從這悲慘的命運中解救出來。」")
    add_dialogue("Dustin 比出付錢給 Paul 的動作。 Paul 退場後， Dustin 便在舞台上躺下，做出入睡的樣子。")
    add_dialogue("片刻之後， Meryl 走上舞台，繞著 Dustin 的身體起舞，並在他身上灑下某種閃閃發光的粉末。")
    if var_0000 then
        second_speaker(1, 0, "Iolo 低聲對你說：「我特別欣賞這場戲的視覺效果。不過劇本倒是薄弱了些，你覺得呢？」")
    end
    add_dialogue("Meryl 離開舞台後， Dustin 「醒了過來」。你瞧，他在睡覺的地方旁發現了一個袋子，打開一看，裡頭竟是一大袋金幣！")
    add_verses("「以不列顛王之名起誓！ ~~這就是我的回報！竟從天而降！ ~~我夜裡聽見的聲音果真沒錯， ~~我再也不用為這悲苦的人生發愁了！")
    add_verses("「那聲音在夢中向我低語， ~~那正是我『內在』的聲音，如此動聽。 ~~如今我擁有了一位伴侶與供養者， ~~以及一位我真心敬重的主人。」")
    add_dialogue("演員的用詞讓你心中猛然一震——「同伴」、「供給者」與「主人」。你猛然意識到自己以前曾聽過這些稱呼。")
    if var_0001 then
        second_speaker(2, 0, "「這真是爛透了。」")
    end
    add_dialogue("Paul 與 Meryl 走到台上與 Dustin 會合，三人手牽著手。")
    switch_talk_to(233)
    add_verses("「友誼會能賜予你人生的目標， ~~加入我們是你唯一的抉擇， ~~全心投身於我們正義的事業吧， ~~去尋得你那內在的聲音。」")
    add_dialogue("此時演員們鞠躬謝幕，你才明白這就是結局，於是禮貌性地鼓掌致意。")
    set_flag(10, true)
    if var_0000 then
        second_speaker(1, 0, "「他們說的那個聲音是什麼意思？我不太明白。這齣戲真讓人摸不著頭緒，我一點也不喜歡。」")
        second_speaker(1, 0, "「我們簡直是浪費時間又浪費錢！下次我再也不會讓你決定要看什麼餘興節目了！」")
    end
    return
end
