--- Best guess: Handles dialogue with Ben, a logger in Yew, discussing his family's logging tradition, the forest, and his agreement to stop cutting Silverleaf trees for the Emps by signing a contract.
function npc_ben_0116(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(116)
        var_0000 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(334) then
            add_dialogue("一名高大魁梧、肩扛斧頭的男子微笑著向你點頭致意。")
            set_flag(334, true)
        else
            add_dialogue("「哈囉， " .. var_0000 .. "。今天天氣不錯，對吧？」")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「你可以叫我 Ben， " .. var_0000 .. "。我就住在 Yew 的這片森林裡。」")
                remove_answer("姓名")
                add_answer({"森林", "Yew"})
            elseif var_0001 == "職業" then
                add_dialogue("「我是個伐木工， " .. var_0000 .. "。這是我這輩子一直在做的行當。事實上， " .. var_0000 .. "，我父親也是幹這行的，我祖父也是，一代傳一代，我們家幹這行已經超過十代了。」")
                if get_flag(298) then
                    add_answer("銀葉")
                end
            elseif var_0001 == "Yew" then
                add_dialogue("「那裡曾經是座大城鎮，但如今只剩零星幾棟散落在林間的小木屋了。」")
                remove_answer("Yew")
            elseif var_0001 == "森林" then
                add_dialogue("「恐怕， " .. var_0000 .. "，我在這一帶誰也不認識。不過，」他自豪地補上一句，「我倒是知道是誰在經營 Minoc 的鋸木廠。我也知道高階法庭隔壁的修道院裡住著一群僧侶。」")
                add_answer({"高階法庭", "鋸木廠"})
                remove_answer("森林")
            elseif var_0001 == "鋸木廠" then
                add_dialogue("「那裡的鋸木匠名叫 William。」")
                remove_answer("鋸木廠")
            elseif var_0001 == "高階法庭" then
                add_dialogue("「就在兄弟會東北邊的那棟建築裡。我知道他們把囚犯關在那兒。」")
                remove_answer("高階法庭")
            elseif var_0001 == "銀葉" then
                add_dialogue("「哎呀，沒錯， " .. var_0000 .. "，我是有砍銀葉樹。那種樹只長在一個地方，所以我需要木頭時總得大老遠跑一趟。你問這做什麼， " .. var_0000 .. "?\"")
                add_dialogue("「哦，我明白了，」他咧嘴一笑，「你也想弄點給自己用，對吧？」")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("「很抱歉， " .. var_0000 .. "，我可不知道怎麼料理它。或許你該去酒館問問。」")
                else
                    add_dialogue("「你有別的原因才來問的？」")
                    var_0002 = select_option()
                    if var_0002 then
                        save_answers()
                        add_answer("森靈")
                    else
                        add_dialogue("「好吧， " .. var_0000 .. "，」他聳聳肩。")
                    end
                end
                add_answer("一個地方")
                remove_answer("銀葉")
            elseif var_0001 == "一個地方" then
                add_dialogue("「它們主要長在大森林的東邊，就在那頭很遠的地方。」")
                remove_answer("一個地方")
            elseif var_0001 == "森靈" then
                add_dialogue("「森靈到底是什麼鬼東西？」")
                add_dialogue("你簡短向他說明了銀葉樹的狀況後，他驚呼道：「喔，天啊，那真是太糟糕了。我根本不知道還有人——呃——還有其他生靈在用銀葉樹。我能做點什麼來補救嗎？」")
                restore_answers()
                add_answer("簽署契約")
                remove_answer("森靈")
            elseif var_0001 == "簽署契約" then
                add_dialogue("「哎呀，我當然會簽。從今以後我再也不砍銀葉樹了。」")
                var_0003 = utility_party_has_items_1073(359, 3, 797, 1, 357) --- Guess: Checks item in inventory
                if var_0003 then
                    add_dialogue("他從你手中接過契約並簽了名。")
                    var_0004 = npc_id_in_party(6) --- Guess: Checks player status
                    if var_0004 then
                        add_dialogue("他轉向 Trellek。「請代我向你的族人致歉。我從沒想過要毀掉你們的家園。咱們還是朋友，對吧？」")
                        add_dialogue("Trellek 微笑著點了點頭。")
                    else
                        add_dialogue("「也請代我向森靈們致歉， " .. var_0000 .. "。我從沒想過要毀掉牠們的家園。」")
                    end
                    set_flag(299, true)
                    utility_set_party_quest_prop8_1041(500) --- Guess: Submits item or advances quest
                else
                    add_dialogue("「嗯，我是願意簽啦，但你好像把契約弄丟了。要是你找回契約了，我非常樂意幫你和森靈們這個忙。」")
                end
                restore_answers()
                remove_answer("簽署契約")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「再會啦， " .. var_0000 .. "。祝你旅途愉快啊。」")
    elseif eventid == 0 then
        abort()
    end
end