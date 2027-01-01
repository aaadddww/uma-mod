return {
    descriptions = {
        Joker = {
            -- ================================================================
            -- 8 Reworked Base WIP Jokers
            -- ================================================================
            j_uma_transcend = {
                name = "创升",
                text = {
                    "每张计分的{C:attention}J{}、{C:attention}Q{}、{C:attention}K{}",
                    "有{C:green}X/52{}几率",
                    "转化为{C:attention}玻璃牌{}",
                },
            },
            j_uma_bouquetd = {
                name = "机伶金花",
                text = {
                    "{C:attention}人头牌{}{C:green}总是{}计分",
                    "其他牌{C:red}永不{}计分",
                },
            },
            j_uma_curren = {
                name = "真机伶",
                text = {
                    "计分{C:attention}玻璃人头牌{}永久{C:mult}+#1#{}倍",
                    "{C:attention}玻璃牌{}碎裂时永久{X:mult,C:white}+X#2#{}倍",
                    "并将当前{C:mult}+倍率{}减半",
                    "{C:inactive}(当前{C:mult}+#3#{C:inactive}倍，{X:mult,C:white}X#4#{C:inactive})",
                },
            },
            j_uma_seek = {
                name = "采珠",
                text = {
                    "回合末{C:green}#1#/#2#{}几率获1颗",
                    "{C:dark_edition}负片{}{C:attention}珍珠{}；集齐{C:attention}#3#{}颗",
                    "合成为{C:dark_edition}负片{}{C:umax_gold}黄金珍珠{}",
                },
            },
            j_uma_donna = {
                name = "贵妇人",
                text = {
                    "出牌前{C:green}#1#/#2#{}几率摧毁1张",
                    "前三率低于自己的赛马娘",
                    "获{C:money}#3#倍{}售价与{X:mult,C:white}+X#4#{}倍",
                    "{C:inactive}(当前{X:mult,C:white}X#5#{C:inactive}倍率)",
                },
            },
            j_uma_creek = {
                name = "超级小溪",
                text = {
                    "{C:dark_edition}+5{}小丑牌槽位",
                    "商店中出现的小丑牌",
                    "均为{C:common}普通{}稀有度",
                },
            },
            j_uma_bourbon = {
                name = "美浦波旁",
                text = {
                    "手数同上局连胜+1，{C:chips}+#3#{}筹",
                    "获{C:money}$#1#{}x连胜(上限{C:attention}#2#{}倍)",
                    "每2连胜生成1张消耗牌",
                    "{C:inactive}({C:chips}+#4#{C:inactive}筹 连胜#5# 上局#6#手)",
                },
            },
            j_uma_tamamo = {
                name = "玉藻十字",
                text = {
                    "出牌未过关蓄1道闪电",
                    "末手引爆{X:mult,C:white}X#1#^闪电{}倍率",
                    "保底1次，过关每道{C:chips}+#2#{}筹",
                    "{C:inactive}(#3#闪={X:mult,C:white}X#4#{C:inactive} 永久{C:chips}+#5#{C:inactive})",
                },
            },

            -- ================================================================
            -- 13 Existing Expansion Jokers (10 Retained + 3 Reworked)
            -- ================================================================
            j_umax_nishino = {
                name = "西野花",
                text = {
                    "每多1张计分草地/樱花牌",
                    "额外蔓延1张；5张计分",
                    "全为草/樱时本手{X:mult,C:white}X#1#{}倍",
                },
            },
            j_umax_laurel = {
                name = "樱花桂冠",
                text = {
                    "计分樱花牌给{C:chips}+#4#{}筹与{X:mult,C:white}X#3#{}倍",
                    "樱花牌计分或被摧毁时",
                    "{C:green}#1#/#2#{}几率令手牌1草绽放",
                },
            },
            j_umax_falco = {
                name = "醒目飞鹰",
                text = {
                    "至少{C:attention}#1#{}张泥地牌计分时",
                    "每张计分泥地牌额外触发",
                    "一次递增倍率并获{C:money}$#2#{}",
                },
            },
            j_umax_inari = {
                name = "稻荷一",
                text = {
                    "计分含泥地牌时，计分后",
                    "末张白板变泥地牌",
                    "牌组每张泥地牌{C:chips}+#1#{}筹码",
                    "{C:inactive}(当前{C:chips}+#2#{C:inactive}筹码)",
                },
            },
            j_umax_amazon = {
                name = "菱亚马逊",
                text = {
                    "计分青苔牌永久{C:chips}+#1#{}筹",
                    "至少{C:attention}#2#{}张时每张{X:mult,C:white}X#3#{}倍率",
                    "回合末手牌石头牌变青苔牌",
                },
            },
            j_umax_suzuka = {
                name = "无声铃鹿",
                text = {
                    "首手前未弃牌时计分牌",
                    "重触发{C:attention}#1#{}次；第1手过关",
                    "永久获得{X:mult,C:white}+X#2#{}倍率",
                    "{C:inactive}(当前{X:mult,C:white}X#3#{C:inactive}倍率)",
                },
            },
            j_umax_seiun = {
                name = "星云天空",
                text = {
                    "第1手计分时，每剩1弃牌",
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "过关每剩1出牌获{C:money}$#3#{}",
                    "{C:inactive}(剩余弃牌：{C:attention}#4#{C:inactive})",
                },
            },
            j_umax_spe = {
                name = "特别周",
                text = {
                    "打出最高级牌型永久",
                    "{C:chips}+#1#{}筹{C:mult}+#2#{}倍；≥2手严格",
                    "递增过关时回合末该牌型+1级",
                    "{C:inactive}(当前{C:chips}+#3#{C:inactive}筹，{C:mult}+#4#{C:inactive}倍)",
                },
            },
            j_umax_mcqueen = {
                name = "目白麦昆",
                text = {
                    "非首手且非末手出牌时",
                    "手牌每留1张同{C:attention}主花色{}牌给{X:mult,C:white}X#1#{}倍",
                    "每张计分青苔牌额外{C:chips}+#2#{}筹码",
                },
            },
            j_umax_grass = {
                name = "草上飞",
                text = {
                    "每弃1牌积1层尾流，出牌全耗",
                    "每层{C:chips}+#1#{}筹；消耗达{C:attention}#2#{}层时",
                    "额外给予{X:mult,C:white}X#3#{}倍率",
                    "{C:inactive}(当前尾流：{C:attention}#4#{C:inactive}层)",
                },
            },
            j_umax_cafe = {
                name = "曼城茶座",
                text = {
                    "弃黑桃/梅花永久{C:mult}+#1#{}倍",
                    "本回合弃黑≥{C:attention}#2#{}张时第2手起",
                    "{X:mult,C:white}X#3#{}倍(每多1张{X:mult,C:white}+X#4#{})",
                    "{C:inactive}({C:mult}+#5#{C:inactive}倍 本回合弃黑：{C:attention}#6#{C:inactive})",
                },
            },
            j_umax_taishin = {
                name = "成田大进",
                text = {
                    "末手且得分低于盲注{C:attention}#1#%{}时",
                    "所有计分牌与左侧相邻赛马娘",
                    "重触发{C:attention}#2#{}次",
                },
            },
            j_umax_cb = {
                name = "千明代表",
                text = {
                    "首手得分低于盲注{C:attention}#1#%{}时",
                    "末手给{X:mult,C:white}X#2#{}倍，并令最左",
                    "可复制赛马娘额外触发1次",
                    "{C:inactive}(状态：#3#)",
                },
            },

            -- ================================================================
            -- 66 New V2 Jokers (P1 - P8)
            -- ================================================================
            j_umax_fuji = {
                name = "富士奇石",
                text = {
                    "首手含草/樱{C:chips}+#1#{}筹(无则{C:chips}+#2#{})",
                    "若本手无增强牌，计分后",
                    "将最左计分牌铺为草地牌",
                },
            },
            j_umax_bamboo = {
                name = "青竹回忆",
                text = {
                    "每张计分泥地/石头牌{C:mult}+#1#{}倍",
                    "同手同时打出泥地与石头牌",
                    "额外{C:chips}+#2#{}筹码",
                },
            },
            j_umax_akebono = {
                name = "菱曙",
                text = {
                    "5张计分牌且含地形增强时",
                    "永久{C:chips}+#1#{}筹；回合末手牌",
                    "含石头牌下回合手牌上限+1",
                    "{C:inactive}(当前{C:chips}+#2#{C:inactive}筹码)",
                },
            },
            j_umax_acute = {
                name = "奇锐骏",
                text = {
                    "手牌每留1张泥地牌{C:mult}+#1#{}倍",
                    "每弃置2张牌，使下张抽到的",
                    "白板牌变为泥地牌",
                },
            },
            j_umax_tarumae = {
                name = "北港火山",
                text = {
                    "本回合每触发{C:attention}#1#{}次泥地计分",
                    "回合末{C:money}+$#2#{}；本回合泥地牌",
                    "覆≥3种花色时生1张塔罗牌",
                    "{C:inactive}(泥地计分：{C:attention}#3#{C:inactive})",
                },
            },
            j_umax_taiki = {
                name = "大树快车",
                text = {
                    "草/樱与泥地同手计分时",
                    "泥地牌也触发草地蔓延",
                    "草/樱也推进全局泥地倍率",
                },
            },
            j_umax_biko = {
                name = "微光飞驹",
                text = {
                    "本手每次蔓延/绽放使本手",
                    "计分牌永久{C:chips}+#1#{}筹；打出顺子",
                    "且含草/樱时必定额外蔓延1张",
                    "{C:inactive}(已触发#2#次 单牌{C:chips}+#3#{C:inactive}筹)",
                },
            },
            j_umax_condor = {
                name = "神鹰",
                text = {
                    "同手含草+泥或樱+苔时",
                    "按牌组较少地形张数",
                    "每张给{X:mult,C:white}+X#1#{}倍率",
                    "{C:inactive}(当前{X:mult,C:white}X#2#{C:inactive} 草樱#3#/泥苔#4#)",
                },
            },
            j_umax_kawakami = {
                name = "川上公主",
                text = {
                    "含人头牌计分时{C:mult}+#1#{}倍率",
                    "每张计分人头牌{C:green}#2#/#3#{}几率",
                    "摧毁本手1张无增强数字牌",
                },
            },
            j_umax_kinghalo = {
                name = "帝王光辉",
                text = {
                    "每张计分K给{C:chips}+#1#{}筹码",
                    "手牌留有未打出的Q时",
                    "所有计分人头牌{C:mult}+#2#{}倍率",
                },
            },
            j_umax_machan = {
                name = "真弓快车",
                text = {
                    "每摧毁1张本局首次被摧毁",
                    "点数，永久{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "{C:inactive}({C:chips}+#3#{C:inactive}筹 {C:mult}+#4#{C:inactive}倍 已录#5#种)",
                },
            },
            j_umax_biwa = {
                name = "琵琶晨光",
                text = {
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "出牌时手牌人头与数字牌",
                    "张数相等则翻倍并抽1张牌",
                },
            },
            j_umax_sweep = {
                name = "东商变革",
                text = {
                    "玻璃牌计分或任意牌摧毁时",
                    "{C:green}#1#/#2#{}几率生1张塔罗牌",
                    "对人头牌用塔罗额外{C:money}+$#3#{}",
                },
            },
            j_umax_fine = {
                name = "美妙姿势",
                text = {
                    "回合末每留1张Q/K给{C:money}+$#1#{}",
                    "离店资金少于$5时",
                    "下回合Q/K计分{X:mult,C:white}X#2#{}倍率",
                    "{C:inactive}(下关增幅：#3#)",
                },
            },
            j_umax_sirius = {
                name = "天狼星象征",
                text = {
                    "恰好打出3张牌时给{X:mult,C:white}X#1#{}倍",
                    "将最右牌筹码永久平分加给",
                    "左二牌并摧毁最右牌",
                },
            },
            j_umax_ramonu = {
                name = "目白拉蒙奴",
                text = {
                    "玻璃碎裂不移出牌组，化作",
                    "白板红桃Q回手(仍算碎裂)",
                    "所有计分Q给予{X:mult,C:white}X#1#{}倍率",
                },
            },
            j_umax_ines = {
                name = "艾尼斯风神",
                text = {
                    "第1手{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "首手总分落在盲注50%~99%",
                    "时获得{C:money}$#3#{}",
                },
            },
            j_umax_katsuragi = {
                name = "葛城王牌",
                text = {
                    "第1手计分时，每剩余1出牌",
                    "给{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "(本回合弃过牌则减半)",
                },
            },
            j_umax_ticket = {
                name = "胜利奖券",
                text = {
                    "本回合每次弃牌临时{C:mult}+#1#{}倍",
                    "剩余弃牌归0时出牌",
                    "额外{C:chips}+#2#{}筹码",
                    "{C:inactive}(本回合临时{C:mult}+#3#{C:inactive}倍)",
                },
            },
            j_umax_ikuno = {
                name = "生野狄杜斯",
                text = {
                    "非第1手秒杀且非末手过关时",
                    "永久{C:chips}+#1#{}筹码并获{C:money}$#2#{}",
                    "{C:inactive}(当前{C:chips}+#3#{C:inactive}筹码)",
                },
            },
            j_umax_ryan = {
                name = "目白莱恩",
                text = {
                    "未过关且含≥4张计分牌时",
                    "永久{C:mult}+#1#{}倍；本回合每多打",
                    "1手本卡倍率临时+#2#%",
                    "{C:inactive}(当前基础{C:mult}+#3#{C:inactive}倍)",
                },
            },
            j_umax_ayabe = {
                name = "爱慕织姬",
                text = {
                    "第2手起张数同上手{X:mult,C:white}X#1#{}倍",
                    "若为末手且满足条件",
                    "升至{X:mult,C:white}X#2#{}倍率",
                    "{C:inactive}(上一手张数：#3#)",
                },
            },
            j_umax_rice = {
                name = "米浴",
                text = {
                    "末手或Boss盲注需求降{C:attention}#1#%{}",
                    "且每张计分牌{X:mult,C:white}X#2#{}倍率",
                    "非Boss第1手秒杀下回合自削",
                },
            },
            j_umax_kitasan = {
                name = "北部玄驹",
                text = {
                    "出牌{X:mult,C:white}X#1#{}；出/弃牌节拍+1",
                    "第3拍出牌全重触发且{X:mult,C:white}X#2#{}",
                    "第3拍弃牌生消耗牌并{C:money}+$#3#{}",
                    "{C:inactive}(当前节拍：{C:attention}#4#/3{C:inactive})",
                },
            },
            j_umax_shakur = {
                name = "空中神宫",
                text = {
                    "至少3张计分牌且相邻两张",
                    "花色严格不同时",
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                },
            },
            j_umax_miracle = {
                name = "菱钻奇宝",
                text = {
                    "每回合首次打含幸运牌或",
                    "两对时{C:mult}+#1#{}倍率",
                    "每次幸运牌落空反补{C:money}$#2#{}",
                },
            },
            j_umax_palmer = {
                name = "目白帕尔默",
                text = {
                    "每张计分红桃/方片{C:chips}+#1#{}筹",
                    "打出纯单色同花时，回合末",
                    "将1张杂色牌转该花色",
                },
            },
            j_umax_cheval = {
                name = "高尚骏逸",
                text = {
                    "每张计分黑桃{C:mult}+#1#{}倍率",
                    "若本回合弃过红桃或方片",
                    "计分黑桃额外{C:chips}+#2#{}筹码",
                },
            },
            j_umax_verxina = {
                name = "极峰",
                text = {
                    "打出本局使用次数",
                    "排名第2的牌型时",
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                },
            },
            j_umax_bright = {
                name = "目白光明",
                text = {
                    "仅打1~2张牌时，手牌最左与",
                    "最右牌筹码加倍计入本手",
                    "且永久{C:chips}+#1#{}筹码",
                    "{C:inactive}(当前{C:chips}+#2#{C:inactive}筹码)",
                },
            },
            j_umax_diamond = {
                name = "里见光钻",
                text = {
                    "带修饰的计分方片{X:mult,C:white}X#1#{}倍",
                    "回合末资金为$10整倍数时",
                    "生成星星或魔术师塔罗",
                },
            },
            j_umax_ardan = {
                name = "目白阿尔丹",
                text = {
                    "计分红桃给{C:chips}+#4#{}筹与{X:mult,C:white}X#1#{}倍",
                    "非红桃玻璃牌亦给{C:chips}+#4#{}筹",
                    "红桃计分后{C:green}#2#/#3#{}变玻璃牌",
                },
            },
            j_umax_dream = {
                name = "梦之旅",
                text = {
                    "牌组≤{C:attention}#1#{}时4张成花/顺",
                    "打出隐藏牌型(含完美两对)",
                    "计分牌全重触发1次",
                    "{C:inactive}(当前牌组：{C:attention}#2#{C:inactive}张)",
                },
            },
            j_umax_jordan = {
                name = "东瀛佐敦",
                text = {
                    "每次商店刷新永久{C:chips}+#1#{}筹码",
                    "本底注每刷新1次额外{C:mult}+#2#{}倍",
                    "{C:inactive}({C:chips}+#3#{C:inactive}筹，本底注{C:mult}+#4#{C:inactive}倍)",
                },
            },
            j_umax_tsuyoshi = {
                name = "鹤丸刚志",
                text = {
                    "场上每有1张史实前三率",
                    "低于60%的赛马娘",
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "{C:inactive}(当前满足：{C:attention}#3#{C:inactive}张)",
                },
            },
            j_umax_yukino = {
                name = "雪之美人",
                text = {
                    "场上每有1张普通小丑",
                    "{C:chips}+#1#{}筹{C:mult}+#2#{}倍；全员普通",
                    "时回合末额外{C:money}+$#3#{}",
                    "{C:inactive}(普通小丑：{C:attention}#4#{C:inactive}张)",
                },
            },
            j_umax_yaeno = {
                name = "八重无敌",
                text = {
                    "最左{C:chips}+#1#{}筹，最右{C:mult}+#2#{}倍",
                    "中间槽位{C:chips}+#3#{}筹与{C:mult}+#4#{}倍",
                },
            },
            j_umax_staygold = {
                name = "黄金旅程",
                text = {
                    "以盲注100%~120%精准过关",
                    "获{C:money}$#1#{}并永久{X:mult,C:white}+X#2#{}倍率",
                    "{C:inactive}(当前{X:mult,C:white}X#3#{C:inactive}倍率)",
                },
            },
            j_umax_crown = {
                name = "里见皇冠",
                text = {
                    "提供所有小丑总售价2倍筹码",
                    "每卖1张赛马娘将其半数售价",
                    "永久加到此卡倍率",
                    "{C:inactive}(当前{C:chips}+#1#{C:inactive}筹，{C:mult}+#2#{C:inactive}倍)",
                },
            },
            j_umax_kriss = {
                name = "吉兆",
                text = {
                    "每有1张前三率≥75%马娘",
                    "给{X:mult,C:white}X#1#{}倍；有队友被削弱或",
                    "威慑时代其额外触发1次",
                    "{C:inactive}(当前满足：{C:attention}#2#{C:inactive}张)",
                },
            },
            j_umax_duramente = {
                name = "大鸣大放",
                text = {
                    "最左马娘胜场x2转倍率({C:mult}+#1#{})",
                    "最右马娘总场x5转筹码({C:chips}+#2#{})",
                    "胜Boss{X:mult,C:white}+X#3#{}，前#6#次+1槽",
                    "{C:inactive}(当前{X:mult,C:white}X#4#{C:inactive} 已扩槽#5#/#6#)",
                },
            },
            j_umax_windy = {
                name = "新光风",
                text = {
                    "出牌{C:green}#1#/#2#{}几率{C:mult}+#3#{}倍率",
                    "未触发则赔礼{C:money}$#4#{}",
                },
            },
            j_umax_marvelous = {
                name = "美丽周日",
                text = {
                    "标明几率事件成功永久",
                    "{C:chips}+#1#{}筹{C:mult}+#2#{}倍；回合零成功",
                    "则回合末{C:money}+$#3#{}",
                    "{C:inactive}(当前{C:chips}+#4#{C:inactive}筹，{C:mult}+#5#{C:inactive}倍)",
                },
            },
            j_umax_flash = {
                name = "荣进闪耀",
                text = {
                    "不跳盲注进关手牌上限+1",
                    "得分超125%起每超25%",
                    "给{C:money}+$#1#{}(至多#2#档)",
                    "{C:inactive}(觉醒倍率：{X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_messiah = {
                name = "空中救世主",
                text = {
                    "Boss盲注{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "(普通关减半)；场上每有1张",
                    "被削弱牌或小丑额外{C:mult}+#3#{}倍",
                },
            },
            j_umax_ksmiracle = {
                name = "凯斯奇迹",
                text = {
                    "即将败北时防止失败1次",
                    "并解除全场小丑削弱，随后",
                    "自毁令右马娘{X:mult,C:white}+X#1#{}与+1触发",
                },
            },
            j_umax_pocket = {
                name = "森林宝穴",
                text = {
                    "Boss盲注{X:mult,C:white}X#1#{}倍率",
                    "每胜1个Boss永久{X:mult,C:white}+X#2#{}常驻",
                    "倍率并生成1张消耗牌",
                    "{C:inactive}(当前常驻{X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_chrono = {
                name = "创世驹",
                text = {
                    "全局标明几率事件分子+1",
                    "任意概率失败使下张计分牌",
                    "获得{X:mult,C:white}X#1#{}倍率",
                    "{C:inactive}(待触发次数：{C:attention}#2#{C:inactive})",
                },
            },
            j_umax_brian = {
                name = "成田白仁",
                text = {
                    "盲注血量+#1#%，每胜1关",
                    "永久{X:mult,C:white}+X#2#{}倍；Boss战令其余",
                    "赛马娘额外触发1次",
                    "{C:inactive}(当前{X:mult,C:white}X#3#{C:inactive}倍率)",
                },
            },
            j_umax_ntr = {
                name = "成田路",
                text = {
                    "打出含顺子时{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "并永久使顺子基础筹码{C:chips}+#3#{}",
                },
            },
            j_umax_robroy = {
                name = "荒漠英雄",
                text = {
                    "奇数{C:chips}+#1#{}筹，偶数{C:mult}+#2#{}倍",
                    "本手全奇或全偶时",
                    "此卡效果再结算1次",
                },
            },
            j_umax_calstone = {
                name = "卡尔斯通光王",
                text = {
                    "≥3张计分牌点数严格连续",
                    "且从左到右升序摆放时",
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                },
            },
            j_umax_sounds = {
                name = "万籁争鸣",
                text = {
                    "本手计分牌恰含5种不同点数",
                    "永久{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "{C:inactive}(当前{C:chips}+#3#{C:inactive}筹，{C:mult}+#4#{C:inactive}倍)",
                },
            },
            j_umax_durandal = {
                name = "杜兰达尔",
                text = {
                    "点数≤6的计分牌{C:chips}+#1#{}筹码",
                    "同手包含A与2时",
                    "所有计分牌额外{C:mult}+#2#{}倍率",
                },
            },
            j_umax_gimlet = {
                name = "谷水琴蕾",
                text = {
                    "打出顺子或葫芦时摧毁",
                    "计分最小点数牌，将其点数x2",
                    "永久加到此卡倍率上",
                    "{C:inactive}(当前{C:mult}+#1#{C:inactive}倍率)",
                },
            },
            j_umax_tapdance = {
                name = "跳舞城",
                text = {
                    "顺子可跳1点数(如2-4-6-8-10)",
                    "本手顺子每跳过1格",
                    "给予{X:mult,C:white}X#1#{}倍率",
                },
            },
            j_umax_noreason = {
                name = "无理由",
                text = {
                    "点数极差≥{C:attention}#1#{}时给{X:mult,C:white}X#2#{}倍",
                    "极差为0(纯同点数)时",
                    "本手计分牌永久{C:chips}+#3#{}筹",
                },
            },
            j_umax_lovesonly = {
                name = "唯独爱你",
                text = {
                    "打出顺子/葫芦/隐藏牌型时",
                    "本回合每次叠乘{X:mult,C:white}X#1#{}倍率",
                    "并将计分点数和x2转筹码",
                    "{C:inactive}(本回合连段：{C:attention}#2#{C:inactive})",
                },
            },
            j_umax_dantsu = {
                name = "缎通烈焰",
                text = {
                    "出牌时手牌每留有1张",
                    "带任意增强的牌",
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                },
            },
            j_umax_kraft = {
                name = "莱茵力量",
                text = {
                    "每张消耗牌{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "回合末消耗品栏满额外{C:money}+$#3#{}",
                    "{C:inactive}(当前持有：{C:attention}#4#{C:inactive}张)",
                },
            },
            j_umax_cesario = {
                name = "西沙里奥",
                text = {
                    "每用1张星球/塔罗永久{C:chips}+#1#{}筹",
                    "同商店用过2种不同类别",
                    "消耗牌时额外{C:money}+$#2#{}",
                    "{C:inactive}(当前{C:chips}+#3#{C:inactive}筹码)",
                },
            },
            j_umax_pandora = {
                name = "伏赛奇潘多拉",
                text = {
                    "过关时若本回合用过消耗牌",
                    "生成1张随机塔罗或星球",
                    "末张计分牌永久{C:chips}+#1#{}筹码",
                },
            },
            j_umax_buena = {
                name = "迷人景致",
                text = {
                    "留手钢铁/黄金牌先{C:mult}+#1#{}倍",
                    "每回合首手后将手牌最右",
                    "白板临时镀钢(持续本关)",
                },
            },
            j_umax_espoir = {
                name = "希望之城",
                text = {
                    "+1消耗品槽位；本盲注内",
                    "每使用1张消耗牌，下一次",
                    "出牌叠乘{X:mult,C:white}X#1#{}倍率",
                    "{C:inactive}(本关已用：{C:attention}#2#{C:inactive}张)",
                },
            },
            j_umax_furioso = {
                name = "怒火狂奔",
                text = {
                    "所有留在手牌中触发的效果",
                    "(钢铁/黄金/蓝蜡封/留手马娘)",
                    "额外触发{C:attention}#1#{}次",
                },
            },
            j_umax_winvar = {
                name = "凯旋微章",
                text = {
                    "消耗牌{C:green}#1#/#2#{}几率{X:mult,C:white}+X#3#{}倍",
                    "每持1张负片消耗牌或珍珠/",
                    "金珠额外{X:mult,C:white}X#4#{}倍率",
                    "{C:inactive}(当前基础{X:mult,C:white}X#5#{C:inactive})",
                },
            },

            -- ================================================================
            -- 37 V4 Official Umamusume Jokers (128 -> 165 Full Roster)
            -- ================================================================
            j_umax_zephyr = {
                name = "也文摄辉",
                text = {
                    "存在激活天象时{C:chips}+#1#{}筹码{C:mult}+#2#{}倍率",
                    "叠/切天象后下1手额外{X:mult,C:white}X#3#{}倍率",
                    "{C:inactive}(当前天象：#5# | 顺风：#4#)",
                },
            },
            j_umax_chitose = {
                name = "樱花千岁王",
                text = {
                    "每张计分{C:attention}樱花牌{}给{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "单手计分至少2张樱花牌时",
                    "将手牌1张白板铺为{C:attention}草地牌{}",
                },
            },
            j_umax_blast = {
                name = "防爆装束",
                text = {
                    "计分{C:attention}泥地/青苔牌{}给{C:chips}+#1#{}筹码",
                    "降雨/台风/太阳雨下",
                    "计分{C:attention}青苔牌{}额外{C:mult}+#2#{}倍率",
                },
            },
            j_umax_believe = {
                name = "信念",
                text = {
                    "打出顺子或含3张连续点数时",
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "若为本关首手额外获{C:money}$#3#{}",
                },
            },
            j_umax_genuine = {
                name = "真诚",
                text = {
                    "每张计分{C:hearts}红桃{}给{C:chips}+#1#{}筹码",
                    "打出{C:attention}玻璃牌{}且本手均未碎裂",
                    "永久{C:mult}+#2#{}倍率{C:inactive}(当前{C:mult}+#3#{C:inactive})",
                },
            },
            j_umax_daringheart = {
                name = "谋勇之心",
                text = {
                    "计分牌红黑花色数量相等时",
                    "2红2黑获{C:chips}+#1#{}筹码{C:mult}+#2#{}倍率",
                    "1红1黑获一半加成",
                },
            },
            j_umax_meek = {
                name = "快乐米可",
                text = {
                    "出牌与手牌中每张带蜡封牌",
                    "给{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "无蜡封时首手保底{C:chips}+#3#{}筹码",
                },
            },
            j_umax_glasse = {
                name = "苦涩糖霜",
                text = {
                    "每摧毁或繁育消耗1张牌",
                    "永久获得{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "{C:inactive}(当前{C:chips}+#3#{C:inactive}筹 {C:mult}+#4#{C:inactive}倍)",
                },
            },
            j_umax_cocon = {
                name = "小可可",
                text = {
                    "计分因子蜡封每1★给{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "若同时持有{C:attention}苦涩糖霜{}",
                    "主计分额外给予{X:mult,C:white}X#3#{}倍率",
                },
            },
            j_umax_rigantona = {
                name = "里甘托娜",
                text = {
                    "打出高牌或对子且手牌",
                    "剩余至少{C:attention}#1#{}张时",
                    "获得{C:chips}+#2#{}筹码与{C:mult}+#3#{}倍率",
                },
            },
            j_umax_sonon = {
                name = "索农艾尔菲",
                text = {
                    "本回合每弃牌1次蓄力+1",
                    "下1手首张计分牌每层",
                    "{C:chips}+#1#{}筹{C:mult}+#2#{}倍{C:inactive}(当前#3#层)",
                },
            },
            j_umax_sugarlights = {
                name = "糖光",
                text = {
                    "每盲注首次使用赛道/训练/",
                    "星球牌时获{C:money}$#2#{}并激活",
                    "本关全程{C:chips}+#1#{}筹{C:inactive}(#3#)",
                },
            },
            j_umax_saintlite = {
                name = "圣烈特",
                text = {
                    "用训练/星球/塔罗永久{C:chips}+#1#{}筹",
                    "持有满{C:attention}#2#{}关卖出令最左未觉醒",
                    "马娘进度+1{C:inactive}(+#3#筹 #4#关)",
                },
            },
            j_umax_speedsymboli = {
                name = "速度象征",
                text = {
                    "每盲注首手打出至少4张牌",
                    "给{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "若本关未触发概率事件获{C:money}$#3#{}",
                },
            },
            j_umax_northflight = {
                name = "北方飞翔",
                text = {
                    "晴天/烈日/太阳雨下前{C:attention}#1#{}张",
                    "计分草/樱牌额外触发1次",
                    "且免疫烈日第3手手牌减员",
                },
            },
            j_umax_ruby = {
                name = "第一红宝石",
                text = {
                    "计分红桃/方片人头牌给",
                    "{C:chips}+#1#{}筹码与{X:mult,C:white}X#2#{}倍率",
                    "打出≥3张纯单花色获{C:money}$#3#{}",
                },
            },
            j_umax_royce = {
                name = "罗伊斯与罗伊斯",
                text = {
                    "计分3~5张牌时首尾同点数",
                    "或同花色给{X:mult,C:white}X#1#{}倍率",
                    "点数与花色兼同升至{X:mult,C:white}X#2#{}",
                },
            },
            j_umax_bubblegum = {
                name = "泡泡糖伙伴",
                text = {
                    "{C:umax_blue_spark}蓝因子{}永久筹码成长翻倍",
                    "{C:umax_white_spark}白因子{}留手筹码的{C:attention}#1#%{}",
                    "同步转化为{C:mult}+倍率{}",
                },
            },
            j_umax_kiseki = {
                name = "神业",
                text = {
                    "雨/台风下每打1手泥/苔本关",
                    "叠乘{X:mult,C:white}X#1#{}；太阳雨全牌{C:chips}+#2#{}筹",
                    "{C:inactive}(当前本关：{X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_marche = {
                name = "玛尔什洛林",
                text = {
                    "在Boss盲注或本关最后1手",
                    "每张计分{C:attention}泥地牌{}给予",
                    "{X:mult,C:white}X#1#{}倍率并获{C:money}$#2#{}",
                },
            },
            j_umax_logotype = {
                name = "标志名驹",
                text = {
                    "打出顺子将最大点数加永久筹",
                    "最小点数加永久倍；每2次升顺子",
                    "{C:inactive}(+#1#筹 +#2#倍 进度#3#/2)",
                },
            },
            j_umax_rosekingdom = {
                name = "玫瑰帝王",
                text = {
                    "带蜡封或玻璃的计分{C:hearts}红桃{}",
                    "给{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "{C:hearts}红桃{}玻璃碎裂有{C:green}#3#/#4#{}几率免碎",
                },
            },
            j_umax_rulership = {
                name = "统领地位",
                text = {
                    "牌组每张2★因子{X:mult,C:white}+X#1#{}、3★{X:mult,C:white}+X#2#{}",
                    "胜Boss将1张1★因子升至2★",
                    "{C:inactive}(当前{X:mult,C:white}X#3#{C:inactive} 上限X#4#)",
                },
            },
            j_umax_phala = {
                name = "蝴蝶兰",
                text = {
                    "本手有{C:attention}樱花牌{}计分时",
                    "留手的草/樱牌各给{X:mult,C:white}X#1#{}倍",
                    "{C:inactive}(每手最多计前#2#张)",
                },
            },
            j_umax_marilyn = {
                name = "玛莲凛",
                text = {
                    "本回合使用过消耗牌时",
                    "每张留手人头牌给{X:mult,C:white}X#1#{}倍率",
                    "{C:inactive}(上限#2#张 | 状态：#3#)",
                },
            },
            j_umax_venus = {
                name = "维纳斯帕克",
                text = {
                    "进入Boss盲注免费生成1张",
                    "赛道/训练/塔罗消耗牌",
                    "Boss盲注期间给予{X:mult,C:white}X#1#{}倍率",
                },
            },
            j_umax_godolphin = {
                name = "高多芬巴布",
                text = {
                    "手牌每触发1次留手增强/蜡封",
                    "本关临时{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "{C:inactive}(本关当前：+#3#筹 +#4#倍)",
                },
            },
            j_umax_byerley = {
                name = "拜耶尔土耳其",
                text = {
                    "每名未觉醒马娘{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "每名已觉醒马娘给{X:mult,C:white}X#3#{}倍率",
                    "{C:inactive}(未觉醒#4#名 | 已觉醒#5#名)",
                },
            },
            j_umax_samson = {
                name = "参孙大帝",
                text = {
                    "牌组每张青苔/石头牌{X:mult,C:white}+X#1#{}倍",
                    "打≥2张青苔时复制其#2#%永久筹",
                    "给最左牌{C:inactive}(当前{X:mult,C:white}X#3#{C:inactive} 上限X#4#)",
                },
            },
            j_umax_gran = {
                name = "放声欢呼",
                text = {
                    "单手含≥2种地形或处于太阳雨",
                    "前{C:attention}#1#{}张计分牌额外触发1次",
                    "且主计分给予{X:mult,C:white}X#2#{}倍率",
                },
            },
            j_umax_epiphaneia = {
                name = "神威启示",
                text = {
                    "所有{C:attention}#1#★及以上{}因子蜡封牌",
                    "在出牌与留手结算时",
                    "额外触发{C:attention}#2#{}次",
                },
            },
            j_umax_victoire = {
                name = "比萨胜驹",
                text = {
                    "计分含3花色给{X:mult,C:white}X#1#{}、4花色{X:mult,C:white}X#2#{}",
                    "4花色时令首尾两张计分牌",
                    "永久获得{C:chips}+#3#{}筹码",
                },
            },
            j_umax_efforia = {
                name = "乐透心",
                text = {
                    "单盲注内打出第1/2/3种不同",
                    "牌型依次给{X:mult,C:white}X#1#{}/{X:mult,C:white}X#2#{}/{X:mult,C:white}X#3#{}",
                    "{C:inactive}(本关已打不同牌型：#4#种)",
                },
            },
            j_umax_titleholder = {
                name = "领衔",
                text = {
                    "首手打5张计分牌给{X:mult,C:white}X#1#{}倍率",
                    "1手0弃牌过关永久{X:mult,C:white}+X#2#{}倍",
                    "{C:inactive}(上限{X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_haiseiko = {
                name = "海塞科",
                text = {
                    "本底注消耗牌使用+刷新每满3次",
                    "叠乘{X:mult,C:white}X#1#{}(上限X#2#)",
                    "击败Boss获{C:money}$#3#{}{C:inactive}(当前X#4#)",
                },
            },
            j_umax_maurice = {
                name = "满乐时",
                text = {
                    "首尾计分牌额外触发1次并{X:mult,C:white}X#1#{}",
                    "若5张计分牌点数全不相同",
                    "主计分额外给予{X:mult,C:white}X#2#{}倍率",
                },
            },
            j_umax_darley = {
                name = "达利阿拉伯",
                text = {
                    "每关首张无封计分牌贴1★随机因子",
                    "每有1色因子全手{X:mult,C:white}X#1#{}，因子牌{X:mult,C:white}X#2#{}",
                    "{C:inactive}(牌组已集#3#色={X:mult,C:white}X#4#{C:inactive})",
                },
            },
        },

        -- ====================================================================
        -- 40 Tactical Awakening Tooltips (Progress & Signature Form)
        -- ====================================================================
        Other = {
            umax_awake_prog_teio = {
                name = "觉醒条件(#1#/#2#)",
                text = { "经历2次住院并存活恢复" },
            },
            umax_awake_done_teio = {
                name = "决胜服：不屈帝王",
                text = {
                    "永久免疫住院；承接全场",
                    "队友或牌的削弱并永久+X0.35",
                },
            },
            umax_awake_prog_haru = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4次未过关出牌后",
                    "最终赢下该盲注",
                },
            },
            umax_awake_done_haru = {
                name = "决胜服：永不言弃",
                text = {
                    "泥地必重触发，本回合每多",
                    "1手未过关再+1次重触发",
                },
            },
            umax_awake_prog_bakushin = {
                name = "觉醒条件(#1#/#2#)",
                text = { "连续3关第1手秒杀" },
            },
            umax_awake_done_bakushin = {
                name = "决胜服：超光速进王",
                text = {
                    "速度永不衰减；过关每剩1手",
                    "将首牌半筹转永久倍率",
                },
            },
            umax_awake_prog_tamamo = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "末手引爆至少3道闪电",
                    "击败Boss盲注",
                },
            },
            umax_awake_done_tamamo = {
                name = "决胜服：白色闪电",
                text = {
                    "跨回合常驻1道闪电",
                    "引爆为首尾计分牌贴随机蜡封",
                },
            },
            umax_awake_prog_suzuka = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "连续3回合零弃牌",
                    "且第1手秒杀",
                },
            },
            umax_awake_done_suzuka = {
                name = "决胜服：异次元大逃",
                text = {
                    "首手重触发升至2次",
                    "首手秒杀使下关手牌上限+2",
                },
            },
            umax_awake_prog_spe = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "完成3次至少2手",
                    "严格递增过关",
                },
            },
            umax_awake_done_spe = {
                name = "决胜服：日本总大将",
                text = {
                    "递增过关连升2级",
                    "末手主力牌型X(1+等级x0.1)",
                },
            },
            umax_awake_prog_falco = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "单手打5泥地且全局",
                    "泥地递增倍率达25",
                },
            },
            umax_awake_done_falco = {
                name = "决胜服：泥地闪耀偶像",
                text = {
                    "计分泥地X1.2且计分后",
                    "1/3几率贴财富贴纸",
                },
            },
            umax_awake_prog_amazon = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "牌组3张青苔牌永久筹码",
                    "各达到+100",
                },
            },
            umax_awake_done_amazon = {
                name = "决胜服：太古岩女杰",
                text = {
                    "回合末白板数字1/2变青苔",
                    "青苔每100筹提供+X0.25",
                },
            },
            umax_awake_prog_oguri = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计吃掉5种不同点数手牌" },
            },
            umax_awake_done_oguri = {
                name = "决胜服：灰毛怪物",
                text = {
                    "成长翻倍；吃掉修饰牌将其",
                    "修饰转移给最大点数手牌",
                },
            },
            umax_awake_prog_chiyono = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "单手打出5张全草地/",
                    "樱花计分牌",
                },
            },
            umax_awake_done_chiyono = {
                name = "决胜服：千樱满开",
                text = {
                    "解除单张绽放上限",
                    "牌组每4樱花全队X1.15筹",
                },
            },
            umax_awake_prog_vodka = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "单手打≥3张永久筹码",
                    "各达+30的Q",
                },
            },
            umax_awake_done_vodka = {
                name = "决胜服：无双狂飙",
                text = {
                    "计分Q同步强化留手Q",
                    "且留手Q给予X1.2倍率",
                },
            },
            umax_awake_prog_bourbon = {
                name = "觉醒条件(#1#/#2#)",
                text = { "达成4连胜精准同手数过关" },
            },
            umax_awake_done_bourbon = {
                name = "决胜服：超精密机械",
                text = {
                    "移除5倍封顶且奖金翻倍",
                    "多余出牌1:1转为弃牌",
                },
            },
            umax_awake_prog_doto = {
                name = "觉醒条件(#1#/#2#)",
                text = { "携带累计击败3个Boss" },
            },
            umax_awake_done_doto = {
                name = "决胜服：怒涛霸王",
                text = {
                    "胜Boss累积筹倍各x1.5",
                    "Boss战自身重触发1次",
                },
            },
            umax_awake_prog_goldship = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "承受负面连赢3关",
                    "且末手牌型各不相同",
                },
            },
            umax_awake_done_goldship = {
                name = "决胜服：不沉舰奇策",
                text = {
                    "模仿的Boss负面全部",
                    "反转为强力正面效果",
                },
            },
            umax_awake_prog_seek = {
                name = "觉醒条件(#1#/#2#)",
                text = { "合成过至少1颗负片黄金珍珠" },
            },
            umax_awake_done_seek = {
                name = "决胜服：世界之珠",
                text = {
                    "合成门槛降至6颗；持金珠时",
                    "普通珍珠+10倍并产$2",
                },
            },
            umax_awake_prog_grass = {
                name = "觉醒条件(#1#/#2#)",
                text = { "单手引爆至少10层尾流" },
            },
            umax_awake_done_grass = {
                name = "决胜服：大和抚子",
                text = {
                    "消耗尾流保留一半",
                    "每耗5层最左牌永久+15筹",
                },
            },
            umax_awake_prog_mcqueen = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "中段出牌留手4张",
                    "同主花色牌过关",
                },
            },
            umax_awake_done_mcqueen = {
                name = "决胜服：名门巅峰",
                text = {
                    "全程生效，且留手同主花色",
                    "牌同步触发其增强效果",
                },
            },
            umax_awake_prog_taishin = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "末手得分低于50%",
                    "绝境翻盘2次",
                },
            },
            umax_awake_done_taishin = {
                name = "决胜服：孤影逆袭",
                text = {
                    "红线放宽至75%，重触发",
                    "左右两侧各1张赛马娘",
                },
            },
            umax_awake_prog_acute = {
                name = "觉醒条件(#1#/#2#)",
                text = { "单手留手至少4张泥地过关" },
            },
            umax_awake_done_acute = {
                name = "决胜服：不老泥帝",
                text = {
                    "留手泥地同步推进全局",
                    "泥地倍率并给X1.15",
                },
            },
            umax_awake_prog_condor = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "草樱与泥苔张数相等",
                    "且均达8张时过关",
                },
            },
            umax_awake_done_condor = {
                name = "决胜服：世界之翼",
                text = {
                    "任意混搭触发；每手后自动",
                    "转化白板补齐较少地形",
                },
            },
            umax_awake_prog_kawakami = {
                name = "觉醒条件(#1#/#2#)",
                text = { "一拳打碎累计摧毁3张数字牌" },
            },
            umax_awake_done_kawakami = {
                name = "决胜服：豪腕公主",
                text = {
                    "精准摧毁最右白板数字牌",
                    "并永久吸收其点数为倍率",
                },
            },
            umax_awake_prog_kinghalo = {
                name = "觉醒条件(#1#/#2#)",
                text = { "连续3手触发打K留Q" },
            },
            umax_awake_done_kinghalo = {
                name = "决胜服：一流王冠",
                text = {
                    "计分K与留手Q互相重触发",
                    "首张K生红桃Q入牌库",
                },
            },
            umax_awake_prog_machan = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计摧毁2种不同点数" },
            },
            umax_awake_done_machan = {
                name = "决胜服：永恒记忆",
                text = {
                    "此后每摧毁永久+X0.15",
                    "某点数剩最后1张时X2",
                },
            },
            umax_awake_prog_ines = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计3次首手打进",
                    "盲注50%~99%",
                },
            },
            umax_awake_done_ines = {
                name = "决胜服：疾风领航",
                text = {
                    "进关+1手牌上限；首手控半血",
                    "使第2手X2.5且+$6",
                },
            },
            umax_awake_prog_ticket = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计3次弃牌归0一击过关" },
            },
            umax_awake_done_ticket = {
                name = "决胜服：热血德比",
                text = {
                    "弃牌归0出牌X2.25",
                    "每次弃牌永久+4筹码",
                    "{C:inactive}(当前永久{C:chips}+#1#{C:inactive}筹码)",
                },
            },
            umax_awake_prog_rice = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "Boss关或末手击败盲注",
                    "累计3次",
                },
            },
            umax_awake_done_rice = {
                name = "决胜服：漆黑英雄",
                text = {
                    "消除自削惩罚；Boss降血25%",
                    "计分牌升至X1.3倍率",
                },
            },
            umax_awake_prog_miracle = {
                name = "觉醒条件(#1#/#2#)",
                text = { "幸运牌单回合连续落空3次" },
            },
            umax_awake_done_miracle = {
                name = "决胜服：奇迹逆转",
                text = {
                    "每次落空除+$3外，本回合",
                    "后续计分牌叠乘X1.25",
                },
            },
            umax_awake_prog_verxina = {
                name = "觉醒条件(#1#/#2#)",
                text = { "用排名第2牌型击败盲注4次" },
            },
            umax_awake_done_verxina = {
                name = "决胜服：女王登基",
                text = {
                    "第1与第2牌型1.5倍加成",
                    "次数持平时本手X1.40",
                },
            },
            umax_awake_prog_diamond = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "连续3回合末资金",
                    "为$10整倍数",
                },
            },
            umax_awake_done_diamond = {
                name = "决胜服：璀璨魔咒破除",
                text = {
                    "增强方片升至X1.45",
                    "回合末额外生1张负片塔罗",
                },
            },
            umax_awake_prog_tsuyoshi = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "携≥3张前三率低于60%",
                    "赛马娘击败Boss",
                },
            },
            umax_awake_done_tsuyoshi = {
                name = "决胜服：刚志魂",
                text = {
                    "低胜率马娘在巨匠/贵妇人/",
                    "吉兆判定中视为100%",
                },
            },
            umax_awake_prog_staygold = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "精准在100%~120%区间",
                    "过关2次",
                },
            },
            umax_awake_done_staygold = {
                name = "决胜服：黄金远征",
                text = {
                    "精准过关时复制末张计分牌",
                    "为黄金牌加入牌组",
                },
            },
            umax_awake_prog_windy = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计8次触发倍率分支",
                },
            },
            umax_awake_done_windy = {
                name = "决胜服：狂风双收",
                text = {
                    "改为同时给+18倍与$2",
                    "1/4几率最右牌变幸运牌",
                },
            },
            umax_awake_prog_flash = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "连续3关不跳盲注",
                    "且得分均达175%",
                },
            },
            umax_awake_done_flash = {
                name = "决胜服：精密闪耀",
                text = {
                    "过量赏金上限升至16档",
                    "每超50%+X0.2(每关限+X1)",
                },
            },
            umax_awake_prog_pocket = {
                name = "觉醒条件(#1#/#2#)",
                text = { "携带击败3个Boss盲注" },
            },
            umax_awake_done_pocket = {
                name = "决胜服：丛林霸主",
                text = {
                    "普通关常驻乘区翻倍",
                    "胜Boss下个商店补充包免费",
                },
            },
            umax_awake_prog_ntr = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "打出2次不同首尾跨度",
                    "的顺子",
                },
            },
            umax_awake_done_ntr = {
                name = "决胜服：顶峰大道",
                text = {
                    "所有顺子视作同花顺",
                    "每张顺子计分牌X1.2",
                },
            },
            umax_awake_prog_robroy = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "分别用全奇与全偶手牌",
                    "各击败1关",
                },
            },
            umax_awake_done_robroy = {
                name = "决胜服：英雄叙事诗",
                text = {
                    "全奇手牌全计分牌重触发1次",
                    "全偶手牌给予X2.25倍率",
                },
            },
            umax_awake_prog_sounds = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "2次打出5种点数(计分3+色",
                    "或全手4种花色)",
                },
            },
            umax_awake_done_sounds = {
                name = "决胜服：大地交响",
                text = {
                    "按花色种类数给予",
                    "X(1+花色数x0.35)倍率",
                },
            },
            umax_awake_prog_dantsu = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "单手留手至少5张",
                    "增强牌过关",
                },
            },
            umax_awake_done_dantsu = {
                name = "决胜服：烈焰传承",
                text = {
                    "留手增强牌额外X1.15",
                    "回合末最左白板继承增强",
                },
            },
            umax_awake_prog_kraft = {
                name = "觉醒条件(#1#/#2#)",
                text = { "连续3回合末消耗品栏满格" },
            },
            umax_awake_done_kraft = {
                name = "决胜服：黄金世代之力",
                text = {
                    "消耗品槽+1，每持有1张",
                    "消耗牌额外X1.2倍率",
                },
            },
            umax_awake_prog_buena = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "单手触发至少4次手牌",
                    "钢铁/黄金牌",
                },
            },
            umax_awake_done_buena = {
                name = "决胜服：绝景女王",
                text = {
                    "首手最右白板永久镀钢",
                    "留手钢/金加倍率升至+20",
                },
            },

            -- V3 Spark Seals (1* / 2* / 3*) & Training Packs
            umax_blue_spark = {
                name = "蓝因子封 #1#",
                text = {
                    "计分时永久获得{C:chips}+#2#{}筹码",
                    "{C:inactive}(1★+4 / 2★+8 / 3★+15)",
                },
            },
            umax_blue_spark_seal = {
                name = "蓝因子封 #1#",
                text = {
                    "计分时永久获得{C:chips}+#2#{}筹码",
                    "{C:inactive}(1★+4 / 2★+8 / 3★+15)",
                },
            },
            umax_red_spark = {
                name = "红因子封 #1#",
                text = {
                    "计分时提供{C:mult}#2#{}倍率",
                    "3★计分{C:green}#3#/#4#{}几率将增强",
                    "复制给右侧白板牌",
                    "{C:inactive}(+4 / +4X1.15 / +6X1.3)",
                },
            },
            umax_red_spark_seal = {
                name = "红因子封 #1#",
                text = {
                    "计分时提供{C:mult}#2#{}倍率",
                    "3★计分{C:green}#3#/#4#{}几率将增强",
                    "复制给右侧白板牌",
                    "{C:inactive}(+4 / +4X1.15 / +6X1.3)",
                },
            },
            umax_green_spark = {
                name = "绿因子封 #1#",
                text = {
                    "计分时{C:green}#2#/#3#{}几率令最左",
                    "可复制赛马娘额外触发{C:attention}1{}次",
                    "{C:inactive}(1★1/4 / 2★1/3 / 3★1/2)",
                },
            },
            umax_green_spark_seal = {
                name = "绿因子封 #1#",
                text = {
                    "计分时{C:green}#2#/#3#{}几率令最左",
                    "可复制赛马娘额外触发{C:attention}1{}次",
                    "{C:inactive}(1★1/4 / 2★1/3 / 3★1/2)",
                },
            },
            umax_white_spark = {
                name = "白因子封 #1#",
                text = {
                    "留在手牌时{C:chips}+#2#{}筹码",
                    "弃置或摧毁时将增强/版本",
                    "传给手牌另1张牌",
                    "{C:inactive}(2★+传半筹 / 3★摧毁升星)",
                },
            },
            umax_white_spark_seal = {
                name = "白因子封 #1#",
                text = {
                    "留在手牌时{C:chips}+#2#{}筹码",
                    "弃置或摧毁时将增强/版本",
                    "传给手牌另1张牌",
                    "{C:inactive}(2★+传半筹 / 3★摧毁升星)",
                },
            },
            p_umax_training_normal = {
                name = "标准训练包",
                text = {
                    "从最多{C:attention}#2#{}张{C:umax_train}训练牌{}中",
                    "选择{C:attention}#1#{}张立即使用",
                },
            },
            p_umax_training_mega = {
                name = "超级训练包",
                text = {
                    "从最多{C:attention}#2#{}张{C:umax_train}训练牌{}中",
                    "选择{C:attention}#1#{}张立即使用",
                },
            },
            p_umax_trainee_draft = {
                name = "担当选拔包",
                text = {
                    "从{C:attention}#2#{}位{C:umax_awake}可觉醒赛马娘{}中",
                    "选择{C:attention}#1#{}位担当免费入队",
                },
            },
            umax_training_stats = {
                name = "特雷森育成属性",
                text = {
                    "永久{C:chips}+#1#{}筹 {C:mult}+#2#{}倍 {X:mult,C:white}X#3#{}",
                    "{C:inactive}(每次特训成长，智训上限X2.5)",
                },
            },
        },

        Back = {
            b_umax_tracen_season = {
                name = "马娘育成牌组",
                text = {
                    "开局{C:money}+$7{}，{C:umax_awake}3选1{}与{C:umax_train}速训{}",
                    "觉醒门槛{C:attention}减半{}，可觉醒{C:attention}X2{}",
                    "特训推觉醒并{C:umax_train}涨担当属性{}",
                    "觉醒1/2人{C:attention}+1耗/+1槽{}",
                    "觉醒3人觉醒者{X:mult,C:white}X1.25{}",
                },
            },
            b_umax_dual_track = {
                name = "双赛道·气象牌组",
                text = {
                    "开局转化{C:umax_track}2草/2泥/1苔{}并赠",
                    "{C:umax_track}气象仪{}、{C:umax_sun}晴天{}与{C:umax_rain}暴雨{}",
                    "每底注随机刮自然晴/雨",
                    "顺天增益，逆天{C:red}-10{}筹码",
                    "叠{C:umax_gold}太阳雨{}消阻力且{X:mult,C:white}X1.5{}",
                },
            },
            b_umax_four_styles = {
                name = "作战赏金牌组",
                text = {
                    "利息上限{C:red}$2{}；4张契约选1",
                    "化为{C:attention}常驻战术{}并赠同流马",
                    "商店同跑法马娘权重{C:attention}X2{}",
                    "达成赏金可{C:money}升级战术令{}",
                    "且每2次赏金令觉醒进度{C:attention}+1{}",
                },
            },
            b_umax_spark_bloodline = {
                name = "血脉因子牌组",
                text = {
                    "{C:red}-1{}手牌，{C:money}+$6{}，4色1★{C:chips}+40{}筹",
                    "赠{C:attention}后代传承{}与{C:attention}血统分化{}",
                    "并解锁双倍商店出现率",
                    "摧毁或合拆继承{C:chips}永久筹码{}",
                    "并令因子封{C:attention}1★→3★{}升星",
                },
            },
        },

        umax_track = {
            c_umax_lay_turf = {
                name = "铺设草皮",
                text = {
                    "将最多{C:attention}#1#{}张选定手牌",
                    "转化为{C:umax_track}草地牌{}",
                },
            },
            c_umax_mud_splash = {
                name = "泥泞飞溅",
                text = {
                    "将最多{C:attention}#1#{}张选定手牌",
                    "转化为{C:attention}泥地牌{}",
                },
            },
            c_umax_sakura_fete = {
                name = "樱吹雪祭",
                text = {
                    "最多{C:attention}#1#{}张选定手牌：",
                    "草地牌绽放为{C:umax_pink}樱花牌{}，樱花牌",
                    "永久{C:chips}+25{}筹，其余铺为{C:umax_track}草地牌{}",
                },
            },
            c_umax_moss_carve = {
                name = "青苔古刻",
                text = {
                    "将最多{C:attention}#1#{}张选定手牌",
                    "转化为{C:umax_mossy}青苔牌{}",
                    "石头牌额外永久{C:chips}+#2#{}筹",
                },
            },
            c_umax_weather_sunny = {
                name = "晴天·良场",
                text = {
                    "盲注内叠{C:umax_sun}+1晴层{}，可合成",
                    "{C:umax_sun}烈日{}或{C:umax_gold}太阳雨{}",
                    "总层≥3延至整底注并铺1草",
                    "{C:inactive}(#1# 晴#2#/雨#3#)",
                },
            },
            c_umax_weather_rain = {
                name = "暴雨·不良场",
                text = {
                    "盲注内叠{C:umax_rain}+1雨层{}，可合成",
                    "{C:umax_rain}台风{}或{C:umax_gold}太阳雨{}",
                    "总层≥3延至整底注并铺1泥",
                    "{C:inactive}(#1# 晴#2#/雨#3#)",
                },
            },
        },

        umax_training = {
            c_umax_train_speed = {
                name = "速度特训",
                text = {
                    "为{C:attention}#1#{}张手牌贴{C:umax_blue_spark}1★蓝因子封{}",
                    "并永久{C:chips}+#2#{}筹码",
                    "{C:inactive}(体力：#3#)",
                },
            },
            c_umax_train_stamina = {
                name = "耐力特训",
                text = {
                    "为{C:attention}#1#{}张手牌贴{C:umax_red_spark}1★红因子封{}",
                    "盲注内用本回合{C:red}+#2#{}弃牌",
                    "{C:inactive}(体力：#3#)",
                },
            },
            c_umax_train_power = {
                name = "力量特训",
                text = {
                    "为{C:attention}#1#{}张手牌贴{C:umax_white_spark}1★白因子封{}",
                    "并使其点数{C:attention}+#2#{}",
                    "{C:inactive}(体力：#3#)",
                },
            },
            c_umax_train_wit = {
                name = "智力特训",
                text = {
                    "为{C:attention}#1#{}张手牌贴{C:umax_green_spark}1★绿因子封{}",
                    "{C:inactive}(体力：#2#)",
                },
            },
            c_umax_recreation = {
                name = "外出休养",
                text = {
                    "育成牌组：回满体力并愈轻伤",
                    "(已充沛获{C:money}$#1#{}且下次必彩圈)",
                    "其他牌组：解1张小丑削弱",
                    "并获{C:money}$#2#{}(无削弱获{C:money}$#3#{})",
                    "{C:inactive}(状态：#4#)",
                },
            },
            c_umax_goddess_bless = {
                name = "三女神继承",
                text = {
                    "将{C:attention}#1#{}张选定手牌的增强/",
                    "版本/因子封(保星级)复制给",
                    "另1张白板手牌，并令最左",
                    "未觉醒马娘进度{C:attention}+1{}",
                },
            },
        },

        umax_tactic = {
            c_umax_tactic_front = {
                name = "逃·大逃战术令",
                text = {
                    "{C:attention}锁定常驻{}并赠1位逃马：",
                    "首手零弃前{C:attention}#1#{}牌重触发",
                    "并给予{X:mult,C:white}X#2#{}倍率",
                    "赏金：首手或零弃过关",
                    "获{C:money}$#3#{}(Boss{C:money}$#4#{}){C:inactive}(成#5#次)",
                },
            },
            c_umax_tactic_pace = {
                name = "先·稳态战术令",
                text = {
                    "{C:attention}锁定常驻{}并赠1位先马：",
                    "第2手起计分牌{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "赏金：递增或≤150%过关",
                    "获{C:money}$#3#{}(Boss{C:money}$#4#{}){C:inactive}(成#5#次)",
                    "{C:inactive}(每4次升牌型/每2次觉醒+1)",
                },
            },
            c_umax_tactic_late = {
                name = "差·尾流战术令",
                text = {
                    "{C:attention}锁定常驻{}并赠1位差马",
                    "永久{C:red}+1{}弃；每弃1牌下首手",
                    "{C:chips}+#1#{}筹与{X:mult,C:white}+X#2#{}倍率",
                    "赏金：弃≥5张过关获{C:money}$#3#{}",
                    "(Boss{C:money}$#4#{}) {C:inactive}(成#5#次)",
                },
            },
            c_umax_tactic_end = {
                name = "追·绝杀战术令",
                text = {
                    "{C:attention}锁定常驻{}并赠1位追马",
                    "末2手{X:mult,C:white}X#1#{}，末手{X:mult,C:white}X#2#{}",
                    "未过关最左留手牌+15筹",
                    "赏金：末手{C:money}$#3#{}(Boss{C:money}$#4#{})",
                    "{C:inactive}(<60%翻升 已成#5#次)",
                },
            },
            c_umax_trainee_draft = {
                name = "特雷森担当选拔令",
                text = {
                    "在{C:attention}选盲注{}或{C:attention}商店{}中使用：",
                    "免费打开{C:umax_awake}担当选拔包{}",
                    "从3位可觉醒马娘中任选1位",
                    "{C:inactive}(需至少1个空小丑槽){}",
                },
            },
            c_umax_weather_monitor = {
                name = "特雷森气象观测仪",
                text = {
                    "当前天象：{C:umax_gold}#1#{}",
                    "晴{C:umax_sun}#2#{} / 雨{C:umax_rain}#3#{} ({C:attention}#4#{})",
                    "{C:inactive}#5#{}",
                },
            },
        },

        Voucher = {
            v_umax_training_pass = {
                name = "特雷森训练证",
                text = {
                    "{C:umax_train}训练牌{}与训练包出现率{C:attention}X2{}",
                    "打开训练包时可多选{C:attention}+#1#{}张",
                },
            },
            v_umax_g1_license = {
                name = "G1 特别通行证",
                text = {
                    "马娘觉醒需求{C:attention}-#1#{}(最低1)",
                    "每有1名已觉醒马娘",
                    "回合末{C:money}+$#2#{}",
                },
            },
            v_umax_groundskeeper = {
                name = "赛道整备员",
                text = {
                    "{C:umax_track}场地/天气牌{}与场地包{C:attention}X2{}",
                    "每回合首次打草/泥牌",
                    "额外转化{C:attention}#1#{}张白板计分牌",
                },
            },
            v_umax_all_weather = {
                name = "全天候马场",
                text = {
                    "手动天气牌默认持续至",
                    "{C:attention}整个底注结束{}，并免除",
                    "{C:umax_sun}烈日{}与{C:umax_rain}台风{}负面代价",
                },
            },
            v_umax_bloodline_book = {
                name = "血脉谱系书",
                text = {
                    "解锁并双倍提升{C:attention}后代传承/",
                    "{C:attention}血统分化{}出现率；每摧毁",
                    "1张牌获{C:money}$#1#{}(回合限{C:money}$#2#{})",
                },
            },
            v_umax_triple_hall = {
                name = "三冠殿堂",
                text = {
                    "已觉醒或史实前三率≥{C:attention}#1#%{}",
                    "的赛马娘计分时",
                    "各自提供{X:mult,C:white}X#2#{}倍率",
                },
            },
        },

        Tag = {
            tag_umax_onsen = {
                name = "温泉旅行标签",
                text = {
                    "立即获{C:money}$#1#{}并令最左",
                    "未觉醒马娘进度{C:attention}+#2#{}",
                    "{C:inactive}(育成牌组回满体力愈轻伤)",
                },
            },
            tag_umax_summer_camp = {
                name = "夏季合宿标签",
                text = {
                    "立即免费打开1个",
                    "{C:umax_train}超级训练包{}",
                },
            },
            tag_umax_reseed_track = {
                name = "赛道重铺标签",
                text = {
                    "立即免费打开1个",
                    "{C:umax_track}超级场地包{}并赠1张",
                    "随机天气牌(有空位时)",
                },
            },
            tag_umax_bloodline_gift = {
                name = "血脉赐福标签",
                text = {
                    "获1张{C:attention}后代传承/血统分化{}",
                    "(满槽改获{C:money}$#2#{})，并为牌组",
                    "{C:attention}#1#{}张无封牌贴1★因子封",
                },
            },
        },
    },
    misc = {
        labels = {
            umax_blue_spark_seal = "蓝因子封",
            umax_red_spark_seal = "红因子封",
            umax_green_spark_seal = "绿因子封",
            umax_white_spark_seal = "白因子封",
            umax_track = "场地牌",
            umax_training = "训练牌",
            umax_tactic = "作战契约",
        },
        dictionary = {
            k_umax_track = "场地",
            b_umax_track_cards = "场地与天气牌",
            k_umax_training = "训练",
            b_umax_training_cards = "特雷森训练牌",
            k_umax_tactic = "作战契约",
            b_umax_tactic_cards = "作战契约令",
            k_umax_training_pack = "特雷森训练包",
            k_umax_trainee_draft_pack = "担当选拔包",
            umax_weather_name_sunny = "晴天·良场",
            umax_weather_name_heatwave = "烈日·高速场",
            umax_weather_name_rain = "降雨·重马场",
            umax_weather_name_typhoon = "台风·泥泞沼泽",
            umax_weather_name_sunshower = "太阳雨·双栖奇迹",
            umax_weather_name_none = "无天象",
            umax_weather_eff_sunny = "草/樱+15筹且蔓延+1",
            umax_weather_eff_heatwave = "草/樱+30筹X1.2；3手-1上限",
            umax_weather_eff_rain = "泥+4倍且免削弱；苔+25筹",
            umax_weather_eff_typhoon = "泥+8倍双递增；苔+50筹",
            umax_weather_eff_sunshower = "无阻力！草+泥同手X1.5",
            umax_weather_eff_none = "用晴天或暴雨叠天象",
            umax_weather_scope_ante = "整底注",
            umax_weather_scope_blind = "本盲注",
            umax_nat_weather_sun = "本底注自然气象：晴天",
            umax_nat_weather_rain = "本底注自然气象：降雨",
            umax_sunshower_miracle = "太阳雨奇迹！X1.5",
            umax_green_spark_retrigger = "固有连携！+1触发",
            umax_stamina_fresh = "充沛(稳健成功)",
            umax_stamina_tired = "疲惫(彩圈赌训)",
            umax_tracen_ace_aura = "特雷森王牌光环！",
            umax_badge_tactic_contract = "作战契约",
            umax_badge_tactic_active = "常驻战术",
            umax_badge_trainee_draft = "担当选拔",
            umax_badge_weather_monitor = "气象仪",
            umax_badge_awakenable = "可觉醒",
            umax_badge_awake_prog = "觉醒",
            umax_tactic_locked_front = "大逃战术令已锁定！",
            umax_tactic_locked_pace = "稳态战术令已锁定！",
            umax_tactic_locked_late = "尾流战术令已锁定！(+1弃牌)",
            umax_tactic_locked_end = "绝杀战术令已锁定！",
            umax_golden_pearl_forged = "黄金珍珠合成！",
            umax_plus_pearl = "+1 珍珠！",
            umax_mudded = "泥地化！",
            umax_bourbon_sync = "精密同步！",
            umax_bolt_charge = "+1 闪电！",
            umax_slipstream_gain = "+1 尾流",
            umax_cb_armed = "蓄势就绪",
            umax_cb_idle = "未就绪",
            umax_hand_size_up = "+1 手牌上限",
            umax_condor_balance = "双场平衡！",
            umax_princess_punch = "一拳碎牌！",
            umax_sirius_sacrifice = "星蚀献祭！",
            umax_ramonu_rebirth = "红桃Q重生！",
            umax_festival_climax = "祭典高潮！",
            umax_suit_purify = "同色纯化！",
            umax_miracle_save = "奇迹托付！",
            umax_dantsu_inherit = "增强传承！",
            umax_buena_steel = "镀钢蓄力！",
            umax_awakened_banner = "觉醒！决胜服形态！",
            umax_badge_awakened = "决胜服★",
            umax_goldship_invert = "奇策反转！",
            umax_cfg_pure_pool = "纯净马娘小丑池（仅刷新128位赛马娘）",
            umax_cfg_awake_voice = "觉醒官网原版CV语音（40位马娘）",
            umax_cfg_anim_ssr = "觉醒SSR风格：开=高清闪光动态 / 关=复古像素静态",
        },
    },
}
