--- Best guess: Manages Tolemac's dialogue, a Moonglow farmer and Fellowship member, discussing his farm, brother Cubolt, and friend Morz, with flag-based reactions to reconversion attempts and Fellowship membership.
function npc_tolemac_0157(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(157)
        end
        return
    end

    start_conversation()
    switch_talk_to(157)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    add_answer({"告辭", "友誼會", "職業", "姓名"})
    if get_flag(469) then
        add_dialogue("「滾開！我不想再聽你的謊言了！」")
        return
    end
    if var_0001 == 7 then
        var_0002 = utility_distance_under_20_1020(-250, 157)
        if var_0002 then
            add_dialogue("「我正在專心聽講！」他怒視著你說道。")
        else
            add_dialogue("「抱歉， " .. var_0000 .. "，我現在無法交談。我必須去參加友誼會的聚會！」")
        end
        return
    end
    if not get_flag(510) then
        add_dialogue("你看見一位神情友善的農夫。")
        set_flag(510, true)
    else
        add_dialogue("「日安， " .. var_0000 .. ".\"")
    end
    if get_flag(470) and get_flag(510) then
        add_answer("回心轉意")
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
            add_dialogue("「我名為 Tolemac， " .. var_0000 .. ".\"")
            remove_answer("姓名")
            if get_flag(470) then
                add_answer("回心轉意")
            end
        elseif answer == "職業" then
            add_dialogue("「我在 Moonglow 這裡幫我哥哥照料我們的農場。」")
            add_answer({"Moonglow", "哥哥"})
        elseif answer == "哥哥" then
            add_dialogue("「我哥哥是 Cubolt。」他皺了皺眉。「他有時會有點專橫，老想著『照顧』我。不過，」他聳聳肩，「或許他是出於好意吧。我知道自己偶爾也給他惹了點麻煩，」他咧嘴一笑，「但那也是他自找的。」")
            remove_answer("哥哥")
        elseif answer == "Moonglow" then
            add_dialogue("「正是， " .. var_0000 .. "。這正是你所在城鎮的名字。你對鎮上的居民有什麼疑問嗎？」")
            add_answer("鎮民")
            remove_answer("Moonglow")
        elseif answer == "鎮民" then
            add_dialogue("「我在這兒只認識幾個人， " .. var_0000 .. "。我哥哥 Cubolt 與我一同經營農場。Morz 也會幫我們——我們認識他很多年了。自從我加入友誼會後，又多認識了幾個人。Rankin 是 Moonglow 分會的會長，而 Balayna 是他的助手。若你想打聽其他人的事，不妨去問問酒保，他名叫 Phearcy。」")
            add_answer({"友誼會", "Rankin", "Balayna", "Morz"})
            remove_answer("鎮民")
        elseif answer == "Rankin" then
            add_dialogue("「Rankin 非常聰明。正是他說服我加入友誼會的。我對他敬重有加。」")
            remove_answer("Rankin")
        elseif answer == "Balayna" then
            add_dialogue("「她是分會的書記員。大多數時候她都很友善，不過有時看起來會有些冷漠。」")
            remove_answer("Balayna")
        elseif answer == "Morz" then
            add_dialogue("「Morz 和我是一起長大的。不過他對自己口吃的事非常敏感，所以我勸你別提起。」")
            add_answer("口吃")
            remove_answer("Morz")
        elseif answer == "口吃" then
            add_dialogue("「很難讓他開口談這件事。我想那是他小時候發生的一場意外造成的。我對那次事件幾乎沒什麼印象，我哥哥或許記得多一些。」")
            remove_answer("口吃")
        elseif answer == "友誼會" then
            add_dialogue("「問 Rankin 或 Balayna 是最合適不過了， " .. var_0000 .. "，但我可以告訴你我們的主要信條。~~「我們深信新現實主義，這是一種透過內在力量三位一體所能達到的樂觀人生觀。~~「我期盼不久之後，就能聽見觸及更高潛能時所傳來的聲音。~~「此外， " .. var_0000 .. "，友誼會贊助了許多饗宴與慶典。我強烈建議你向 Rankin 詢問入會事宜。」")
            remove_answer("友誼會")
        elseif answer == "回心轉意" then
            add_dialogue("「回心轉意？我為什麼要那樣做？是我哥哥請你來的嗎？他向來不肯讓我自己做決定。不， " .. var_0000 .. "。我絕不會放棄自己的信念。友誼會為我的人生帶來了太多助益。」")
            var_0003 = is_player_wearing_fellowship_medallion()
            if var_0003 then
                add_dialogue("「真難相信你竟也是同門會員。你的言談中毫無團結可言！」")
            end
            add_dialogue("*")
            set_flag(469, true)
            return
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「後會有期， " .. var_0000 .. ".\"")
end