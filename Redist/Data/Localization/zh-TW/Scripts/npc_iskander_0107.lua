--- Best guess: Manages Iskander's dialogue, a cyclops hero in a dungeon, discussing his tribe, heroic past, and a tetrahedron riddle, with flag-based interactions and name-based responses.
function npc_iskander_0107(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 0 then
        return
    end

    start_conversation()
    switch_talk_to(107)
    var_0000 = get_player_name()
    var_0001 = "聖者"
    var_0002 = get_lord_or_lady()
    if not get_flag(719) then
        add_dialogue("你看見一隻龐大的獨眼巨人。牠看著你，有些煩躁地眨了眨那隻獨眼。")
        set_flag(719, true)
    else
        add_dialogue("「你有何貴幹？」Iskander 說道。")
    end
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(731) then
        add_answer("Eiko 與 Amanda")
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
            add_dialogue("「吾乃鐵心氏族之成員，Valador 的第十一子。人們稱我為 Iskander。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我的獨眼巨人族人稱我為英雄，而你們許多人類則說我是怪物。毫無疑問，真相正介於兩者之間。」")
            add_answer({"怪物", "英雄"})
        elseif answer == "英雄" then
            add_dialogue("「一百八十九年前，當七位凝視者親王施展魔法竊取我族領袖的眼睛時，我親手將他們斬殺；但那已成陳年往事，如今再無足輕重了。」")
            remove_answer("英雄")
            add_answer({"陳年往事", "眼睛", "部族"})
        elseif answer == "怪物" then
            add_dialogue("「有好幾次，那些誤以為我族只配任人掠奪的人類闖入者，都在我手下迎來了悽慘的結局。但我與你並無過節。」他停頓下來仔細打量著你。「至少目前沒有。」")
            remove_answer("怪物")
            add_answer("你")
        elseif answer == "你" then
            add_dialogue("「你已知曉吾名，而我仍未知你的名諱。我喜歡知道自己在與何人對話。請問尊姓大名？」")
            var_0003 = utility_select_option_string_1035({var_0000, var_0001})
            if var_0003 == var_0001 then
                add_dialogue("「我早聽聞過你的大名，聖者。我知道你過往曾與我族發生衝突，但我也聽過你諸多英勇與心靈探索的傳說，我相信你是一位公正而高潔之人。你可以稱我為朋友。」")
                set_flag(726, true)
            elseif var_0003 == var_0000 then
                add_dialogue("「很高興認識你， " .. var_0000 .. ".\"")
                set_flag(725, true)
            end
            remove_answer("你")
        elseif answer == "部族" then
            add_dialogue("「我族是群寧靜的子民。他們在多岩的土地上耕作，同時也是技藝精湛的工具匠人。我受命前來為他們尋找新的家園。」")
            remove_answer("部族")
            add_answer("家園")
        elseif answer == "眼睛" then
            add_dialogue("「對不列顛尼亞某些粗鄙的種族而言，獨眼巨人的眼睛被視為極品佳餚。曾有兩次，邪惡的怪物企圖奪走我的眼睛，而我也兩度以牠們的心臟為食。」")
            remove_answer("眼睛")
        elseif answer == "陳年往事" then
            add_dialogue("「後來他們稱我為『奇蹟小子』。將近一百年間，那成了眾人皆知的綽號。當他們不再這麼叫我時，我真是感激涕零！」")
            remove_answer("陳年往事")
            add_answer("奇蹟小子")
        elseif answer == "奇蹟小子" then
            add_dialogue("Iskander 瞇起獨眼看著你。「休想再提那個綽號！」")
            remove_answer("奇蹟小子")
        elseif answer == "家園" then
            add_dialogue("「我的村莊遠在數十日路程之外。那裡的族人渴望能有一處與周遭環境和平共處之地。我尚未找到這樣的地方，但我會踏遍四方，直到尋得為止。」")
            remove_answer("家園")
            add_answer({"踏遍四方", "和平"})
        elseif answer == "和平" then
            add_dialogue("「儘管我才兩百零六歲——以我族而言並不算長壽——但我的心已如垂暮老者。英雄的冒險對我已無絲毫吸引力。我渴望與族人安頓下來，每日照料田地，或在工坊中打造器物。」")
            remove_answer("和平")
        elseif answer == "踏遍四方" then
            add_dialogue("「我的尋覓將我帶到了這處可怕之地。我原誤以為此地魔法失效，應當相對安全。豈料我卻在此被一個駭人的謎團所困。」")
            remove_answer("踏遍四方")
            add_answer({"謎團", "魔法"})
        elseif answer == "謎團" then
            add_dialogue("「當時我站在此處某間房的門口，看見了一幅巨大的正四面體幻象。當我試圖靠近時，一陣失憶浪潮席捲而來。回過神時，我又站在了門口，其餘的一切皆不復記憶。」")
            remove_answer("謎團")
            add_answer({"失憶", "正四面體"})
        elseif answer == "正四面體" then
            add_dialogue("「我想這正是你們人類用來稱呼四面多面體的詞彙。」")
            remove_answer("正四面體")
        elseif answer == "失憶" then
            add_dialogue("「每次我試圖靠近那正四面體，同樣的失憶浪潮便會襲來。我不知這究竟是何種邪惡魔法。」")
            remove_answer("失憶")
            add_answer("邪惡魔法")
        elseif answer == "邪惡魔法" then
            if get_flag(3) then
                add_dialogue("「既然你已摧毀了那神祕的正四面體，我將完成對這處地方的探索。我有種預感，我所尋覓的家園仍在極遠之處，但誰也說不準指引我前去的下一道線索會在何方。」")
            elseif get_flag(726) then
                add_dialogue("「或許你能解開這個謎團。至今我仍無能為力。但在它的祕密揭曉之前，我會一直留在這裡。」")
            elseif get_flag(725) then
                add_dialogue("「我警告你，此地並不安全，其中潛藏著未知的兇險。或許你最好還是離開這地方。」")
            end
            remove_answer("邪惡魔法")
        elseif answer == "魔法" then
            if not get_flag(3) then
                add_dialogue("「想來你必已知曉，魔法已不再如往昔般運作。有人說魔法的時代已經終結。果真如此，我只怕這世上再無我族的容身之地。」")
            else
                add_dialogue("「當然，如今你已摧毀了正四面體，一切魔法皆已恢復如初。我為你的英勇壯舉致賀！」")
            end
            remove_answer("魔法")
        elseif answer == "Eiko 與 Amanda" then
            add_dialogue("「是的，我聽過那些名字。那是一直追捕我以尋求復仇的兩名戰士之名。他們說我殺了他們的父親，我必須向你坦承，這確是事實。我的確殺了他們的父親。」")
            remove_answer("Eiko 與 Amanda")
            add_answer({"殺了他們的父親", "復仇"})
        elseif answer == "復仇" then
            add_dialogue("「我知道 Eiko 與 Amanda 為了復仇已追蹤我許久。我倒要說，就讓他們來吧。我不會坐以待斃，也不會逃避他們。當他們找到我時，儘管放馬過來向我討回公道。若他們贏了，那是命中註定；若他們敗了，我亦無怨無悔。」")
            remove_answer("復仇")
        elseif answer == "殺了他們的父親" then
            add_dialogue("「他們父親的名諱是 Kalideth。他罹患了法師狂症，無緣無故便向我發動襲擊。不知為何，他將魔法的失效歸咎於我族。他自身的魔力依然相當強大，我在那場交鋒中險象環生。我是出於自衛才殺了 Kalideth，但我本意並非取他性命。我希望這世上仍能留存一絲魔法，而我對他逝世的哀悼並不亞於任何人。」")
            set_flag(4, true)
            remove_answer("殺了他們的父親")
        elseif answer == "告辭" then
            break
        end
    end
    if get_flag(726) then
        add_dialogue("「再會了，聖者。」")
        return
    elseif get_flag(725) then
        add_dialogue("「再會了， " .. var_0000 .. ".\"")
    else
        add_dialogue("「再會。」")
    end
    return
end