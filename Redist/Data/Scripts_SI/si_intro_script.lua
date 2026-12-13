--- 巨蛇之島原版開場演出：黃金安卡號海岸登陸 -> 傳送風暴失散 -> 僧侶 Thoxa 預言指引
function si_intro_script()
    -- 0. 鎖定玩家輸入與介面，暫停主角夥伴排程
    set_flag(20, true)
    hide_ui_elements()
    block_input()

    stop_npc_schedule(1) -- Dupre
    stop_npc_schedule(2) -- Shamino
    stop_npc_schedule(3) -- Iolo

    -- 將聖者與三位同伴定位於停靠海岸的黃金安卡號船邊甲板與海岸交界處 (約 396..402, 2475..2483)
    set_npc_visibility(0, true)
    set_npc_pos(0, 401, 0, 2480)
    set_npc_pos(3, 398, 0, 2477) -- Iolo
    set_npc_pos(2, 397, 0, 2481) -- Shamino
    set_npc_pos(1, 396, 0, 2483) -- Dupre

    jump_camera_angle(315)
    wait(1.5)

    -- 第一幕：歷經航海抵達巨蛇之島海岸
    bark_npc(3, "「總算看見陸地了……這就是傳說中的巨蛇之島！」")
    wait(2.2)
    bark_npc(2, "「巴特林與 Gwenno 就躲在這個世界裡，我們不能掉以輕心。」")
    wait(2.4)
    bark_npc(1, "「看哪！天空不對勁……那不是普通的雷雨雲！」")
    wait(2.0)

    -- 第二幕：傳送風暴來襲（忠實取自 0759_zh.es 台詞與風暴機制）
    set_weather(2, 10, 2)
    play_sound_effect(116) -- 原版 0x74 風暴閃電聲效（若缺失則安靜略過）
    lightning()
    bark_npc(3, "「是風暴！以太在撕裂！」")
    wait(1.6)

    -- 閃電一：Dupre 被傳送至蒙利多城方向
    lightning()
    play_sound_effect(116)
    set_npc_pos(1, 1032, 0, 2545)
    bark_npc(2, "「Dupre！他消失了！」")
    wait(1.6)

    -- 閃電二：Shamino 被傳送至樹林荒野 (0x025F, 0x0A33)
    lightning()
    play_sound_effect(116)
    set_npc_pos(2, 607, 0, 2611)
    bark_npc(3, "「發生了什麼事？Shamino 也失蹤了！」")
    wait(1.6)

    -- 閃電三：Iolo 被傳送至蒙利多城門區域 (0x0428, 0x09C7)
    lightning()
    play_sound_effect(116)
    set_npc_pos(3, 1064, 0, 2503)
    bark_npc(0, "「Iolo！抓緊我——快跑！」")
    wait(1.5)

    -- 最後一道強雷劈中聖者，傳送至原版海灘登陸座標 (478, 2483)
    lightning()
    play_sound_effect(116)
    set_npc_pos(0, 478, 0, 2483)
    set_camera_destination_angle(270)
    wait(1.5)

    -- 風暴暫歇，聖者在海岸驚醒（忠實取自 0759_zh.es）
    set_weather(0, 0, 0)
    bark_npc(0, "「哎喲……發生了什麼事？」")
    wait(2.0)
    bark_npc(0, "「我的朋友們在哪裡！Iolo？Shamino？？？Dupre？！」")
    wait(2.2)

    -- 第三幕：Xenka 僧侶 Thoxa 的跨時空預言指引（忠實取自 0363_zh.es）
    switch_talk_to(211, 0)
    start_conversation()
    add_dialogue("【一位身披深藍長袍的神秘僧侶幻影出現在海風之中……】")
    add_dialogue("「歡迎，來自另一個世界的英雄！我的名字是 Thoxa，來自 Xenka 的僧侶。」")
    add_dialogue("「這片土地已進入『失衡時代』！方才襲擊你們的正是閃爍著魔法閃電的傳送風暴，它能將人傳送至陌生之地、甚至改變事物的本質。」")
    add_dialogue("「沿著海岸線往東方前行，你將會抵達戰士之城——蒙利多城 (Monitor)。你的老朋友之一就在那裡等著你！」")
    add_answer({"傳送風暴", "尋找同伴", "蒙利多城", "出發探索"})
    while true do
        local answer = get_answer()
        if answer == "傳送風暴" then
            add_dialogue("「這場該死的傳送風暴讓整個巨蛇之島幾近孤立！它們干擾了以太，使多數船隻停航，甚至從天而降把異鄉物品與旅者散落各地。」")
            remove_answer("傳送風暴")
        elseif answer == "尋找同伴" then
            add_dialogue("「Xenka 的預言寫道：英雄必須帶著三位最信任的老朋友才能成功！你被傳送風暴拆散的夥伴 Iolo、Shamino 與 Dupre 各自落在了蒙利多城與荒野附近，快沿著海岸找回他們。」")
            remove_answer("尋找同伴")
        elseif answer == "蒙利多城" then
            add_dialogue("「蒙利多城是高牆林立的戰士堡壘。另外，再往南邊走的大紅灌木叢旁藏有一處隱形入口的山洞，或許也留有更多線索。」")
            remove_answer("蒙利多城")
        else
            break
        end
    end
    add_dialogue("「去吧，應許的英雄！找回你的夥伴，將平衡帶回巨蛇之島。」")
    end_conversation()

    -- 標記原版 SI 傳送風暴完成旗標 (gflags[0x0006])
    set_flag(6, true)

    -- 恢復三位夥伴排程與玩家正常控制
    start_npc_schedule(1)
    start_npc_schedule(2)
    start_npc_schedule(3)
    set_camera_destination_angle(0)
    show_ui_elements()
    resume_input()
end
