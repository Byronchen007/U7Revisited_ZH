--- Best guess: Handles dialogue with Boots, Lord British's personal cook, discussing her meals, her husband Bennie's forgetfulness, and a shortage of mutton, offering to pay for mutton deliveries.
function npc_boots_0067(eventid, objectref)
    local var_0000

    start_conversation()
    if eventid == 1 then
        switch_talk_to(67)
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(114) then
            add_answer("羊肉")
        end
        if not get_flag(196) then
            add_dialogue("這是一位慈祥得猶如典型老祖母的年長婦人。")
            set_flag(196, true)
        else
            add_dialogue("「又見面了，你好！」Boots 說道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「我還是小嬰兒的時候，哥哥姊姊們就都叫我『Boots』，從那時起這就成了我的名字。」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「哎呀，我可是不列顛王的御廚呢！整座城堡的膳食都是由我準備的。」")
                add_answer("膳食")
            elseif var_0000 == "膳食" then
                add_dialogue("「只要在早餐或晚餐時間去餐廳，我的丈夫 Bennie 就會為你端上餐點！」")
                add_answer({"Bennie", "晚餐", "早餐"})
                remove_answer("膳食")
            elseif var_0000 == "早餐" then
                add_dialogue("「早餐我通常會準備一道吾王從故鄉帶來的料理。在這裡我們稱之為『不列顛式煎蛋』。當然還會搭配各式鮮果與熱茶，這可是國王最喜愛的餐點呢。」")
                remove_answer("早餐")
            elseif var_0000 == "晚餐" then
                add_dialogue("「這頓飯通常是照著不列顛王點選的肉類、野味或鮮魚來烹調，再配上幾道配菜與一道精緻的甜點。」")
                remove_answer("晚餐")
            elseif var_0000 == "Bennie" then
                add_dialogue("「他人是挺好的，但上了年紀後就變得有些健忘。他老是記不住從 Paws 的屠宰場多帶些肉回來。事實上，我們這星期正缺肉呢！」")
                add_answer({"缺肉", "健忘"})
                remove_answer("Bennie")
                set_flag(113, true)
            elseif var_0000 == "健忘" then
                add_dialogue("「上星期我請他往湯裡加點大蒜。他放了大蒜之後就忘了，於是又跑去多加了一些；接著他又忘了剛才加過，於是又加了更多。哎，你大可以想像不列顛王最後嚐到那鍋湯時的臉色！幸好我們是在這樣一位仁慈明君的城堡裡生活和工作啊。」")
                remove_answer("健忘")
            elseif var_0000 == "缺肉" then
                add_dialogue("「沒錯，我們的肉不夠了。如果你能從屠宰場幫我帶些羊肉過來，每帶一份我就付你 5 枚金幣。好嗎？」")
                var_0000 = select_option()
                if var_0000 then
                    add_dialogue("「太好了，我會等著你回來的！」")
                    set_flag(114, true)
                else
                    add_dialogue("「哎呀。好吧，我知道你忙得很。那就改天再說吧。」")
                end
                remove_answer("缺肉")
            elseif var_0000 == "羊肉" then
                add_dialogue("「太棒了！讓我想想，如果我沒記錯，我們說好的是每份 5 枚金幣。」")
                utility_butcher_meat_sale_0852() --- Guess: Submits mutton
                remove_answer("羊肉")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「待會見！」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(67) --- Guess: Triggers a game event
    end
end