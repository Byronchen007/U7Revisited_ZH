--- Best guess: Manages Balayna's dialogue, the Fellowship clerk in Moonglow, discussing her role, the organization's tenets, and Rankin's doubts, with a flag-based reaction to a poisoned liqueur and Fellowship membership checks.
function npc_balayna_0156(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(156)
        end
        return
    end

    start_conversation()
    switch_talk_to(156)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    var_0002 = get_schedule_time() -- part of the day (0-7)
    var_0003 = false
    add_answer({"告辭", "友誼會", "職業", "姓名"})
    if get_flag(526) then
        add_answer("香甜酒")
    end
    if var_0002 == 7 then
        var_0004 = utility_distance_under_20_1020(-250, 156)
        if var_0004 then
            add_dialogue("她怒目而視，將一根手指豎在唇邊，示意要你安靜。")
        else
            add_dialogue("「我現在不能說話，我必須趕去參加友誼會的集會。」")
        end
        return
    end
    if not get_flag(509) then
        add_dialogue("你看到一名神情十分嚴肅的女子。")
        set_flag(509, true)
    else
        add_dialogue("「有什麼我可以效勞的嗎， " .. var_0000 .. "?\"")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("她懷疑地看了你一眼。「我叫 Balayna。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是 Moonglow 友誼會分會的書記。」")
            add_answer({"Moonglow", "書記"})
        elseif answer == "書記" then
            add_dialogue("「我的職責是在集會期間做紀錄，並執行本分會的各項決議。」")
            remove_answer("書記")
            add_answer("集會")
        elseif answer == "香甜酒" then
            var_0005 = remove_party_items(false, 30, 359, 749, 1)
            if var_0005 then
                add_dialogue("「這是什麼？」她問道，從你手中接過小藥瓶。她打開瓶蓋嗅了嗅。「品質非常上乘。真不知他為何……」話未說完，她突然緊揪住喉嚨喘息起來。你注意到一縷輕煙正從她手中滑落灑出的藥瓶口緩緩升起。她在窒息中倒地身亡。")
                set_flag(525, true)
                kill_npc(get_npc_name(156))
                return
            else
                add_dialogue("「恐怕我必須先親眼見到你所指之物，才能回答你的問題。」")
                remove_answer("香甜酒")
            end
        elseif answer == "集會" then
            var_0006 = is_player_wearing_fellowship_medallion()
            if var_0006 then
                add_dialogue("她狐疑地盯著你。")
            end
            add_dialogue("「我們的集會照慣例在晚上九點舉行。在 Rankin 發表訓話之後，大家便會一同討論友誼會為我們的生活帶來了哪些美好的提升。」")
            if not var_0003 then
                add_answer("Rankin")
            end
            remove_answer("集會")
        elseif answer == "Moonglow" then
            add_dialogue("「這裡似乎是個……適合開設分會的地方。Moonglow 有許多良善的市民。」")
            add_answer({"市民", "良善"})
            remove_answer("Moonglow")
        elseif answer == "良善" then
            add_dialogue("她對這番話顯得有些驚訝。「嗯，我相信這裡許多人都擁有堅定的心智與品格。他們正是友誼會所需要的人才，能夠走出去將指引與繁榮散播到整個不列顛尼亞。」")
            remove_answer("良善")
            add_answer({"繁榮", "指引"})
        elseif answer == "指引" then
            add_dialogue("「許多人都缺乏達到自身最高潛能所需的紀律。」")
            remove_answer("指引")
        elseif answer == "繁榮" then
            add_dialogue("「友誼會的宗旨，正是為了豐富每一位居住在這片美麗土地上之人的生活。」")
            remove_answer("繁榮")
        elseif answer == "市民" then
            add_dialogue("「我公務繁忙，在這裡認識的人寥寥無幾。酒館老闆 Phearcy 是社區裡相當傑出的成員，農夫 Tolemac 也是。Tolemac 的朋友 Morz 雖然害羞，風評卻很不錯。此外，Morz 還有個兄弟。」她抬起眼，若有所思地說：「還是說那是 Tolemac 的兄弟呢？~~「我不太確定他究竟是誰的兄弟，但我確定我對他所知甚少。」她輕哼了一聲。")
            remove_answer("市民")
        elseif answer == "友誼會" then
            var_0006 = is_player_wearing_fellowship_medallion()
            if var_0006 then
                add_dialogue("「我們在 Moonglow 的分會已經成立大約五年了。Rankin 從一開始就在這裡，而我則是幾個月前才來到這個分會任職。」")
                if not var_0003 then
                    add_answer("Rankin")
                end
            else
                add_dialogue("「友誼會是一個追求靈性探索的社團，致力於激發人類潛能的最高境界。我們透過內在力量三位一體來倡導新現實主義。此外，我們也籌辦許多慶典活動，並為窮苦之人經營收容所。~~「Rankin 是我們 Moonglow 分會的會長，他能解答你的疑問。」")
                add_answer("三位一體")
            end
            remove_answer("友誼會")
        elseif answer == "三位一體" then
            add_dialogue("所謂三位一體，基本上就是三項準則；只要將這三者融會貫通並付諸實行，便能使個人在人生中更易獲得創造力、滿足感與成功。")
            add_answer("準則")
            remove_answer("三位一體")
        elseif answer == "準則" then
            add_dialogue("「這三項準則分別是：『追求團結』、『信任你的兄弟——與姐妹』，以及『德行先於回報』。」")
            add_answer({"德行", "信任", "追求"})
            remove_answer("準則")
        elseif answer == "追求" then
            add_dialogue("「簡言之，這意味著人與人之間的合作不僅本身就是發揮人類潛能的理想途徑，更能促進整個過程的實現。」")
            remove_answer("追求")
        elseif answer == "信任" then
            add_dialogue("「這條教義闡明了生而為人，我們皆無二致，彼此之間的仇恨與恐懼毫無建設性可言。事實上，那只會帶來毀滅。」")
            remove_answer("信任")
        elseif answer == "德行" then
            add_dialogue("「這基本上是說，每個人都應該努力使自己配得上人生中所渴望的事物。這句話常被誤引為『你會得到你應得的報應』，但那樣往往帶有負面的含義。」")
            remove_answer("德行")
        elseif answer == "Rankin" then
            add_dialogue("「他是我們 Moonglow 分會的會長。」~~她謹慎地環顧四周。「你只是途經這座城市，沒錯吧？之後還會前往另一座城市——或許是 Britain？」她又瞥了一眼四周，似乎在留意著什麼。最後，她傾身向前，壓低聲音說道：~~「我不太確定 Rankin 是否配得上他的職位。就在 Rankin 說服新成員 Tolemac 入會之前，我曾聽見他們兩人的談話。他坦承自己對友誼會心存疑慮。他對 Tolemac 說，他覺得友誼會或許只是在驅使成員變成任人擺布的綿羊，而那些真正『掌權』的人不過是群騙子，純粹是為了錢財而來。你對此事有何看法？」她說完後向後靠去。")
            set_flag(472, true)
            var_0003 = true
            remove_answer("Rankin")
        elseif answer == "告辭" then
            if get_flag(472) then
                add_dialogue("「再會了， " .. var_0000 .. "。記住我對你說過的話。」")
            else
                add_dialogue("「再會了， " .. var_0000 .. ".\"")
            end
            break
        end
    end
end