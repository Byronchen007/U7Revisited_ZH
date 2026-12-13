--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=54, Kylista)
function npc_kylista_0054(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(54)
        start_conversation()
        add_dialogue("「我真的很感激你能來看我，")
        add_dialogue("！所有人都把我忘了。我在這裡好孤單…」")
        add_dialogue("「你這與『美』之敵為伍的人，讓我背脊發涼！")
        add_answer({"陰謀", "孤單", "哥布林", "美之真理", "Pomdirgun", "風暴", "假先知", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "陰謀" then
                add_dialogue("「我現在明白了，Voldin 船長和他的手下透過被稱為神諭( Oracle )的騙局，利用了我。」")
                add_dialogue("「我們當然這麼做了，祭司。男人總是比弱女子更有優勢…」")
                add_dialogue("「安靜，Voldin。你已經跌到谷底了，就像我一樣。」")
                add_dialogue("「我怎麼會這麼天真？我從來都不是他們計畫的一部分，只是一個工具。」")
                remove_answer("陰謀")
            elseif answer == "孤單" then
                add_dialogue("「Voldin 不算——他是個野獸。我需要的是陪伴…」")
                add_dialogue("「常來看我，")
                add_dialogue("。妳能來到這地牢看我，我真的很感動。」")
                add_dialogue("「也許我們可以成為朋友。」")
                remove_answer("孤單")
            elseif answer == "哥布林" then
                add_dialogue("「完全是『美』的對立面！哥布林是粗俗的野蠻人，不懂欣賞『美』，也不懂美之真理( Beauty's truth )。」")
                remove_answer("哥布林")
            elseif answer == "美之真理" then
                add_dialogue("「所有美好的事物都擁有一種內在的『美』，吸引著所有生物。」")
                add_dialogue("「對哥布林這種邪惡、醜陋的怪物來說，『美』是一個謊言。對 Pomdirgun 來說，『美』是必須被消滅的東西，而不是被珍惜的。」")
                remove_answer("美之真理")
            elseif answer == "Pomdirgun" then
                add_dialogue("「Pomdirgun 是所有令人作嘔事物的縮影。他崛起，將哥布林團結起來對抗所有美好而美麗( Beautiful )的事物。」")
                add_dialogue("「上天已經厭倦了我們偏離美之真理( Beauty's truth )。他們派 Pomdirgun 來消滅那些未能達到標準的人。」")
                remove_answer("Pomdirgun")
            elseif answer == "風暴" then
                add_dialogue("「這是另一個跡象，顯示上天對我們與假先知來往感到不悅！」")
                add_dialogue("「我們允許腐敗進入我們的城市，探訪『美』的核心。甚至有人鼓勵它滋長。現在我們必須為我們的過犯付出代價。」")
                add_dialogue("「一旦我們被降卑到只能看見『美』時，風暴就會停止，幼鹿城( Fawn )將再次繁榮。但只要任何不實信仰的痕跡還存在，懲罰就會持續。」")
                remove_answer("風暴")
            elseif answer == "假先知" then
                add_dialogue("「那些自稱是不列顛( Britannians )人的人——居住在城市東北門外的水手們——是假先知！」")
                add_dialogue("「我們以為他們是可憐、困惑的海員，值得我們接納。但我們被騙了！他們帶來的全是謊言！」")
                add_dialogue("「那個叫 Leon 的人譴責『美』只是友誼會真理的影子！然後——然後——風暴就來了！來懲罰那些敢說出這種褻瀆之語的人！」")
                add_dialogue("「直到這些褻瀆者存在的禍害從『美』的臉上被抹去，風暴才不會結束！」")
                remove_answer("假先知")
            else
                break
            end
        end
        end_conversation()
    end
end
