--- Best guess: Handles dialogue with Klog, the Trinsic Fellowship leader, discussing the Fellowship, a local murder, and suspicious activities revealed by the Cube, with investigative options.
function npc_klog_0016(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    start_conversation()
    if eventid == 1 then
        var_0000 = get_player_name()
        var_0001 = get_schedule_time()
        var_0002 = false
        var_0003 = false -- Checks to see if the player has the Cube.
        if var_0001 == 7 then
            utility_ship_0939() 
        end
        add_answer({"告辭", "謀殺案", "職業", "姓名"})
        if get_flag(63) then
            add_answer({"測驗", "爭執"})
            var_0002 = true
        end
        if get_flag(67) then
            add_answer("Hook")
        end
        if get_flag(62) then
            add_answer({"卷軸", "徽章", "金幣"})
        end
        if get_flag(64) then
            add_answer("皇冠寶石號")
        end
        switch_talk_to(16)
        if not get_flag(79) then
            add_dialogue("這名男子散發著和藹親切的氣息。「啊，聖者！我一眼就認出你了！消息在鎮上傳得真快，我早已聽聞你來了這兒。」")
            set_flag(79, true)
        else
            add_dialogue("「又見面了， " .. var_0000 .. "，」Klog 問道。「我能為你效什麼勞嗎？」")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我的名字是 Klog。」")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「我是友誼會 Trinsic 分會的負責人。我與內人 Ellen 一同在此共事。」")
                add_answer({"Ellen", "友誼會"})
            elseif var_0001 == "謀殺案" then
                if var_0003 then
                    add_dialogue("魔方微微震動起來。「Hook 幹得漂亮極了，不是嗎？真可惜我錯過了好戲。我得顧全表面工夫待在家裡，必須要有不在場證明才行。」")
                else
                    add_dialogue("「這個嘛，」男子沉吟道，「我整晚都在家裡，我妻子 Ellen 肯定能作證。不過，正如我們友誼會常說的：『德行先於回報』。Christopher 一定是做了什麼壞事。還有那可憐的石像鬼 Inamo！真是太遺憾了。」")
                end
                remove_answer("謀殺案")
                add_answer({"Inamo", "Christopher"})
            elseif var_0001 == "友誼會" then
                if not get_flag(6) then
                    add_dialogue("「友誼會每晚九點都會在 Trinsic 分會的集會所聚會。歡迎你隨時前來參加。」")
                    utility_ship_1049() --- Guess: Explains Fellowship philosophy
                    add_answer("理念")
                else
                    add_dialogue("「哎呀，事到如今，我們這小家庭的事你應該全都知道了吧！」")
                end
                remove_answer("友誼會")
            elseif var_0001 == "Ellen" then
                add_dialogue("「她是我的妻子，也是我們分會的帳房。」")
                remove_answer("Ellen")
            elseif var_0001 == "理念" then
                utility_ship_1050() --- Guess: Provides detailed Fellowship information
                remove_answer("理念")
            elseif var_0001 == "Christopher" then
                add_dialogue("「Christopher 曾是友誼會備受器重的成員。遺憾的是，上週我們為了一點小事起了些爭執。」")
                remove_answer("Christopher")
                if not var_0002 then
                    add_answer("爭執")
                end
            elseif var_0001 == "Inamo" then
                add_dialogue("「我不認識那隻石像鬼。聽起來他只是在錯誤的時間出現在錯誤的地點罷了。真是遺憾。」")
                remove_answer("Inamo")
            elseif var_0001 == "爭執" then
                add_dialogue("「上週 Christopher 竟宣稱他想退出友誼會！你能想像嗎？唉，我們只是想找他談談，勸他回心轉意。誰知那人竟毫無緣由地對我和我的同伴破口大罵！」")
                remove_answer("爭執")
                add_answer("同伴")
            elseif var_0001 == "測驗" then
                add_dialogue("「Britain 的 Batlin 會很樂意為你主持我們的測驗。你務必要去試試。誰知道呢？說不定你會發現自己內在還有尚待精進之處。」")
                remove_answer("測驗")
            elseif var_0001 == "同伴" then
                add_dialogue("「他們已經前往 Britain 的友誼會總部了。他們來這裡是為了運送友誼會的款項。他們的名字是 Elizabeth 與 Abraham。」")
                set_flag(65, true)
                remove_answer("同伴")
            elseif var_0001 == "金幣" then
                if var_0003 then
                    add_dialogue("魔方微微震動起來。「那是交付黑月之門基座設計圖的酬金。」")
                    add_answer("黑月之門")
                else
                    add_dialogue("「我不知道你在說什麼。」")
                end
                remove_answer("金幣")
            elseif var_0001 == "黑月之門" then
                add_dialogue("「我只知道它正在聖者之島上興建。」")
                remove_answer("黑月之門")
            elseif var_0001 == "徽章" then
                add_dialogue("「Christopher 曾流露出離開友誼會的念頭。也許他是把它收起來妥善保管了吧。」")
                remove_answer("徽章")
            elseif var_0001 == "卷軸" then
                if var_0003 then
                    add_dialogue("魔方微微震動起來。「Christopher 在展現自己的德行前就先拿了回報。他違約沒有交出基座的設計圖。那只是一記警告罷了。」")
                else
                    add_dialogue("「關於那件事我一無所知。」")
                end
                remove_answer("卷軸")
            elseif var_0001 == "皇冠寶石號" then
                if var_0003 then
                    add_dialogue("魔方微微震動起來。「那是 Hook 的船。」")
                else
                    add_dialogue("「我不認識那艘船。」")
                end
                remove_answer("皇冠寶石號")
            elseif var_0001 == "Hook" then
                if var_0003 then
                    add_dialogue("魔方微微震動起來。「他就是被指派去殺害 Christopher 的人。我不知道他現在人在哪裡。」")
                else
                    add_dialogue("「恐怕我並不認識符合那種描述的人。」")
                end
                remove_answer("Hook")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「如果還有其他我能幫上忙的地方， " .. var_0000 .. "，請隨時告訴我。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(16) --- Guess: Triggers a game event
    end
end