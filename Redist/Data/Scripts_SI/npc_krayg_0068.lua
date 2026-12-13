--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=68, Krayg)
function npc_krayg_0068(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(68)
        start_conversation()
        add_dialogue("「你好，")
        add_dialogue("。我是糧草官 Krayg 。如果你需要任何貨物，我能以合理的價格提供。」")
        add_dialogue("。我能幫你什麼嗎？」")
        add_answer({"情報", "棕色瓶子", "職責", "狀況", "Luther", "補給品", "騎士", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "情報" then
                add_dialogue("「有人派你來找我，是嗎？嗯，我會盡量幫忙。你想打聽什麼？」")
                remove_answer("情報")
            elseif answer == "棕色瓶子" then
                add_dialogue("「看！我告訴過大家我不可能會是叛徒！」")
                add_dialogue("「我甚至不喝酒。但大家都知道 Luther 喜歡縱酒…」")
                add_dialogue("「這個瓶子一定他的！ Luther 就是叛徒！」")
                add_dialogue("「在森林裡找到一個瓶子？你以為是我掉的？」")
                remove_answer("棕色瓶子")
            elseif answer == "職責" then
                add_dialogue("「我在蒙利多城經營補給品店，名為生財工具( The Tools of the Trade )。這不是什麼光榮的職責，但因為我的狀況，我無法自如地揮劍。」")
                remove_answer("職責")
            elseif answer == "狀況" then
                add_dialogue("「如果你仔細看，你會發現我的手臂在手肘處彎曲得不自然。我在小時候第一場戰鬥中受了傷——哥布林偷襲我們，那是一場激烈的戰鬥…我沒能及時得到治療。因此我變得不適合戰鬥。」")
                remove_answer("狀況")
            elseif answer == "Luther" then
                add_dialogue("「所以你是那個野獸 Luther 的同伴，是嗎？我知道他不是我的朋友。他懷疑我，只因為我剛好喜歡在森林裡散步！」")
                add_dialogue("「他只是跟隨他的領袖 Caladin ——他們都認為野狼是他們的敵人！」")
                remove_answer("Luther")
            elseif answer == "補給品" then
                add_dialogue("「我賣許多戰士在城外旅行時需要的東西。我也買一些我需要的貨物。你想買還是賣？」")
                add_dialogue("「我收購一些皮革製品，")
                add_dialogue("「但我的價格是固定的，恐怕不能議價。」")
                add_dialogue("「也許下次吧，")
                remove_answer("補給品")
            elseif answer == "騎士" then
                add_dialogue("「在這個鎮上我們都是騎士。」")
                add_dialogue("「在蒙利多城，每個人都是騎士。」")
                add_dialogue("「我自己屬於野狼軍團。」")
                add_dialogue("「我必須告訴你，陌生人，如果你不是一名騎士，你在這鎮上什麼都不是。如果你無法通過騎士考驗，那你最好繼續上路。」")
                remove_answer("騎士")
            else
                break
            end
        end
        end_conversation()
    end
end
