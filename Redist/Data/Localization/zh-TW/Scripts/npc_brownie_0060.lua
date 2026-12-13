--- Best guess: Manages Brownie's dialogue, discussing his farming life, failed mayoral campaign, and need for help with pumpkins, with flag-based job offers and loops for setting up farm tasks.
function npc_brownie_0060(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(60)
        end
        add_dialogue("「你好， " .. get_lord_or_lady() .. ".\"")
        return
    end

    start_conversation()
    switch_talk_to(60)
    var_0000 = get_lord_or_lady()
    var_0001 = is_player_wearing_fellowship_medallion()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(206) then
        add_answer("南瓜")
    end
    if not get_flag(189) then
        add_dialogue("你看見一位農夫，儘管因辛勞工作而顯得飽經風霜，看起來卻依舊精力充沛、開朗友善。")
        set_flag(189, true)
    else
        add_dialogue("「又見面了， " .. var_0000 .. "，」Brownie 向你招呼道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫 Brownie。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「嗯，我曾經競選過 Britain 的市長，可惜落選了。現在我又回來做從小就在做的營生——種田務農。」")
            add_answer({"農場", "市長"})
        elseif answer == "市長" then
            add_dialogue("「Patterson 贏得了選舉。他在競選上砸了一大筆錢，多半都拿去買票了。不過我並不怨恨，或許我本來就不是當市長的料吧。」")
            remove_answer("市長")
            add_answer({"選舉", "Patterson"})
        elseif answer == "Patterson" then
            add_dialogue("「Patterson 極力拉攏友誼會的支持，而他們強迫所有會員都投給他。消息傳開後，我的支持者便紛紛流失了。沒有人願意站在輸的那一方。」Brownie 嘆了口氣。")
            remove_answer("Patterson")
            add_answer({"落敗", "友誼會"})
        elseif answer == "選舉" then
            add_dialogue("「我其實並沒有什麼在政壇飛黃騰達的野心。只是眼看著富人欺壓窮人，還得聽他們高談闊論什麼階級制度已經廢除，實在令我作嘔。」")
            remove_answer("選舉")
        elseif answer == "友誼會" then
            if var_0001 then
                add_dialogue("Brownie 指了指你的徽章。「坦白說，我真搞不懂你看上了那個團體哪一點。」")
            else
                add_dialogue("「若不站在友誼會這邊，便是與他們為敵。我想他們把我視作必須加以阻撓的潛在敵人吧。」")
            end
            remove_answer("友誼會")
        elseif answer == "落敗" then
            add_dialogue("「當然，如果我真的想贏，原本也是能勝選的。我手頭掌握著關於 Patterson 的內幕，足以徹底毀掉他任何勝選的機會。」")
            remove_answer("落敗")
            add_answer("內幕")
        elseif answer == "內幕" then
            add_dialogue("「我大可以揭發 Patterson 的秘密，但若真這麼做，會深深傷害到他身邊某個親近的人。我還沒那麼渴望當市長。」")
            remove_answer("內幕")
            add_answer("秘密")
        elseif answer == "秘密" then
            add_dialogue("「Patterson 幾乎沒怎麼掩飾他的秘密。只要你多留意他的一舉一動，遲早會發現的。」")
            remove_answer("秘密")
        elseif answer == "農場" then
            add_dialogue("「待在農場種菜還是讓我自在多了。Britain 附近還有另一位名叫 Mack 的農夫也在耕作，他養了一大群雞。」")
            remove_answer("農場")
            add_answer({"Mack", "蔬菜"})
        elseif answer == "Mack" then
            add_dialogue("「我挺喜歡他的，他甚至還投了我一票。不過說實話，Mack 這傢伙根本是個瘋子。」")
            remove_answer("Mack")
        elseif answer == "蔬菜" then
            add_dialogue("「我種了不少南瓜。但我眼下遇到了麻煩，需要找人搭把手。」")
            remove_answer("蔬菜")
            add_answer({"幫忙", "麻煩"})
        elseif answer == "麻煩" then
            add_dialogue("「前幾天搬重南瓜時把背閃到了，今天連顆小南瓜都搬不動！我急需人手幫忙收成這些南瓜，好讓我運去市場販售。」")
            remove_answer("麻煩")
        elseif answer == "幫忙" then
            add_dialogue("「田地北端堆了不少南瓜，我需要把它們搬到農舍附近。如果你願意幫我把南瓜搬過來，我很樂意付你酬勞。每搬一顆南瓜給你一枚金幣，怎麼樣？」")
            var_0002 = ask_yes_no()
            if var_0002 then
                add_dialogue("「太好了！終於有幫手了！請便，隨時都能開始幹活！」")
                set_flag(206, true)
                var_0003 = find_nearby_avatar(20)
                var_0004 = find_nearby_avatar(21)
                for i = 1, 11 do
                    set_item_flag(i, var_0007)
                end
                for i = 1, 11 do
                    set_item_flag(i, var_0007)
                end
            else
                add_dialogue("「那好吧，改天有機會再說。」")
            end
            remove_answer("幫忙")
        elseif answer == "南瓜" then
            if not get_flag(206) then
                utility_pumpkin_sale_0855()
            else
                add_dialogue("「你只要走到田地北端，盡你所能把南瓜搬回來就行了！」")
            end
            remove_answer("南瓜")
        elseif answer == "告辭" then
            break
        end
    end
    return
end