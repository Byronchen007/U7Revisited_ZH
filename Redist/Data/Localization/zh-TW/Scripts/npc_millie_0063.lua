--- Best guess: Manages Millie's dialogue, a Fellowship recruiter discussing the organization, her brother Thad, and the Meditation Retreat, with flag-based progression and random Fellowship slogans.
function npc_millie_0063(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    if eventid ~= 1 then
        if eventid == 0 then
            var_0002 = get_schedule_time() -- part of the day (0-7)
            var_0005 = get_schedule_type(get_npc_name(63))
            var_0006 = random2(4, 1)
            if var_0005 == 12 then
                if var_0006 == 1 then
                    var_0007 = "今晚有友誼會聚會！」"
                elseif var_0006 == 2 then
                    var_0007 = "「力求團結！」"
                elseif var_0006 == 3 then
                    var_0007 = "「信賴弟兄！」"
                elseif var_0006 == 4 then
                    var_0007 = "「有德方受賞！」"
                end
                bark(63, var_0007)
            else
                utility_npc_random_bark_1070(63)
            end
        end
        add_dialogue("「我們待會兒見！說不定今晚的友誼會聚會上就能見到你呢！」")
        return
    end

    start_conversation()
    switch_talk_to(63)
    var_0000 = get_lord_or_lady()
    var_0001 = is_player_wearing_fellowship_medallion()
    var_0002 = get_schedule_time() -- part of the day (0-7)
    if var_0002 == 7 then
        var_0003 = utility_distance_under_20_1020(26, 63)
        if var_0003 then
            add_dialogue("Millie 無視你試圖引起她注意的舉動，又回去專注地觀看友誼會的儀式了。")
            return
        elseif get_flag(218) then
            add_dialogue("Millie 看起來心神不寧。「Batlin 以前從未缺席過聚會。他到底想怎樣？難道要『我』來主持聚會嗎？」")
        else
            add_dialogue("「抱歉，我現在不能跟你說話！我參加友誼會聚會快遲到了！」")
            return
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(321) then
        add_answer("Thad")
    end
    if not get_flag(192) then
        add_dialogue("你看見一位模樣可愛的女子，當她察覺你在看她時，立刻綻放出燦爛的笑容。")
        set_flag(192, true)
    else
        add_dialogue("「很高興能再次與你交談，」Millie 說道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫 Millie，」她害羞地咯咯笑著說。")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我想我算不上有一份正式職業，但這真的有那麼糟嗎？我是友誼會的成員，整天都在向人宣講關於他們的事。」")
            add_answer({"交談", "友誼會"})
        elseif answer == "友誼會" then
            if var_0001 then
                add_dialogue("「看來我們有著一樣的職業呢！」她被自己的玩笑逗笑了。「難道你也是整天把時間花在向人們宣講友誼會嗎？如果是這樣的話，你可得另找一個街角去站才行！」Millie 皺起臉龐，露出一絲不悅。")
            else
                add_dialogue("「你知道友誼會是什麼嗎？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    add_dialogue("「哦，我看你其實並不太清楚吧！」")
                    utility_ship_1049()
                    remove_answer("友誼會")
                    add_answer("理念")
                else
                    utility_ship_1049()
                    remove_answer("友誼會")
                    add_answer("理念")
                end
            end
        elseif answer == "理念" then
            utility_ship_1050()
            add_dialogue("「如果你願意的話，今晚可以來友誼會會堂參加聚會。九點整準時開始。只要告訴他們你是我的貴賓就行了。希望待會兒能在那裡見到你。」Millie 咯咯一笑，害羞地別過頭去。")
            remove_answer("理念")
        elseif answer == "交談" then
            add_dialogue("「我把所有時間都花在招募……呃，我是說傳播友誼會的福音上。這可比找一份工作好多了！這一切都是我在冥想靜修院學到的。」")
            remove_answer("交談")
            add_answer("冥想靜修院")
        elseif answer == "冥想靜修院" then
            add_dialogue("「那座靜修院位於不列顛尼亞南部、靠近 Serpent's Hold 的一座島嶼上。大多數新加入友誼會的成員都會到那裡待上一陣子，學習本會的教義。人們也能在靜修院學會聆聽『那道聲音』。」")
            add_answer("那道聲音")
            remove_answer("冥想靜修院")
            set_flag(139, true)
        elseif answer == "那道聲音" then
            add_dialogue("「友誼會的成員內心都會有一道聲音對他們說話。我還沒能聽見，但我正為此努力著。或許我得再去冥想靜修院多待幾天才能聽見吧。不過 Batlin 告訴我別氣餒，他說等我修養得足夠配得上時，自然就會聽見了。」")
            remove_answer("那道聲音")
            set_flag(138, true)
        elseif answer == "Thad" then
            add_dialogue("Millie 翻了個白眼。「你見過我哥哥了？真是可憐啊！我看他簡直該被送進精神病院去！他深信是友誼會綁架了我，還用魅惑術讓我追隨他們。哼，我可是出於自由意志、毫不猶豫地加入的，而且這一切好玩極了！根本沒人逼我！Thad 去見鬼吧！媽媽總說他是家裡最衝動的一個！」")
            remove_answer("Thad")
        elseif answer == "告辭" then
            break
        end
    end
    return
end