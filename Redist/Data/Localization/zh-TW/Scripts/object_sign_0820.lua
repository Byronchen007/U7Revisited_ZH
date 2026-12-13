--- Best guess: Manages a plaque, displaying text based on its quality ID (0-65), with specific messages for various locations or events.
function object_sign_0820(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    var_0000 = objectref
    var_0001 = get_object_quality(var_0000)
    if eventid == 3 then
        if get_object_shape(var_0000) ~= 820 then
            var_0000 = find_nearby(176, 5, 820, var_0000)
            var_0000 = utility_bubble_sort_distances_1085(var_0000)
            if not var_0000 then
                abort()
            end
        end
        var_0001 = get_object_quality(var_0000)
        var_0002 = {}
        if var_0001 == 7 then
            var_0002 = {557, 623, 600}
        elseif var_0001 == 8 then
            var_0002 = 627
        elseif var_0001 == 9 then
            var_0002 = 640
        elseif var_0001 == 10 then
            var_0002 = 654
        elseif var_0001 == 11 then
            var_0002 = {646, 645, 644}
        end
        var_0003 = false
        for var_0004 in ipairs(var_0002) do
            if not find_nearby(176, 5, var_0006, var_0000) then
                if var_0001 < 11 then
                    var_0001 = var_0001 + 1
                    var_0007 = set_object_quality(var_0000, var_0001)
                    close_gumps()
                    var_0003 = true
                    break
                else
                    var_0008 = get_object_position(var_0000)
                    sprite_effect(-1, 0, 0, 0, var_0008[2], var_0008[1], 7)
                    play_sound_effect(68)
                    remove_item(var_0000)
                    close_gumps()
                    abort()
                end
            end
        end
        if not var_0003 then
            abort()
        end
    elseif eventid == 2 then
        kill_npc(-23)
        halt_scheduled(-23)
        remove_npc(-23)
    end
    var_0009 = get_player_name()
    var_000A = var_0001 > 65 and "This is not a valid plaque" or ""
    if var_0001 == 0 then
        var_000A = {"", "", "重大事件", "將記載", "此處"}
    elseif var_0001 == 1 then
        var_000A = {"", "", "卻未被饒恕", "雖遭遺忘", "Kronos 之墓"}
    elseif var_0001 == 2 then
        var_000A = {"", "皇家劇院"}
    elseif var_0001 == 3 then
        var_000A = {"大廳", "友誼會"}
    elseif var_0001 == 4 then
        var_000A = {"", "", "力量試煉"}
    elseif var_0001 == 5 then
        var_000A = {"", "冥想靜修院"}
    elseif var_0001 == 6 then
        var_000A = {"", "法典聖殿"}
    elseif var_0001 == 7 then
        var_000A = {"", "", "方可進入", "於此用錘"}
    elseif var_0001 == 8 then
        var_000A = {"前行", "方能繼續", "物品", "謹慎挑選"}
        utility_apply_value_action_alt_1023({"快瞧它現在的模樣！", "這塊牌子似乎變了！", "天哪，我想你找對方向了！"})
    elseif var_0001 == 9 then
        var_000A = {"", "正對著你", "真理之戒", "一枚黃金"}
    elseif var_0001 == 10 then
        var_000A = {"", "絲線", "抓取", "切勿"}
    elseif var_0001 == 11 then
        var_000A = {"", "", "攔不住你", "終究", "皇家鑄幣廠"}
    elseif var_0001 == 12 then
        var_000A = "往這邊走"
    elseif var_0001 == 13 then
        var_000A = {"", "往這邊走", "切勿"}
    elseif var_0001 == 14 then
        var_000A = {"", "木門", "進入", "切勿"}
    elseif var_0001 == 15 then
        var_000A = {"", "", "有窗之門", "進入", "切勿"}
    elseif var_0001 == 16 then
        var_000A = {"", "", "", "鋼鐵之門", "進入"}
    elseif var_0001 == 17 then
        var_000A = {"", "綠門", "進入", "切勿"}
    elseif var_0001 == 18 then
        var_000A = {"", "", "為真", "只有一面", "這些牌子中"}
    elseif var_0001 == 19 then
        var_000A = {"", "為假", "兩面牌子", "至少有"}
    elseif var_0001 == 20 then
        var_000A = {"", "全國分部"}
    elseif var_0001 == 21 then
        var_000A = {"", "聖者乎？", "汝乃"}
    elseif var_0001 == 22 then
        var_000A = {"", "席位！", "預訂", "即刻"}
    elseif var_0001 == 23 then
        var_000A = {"", "化石", "不列顛尼亞", "最早期的", "Zog 之骨骸："}
    elseif var_0001 == 24 then
        var_000A = {"", "沼澤靴", "曾穿戴之", "聖者昔日"}
    elseif var_0001 == 25 then
        var_000A = {"大鍵琴", "所用之", "作曲時", "Manittzi"}
    elseif var_0001 == 26 then
        var_000A = {"", "Ania", "春之"}
    elseif var_0001 == 27 then
        var_000A = {"", "最美之花", "Skara Brae", "Marney"}
    elseif var_0001 == 28 then
        var_000A = {"", "", "旅人客棧"}
    elseif var_0001 == 29 then
        var_000A = {"", "", "藍野豬酒館"}
    elseif var_0001 == 30 then
        var_000A = {"", "皇家博物館"}
    elseif var_0001 == 31 then
        var_000A = {"", "", "音樂廳"}
    elseif var_0001 == 32 then
        var_000A = {"", "市政廳"}
    elseif var_0001 == 33 then
        var_000A = {"", "皇家鑄幣廠"}
    elseif var_0001 == 34 then
        var_000A = {"", "", "", "", "萬變王座"}
    elseif var_0001 == 35 then
        var_000A = {"", "", "", "美德王座"}
    elseif var_0001 == 36 then
        var_000A = {"", "火槍", "不列顛王的"}
    elseif var_0001 == 37 then
        var_000A = {"", "", "", "美德之石"}
    elseif var_0001 == 38 then
        var_000A = {"", "", "白銀號角", "昔日所用之", "石像鬼"}
    elseif var_0001 == 39 then
        var_000A = {"", "", "銀蛇", "用以召喚"}
    elseif var_0001 == 40 then
        var_000A = {"", "", "", "美德之象徵", "安卡"}
    elseif var_0001 == 41 then
        var_000A = {"", "不列顛王"}
    elseif var_0001 == 42 then
        var_000A = {"", "聖者"}
    elseif var_0001 == 43 then
        var_000A = {"", "", "漩渦魔方"}
    elseif var_0001 == 44 then
        var_000A = {"", "", "", "", "美德符文"}
    elseif var_0001 == 45 then
        var_000A = {"", "", "", "棋戲", "騎士橋"}
    elseif var_0001 == 46 then
        var_000A = {"", "禁止進入"}
    elseif var_0001 == 47 then
        var_000A = {"", "", "渡船", "以召喚", "吹響號角"}
    elseif var_0001 == 48 then
        var_0008 = get_object_position(var_0000)
        var_000B = get_object_position(-23)
        if math.abs(var_0008[1] - var_000B[1]) <= 2 and math.abs(var_0008[2] - var_000B[2]) <= 2 then
            var_0007 = execute_usecode_array(var_0000, {7981, 1545, 8021, 1545, 8021, 1545, 7765})
            var_0007 = execute_usecode_array(-23, {820, 17493, 17518, 7937, 86, 17496, 17517, 8033, 19, 8024, 3, 7719})
            utility_apply_value_action_1022({"@Yancey-Hausman will pay!@", "@He's dead, Avatar!@", ""})
            var_0007 = execute_usecode_array(-356, {17494, 26, 7715})
        else
            var_000A = {"", "", "", "", "王座大廳", "不列顛王"}
        end
    elseif var_0001 == 49 then
        var_000A = {"", "之主", "不列顛尼亞", "是否為下任", "且看汝"}
    elseif var_0001 == 50 then
        var_000A = {"", "", "", "媽媽", "深情懷念"}
    elseif var_0001 == 51 then
        var_000A = {"", "巨龍", "當心"}
    elseif var_0001 == 52 then
        var_000A = {"", "", "的愛", "對 Marney", "為了"}
    elseif var_0001 == 53 then
        var_000A = {"", "", "偉大作家", "偉大之人", "J R R T"}
    elseif var_0001 == 54 then
        var_000A = {"", "透鏡", "不列顛尼亞"}
    elseif var_0001 == 55 then
        var_000A = {"", "透鏡", "石像鬼"}
    elseif var_0001 == 56 then
        var_000A = {"POR", "EX"}
    elseif var_0001 == 57 then
        var_000A = {"", "", "", "仁愛試煉"}
    elseif var_0001 == 58 then
        var_000A = {"", "", "", "勇氣試煉"}
    elseif var_0001 == 59 then
        var_000A = {"", "正途", "才是", "北方"}
    elseif var_0001 == 60 then
        var_000A = {"真理", "即是", "真理"}
    elseif var_0001 == 61 then
        var_000A = {"", "會欺瞞人", "表象", "唯有"}
    elseif var_0001 == 62 then
        var_000A = {"", "做得好"}
    elseif var_0001 == 63 then
        var_000A = {"", "", "", "真理之鑰"}
    elseif var_0001 == 64 then
        var_000A = {"之路", "顯而易見", "總是輕信", "切勿"}
    elseif var_0001 == 65 then
        var_000A = {"", "", "見到此物", "汝並不想"}
    end
    display_sign(51, var_000A)
end