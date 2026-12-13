--- Best guess: Handles dialogue with Joseph, the mayor of Jhelom, discussing the town's duelling culture, the Library of Scars, the Fellowship's potential branch, and his neutral stance on Sprellic's dispute.
function npc_joseph_0120(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(120)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(535) then
            add_answer("Elizabeth 與 Abraham")
        end
        if get_flag(368) then
            add_answer("Sprellic")
        end
        if not get_flag(370) then
            add_dialogue("你看見一名男子，他舉手投足間流露出精明幹練的行政官氣息，與他年輕的外貌形成鮮明對比。")
            set_flag(370, true)
        else
            add_dialogue("Joseph 恭敬地向你點頭致意。「請問我有什麼能為你效勞的？」")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我的名字是 Joseph。」")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「我目前是 Jhelom 的鎮長。」")
                add_answer({"Jhelom", "鎮長"})
            elseif var_0001 == "鎮長" then
                add_dialogue("「擔任這份職務，我看起來或許有些年輕，但在像這樣的小鎮裡，我不僅要處理政務，還得時常親手維持治安。我的劍與筆並重。」")
                remove_answer("鎮長")
            elseif var_0001 == "Jhelom" then
                add_dialogue("「這座城鎮民風彪悍，是好勇鬥狠之輩絕佳的居所。或許你已經見識過我們當地的消遣活動了？」")
                remove_answer("Jhelom")
                add_answer("消遣活動")
            elseif var_0001 == "消遣活動" then
                add_dialogue("「哎呀，就是決鬥！每天正午十二點，鎮中心廣場就會變成一片戰場。」")
                add_answer({"戰場", "決鬥"})
                remove_answer("消遣活動")
            elseif var_0001 == "決鬥" then
                add_dialogue("「嗯，其實聽起來比實際情況誇張多了。那其實只是一種訓練與鍛鍊罷了。戰士們會在那裡對著靶子之類的東西練習。你常能在那兒見到我，我也在磨練自己的武藝。」")
                remove_answer("決鬥")
            elseif var_0001 == "戰場" then
                add_dialogue("「我剛才說得有些誇張了。鎮上許多戰士會聚在一起對著訓練假人過招，演練各種戰鬥技巧。有時會有幾場無傷大雅的切磋，偶爾也會打得比較激烈。有些人甚至會對此開盤下注，藉此賺取一筆。」")
                remove_answer("戰場")
                add_answer({"開盤下注", "切磋過招"})
            elseif var_0001 == "切磋過招" then
                add_dialogue("「咳……當然，大多數的決鬥都只是點到為止、見血即停，並非生死相搏。這項習俗有助於震懾那些路過的惡徒與無賴。」")
                remove_answer("切磋過招")
            elseif var_0001 == "開盤下注" then
                add_dialogue("「去鎮上的酒館兼旅店 Bunk and Stool，找 Daphne 或 Ophelia 談談吧。」")
                remove_answer("開盤下注")
            elseif var_0001 == "友誼會" then
                add_dialogue("「許多決鬥正是為此而起的！有人說友誼會一派胡言，有人說它是唯一的真理，也有人說那是愚蠢之舉。當然，身為鎮長，我對此類事務保持中立。」")
                remove_answer("友誼會")
                add_answer({"愚蠢之舉", "真理"})
            elseif var_0001 == "Elizabeth 與 Abraham" then
                if not get_flag(136) then
                    add_dialogue("「Elizabeth 與 Abraham？」Joseph 抓了抓頭。「喔，對！他們就是剛來過這裡的友誼會成員！他們想在 Jhelom 開設分部。我還沒決定該怎麼答覆他們。我們大概會召開一次鎮民大會，表決這裡是否該設立分部。那兩人說他們要先回 Britain 待上幾天。」")
                    set_flag(363, true)
                else
                    add_dialogue("「Elizabeth 與 Abraham？」Joseph 抓了抓頭。「喔，對！他們就是之前來過這裡的友誼會成員——算起來大概是上週左右的事了吧。打那之後我就沒再見過他們了。」")
                end
                add_answer("友誼會")
                remove_answer("Elizabeth 與 Abraham")
            elseif var_0001 == "真理" then
                add_dialogue("「Library of Scars 的首領 De Snel 要求旗下成員參加無數場決鬥。這週他們會為某個立場而戰，下週卻可能改為對立面效力。」")
                remove_answer("真理")
                add_answer({"Library of Scars", "De Snel"})
            elseif var_0001 == "愚蠢之舉" then
                if var_0001 then
                    add_dialogue("Joseph 看起來有些尷尬。「我無意冒犯身為友誼會成員的你， " .. var_0000 .. ".\"")
                else
                    add_dialogue("「若你真想知道我的看法，」他壓低聲音悄悄對你說道，「我同意那些人的說法，友誼會不過是愚蠢之舉。」")
                end
                remove_answer("愚蠢之舉")
            elseif var_0001 == "De Snel" then
                add_dialogue("「De Snel 聲稱他只求對他的武館最有利的結果。一旦他麾下的戰士落敗，他便會將其逐出門牆，轉而招募勝者加入 Library of Scars。」")
                remove_answer("De Snel")
            elseif var_0001 == "Library of Scars" then
                add_dialogue("「這吸引了來自不列顛尼亞各地、渴望向 De Snel 拜師學藝的戰士。他們是一群桀驁不馴的傢伙。你最好離他們遠一點。」")
                remove_answer("Library of Scars")
            elseif var_0001 == "Sprellic" then
                add_dialogue("「是的，我聽說過圍繞在 Sprellic 這傢伙以及與 Library of Scars 決鬥之間的風波，但坦白說，我身為鎮長的官方立場是不介入這類私人糾紛。」")
                remove_answer("Sprellic")
                add_answer({"私人糾紛", "介入此事"})
            elseif var_0001 == "介入此事" then
                add_dialogue("「De Snel 與我之間有過默契。他管他那頭的事，我管我這頭的政務。若不維持這份平衡，要在這座小鎮維持秩序已經夠困難了。如果我出面干預，De Snel 就會向我提出決鬥挑戰；而我一旦戰死，他對這座小鎮的控制便會變得無人能敵。」")
                remove_answer("介入此事")
                add_answer({"默契", "挑戰"})
            elseif var_0001 == "私人糾紛" then
                add_dialogue("「身為鎮長與治安維護者，我必須非常謹慎地挑選該打的仗。我與 Library of Scars 的成員向來水火不容，但這回他們確實有正當理由聲稱自己受到了虧待。在這件事上，我必須保持公正。依我看來，Sprellic 會惹禍上身，全是他自己拿走那面榮譽旗所致。你若想阻止這場決鬥，只需說服他把旗幟歸還就行了。」")
                remove_answer("私人糾紛")
            elseif var_0001 == "默契" then
                add_dialogue("「相信我，我們之所以經常待在一處，絕非因為我們是朋友。我們這麼做是為了緊盯著彼此的一舉一動。親近你的朋友，但更要貼近你的敵人——這是在 Jhelom 安身立命的至理名言。」")
                remove_answer("默契")
            elseif var_0001 == "挑戰" then
                add_dialogue("「當我說 De Snel 會向我提出決鬥挑戰時，我並不是指那會是一場公平或堂堂正正的較量——那更像是當我走在某條陰暗小巷時，他手下的某個打手從背後捅來一刀。所謂的『決鬥』，不過是他用來粉飾這場暗殺、好讓它聽起來光彩些的說辭罷了。」")
                remove_answer("挑戰")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你在我治下的城市玩得愉快。不過，你若沒有膽量應付打鬥，最好別逗留太久。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(120) --- Guess: Triggers a game event
    end
end