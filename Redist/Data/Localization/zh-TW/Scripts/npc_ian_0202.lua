--- Best guess: Manages Ian's dialogue at the Meditation Retreat, discussing Fellowship philosophy and providing a key to members.
function npc_ian_0202(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(202)
        var_0000 = is_player_wearing_fellowship_medallion()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(579) then
            add_answer("Elizabeth 與 Abraham")
        end
        if not get_flag(627) then
            add_dialogue("你看到一位年輕、膚色黝黑、肌肉結實且英俊的男子，全身散發著滿滿的活力與親切感。")
            set_flag(627, true)
        else
            add_dialogue("「有什麼事嗎？」 Ian 問道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Ian。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是這座專為友誼會成員設立的冥想靜修院院長。」")
                add_answer({"冥想靜修院", "院長"})
            elseif answer == "院長" then
                add_dialogue("「我負責管理院內的各項活動，並引導新進成員進行冥想修練。」")
                remove_answer("院長")
                add_answer({"修練", "活動"})
            elseif answer == "活動" then
                add_dialogue("「靜修院的活動內容包含哲學訓練與研習。」")
                remove_answer("活動")
            elseif answer == "修練" then
                add_dialogue("「所有成員都必須逐漸學會聆聽並領悟那道引導他們踏上『內在力量』之道的心聲，而冥想修練正能加速這個過程。」")
                remove_answer("修練")
                add_answer("心聲")
            elseif answer == "心聲" then
                add_dialogue("「那是人們在內心深處聽見的聲音。每個人都有能力聽見它。有些人能輕易聽見，便無須前來冥想靜修院參加課程；然而另一些人則較難聽見這道心聲，這時他們就需要在靜修院裡進修。」")
                remove_answer("心聲")
            elseif answer == "冥想靜修院" then
                add_dialogue("「這座靜修院是由友誼會設立的，讓新成員能前來更深入認識我們的團體、與自我心靈對話，並幫助他們成為友誼會中更優秀的弟兄。大多數的修練都在結界內進行。」")
                remove_answer("冥想靜修院")
                add_answer({"結界", "心靈對話"})
            elseif answer == "心靈對話" then
                add_dialogue("「大多數加入友誼會的人，都在與生命中的挫敗苦苦掙扎。說穿了，他們是害怕面對自己。在冥想靜修院裡，人們學會相信自己，並藉由學習如何將友誼會的哲學理念充分運用於生活中，來建立起這份信念。」")
                remove_answer("心靈對話")
            elseif answer == "結界" then
                add_dialogue("「設立結界是為了將非會員阻擋在外。在結界之內，友誼會成員會發現更容易聽見內心的聲音。每位成員都會獲發一把鑰匙，可隨時使用。」")
                remove_answer("結界")
                add_answer("鑰匙")
            elseif answer == "鑰匙" then
                if var_0000 and not get_flag(6) then
                    add_dialogue("「啊，但你並不是真正的友誼會成員！你配戴那枚徽章是冒充的。我不能讓你進去。再見。」")
                    return
                elseif not get_flag(6) then
                    add_dialogue("「你是友誼會的成員嗎？」")
                    if ask_yes_no() then
                        var_0002 = "「那麼你 "
                    else
                        var_0002 = "「我不相信你。你 "
                    end
                    add_dialogue(var_0002 .. "必須前往 Britain 的總部與 Batlin 談談。只有他能正式引領你加入友誼會。」")
                else
                    add_dialogue("「喔，弟兄，你想和我們一起冥想嗎？」")
                    if ask_yes_no() then
                        var_0001 = add_party_items(false, 7, 249, 641, 1)
                        if var_0001 then
                            add_dialogue("「那麼這就是你的鑰匙，祝你法喜充滿！喔，還有一件事，這裡有條必須遵守的規定。」")
                            set_schedule_type(202, 11)
                            add_answer("規定")
                        else
                            add_dialogue("「喔，那我就不能給你鑰匙了。」")
                        end
                    else
                        add_dialogue("「喔，那我就不能給你鑰匙了。」")
                    end
                end
                remove_answer("鑰匙")
            elseif answer == "規定" then
                add_dialogue("「切勿冒險進入你在結界內看到的洞穴。那座洞穴禁止靜修者入內。」")
                remove_answer("規定")
            elseif answer == "Elizabeth 與 Abraham" then
                if not get_flag(680) then
                    add_dialogue("「哎呀，你剛好與他們錯過了。我的好友 Elizabeth 與 Abraham 剛才來過這裡運送款項，我想他們離開這兒後已經前往 Buccaneer's Den 了。」")
                    set_flag(612, true)
                else
                    add_dialogue("「我已經好一段時間沒見到他們了。」")
                end
                remove_answer("Elizabeth 與 Abraham")
            elseif answer == "告辭" then
                add_dialogue("「再見。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(202)
    end
    return
end