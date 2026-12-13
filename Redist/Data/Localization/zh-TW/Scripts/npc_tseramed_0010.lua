--- Tseramed (NPC 10) — woodsman of Yew. Introductions, Fellowship, forest lore, join/leave.
function npc_tseramed_0010(eventid, objectref)
    if eventid ~= 1 then
        return
    end

    start_conversation()
    switch_talk_to(10)

    local player_name = get_player_name()
    local lord_or_lady = get_lord_or_lady()
    local party_names = get_party_members()
    local party_size = 0
    if type(party_names) == "table" then
        party_size = #party_names
    end
    local in_party = npc_id_in_party(10)
    local fellowship_leader = is_player_female() and "Elizabeth" or "Abraham"
    local traveller_s = party_size > 1 and "們" or ""
    local epithet = get_flag(350) and "高貴的法師" or "英勇的戰士"
    if get_flag(349) then
        epithet = "卑劣的騙徒"
    end

    local tseramed_ref = get_npc_name(10)
    local slime_near = find_nearby(0, 13, 529, tseramed_ref)
    local foxes_near = find_nearby(0, 13, 510, tseramed_ref)
    local harpies_near = find_nearby(0, 13, 532, tseramed_ref)
    local bees_near = find_nearby(0, 20, 494, tseramed_ref)
    local hermits_present = get_flag(228) or get_flag(229)

    local function nearby_any(results)
        return type(results) == "table" and #results > 0
    end

    -- Still angry from a prior deception and identity never cleared.
    if not get_flag(29) and get_flag(349) then
        npc_deception_apology_1010(player_name, fellowship_leader)
        abort()
    end

    local offered_join = false
    local talked_job = false
    local talked_mountains = false
    local talked_caves = false
    local talked_forest = false
    local talked_slime = false
    local talked_foxes = false
    local told_fox_story = false
    local talked_bees = false
    local talked_hermits = false
    local unlocked_fellowship = false
    local leaving = false

    if in_party then
        npc_shamino_forgiveness_1012(party_size, player_name)
        if not hermits_present then
            add_answer("隱士")
        end
        if not nearby_any(slime_near) then
            add_answer("史萊姆")
        end
        if not nearby_any(foxes_near) then
            add_answer("狐狸")
        end
        if not nearby_any(harpies_near) then
            add_answer("鷹身女妖")
        end
        if nearby_any(bees_near) then
            add_dialogue("「只要我們還有我可靠的箭矢在手，就不必擔心這些蜜蜂。」")
            add_answer("蜜蜂")
        end
        add_answer("友誼會")
        unlocked_fellowship = true
    else
        add_dialogue("「向你問好，旅人" .. traveller_s .. ".\"")
    end

    add_answer({"告辭", "職業", "姓名"})
    if get_flag(29) and party_size == 1 then
        set_flag(351, true)
    end
    if not get_flag(354) and in_party then
        add_answer(fellowship_leader)
    end
    if not get_flag(351) and party_size > 1 and get_flag(29) then
        add_answer("引薦")
    end
    if in_party then
        add_answer("離隊")
        remove_answer("入隊")
    end

    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            -- First resume after yield can return a non-string; re-read the global.
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end

        if answer == "姓名" then
            remove_answer("姓名")
            if get_flag(29) then
                add_dialogue("「我是林人 Tseramed。你是一個 " .. epithet .. ".\"")
            else
                add_dialogue("「我名叫 Tseramed。你們是友誼會的成員嗎？請問閣下尊姓大名？」")
                save_answers()
                add_answer({"友誼會", player_name})
                if not get_flag(353) then
                    add_answer("聖者")
                end
            end
        elseif answer == "聖者" then
            remove_answer("聖者")
            set_flag(353, true)
            add_dialogue("「聖者！真是奇逢。告訴我，聖者，閣下尊姓大名？」")
            add_answer(player_name)
        elseif answer == player_name then
            remove_answer(player_name)
            set_flag(29, true)
            add_dialogue("「幸會， " .. player_name .. "\"")
            if get_flag(353) then
                add_dialogue("你的氣度高雅不凡。")
            end
            if party_size == 1 then
                set_flag(351, true)
            end
            restore_answers()
            if not get_flag(351) then
                add_dialogue("或許你能將我引薦給你的同伴們？」")
                add_answer("引薦")
            end
        elseif answer == "友誼會" then
            remove_answer("友誼會")
            if not get_flag(29) then
                if in_party or get_flag(354) then
                    add_dialogue("「我不信任友誼會，尤其是對 " .. fellowship_leader .. ".\"")
                    add_answer(fellowship_leader)
                else
                    add_dialogue("「我對友誼會毫無好感。等我對你更了解些，我們再來談這件事。」")
                end
            else
                add_dialogue("「是的。或許我此刻正對著聲名顯赫的 " .. fellowship_leader .. "?\"")
                add_answer(fellowship_leader)
            end
        elseif answer == fellowship_leader then
            remove_answer(fellowship_leader)
            if get_flag(29) then
                add_dialogue("「不久之前，友誼會開始將其勢力散播至整個不列顛尼亞。")
                add_dialogue("「在草創初期，他們吸引了許多聰慧且滿懷熱忱的年輕人，其中便包含我的摯愛 Lady M.。")
                add_dialogue("像她這樣聰慧的女子，在會中平步青雲也是理所當然。她的直屬上司正是 " .. fellowship_leader .. ".")
                add_dialogue("在一個漆黑的夜晚，她突染重病。據我的朋友們所言， " .. fellowship_leader .. " 禁止她前去向當地的治療師求診。等我得知消息時，她早已香消玉殞了。")
                add_dialogue("她如今長眠於 Yew 的墓園之中，願她安息。我踏遍這片大地尋找 " .. fellowship_leader .. "，卻始終未能尋獲我的獵物。事實上，每當我逼近目標時，他們總已消聲匿跡！我的追尋永遠不會真正結束。」")
                add_answer({"Lady M.", "Yew"})
            else
                restore_answers()
                set_flag(349, true)
                local tarnish = get_flag(353) and "你玷污了聖者之名！" or ""
                add_dialogue("「惡徒， " .. tarnish .. " 我並未忘記你犯下的過錯，也沒有忘記隨之而來的惡行。")
                add_dialogue("噢，你這如同瀝青般漆黑的靈魂！」")
                npc_deception_apology_1010(player_name, fellowship_leader)
                abort()
            end
        elseif answer == "Lady M." then
            remove_answer("Lady M.")
            add_dialogue("「青春將永遠屬於她。」")
        elseif answer == "職業" then
            if not talked_job then
                talked_job = true
                if in_party then
                    add_dialogue("「我願與你同行， " .. epithet .. "，以我的林野技藝助你一臂之力。」")
                    add_answer("森林")
                else
                    add_dialogue("「我不過是一介卑微的林人。我靠山林謀生，並在森林深處尋求知識。")
                    add_dialogue("這一帶我早已全部踏遍。」")
                    add_answer({"知識", "森林"})
                end
            else
                add_dialogue("「正如我所言，我的林野本領涵蓋這整片森林，就連山中的洞穴也不例外。」")
                add_answer({"森林", "洞穴"})
            end
        elseif answer == "引薦" then
            remove_answer("引薦")
            party_names = npc_party_greet_avatar_1013(party_names, nil)
            in_party = npc_id_in_party(10)
            if type(party_names) == "table" then
                party_size = #party_names
            end
            if not get_flag(29) and not unlocked_fellowship then
                if in_party or get_flag(351) then
                    add_answer("友誼會")
                    unlocked_fellowship = true
                end
            end
        elseif answer == "森林" then
            if not get_flag(351) and not get_flag(29) then
                local prompts = {
                    "或許我們該先自我介紹一番。",
                    "等自我介紹過後，我們再詳談吧……",
                }
                add_dialogue("\"" .. prompts[random2(#prompts, 1)] .. "\"")
                add_answer("引薦")
            else
                talked_forest = true
                add_dialogue("「這片森林是處蠻荒之地，不過近幾年已稍稍溫馴了些。在這林中， " .. epithet .. "，你依然能遇見只存在於傳說中的生物。」")
                add_answer("生物")
                remove_answer("森林")
            end
        elseif answer == "秘境" or answer == "洞穴" then
            if not get_flag(351) and not get_flag(29) then
                local prompts = {
                    "或許我們該先自我介紹一番。",
                    "等自我介紹過後，我們再詳談吧……",
                }
                add_dialogue("\"" .. prompts[random2(#prompts, 1)] .. "\"")
                add_answer("引薦")
            else
                talked_caves = true
                add_dialogue("「在我小屋北邊，有一座深入山體的深邃地洞。裡頭棲息著體型大如綿羊或獵犬的蜜蜂。牠們飛舞時雙翼捲起落葉，發出的嗡鳴聲足以嚇得人落荒而逃。」")
                add_dialogue("「曾有人踏入其中，卻一去不返。或許他們至今仍在裡面……死亡是貪婪的，總為懷抱相同意圖的人預備好宿命。」")
                add_answer({"死亡", "蜜蜂", "群山"})
                remove_answer({"洞穴", "秘境"})
            end
        elseif answer == "知識" then
            if not get_flag(351) and not get_flag(29) then
                local prompts = {
                    "或許我們該先自我介紹一番。",
                    "等自我介紹過後，我們再詳談吧……",
                }
                add_dialogue("\"" .. prompts[random2(#prompts, 1)] .. "\"")
                add_answer("引薦")
            else
                remove_answer("知識")
                add_dialogue("「我在這群山之畔居住多年，漫遊的雙足踏過無數里路。我曾深入幽暗的沼澤腹地，也曾登上群山之巔。我熟知森林裡的每一棵樹木，以及大地深處的秘境。」")
                add_answer({"秘境", "沼澤", "群山"})
            end
        elseif answer == "沼澤" then
            remove_answer("沼澤")
            add_dialogue("「山麓北面是一片濃密的沼澤。致命的史萊姆潛伏其中，守衛著一處清泉。四周的水域皆汙濁惡臭。")
            add_dialogue("那惡臭的泥漿會滲入你的靴子，令人反胃暈眩。明智的旅人在那種地方都會穿上沼澤靴。")
            add_dialogue("那片泥沼的水流向東、北、西三個方向排出。往西的河流穿過 Yew 並流經修道院；其餘兩條則皆向北蜿蜒入海。」")
            add_answer({"大海", "修道院", "Yew", "史萊姆"})
        elseif answer == "修道院" then
            remove_answer("修道院")
            add_dialogue("「它的正式名稱是 Empath Abbey " .. lord_or_lady .. "。他們在那裡鑽研古老技藝，其中最悠久的便是發酵與蒸餾烈酒。他們出產的佳釀在 Yew 可是供不應求。」")
            add_answer("Yew")
        elseif answer == "Yew" then
            remove_answer("Yew")
            add_dialogue("「性喜隱居的人們在那裡總能感到內心平靜。它的建築坐落於森林之中，許多建物已爬滿藤蔓草木，宛如與林木融為一體。」")
            add_dialogue("「我居所的東邊林木茂密，但熟諳林野之道的旅人或許能在那裡找到那些屋舍。」")
        elseif answer == "大海" then
            remove_answer("大海")
            add_dialogue("「大海啊！它的波濤能撫平躁動的心緒，然而其狂怒卻無人能敵。去問問那些靠海維生的人便知！能傍海而居、汲取大自然的恩賜實乃天賜之禮。只要得空，我總會去垂釣一番。")
            add_dialogue("你可曾好奇大海深處究竟蘊藏著什麼樣的奧秘？」")
            if ask_yes_no() then
                add_dialogue("「我也曾好奇過。不過對於在海上航行之人的行徑，我倒是更為熟悉。我曾見過海盜在北部海岸登陸。」")
                add_answer("海盜")
            else
                add_dialogue("「或許你並不像我這般喜愛大海……」")
            end
        elseif answer == "海盜" then
            remove_answer("海盜")
            add_dialogue("「也許他們登岸是為了把贓物藏進森林裡。我從未跟蹤過他們。」")
        elseif answer == "群山" then
            talked_mountains = true
            remove_answer("群山")
            add_dialogue("「一道狹長的山脊自海岸拔地而起，矗立眼前。那片群山的峭壁險峻而銳利。其中的洞穴危機四伏，稍有不慎便會喪命。」")
            add_answer({"死亡", "洞穴"})
        elseif answer == "死亡" then
            remove_answer("死亡")
            add_dialogue("「貪婪之人必死無疑。凡是膽敢偷竊洞穴住民之物者，皆難逃一死。」")
            add_answer("洞穴")
        elseif answer == "生物" then
            remove_answer("生物")
            add_dialogue("「正是。牠們會吞噬大意之人，將骨頭啃食殆盡。森林裡有鷹身女妖，沼澤邊緣有史萊姆，而洞穴裡則有蜜蜂。")
            add_dialogue("「林中也棲息著不少上好的獵物：諸如狐狸之類的野獸。」")
            add_answer({"蜜蜂", "鷹身女妖", "狐狸", "史萊姆"})
        elseif answer == "鷹身女妖" then
            remove_answer("鷹身女妖")
            if nearby_any(harpies_near) then
                add_dialogue("「鷹身女妖！迎戰！讓我們立刻斬殺牠們！」")
            else
                add_dialogue("「一種畸形可怖的飛行怪物。你絕不會想遇上牠們的。」")
            end
        elseif answer == "史萊姆" then
            talked_slime = true
            remove_answer("史萊姆")
            add_dialogue("「綠色的史萊姆是種危險的生物。牠的身軀帶有強酸，觸之即傷，還會從三步之外朝獵物拋射偽足。")
            add_dialogue("「牠從不睡眠，毫無心智，主要由劇毒物質構成。牠會貪婪地吞沒並啃食倒楣的動物。」")
            if not nearby_any(slime_near) then
                add_dialogue("「用火焰攻擊牠！史萊姆對火焰毫無防禦之力。」")
            end
        elseif answer == "狐狸" then
            talked_foxes = true
            remove_answer("狐狸")
            local fox_note = ""
            if nearby_any(find_nearby(0, 10, 510, tseramed_ref)) then
                fox_note = "  瞧那隻狐狸的毛皮是多麼油亮有光澤。"
            end
            add_dialogue("「狐狸狡黠多智，且生性畏人。我們永遠無法像牠們那樣真正屬於這片森林。" .. fox_note .. "\"")
        elseif answer == "蜜蜂" then
            talked_bees = true
            remove_answer("蜜蜂")
            if nearby_any(bees_near) then
                add_dialogue("「像這樣的蜜蜂，可以用我的特製箭矢來制伏！」")
                add_answer("箭矢")
            else
                add_dialogue("「那是你從未見過的奇異蜜蜂！牠們體型大如野狼，雙翼展開足有一跨之長。")
                add_dialogue("任何被牠們螫傷的生物，都會陷入如同死亡般的沉睡。」")
                if not in_party then
                    add_dialogue("「我曾多次獵捕牠們，因為我會將牠們的毒液塗在箭矢上。而且我也很喜歡牠們的蜂蜜。或許我們可以結伴深入洞穴採些回來？」")
                    add_answer({"箭矢", "入隊"})
                end
            end
        elseif answer == "箭矢" then
            remove_answer("箭矢")
            add_dialogue("「我用巨蜂的毒針來製作箭矢。只要用上這種箭，就能讓敵人沉沉睡去。」")
            local prompt = ""
            local arrow_count = 0
            if get_flag(339) then
                prompt = "你若想要，我很樂意送你一打我的特製箭矢。你有興趣嗎？"
                arrow_count = 12
            else
                arrow_count = count_objects(59, 359, 947, 357)
                if arrow_count > 6 then
                    arrow_count = 6
                end
                local existing_arrows = count_objects(59, 359, 568, 357)
                if in_party and existing_arrows <= 6 and arrow_count > 0 then
                    prompt = "要我把這些毒針製成箭矢嗎？"
                elseif arrow_count > 0 then
                    prompt = "要我把這些毒針製成箭矢嗎？"
                end
            end
            if prompt ~= "" and arrow_count > 0 then
                add_dialogue(prompt)
                if ask_yes_no() then
                    local given = add_party_items(false, 359, 359, 568, arrow_count)
                    if given then
                        local plural = arrow_count > 1 and "，請收下" or ""
                        add_dialogue("「小心使用，就算只是擦傷也足以讓人昏睡過去！」他一邊說著，一邊遞給你 " .. arrow_count .. " 支箭矢" .. plural .. ".")
                        if not get_flag(339) then
                            remove_party_items(arrow_count, 947, -359, -359)
                        end
                        set_flag(339, true)
                    else
                        add_dialogue("「等你身上的東西少帶一點時，我再拿給你吧。」")
                    end
                else
                    add_dialogue("「好吧， " .. lord_or_lady .. ".\"")
                end
            end
        elseif answer == "入隊" then
            remove_answer("入隊")
            party_names = get_party_members()
            party_size = 0
            if type(party_names) == "table" then
                party_size = #party_names
            end
            if party_size < 8 then
                add_to_party(10)
                in_party = true
                add_dialogue("「我深感榮幸， " .. lord_or_lady .. ".\"")
                add_answer({"友誼會", "離隊"})
                remove_answer("入隊")
            else
                add_dialogue("「看來， " .. lord_or_lady .. "，你身邊同行的夥伴已經夠多了。」")
            end
        elseif answer == "離隊" then
            leaving = true
            add_dialogue("「你要我在這裡等候，還是直接回家？」")
            local choice = ask_answer({"回家", "在此等候"})
            if choice == "在此等候" then
                add_dialogue("「很好！我會在此等候你！」")
                remove_from_party(10)
                set_schedule_type(10, 15)
                abort()
            else
                add_dialogue("「好吧， " .. lord_or_lady .. "。願你一路順風。」")
                remove_from_party(10)
                set_schedule_type(10, 11)
                abort()
            end
        elseif answer == "隱士" then
            remove_answer("隱士")
            if talked_caves and talked_mountains and not talked_hermits then
                add_dialogue("「說到洞穴和群山，有些人住在巨蜂洞穴附近，甚至可能就住在洞裡。他們是群隱士。」")
                add_answer("蜜蜂")
            end
            if not get_flag(338) then
                add_dialogue("「有一次我去打獵時，在洞穴深處瞥見了一對男女。自那以後我又見過他們兩次。我相信他們曾是 Yew 的居民，只是我不曉得他們究竟如何能與那些蜜蜂和睦共處。」")
                if hermits_present then
                    add_dialogue("「這兩位正是我當初見到的人！」")
                end
                set_flag(338, true)
                add_answer("蜜蜂")
            elseif hermits_present then
                add_dialogue("「這兩位就是我先前向你提過的隱士。」")
            else
                add_dialogue("「或許那幾位隱士至今仍住在那個洞穴裡吧。」")
            end
            talked_hermits = true
        elseif answer == "告辭" then
            if in_party or leaving then
                offered_join = true
            end
            if not get_flag(29) and not offered_join then
                if not get_flag(353) then
                    add_dialogue("「請恕我冒昧， " .. lord_or_lady .. "，但你的容貌讓我想起我曾見過的一尊雕像。那正是人稱『聖者』的古代英雄之塑像。")
                    add_dialogue("閣下莫非便是那位德高望重的英雄本人？」")
                    if ask_yes_no() then
                        local compliment = is_player_female()
                            and "你的姿容絕倫，遠非任何石雕塑像所能刻劃萬一。"
                            or "那位雕刻家確實將你的風采刻劃得絲毫不差。"
                        add_dialogue("「高貴的英雄，能結識閣下實乃我的榮幸。 " .. compliment .. "\"")
                        set_flag(353, true)
                    else
                        add_dialogue("「想必是我認錯人了。告辭。」")
                        break
                    end
                else
                    add_dialogue("\"^" .. lord_or_lady .. "，若是你不嫌棄，我願榮幸地與你結伴同行。我略通武藝，亦可為你獻上我的見聞與林野之術……」")
                    add_answer("入隊")
                    offered_join = true
                end
            else
                add_dialogue("「後會有期， " .. lord_or_lady .. ".\"")
                break
            end
        end

        -- Fox/slime anecdote once both topics have been discussed.
        if talked_slime and talked_foxes and not told_fox_story then
            add_dialogue("「這讓我想起了一個故事。你想聽聽嗎？」")
            if ask_yes_no() then
                add_dialogue("「有一天，當我沿著沼澤邊緣行走時，偶然撞見了一幕奇景。一隻狐狸被困在沼澤中央的小土丘上進退維谷，而土丘四周盡是蠕動的綠色史萊姆。")
                add_dialogue("那些史萊姆緩緩朝狐狸逼近，豈料狐狸突然拔足小跑，竟直接踩過軟泥表面飛奔而過！")
                add_dialogue("那隻狐狸毫髮無傷地竄入樹林，只留下後頭蠕動不休的史萊姆。由此我推測，會淪為史萊姆獵物的，往往是那些在睡夢中或毫無防備之下遭襲的人。」")
            else
                add_dialogue("「或許改日再聊吧。」")
            end
            told_fox_story = true
        end

        -- After Avatar title is known and he is not yet in the party, ask combat preference once.
        if get_flag(353) and not in_party and not get_flag(354) then
            npc_shamino_combat_prefs_1011(party_names)
            set_flag(354, true)
        end

        if in_party then
            remove_answer("入隊")
        end
    end
end
