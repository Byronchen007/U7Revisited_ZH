--- Best guess: Manages Lord Heather's dialogue, the Mayor of Cove, discussing the town, its romantic atmosphere, Nastassia's melancholy, and a bill to address Lock Lake's pollution, with flag-based interactions and companion dialogues.
function npc_lord_heather_0077(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(77)
        end
        add_dialogue("「請務必再來作客，聖者！」")
        return
    end

    start_conversation()
    switch_talk_to(77)
    var_0000 = is_player_female()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(224) then
        add_answer("Nastassia")
    end
    if get_flag(106) then
        add_answer({"Lock Lake", "法案"})
    end
    if not get_flag(234) then
        add_dialogue("這位氣度華貴的紳士，正是深受愛戴的政治家典範。")
        add_dialogue("「你好！不列顛王曾派人傳信說你可能會來造訪我們。歡迎來到 Cove，聖者！」")
        set_flag(234, true)
    else
        add_dialogue("「又見面了，聖者！」Heather 勳爵朗聲說道。")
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
            add_dialogue("「我是 Heather 勳爵。而且我認得你，聖者！」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是 Cove 的鎮長，此地正是憐憫神殿的所在地。」")
            add_answer({"神殿", "Cove"})
        elseif answer == "Cove" then
            add_dialogue("「我知道這裡是個小地方。我們有許多居民都搬到大城鎮去了，特別是 Britain。不過我們仍保有少數忠心耿耿的 Cove 鎮民。」")
            remove_answer("Cove")
        elseif answer == "神殿" then
            add_dialogue("「我們為自己的神殿感到自豪。有一位鎮民把那裡照料得很好。你若還沒去過，一定要抽空去神殿看看。那是獻給鎮上所有有情人的紀念碑。」")
            add_answer("有情人")
            remove_answer("神殿")
        elseif answer == "有情人" then
            add_dialogue("「Britain 或許是憐憫之城，但 Cove 卻成了熱情之都。這裡的人似乎很容易墜入愛河。你會發現每個人都有心上人。嗯，幾乎每個人都是如此。」")
            remove_answer("有情人")
            add_answer({"幾乎每個人", "每個人"})
        elseif answer == "每個人" then
            add_dialogue("「嗯，讓我想想……我愛慕著我們的治療師 Jaana，而她自然也深愛著我。再來是經營翡翠酒館的 Zinaida，她對我們當地的吟遊詩人 De Maria 頗有好感，反之亦然。還有我們的訓練師 Rayburt，也正在追求旅店老闆娘 Pamela。」")
            var_0001 = npc_id_in_party(1)
            if var_0001 then
                second_speaker(1, 0, "「在我聽來簡直像齣三流戲碼！」")
            end
            var_0002 = npc_id_in_party(2)
            if var_0002 then
                second_speaker(2, 0, "「這附近有沒有跟我年紀相仿的姑娘啊？」")
            end
            set_flag(228, true)
            remove_answer("每個人")
            var_0003 = npc_id_in_party(5)
            if var_0003 then
                add_dialogue("「我看妳似乎要暫時離開 Cove 一陣子了，親愛的？」")
                second_speaker(5, 0, "「是的，大人。但我一定會回來的，我向您保證。」")
                add_dialogue("「我會盡量不為妳擔憂，但這恐怕很難辦到。」")
                second_speaker(5, 0, "「別擔心。有聖者在身邊，我會很安全的。」")
                add_dialogue("「但願如此。」鎮長擁抱了 Jaana。")
            end
        elseif answer == "幾乎每個人" then
            add_dialogue("「除了 Nastassia 之外。」")
            remove_answer("幾乎每個人")
            add_answer("Nastassia")
        elseif answer == "Nastassia" then
            if not get_flag(224) then
                add_dialogue("「她是個惹人憐愛的年輕姑娘，卻總是鬱鬱寡歡。De Maria 能告訴你更多關於她的事。我建議你去翡翠酒館找他。那是個哀傷卻動人的故事。」")
                set_flag(227, true)
            else
                if var_0000 then
                    var_0004 = "某個人"
                else
                    var_0004 = "像你這樣的男子"
                end
                add_dialogue("「但願你能幫幫她。她需要 " .. var_0004 .. " 來帶她走出憂鬱。」")
            end
            remove_answer("Nastassia")
        elseif answer == "法案" then
            if not get_flag(222) then
                var_0005 = utility_party_has_items_1073(359, 4, 797, 1, 357)
                if var_0005 then
                    add_dialogue("「當局早該對那座湖泊飄來的惡臭採取行動了！我很樂意簽署你的法案！快馬加鞭把它帶回大議會吧！」Heather 勳爵在法案上簽了名，遞還給你。")
                    set_flag(222, true)
                else
                    add_dialogue("「可是你身上並沒有法案啊！」")
                end
            else
                add_dialogue("「我記得我已經簽過那份法案了啊！」")
            end
            remove_answer("法案")
        elseif answer == "Lock Lake" then
            add_dialogue("「湖水已經變得腐臭不堪，一到炎熱的夏日，那股惡臭簡直令人窒息。我認為位於 Minoc 的不列顛尼亞礦業公司就是禍首。採礦廢料正不斷被排入湖中。你真該慶幸現在快到冬天了！」")
            remove_answer("Lock Lake")
        elseif answer == "告辭" then
            break
        end
    end
    return
end