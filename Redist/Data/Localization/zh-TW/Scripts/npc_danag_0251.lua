--- Best guess: Manages Danag's dialogue in Buccaneer's Den, the interim Fellowship leader, revealing sinister Fellowship plans and executioner details when the Cube vibrates.
function npc_danag_0251(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(251)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = is_player_wearing_fellowship_medallion()
        var_0002 = utility_party_has_items_1073(1, 359, 981, 1, 357)
        if var_0000 == 7 then
            add_dialogue("Danag 朝你點了點頭。「我無意失禮，但我正專注於牌局。今晚我想大贏一筆！」")
            add_dialogue("他興高采烈地搓著手。")
            return
        end
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        -- Unlock Hook after learning about him (same as Sintag/Mandy/Gordy).
        if get_flag(260) or get_flag(309) then
            add_answer("Hook")
        end
        -- Unlock E&A after Ian sends them to Buccaneer's Den (flag 612).
        if get_flag(612) then
            add_answer("Elizabeth 與 Abraham")
        end
        if not get_flag(681) then
            add_dialogue("你看見一名面帶燦爛笑容、神情愉快的男子。顯然他對自己的生活相當滿意。")
            if var_0001 then
                add_dialogue("他注意到了你的徽章。")
                add_dialogue("「同會的弟兄！別來無恙！但願你前往 Buccaneer's Den 的旅途還算順利！歡迎來到我們的島嶼！」")
            end
            if var_0002 then
                add_dialogue("方塊震動了起來。")
                add_dialogue("「而且我認出你就是聖者！我知道你已被判了死刑！」")
                add_dialogue("Danag 露出微笑，彷彿他剛剛說的是你受邀與國王共進晚餐一樣。")
            end
            set_flag(681, true)
        else
            add_dialogue("「你好啊！」Danag 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Danag，我的朋友。」這名男子浮誇地行了一個大禮。")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是 Buccaneer's Den 這裡的友誼會代理分會長。我們原本的領袖 Abraham 目前因友誼會的公務外出了。」")
                add_answer({"Abraham", "友誼會"})
            elseif answer == "友誼會" then
                add_dialogue("「友誼會進駐 Buccaneer's Den 已經有很長一段時間了。這裡是不列顛尼亞最古老的分會之一，僅次於 Britain 的總部。你或許會好奇，為何這樣一個惡名昭彰的島嶼會吸引友誼會前來。」")
                remove_answer("友誼會")
                add_answer("好奇")
            elseif answer == "好奇" then
                add_dialogue("「友誼會的創始者認為，居住在這座島上的人們最能從我們的組織中獲益。」")
                if var_0002 then
                    add_dialogue("「尤其是我們能幫助他們，將 Buccaneer's Den 打造成一個罪惡與貪婪的帝國。」")
                    add_dialogue("你注意到 Danag 說話時，方塊一直在震動。")
                else
                    add_dialogue("「在這片罪惡、放蕩、海盜橫行、賭博與酗酒之中——友誼會站穩了腳步，招募成員追隨我們的理念。Buccaneer's Den 也因此煥然一新。」")
                end
                remove_answer("好奇")
                add_answer("Buccaneer's Den")
            elseif answer == "Buccaneer's Den" then
                add_dialogue("「從前這裡不過是海盜、拾荒者與惡棍的巢穴。看看四周吧。」")
                if var_0002 then
                    add_dialogue("「現在這裡成了全不列顛尼亞的腐敗中心。所有的海盜都由友誼會掌控。」")
                    add_dialogue("方塊持續震動著。")
                else
                    add_dialogue("「如今 Buccaneer's Den 是一座島嶼天堂。它有自己的商業體系，也向不列顛王納稅。這裡的海盜現在都成了生意人，各自闖出了一番事業。」")
                end
                add_dialogue("「正因如此，浴場與博弈屋成了全國最賺錢的兩間場所。」")
                remove_answer("Buccaneer's Den")
                add_answer({"博弈屋", "浴場"})
            elseif answer == "浴場" then
                if var_0002 then
                    add_dialogue("「那當然是一個讓人享受肉體歡愉的地方。所有的收益都歸友誼會所有。」")
                else
                    add_dialogue("「那是一門純潔正派的生意，專門款待需要放鬆的疲憊旅人。人們可以在那裡獲得身心的洗滌。」")
                end
                add_dialogue("「那真是鑲嵌在不列顛尼亞王冠上的一顆明珠。」")
                remove_answer("浴場")
            elseif answer == "博弈屋" then
                if var_0002 then
                    add_dialogue("「唉呀，那可是間大賭坊！友誼會肯定從那地方撈了一大筆！」")
                else
                    add_dialogue("「那是一個挑戰心智、鍛鍊人生策略判斷力的場所。鍛鍊這方面的腦力，對一個人的自尊與身心健康都十分重要。」")
                end
                remove_answer("博弈屋")
            elseif answer == "Abraham" then
                add_dialogue("「Abraham 是友誼會核心圈的成員之一。他與他的同事 Elizabeth 會定期在全國各地巡迴，通常負責分發或收取組織的資金，並在各個分會處理事務。」")
                if var_0002 then
                    add_dialogue("方塊震動了起來。")
                    add_dialogue("「唔……呃……他同時也負責協調處決行動，而且他打牌還會出老千。」")
                end
                remove_answer("Abraham")
                add_answer("Elizabeth")
            elseif answer == "Elizabeth" then
                add_dialogue("「Elizabeth 是個極為聰明的女人，擔任特別專案總監。她平常與 Batlin 在 Britain 共事，但大部分時間都奔波於各個分會之間。」")
                if var_0002 then
                    add_dialogue("隨著方塊震動，Danag 補充道：「她還、唔……是個十足的惡婦，隨時都會把你殺掉。」")
                end
                remove_answer("Elizabeth")
                add_answer("特別專案")
            elseif answer == "特別專案" then
                add_dialogue("「內容無所不包，從為貧苦農民建造收容所，到在沒有友誼會會堂的城鎮設立新分會都有。」")
                if var_0002 then
                    add_dialogue("隨著方塊震動，Danag 自豪地補充道：「我們目前的特別專案，是為守護者建造黑月之門。它就位在聖者之島上我們的秘密地下設施裡！」")
                    add_answer({"地下設施", "黑月之門"})
                end
                remove_answer("特別專案")
            elseif answer == "黑月之門" then
                add_dialogue("Danag 興奮地睜大了雙眼。「那是迎接我們即將降臨的主宰之門戶！再過短短幾個小時，他就要穿門而來了！」")
                remove_answer("黑月之門")
            elseif answer == "地下設施" then
                add_dialogue("「它位在法典神殿內部的一座地牢裡。有一道屏障擋住了不速之客。唯有特製的鑰匙才能開啟那道屏障，只有少數精挑細選的人手中才有。」")
                remove_answer("地下設施")
                add_answer("鑰匙")
            elseif answer == "鑰匙" then
                add_dialogue("「我手裡沒有。擁有鑰匙的只有 Elizabeth 與 Abraham、Batlin，還有 Hook 本人。Hook 大概把他的鑰匙藏在自己的住處裡。」")
                remove_answer("鑰匙")
            elseif answer == "Hook" then
                if var_0002 then
                    add_dialogue("方塊震動了起來。")
                    add_dialogue("「裝著鐵鉤的人？那就是他的名字啊！『Hook』！他就住在這座島上！事實上，他的居所就在博弈屋後方的秘密地下墓穴裡！只要向守衛 Sintag 打聽 Hook 的消息就能過去。當然啦，你肯定知道 Hook 就是友誼會的首席劊子手……還有他的助手，那隻叫 Forskis 的石像鬼。」")
                    add_answer({"Forskis", "劊子手"})
                    utility_set_party_quest_prop8_1041(100)
                else
                    add_dialogue("「一隻手裝著鐵鉤的海盜？不……我想我不認識他。這座島上的海盜多的是，斷手斷腳的也不在少數！」")
                end
                remove_answer("Hook")
            elseif answer == "Elizabeth 與 Abraham" then
                add_dialogue("「他們通常結伴同行。他們剛從 Serpent's Hold 附近的冥想靜修所過來，我想人就在島上某處。Abraham 交代過，在他回來之前，我必須繼續擔任代理分會長。」")
                set_flag(680, true)
                if var_0002 then
                    add_dialogue("方塊震動了起來。")
                end
                add_dialogue("「其實，我想他們正動身前往聖者之島，去照料我們的新特別專案。」")
                remove_answer("Elizabeth 與 Abraham")
            elseif answer == "劊子手" then
                add_dialogue("「沒錯。Hook 替友誼會包辦了所有見不得光的勾當。他是由 Jhelom 的 De Snel 大師一手調教出來的。歷任劊子手全都是 De Snel 訓練的。事實上，De Snel 本人正是友誼會的第一任劊子手！」")
                remove_answer("劊子手")
            elseif answer == "Forskis" then
                add_dialogue("「據我所知，那隻石像鬼的名字在石像鬼語中是『爪牙』的意思。他是隻強悍的無翼石像鬼，專門替 Hook 幫襯。我想他就跟 Hook 一同住在地下墓穴裡。」")
                remove_answer("Forskis")
            elseif answer == "告辭" then
                add_dialogue("「後會有期！」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(251)
    end
    return
end