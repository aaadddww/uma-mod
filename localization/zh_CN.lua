return {
    descriptions = {
        Joker = {
            -- ================================================================
            -- 8 Reworked Base WIP Jokers
            -- ================================================================
            j_uma_transcend = {
                name = "创升",
                text = {
                    "计分人头牌{C:chips}+35{}筹{C:mult}+6{}倍",
                    "玻璃人头碎裂补1张K入牌组",
                    "无增强人头牌{C:green}2X/52{}变{C:attention}玻璃牌{}",
                },
            },
            j_uma_bouquetd = {
                name = "机伶金花",
                text = {
                    "{C:attention}人头牌{}{C:green}总是{}计分({C:chips}+45{}/{C:mult}+9{})，其余{C:red}不计分{}",
                    "计分1/2/3+张人头牌分别给",
                    "{C:chips}+40{}/{C:mult}+8{}、{X:mult,C:white}X1.5{}、{X:mult,C:white}X2.0{}",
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
                    "前三率低于自身({C:attention}#6#{})的马娘",
                    "获{C:money}#3#倍{}售价与{X:mult,C:white}+X#4#{}倍",
                    "{C:inactive}(当前{X:mult,C:white}X#5#{C:inactive} | 可摧毁:{C:attention}#7#{C:inactive}张)",
                },
            },
            j_uma_creek = {
                name = "超级小溪",
                text = {
                    "{C:dark_edition}+1{}小丑牌槽位",
                    "商店中出现的小丑牌",
                    "均为{C:common}普通{}稀有度",
                },
            },
            j_uma_bourbon = {
                name = "美浦波旁",
                text = {
                    "{C:chips}+#4#{}筹{C:mult}+10{}倍(每连胜再+2倍)",
                    "出牌手数同上局：连胜+1，永久{C:chips}+#3#{}筹",
                    "并获{C:money}$#1#{}x连胜(上限#2#倍)，每2连胜生消耗牌",
                    "{C:inactive}(连胜#5# | 上局#6#手)",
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
                    "计分草/樱{C:chips}+25{}筹{C:mult}+4{}倍(无草保底+30/+5)",
                    "多出草/樱额外蔓延；3+张{X:mult,C:white}X1.6{}",
                    "5张全草/樱升至{X:mult,C:white}X#1#{}倍率",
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
                    "基础{C:chips}+45{}筹{C:mult}+7{}倍(无泥首手铺1张泥地)",
                    "≥{C:attention}#1#{}张泥地计分时每张额外触发",
                    "泥地递增倍率并获{C:money}$#2#{}",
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
                    "基础{C:chips}+40{}筹{C:mult}+6{}倍；计分青苔永久{C:chips}+#1#{}筹",
                    "计分≥{C:attention}#2#{}张时每张{X:mult,C:white}X#3#{}倍",
                    "回合末手牌石头牌转化为青苔牌",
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
                    "基础{C:chips}+50{}筹{C:mult}+9{}倍",
                    "末手得分低于盲注{C:attention}#1#%{}时转为{X:mult,C:white}X1.6{}",
                    "并重触发计分牌与左侧马娘{C:attention}#2#{}次",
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
                    "≥3张计分牌且含地形增强时",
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
                    "{C:chips}+40{}筹{C:mult}+6{}倍(牌组每张泥地再{C:chips}+10{}筹)",
                    "每触发{C:attention}#1#{}次泥地计分回合末{C:money}+$#2#{}",
                    "泥地覆≥3花色生1张塔罗 {C:inactive}(已触发:#3#)",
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
                    "计分人头牌{C:chips}+25{}筹{C:mult}+4{}倍(K为+55/+6)",
                    "手牌留有未打出的Q时",
                    "所有计分人头牌额外{C:mult}+#2#{}倍率",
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
                    "玻璃碎裂化红桃Q回手(仍算碎)",
                    "计分Q给{C:chips}+30{}筹与{X:mult,C:white}X#1#{}倍率",
                    "其他计分{C:hearts}红桃{}亦给{C:chips}+30{}筹",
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
                    "打出含幸运牌或两对时",
                    "{C:mult}+#1#{}倍率且{X:mult,C:white}X1.25{}",
                    "每次幸运牌落空反补{C:money}$#2#{}",
                },
            },
            j_umax_palmer = {
                name = "目白帕尔默",
                text = {
                    "计分红桃/方片{C:chips}+25{}筹{C:mult}+4{}倍，同花{X:mult,C:white}X1.6{}",
                    "打出纯单色同花时，回合末",
                    "将1张杂色牌转为该花色",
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
                    "计分方片{C:chips}+25{}筹{C:mult}+4{}倍(带修饰{X:mult,C:white}X#1#{})",
                    "每持$10额外{X:mult,C:white}+X0.1{}(上限X1.8)",
                    "回合末资金≥$10生星星或魔术师",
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
                    "场上每有1张{C:attention}史实前三率<60%{}",
                    "的赛马娘，{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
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
                    "场上每有1张{C:attention}前三率≥75%{}马娘",
                    "给予{X:mult,C:white}X#1#{}倍率；有队友被削弱",
                    "时自身额外触发{C:attention}1{}次",
                    "{C:inactive}(当前满足：{C:attention}#2#{C:inactive}张)",
                },
            },
            j_umax_duramente = {
                name = "大鸣大放",
                text = {
                    "最左马娘{C:attention}1着数{}转倍率(上限+12：{C:mult}+#1#{})",
                    "最右马娘{C:attention}总场数x2{}转筹码(上限+40：{C:chips}+#2#{})",
                    "胜Boss永久{X:mult,C:white}+X#3#{}，前#6#次+1槽",
                    "{C:inactive}(当前{X:mult,C:white}X#4#{C:inactive} | 已扩槽#5#/#6#)",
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
                    "≥3张计分牌点数连续时",
                    "给予{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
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
                    "点数≤6计分牌{C:chips}+#1#{}筹{C:mult}+4{}倍",
                    "同手含A或2时计分牌{C:mult}+#2#{}倍",
                    "同时含A与2额外给予{X:mult,C:white}X1.25{}",
                },
            },
            j_umax_gimlet = {
                name = "谷水琴蕾",
                text = {
                    "打出顺子或葫芦时摧毁",
                    "计分最小点数牌，将其点数(上限10)",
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
                    "基础{C:chips}+35{}筹{C:mult}+6{}倍",
                    "每持1张消耗牌再{C:chips}+#1#{}筹{C:mult}+#2#{}倍",
                    "回合末消耗品栏满{C:money}+$#3#{} {C:inactive}(持有:#4#)",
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
                    "天象激活时{C:chips}+#1#{}筹{C:mult}+#2#{}倍(无则+35/+6)",
                    "叠加或切换天象后下1手{X:mult,C:white}X#3#{}",
                    "{C:inactive}(天象:#5# | 顺风:#4#)",
                },
            },
            j_umax_chitose = {
                name = "樱花千岁王",
                text = {
                    "计分{C:attention}樱花牌{}{C:chips}+#1#{}筹{C:mult}+#2#{}倍(草地+25/+5)",
                    "本手有樱花牌计分时",
                    "将手牌1张白板铺为{C:attention}草地牌{}",
                },
            },
            j_umax_blast = {
                name = "防爆装束",
                text = {
                    "基础{C:chips}+35{}筹{C:mult}+6{}倍；计分{C:attention}泥/苔{}{C:chips}+#1#{}筹",
                    "降雨/台风/太阳雨下",
                    "计分{C:attention}青苔牌{}额外{C:mult}+#2#{}倍",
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
                    "基础{C:chips}+45{}筹{C:mult}+6{}倍",
                    "每盲注首用场地/训练/星球牌获{C:money}$#2#{}",
                    "并本关升至{C:chips}+90{}筹{C:mult}+12{}倍 {C:inactive}(#3#)",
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
                    "基础{C:chips}+45{}筹{C:mult}+8{}倍；计分泥地{C:chips}+25{}筹{C:mult}+4{}倍",
                    "Boss或末手时每张计分{C:attention}泥地牌{}",
                    "额外{X:mult,C:white}X#1#{}倍并获{C:money}$#2#{}",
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
                    "基础{C:chips}+45{}筹{C:mult}+8{}倍(无草首手铺1张草)",
                    "本手含{C:attention}草/樱{}计分时，每张留手",
                    "草/樱给{X:mult,C:white}X#1#{}倍 {C:inactive}(上限#2#张)",
                },
            },
            j_umax_marilyn = {
                name = "玛莲凛",
                text = {
                    "留手人头牌给{C:chips}+20{}筹{C:mult}+3{}倍",
                    "本回合用过消耗牌则再给{X:mult,C:white}X#1#{}倍",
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
                    "首手打出5张牌给{X:mult,C:white}X#1#{}(其余手{X:mult,C:white}X1.4{})",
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
                    "牌组每集1色因子全手{X:mult,C:white}X#1#{}，因子牌{X:mult,C:white}X#2#{}",
                    "{C:inactive}(已集#3#色={X:mult,C:white}X#4#{C:inactive})",
                },
            },
            -- ================================================================
            -- Base-Mod Uma Jokers (Concise Synced Localization)
            -- ================================================================
            j_uma_helios = {
                name = "大拓太阳神",
                text = { "计分{C:clubs}梅花{}与{C:diamonds}方片{}给予{X:mult,C:white}X#1#{}倍率" },
            },
            j_uma_daiwa = {
                name = "大和赤骥",
                text = {
                    "牌组每有1张{C:attention}Q{}，基础倍率{C:mult}+#1#{}",
                    "{C:inactive}(当前{C:mult}+#2#{C:inactive})",
                },
            },
            j_uma_agnes = {
                name = "爱丽数码",
                text = {
                    "打出的{C:attention}K{}与{C:attention}J{}计分时变为{C:hearts}红桃Q{}",
                    "所有计分Q额外{C:chips}+25{}筹{C:mult}+4{}倍",
                },
            },
            j_uma_turbo = {
                name = "双涡轮",
                text = {
                    "打出含{C:attention}#2#{}的手牌时",
                    "永久{C:mult}+#1#{}倍并升级该牌型",
                    "{C:inactive}(当前{C:mult}+#3#{C:inactive}倍率)",
                },
            },
            j_uma_goldship = {
                name = "黄金船",
                text = {
                    "每手随机{C:mult}+#1#~+#2#{}倍率",
                    "并模仿1个{C:attention}Boss盲注{}效果",
                    "{C:inactive}>> #3# <<",
                },
            },
            j_uma_oguri = {
                name = "小栗帽",
                text = {
                    "回合末吃掉手牌最小点数牌",
                    "永久获得{C:chips}+#2#{}筹码",
                    "{C:inactive}(当前{C:chips}+#1#{C:inactive}筹码)",
                },
            },
            j_uma_bakushin = {
                name = "樱花进王",
                text = {
                    "开局{C:uma_col_bakushin}+#3#速度{}，每{C:attention}#6#{}秒{C:uma_col_bakushin}-#4#{}",
                    "回合末将速度加到倍率(上限+45)",
                    "{C:inactive}(倍率{C:mult}+#1#{C:inactive} | 速度{C:uma_col_bakushin}#2#{C:inactive})",
                },
            },
            j_uma_mambo = {
                name = "待兼诗歌剧",
                text = {
                    "{C:chips}+#1#{}筹码、{C:mult}+#2#{}与{X:mult,C:white}X#3#{}倍率",
                    "使用专属失物牌可提升数值",
                },
            },
            j_uma_chiyono = {
                name = "樱花千代王",
                text = {
                    "计分后将1张{C:uma_turf}草地牌{}绽放为",
                    "{C:uma_blossom}樱花牌{} {C:inactive}(每手限1张)",
                },
            },
            j_uma_norn = {
                name = "诺伦王牌",
                text = {
                    "回合末每有1张{C:uma_rainbow}赛马娘{}获{C:money}$#1#{}",
                    "{C:inactive}(当前{C:money}$#2#{C:inactive})",
                },
            },
            j_uma_obey = {
                name = "顺从主上",
                text = { "每张计分牌永久获得{C:mult}+#1#{}倍率" },
            },
            j_uma_fuku = {
                name = "待兼福来",
                text = {
                    "基础{C:chips}+45{}筹{C:mult}+8{}倍(持消耗牌{X:mult,C:white}X1.2{})",
                    "过关达{C:attention}#1#倍{}盲注生强塔罗，否则弱塔罗",
                },
            },
            j_uma_love = {
                name = "{C:hearts}爱如往昔",
                text = {
                    "#1# {C:hearts}Pure Hearts{},",
                    "#2#",
                    "{C:inactive}(#3#)",
                },
            },
            j_uma_vodka = {
                name = "伏特加",
                text = {
                    "每张计分{C:attention}Q{}永久获得",
                    "{C:chips}+#2#{}筹码与{C:mult}+#1#{}倍率",
                },
            },
            j_uma_teio = {
                name = "东海帝王",
                text = {
                    "主计分给予{X:mult,C:white}X#5#{}倍；{C:green}#1#/#2#{}几率自削",
                    "{C:attention}#3#{}关后康复且倍率乘{X:mult,C:white}X#6#{}",
                    "{C:inactive}(剩余自削次数：{C:attention}#4#{C:inactive})",
                },
            },
            j_uma_haru = {
                name = "春乌拉拉",
                text = {
                    "每张计分{C:attention}泥地牌{}有{C:green}#1#/#2#{}几率",
                    "额外重触发1次",
                },
            },
            j_uma_lilac = {
                name = "旺紫丁香",
                text = {
                    "计分{C:attention}幸运牌{}有{C:green}#1#/#2#{}几率",
                    "给予{C:chips}+#3#{}筹码",
                },
            },
            j_uma_neo = {
                name = "新宇宙",
                text = {
                    "选择盲注时生成1张{C:planet}星球牌{}",
                    "{C:inactive}(需有空位)",
                },
            },
            j_uma_mini = {
                name = "迷你淑女",
                text = {
                    "基础{C:chips}+45{}筹{C:mult}+8{}倍；末手得分",
                    "≤盲注{C:attention}#2#%{}时削减盲注{C:attention}#1#%{}血量",
                },
            },
            j_uma_maruzensky = {
                name = "丸善斯基",
                text = {
                    "手牌上限翻倍，每回合出牌上限锁为{C:blue}#1#{}",
                    "主计分给予{C:chips}+25{}筹、{C:mult}+5{}倍、{X:mult,C:white}X1.3{}",
                },
            },
            j_uma_ebeyan = {
                name = "青春永驻",
                text = {
                    "每张计分或留手的{C:attention}A{}与{C:uma_dirt}泥地牌{}",
                    "给予{X:mult,C:white}X#1#{}倍率",
                },
            },
            j_uma_vivlos = {
                name = "强击",
                text = {
                    "计分牌贴上{C:uma_wealth}财富贴纸{}",
                    "带财富贴纸的计分牌给{X:mult,C:white}X1.25{}倍",
                },
            },
            j_uma_tact = {
                name = "谋勇兼备",
                text = {
                    "本局每次{C:uma_turf}蔓延{}或{C:uma_blossom}绽放{}{C:mult}+#1#{}倍",
                    "{C:inactive}(当前{C:mult}+#2#{C:inactive}倍率)",
                },
            },
            j_uma_doto = {
                name = "名将怒涛",
                text = {
                    "{C:chips}+#1#{}筹码与{C:mult}+#2#{}倍率",
                    "击败Boss盲注永久{C:chips}+#3#{}筹{C:mult}+#4#{}倍",
                },
            },
            j_uma_opera = {
                name = "好歌剧",
                text = {
                    "所有盲注均视作{C:attention}Boss盲注{}({C:red}2倍{}血/{C:money}$5{})",
                    "主计分给予{C:chips}+25{}筹码与{C:mult}+4{}倍率",
                },
            },
            j_uma_aruvu = {
                name = "爱慕神槽",
                text = {
                    "计分{C:clubs}梅花{}{C:mult}+#1#{}倍，其他花色{C:mult}-#2#{}倍",
                    "{C:inactive}(当前{C:mult}+#3#{C:inactive}倍率)",
                },
            },
            j_uma_belno = {
                name = "贝诺莱特",
                text = {
                    "每过{C:attention}#1#{}回合，令1张随机可复制小丑",
                    "获得{C:uma_retrigger}+1重触发{} {C:inactive}(剩#2#回合)",
                },
            },
            j_uma_tachyon = {
                name = "爱丽速子",
                text = {
                    "所有标明{C:green}几率事件{}分子翻倍(上限100%)",
                    "主计分给予{C:chips}+25{}筹码与{C:mult}+4{}倍率",
                },
            },
            j_uma_mayano = {
                name = "重炮",
                text = {
                    "可互换剩余{C:blue}出牌{}与{C:red}弃牌{}次数",
                    "即将败北时自动触发救急",
                },
            },
            j_uma_festa = {
                name = "中山庆典",
                text = {
                    "击败{C:attention}Boss盲注{}时，底注随机",
                    "变为{C:attention}+0{}或{C:attention}+2{}",
                },
            },
            j_uma_dober = {
                name = "目白多伯",
                text = {
                    "若全场小丑均为{C:uma_rainbow}赛马娘{}",
                    "给予{X:mult,C:white}X2.0{}倍率",
                },
            },
            j_uma_orfevre = {
                name = "黄金巨匠",
                text = {
                    "按场上每张马娘{C:attention}前三率{}：",
                    "{C:chips}<#4#% +#1#筹{} · {C:mult}50~99% +#2#倍{}",
                    "{X:mult,C:white}#5#% +X#3#{} {C:inactive}(乘区上限X2.8)",
                    "{C:inactive}(当前 {C:chips}+#6# {C:mult}+#7# {X:mult,C:white}X#8#{C:inactive})",
                },
            },
            j_uma_rudolf = {
                name = "鲁道夫象征",
                text = {
                    "每过1关{C:chips}+#1#{}筹；胜Boss筹码{C:attention}X#2#{}",
                    "{C:inactive}(上限+450 | 当前{C:chips}+#3#{C:inactive}筹)",
                },
            },
            j_uma_g_city = {
                name = "黄金城市",
                text = { "出牌阶段可付{C:money}$#1#{}抽1张牌入手" },
            },
            j_uma_nature = {
                name = "优秀素质",
                text = {
                    "允许{C:uma_banish,E:1}放逐{}已买小丑",
                    "被放逐者不再常规出现",
                },
            },
            j_uma_air = {
                name = "气槽",
                text = {
                    "牌组增强占比>{C:attention}#1#%{}/{X:attention,C:white}#2#%{}时",
                    "新牌带增强几率提升{C:attention}#3#%{}/{X:attention,C:white}#4#%{}",
                    "{C:inactive}(当前 {V:1,B:2}#5#{C:inactive}/#6#)",
                },
            },
            j_uma_feno = {
                name = "超常骏骥",
                text = {
                    "{C:dark_edition}+1{}小丑槽；每马娘{C:chips}+3{}筹{C:mult}+1{}倍",
                    "每手{C:green}1/6{}几率{X:uma_feno,C:white}威慑{}各马娘",
                },
            },
            j_uma_almond = {
                name = "杏目",
                text = {
                    "打出{C:attention}隐藏牌型{}{X:mult,C:white}+X#1#{}倍",
                    "打出普通牌型重置 {C:inactive}(当前{X:mult,C:white}X#2#{C:inactive})",
                },
            },
            j_uma_casino = {
                name = "赌城大道",
                text = {
                    "牌组≥{C:attention}#2#{}张时每手随机抽3张牌",
                    "每有1张计分牌命中给{X:mult,C:white}X#1#{}倍",
                },
            },
            j_uma_rickey = {
                name = "小林历奇",
                text = {
                    "基础{C:chips}+45{}筹{C:mult}+7{}倍；重触发不在",
                    "手牌首尾的{C:attention}幸运/黄金牌{}",
                },
            },
            j_uma_desire = {
                name = "红色渴望",
                text = {
                    "免疫游戏牌削弱；有牌被摧毁时",
                    "生成{C:attention}#1#{}张复制加入牌组",
                },
            },

        },

        -- ====================================================================
        -- 40 Tactical Awakening Tooltips (Progress & Signature Form)
        -- ====================================================================
        Other = {
            umax_awake_prog_teio = {
                name = "觉醒条件(#1#/#2#)",
                text = { "经历2次住院并恢复存活" },
            },
            umax_awake_done_teio = {
                name = "决胜服：不屈帝王",
                text = {
                    "永久免疫住院；吸收队友/手牌",
                    "削弱并永久获得+X0.35倍率",
                },
            },
            umax_awake_prog_haru = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：先有未过关出牌",
                    "后成功赢下该盲注",
                },
            },
            umax_awake_done_haru = {
                name = "决胜服：永不言弃",
                text = {
                    "泥地牌必重触发；本回合每多",
                    "1手未过关再+1次重触发",
                },
            },
            umax_awake_prog_bakushin = {
                name = "觉醒条件(#1#/#2#)",
                text = { "连续4关第1手过关" },
            },
            umax_awake_done_bakushin = {
                name = "决胜服：超光速进王",
                text = {
                    "速度永不衰减；过关每剩1手",
                    "首牌1/4筹转永久倍率(上限+18)",
                },
            },
            umax_awake_prog_tamamo = {
                name = "觉醒条件(#1#/#2#)",
                text = { "末手引爆≥3道闪电击败Boss" },
            },
            umax_awake_done_tamamo = {
                name = "决胜服：白色闪电",
                text = {
                    "每关保底自带1道闪电",
                    "引爆后为首尾计分牌贴随机蜡封",
                },
            },
            umax_awake_prog_suzuka = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计4回合首手或零弃牌过关" },
            },
            umax_awake_done_suzuka = {
                name = "决胜服：异次元大逃",
                text = {
                    "首手重触发升至2次",
                    "首手过关下关手牌上限+2",
                },
            },
            umax_awake_prog_spe = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计3次：≥2手严格递增过关" },
            },
            umax_awake_done_spe = {
                name = "决胜服：日本总大将",
                text = {
                    "递增过关连升2级",
                    "末手主力牌型X(1+等级x0.06)(限X1.6)",
                },
            },
            umax_awake_prog_falco = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合打泥地/持泥地",
                    "或过底注2+盲注(每关限1次)",
                },
            },
            umax_awake_done_falco = {
                name = "决胜服：泥地闪耀偶像",
                text = {
                    "计分泥地X1.06，计分后",
                    "1/3几率贴财富贴纸",
                },
            },
            umax_awake_prog_amazon = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计计分3张青苔牌，或",
                    "牌组有≥+40永久筹青苔牌",
                },
            },
            umax_awake_done_amazon = {
                name = "决胜服：太古岩女杰",
                text = {
                    "回合末白板数字1/2变青苔",
                    "青苔每100筹额外+X0.25倍率",
                },
            },
            umax_awake_prog_oguri = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计吃掉5种不同点数手牌" },
            },
            umax_awake_done_oguri = {
                name = "决胜服：灰毛怪物",
                text = {
                    "成长升至+25筹；吃掉修饰牌",
                    "将其修饰转移给最大点数手牌",
                },
            },
            umax_awake_prog_chiyono = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：计分含草/樱",
                    "或回合末牌组含≥2张草/樱",
                },
            },
            umax_awake_done_chiyono = {
                name = "决胜服：千樱满开",
                text = {
                    "解除单张绽放上限",
                    "牌组每4张樱花全队X1.15筹",
                },
            },
            umax_awake_prog_vodka = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：计分含Q",
                    "或打出永久筹≥+15的Q",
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
                    "取消5倍封顶且奖金翻倍",
                    "多余出牌1:1转为弃牌",
                },
            },
            umax_awake_prog_doto = {
                name = "觉醒条件(#1#/#2#)",
                text = { "携带累计击败3个Boss盲注" },
            },
            umax_awake_done_doto = {
                name = "决胜服：怒涛霸王",
                text = {
                    "胜Boss额外永久+5筹/+2倍",
                    "Boss战自身额外触发1次",
                },
            },
            umax_awake_prog_goldship = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "承受负面连赢4关",
                    "且各关末手牌型不同",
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
                text = { "累计持有3颗珍珠或合成金珠" },
            },
            umax_awake_done_seek = {
                name = "决胜服：世界之珠",
                text = {
                    "合成门槛降至4颗；持金珠时",
                    "普通珍珠+10倍并回合末+$2",
                },
            },
            umax_awake_prog_grass = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：弃过牌过关",
                    "或单手引爆尾流",
                },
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
                    "累计4回合：出牌时手牌",
                    "留≥2张同主花色牌",
                },
            },
            umax_awake_done_mcqueen = {
                name = "决胜服：名门巅峰",
                text = {
                    "全手数生效，且留手同主花色",
                    "牌同步触发其增强效果",
                },
            },
            umax_awake_prog_taishin = {
                name = "觉醒条件(#1#/#2#)",
                text = { "末手绝境过关累计2次" },
            },
            umax_awake_done_taishin = {
                name = "决胜服：孤影逆袭",
                text = {
                    "触发红线放宽至75%",
                    "左右两侧各1张马娘同重触发",
                },
            },
            umax_awake_prog_acute = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：打泥/留泥过关",
                    "或牌组含泥地(底注2+过关亦可)",
                },
            },
            umax_awake_done_acute = {
                name = "决胜服：不老泥帝",
                text = {
                    "留手泥地同步推进全局",
                    "泥地倍率并给予X1.15",
                },
            },
            umax_awake_prog_condor = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计3回合：牌组草樱与泥苔",
                    "各≥1张或地形总计≥3张",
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
                text = {
                    "累计4回合：碎牌或单手",
                    "计分≥2张人头牌",
                },
            },
            umax_awake_done_kawakami = {
                name = "决胜服：豪腕公主",
                text = {
                    "精准摧毁最右白板数字牌",
                    "并将其点数永久加到倍率",
                },
            },
            umax_awake_prog_kinghalo = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：计分K且场上有Q",
                    "或单手计分≥2张人头牌",
                },
            },
            umax_awake_done_kinghalo = {
                name = "决胜服：一流王冠",
                text = {
                    "计分K与留手Q互相重触发",
                    "首张K复制红桃Q入牌组",
                },
            },
            umax_awake_prog_machan = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：摧毁新点数",
                    "或以≤3张计分牌过关",
                },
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
                    "累计4回合：首手控50%~99%",
                    "或首手直接击败盲注",
                },
            },
            umax_awake_done_ines = {
                name = "决胜服：疾风领航",
                text = {
                    "进关+1手牌上限；首手控半血",
                    "使第2手X2.5且获得$6",
                },
            },
            umax_awake_prog_ticket = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：本回合弃过牌",
                    "或弃牌归0时过关",
                },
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
                    "在Boss关或末手击败盲注",
                    "累计3次",
                },
            },
            umax_awake_done_rice = {
                name = "决胜服：漆黑英雄",
                text = {
                    "消除自削；Boss降血25%",
                    "计分牌升至X1.3倍率",
                },
            },
            umax_awake_prog_miracle = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：发生概率落空",
                    "或本关有未过关出牌",
                },
            },
            umax_awake_done_miracle = {
                name = "决胜服：奇迹逆转",
                text = {
                    "落空除+$3外，本回合后续",
                    "计分牌叠乘X1.25倍率",
                },
            },
            umax_awake_prog_verxina = {
                name = "觉醒条件(#1#/#2#)",
                text = { "用本局第2常用牌型过关3次" },
            },
            umax_awake_done_verxina = {
                name = "决胜服：女王登基",
                text = {
                    "第1与第2牌型均享1.5倍加成",
                    "次数持平时本手X1.40",
                },
            },
            umax_awake_prog_diamond = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：单手计分≥2方片",
                    "或回合末资金≥$12/$10倍数",
                },
            },
            umax_awake_done_diamond = {
                name = "决胜服：璀璨魔咒破除",
                text = {
                    "增强方片升至X1.55",
                    "回合末额外生1张负片塔罗",
                },
            },
            umax_awake_prog_tsuyoshi = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "携≥2张史实前三率<60%",
                    "的赛马娘击败2个Boss",
                },
            },
            umax_awake_done_tsuyoshi = {
                name = "决胜服：刚志魂",
                text = {
                    "<60%马娘在巨匠/贵妇人/",
                    "吉兆/三冠殿堂中视作100%",
                },
            },
            umax_awake_prog_staygold = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "精准在100%~120%区间",
                    "过关累计4次",
                },
            },
            umax_awake_done_staygold = {
                name = "决胜服：黄金远征",
                text = {
                    "精准过关复制末张计分牌",
                    "为黄金牌加入牌组",
                },
            },
            umax_awake_prog_windy = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计4回合触发倍率分支" },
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
                    "连续4关不跳盲注",
                    "且得分均达150%以上",
                },
            },
            umax_awake_done_flash = {
                name = "决胜服：精密闪耀",
                text = {
                    "过量赏金上限升至16档",
                    "每超50%+X0.1(单关限+X0.2/上限X2.4)",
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
                    "胜Boss下店补充包免费",
                },
            },
            umax_awake_prog_ntr = {
                name = "觉醒条件(#1#/#2#)",
                text = { "累计3回合打出顺子" },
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
                text = { "累计4回合打出全奇或全偶手牌" },
            },
            umax_awake_done_robroy = {
                name = "决胜服：英雄叙事诗",
                text = {
                    "全奇手牌计分牌重触发1次",
                    "全偶手牌给予X2.25倍率",
                },
            },
            umax_awake_prog_sounds = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：打≥4种点数",
                    "(计分3+色或全手4色)",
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
                text = { "累计3次：留手≥1张增强牌过关" },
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
                text = { "累计4回合：用消耗牌或满栏过关" },
            },
            umax_awake_done_kraft = {
                name = "决胜服：黄金世代之力",
                text = {
                    "消耗品槽+1；每持有1张",
                    "消耗牌额外X1.2倍率",
                },
            },
            umax_awake_prog_buena = {
                name = "觉醒条件(#1#/#2#)",
                text = {
                    "累计4回合：手牌钢/金触发",
                    "或回合末牌组含≥1张钢/金",
                },
            },
            umax_awake_done_buena = {
                name = "决胜服：绝景女王",
                text = {
                    "首手最右白板永久镀钢",
                    "留手钢/金倍率升至+20",
                },
            },

            -- ================================================================
            -- V5 Full-Roster 125 New Awakenings (165/165 Total)
            -- ================================================================
            umax_awake_prog_helios = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手同时计分{C:clubs}梅花{}与{C:diamonds}方片{}(+2)", "或计分≥2张梅花/方片牌(+1)，累计#2#点" },
            },
            umax_awake_done_helios = {
                name = "已觉醒 · 决胜服形态",
                text = { "首张计分{C:clubs}梅花{}/{C:diamonds}方片{}重触发1次", "梅花与方片同手时各额外{C:chips}+12{}筹与{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_daiwa = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分含{C:attention}Q{}(+1，≥2张Q+2)", "累计#2#点" },
            },
            umax_awake_done_daiwa = {
                name = "已觉醒 · 决胜服形态",
                text = { "牌组每张{C:attention}Q{}额外{C:chips}+12{}筹码", "计分{C:attention}Q{}有{C:green}1/3{}几率重触发1次" },
            },
            umax_awake_prog_agnes = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分≥2张{C:attention}人头牌{}(含K/J转Q)", "累计#2#回合" },
            },
            umax_awake_done_agnes = {
                name = "已觉醒 · 决胜服形态",
                text = { "所有计分{C:attention}Q{}重触发1次；转化的红桃Q", "有{C:green}1/2{}几率附带随机强化(奖/倍/幸)" },
            },
            umax_awake_prog_turbo = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "首手击败盲注(+2)或首手打出", "≥4张计分牌(+1)，累计#2#点" },
            },
            umax_awake_done_turbo = {
                name = "已觉醒 · 决胜服形态",
                text = { "首手出牌额外{X:mult,C:white}X1.30{}；触发牌型升级时", "额外永久{C:mult}+4{}倍并使该牌型再升1级" },
            },
            umax_awake_prog_mambo = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用消耗牌(+2)或手牌≥4张计分", "赢下盲注(+1)，累计#2#点" },
            },
            umax_awake_done_mambo = {
                name = "已觉醒 · 决胜服形态",
                text = { "每用1张消耗牌或胜Boss永久令本卡", "基础属性{C:chips}+8{}筹、{C:mult}+2{}倍、{X:mult,C:white}+X0.06{}" },
            },
            umax_awake_prog_norn = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携带≥3名赛马娘过关(+2)", "或携≥2名赛马娘且回合末≥$12(+1)，累计#2#点" },
            },
            umax_awake_done_norn = {
                name = "已觉醒 · 决胜服形态",
                text = { "回合末每名赛马娘额外{C:money}+$1{}", "主计分每名赛马娘给予{X:mult,C:white}+X0.06{}(上限X1.36)" },
            },
            umax_awake_prog_obey = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分含≥4种不同点数", "累计#2#回合" },
            },
            umax_awake_done_obey = {
                name = "已觉醒 · 决胜服形态",
                text = { "计分牌额外永久获得{C:mult}+1{}倍率", "且每张计分牌本手{C:chips}+10{}筹码" },
            },
            umax_awake_prog_fuku = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用消耗牌(+2)或持消耗牌过关(+1)", "累计#2#点" },
            },
            umax_awake_done_fuku = {
                name = "已觉醒 · 决胜服形态",
                text = { "击败Boss必赠1张{C:tarot}塔罗牌{}", "每持1张消耗牌主计分{X:mult,C:white}+X0.10{}(上限X1.40)" },
            },
            umax_awake_prog_love = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分≥3张{C:hearts}红桃{}(+1)", "5张纯红桃同花(+2)，累计#2#点" },
            },
            umax_awake_done_love = {
                name = "已觉醒 · 决胜服形态",
                text = { "首张计分{C:hearts}红桃{}重触发1次", "每张计分红桃额外{C:chips}+12{}筹与{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_lilac = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分幸运牌或触发概率事件(+2)", "或以两对/葫芦过关(+1)，累计#2#点" },
            },
            umax_awake_done_lilac = {
                name = "已觉醒 · 决胜服形态",
                text = { "计分{C:attention}幸运牌{}必得{C:chips}+12{}筹并永久{C:chips}+15{}筹", "非幸运手牌含两对/葫芦时主计分{X:mult,C:white}X1.25{}" },
            },
            umax_awake_prog_neo = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用星球/消耗牌(+2)或打出≥2级牌型", "累计#2#点" },
            },
            umax_awake_done_neo = {
                name = "已觉醒 · 决胜服形态",
                text = { "胜Boss额外生1张{C:planet}星球牌{}；按本手牌型", "等级给予{X:mult,C:white}X(1.1+等级x0.05){}(上限X1.50)" },
            },
            umax_awake_prog_mini = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "在末手出牌(+2)或剩≤1手过关(+1)", "累计#2#点" },
            },
            umax_awake_done_mini = {
                name = "已觉醒 · 决胜服形态",
                text = { "末手削血判定门槛放宽+10%", "主计分{X:mult,C:white}X1.18{}(末手跃升至{X:mult,C:white}X1.45{})" },
            },
            umax_awake_prog_maruzensky = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手一击击败盲注(+1)", "累计#2#次" },
            },
            umax_awake_done_maruzensky = {
                name = "已觉醒 · 决胜服形态",
                text = { "唯一出牌的首张计分牌重触发1次", "过关时每留手1张牌获{C:money}+$1{}(上限$5)" },
            },
            umax_awake_prog_ebeyan = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分含{C:attention}A{}或{C:attention}泥地牌{}(+1)", "同手兼含A与泥地(+2)，累计#2#点" },
            },
            umax_awake_done_ebeyan = {
                name = "已觉醒 · 决胜服形态",
                text = { "留手{C:attention}A{}与泥地牌各额外{C:chips}+20{}筹", "回合末将手牌1张白板A(或白板)铺为泥地" },
            },
            umax_awake_prog_vivlos = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单回合触发财富贴纸得分或回合末", "资金≥$15，累计#2#回合" },
            },
            umax_awake_done_vivlos = {
                name = "已觉醒 · 决胜服形态",
                text = { "带{C:money}财富贴纸{}的计分牌额外{C:chips}+15{}筹", "且首张带财富贴纸计分牌给{C:money}+$1{}" },
            },
            umax_awake_prog_tact = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分草地/樱花牌(+2)或打出同花/顺子(+1)", "累计#2#点" },
            },
            umax_awake_done_tact = {
                name = "已觉醒 · 决胜服形态",
                text = { "本局每次蔓延或绽放额外{X:mult,C:white}+X0.02{}", "(上限X1.50)，草/樱计分牌额外{C:chips}+15{}筹" },
            },
            umax_awake_prog_opera = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "承受全Boss化击败盲注", "累计#2#关" },
            },
            umax_awake_done_opera = {
                name = "已觉醒 · 决胜服形态",
                text = { "每次击败Boss额外赏金{C:money}+$3{}", "且永久获得{X:mult,C:white}+X0.10{}倍率(上限X1.60)" },
            },
            umax_awake_prog_aruvu = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分≥3张{C:clubs}梅花{}(+1)", "梅花同花(+2)，累计#2#点" },
            },
            umax_awake_done_aruvu = {
                name = "已觉醒 · 决胜服形态",
                text = { "移除非梅花扣倍率惩罚！", "计分{C:clubs}梅花{}额外{C:chips}+15{}筹与{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_belno = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携≥3名赛马娘过关(+2)或触发", "小丑重触发赋能(+2)，累计#2#点" },
            },
            umax_awake_done_belno = {
                name = "已觉醒 · 决胜服形态",
                text = { "赋能冷却由4回合缩减至{C:attention}2回合{}！", "Boss战期间主计分额外{X:mult,C:white}X1.25{}" },
            },
            umax_awake_prog_tachyon = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单回合触发概率判定(+1，≥2次+2)", "或计分幸运/玻璃牌(+1)，累计#2#点" },
            },
            umax_awake_done_tachyon = {
                name = "已觉醒 · 决胜服形态",
                text = { "标明几率增幅升至{C:green}3倍{}(上限100%)", "本回合每次概率成功叠加{C:chips}+10{}筹{C:mult}+2{}倍" },
            },
            umax_awake_prog_mayano = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "本回合弃牌后赢下盲注(+1)", "剩≤1手或0弃牌过关(+2)，累计#2#点" },
            },
            umax_awake_done_mayano = {
                name = "已觉醒 · 决胜服形态",
                text = { "每剩余1次弃牌本手{C:chips}+15{}筹{C:mult}+3{}倍", "且末手出牌额外给予{X:mult,C:white}X1.22{}倍率" },
            },
            umax_awake_prog_festa = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携中山庆典击败Boss盲注", "累计#2#次" },
            },
            umax_awake_done_festa = {
                name = "已觉醒 · 决胜服形态",
                text = { "每次击败Boss获{C:money}+$4{}豪赌奖金", "并永久获得{X:mult,C:white}+X0.12{}倍率(上限X1.60)" },
            },
            umax_awake_prog_dober = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "全队均为赛马娘过关(+2)或携≥3名", "赛马娘过关(+1)，累计#2#点" },
            },
            umax_awake_done_dober = {
                name = "已觉醒 · 决胜服形态",
                text = { "场上每名赛马娘额外提供{X:mult,C:white}+X0.08{}", "(上限X1.40)，且每名赛马娘给{C:chips}+12{}筹" },
            },
            umax_awake_prog_orfevre = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携带黄金巨匠击败Boss盲注", "累计#2#次" },
            },
            umax_awake_done_orfevre = {
                name = "已觉醒 · 决胜服形态",
                text = { "场上每张前三率≥75%马娘再{X:mult,C:white}+X0.10{}(限X1.4)", "胜Boss将首张计分牌镀为{C:attention}黄金牌{}" },
            },
            umax_awake_prog_rudolf = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携带鲁道夫象征击败Boss盲注", "累计#2#次" },
            },
            umax_awake_done_rudolf = {
                name = "已觉醒 · 决胜服形态",
                text = { "筹码成长上限突破至{C:chips}+650{}！", "Boss战开启皇帝光环：{X:mult,C:white}X1.28{}且每马娘{C:money}+$1{}" },
            },
            umax_awake_prog_g_city = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "回合末持有≥$15(+1，≥$25+2)", "累计#2#点" },
            },
            umax_awake_done_g_city = {
                name = "已觉醒 · 决胜服形态",
                text = { "抽牌费用减半！出牌时手牌中每留1张牌", "给予{C:chips}+12{}筹，回合末额外{C:money}+$2{}" },
            },
            umax_awake_prog_nature = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "以对子/两对/三条赢下盲注", "累计#2#关" },
            },
            umax_awake_done_nature = {
                name = "已觉醒 · 决胜服形态",
                text = { "每过1关永久获得{C:mult}+4{}倍率(上限+60)", "且每回合末获得{C:money}+$2{}铜牌激励" },
            },
            umax_awake_prog_air = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分含增强牌(+2)或牌组≥3张", "增强牌/打同花(+1)，累计#2#点" },
            },
            umax_awake_done_air = {
                name = "已觉醒 · 决胜服形态",
                text = { "击败Boss将手牌1张白板随机强化", "计分增强牌额外{C:chips}+12{}筹与{X:mult,C:white}X1.06{}" },
            },
            umax_awake_prog_feno = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携≥3名赛马娘过关(+2)或≥2名", "赛马娘击败Boss(+2)，累计#2#点" },
            },
            umax_awake_done_feno = {
                name = "已觉醒 · 决胜服形态",
                text = { "威慑几率减半(1/6→{C:green}1/12{})！", "场上每名赛马娘额外{X:mult,C:white}+X0.06{}(上限X1.36)" },
            },
            umax_awake_prog_almond = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "打出隐藏牌型(+2)或以同花/葫芦/四条", "计分(+1)，累计#2#点" },
            },
            umax_awake_done_almond = {
                name = "已觉醒 · 决胜服形态",
                text = { "普通牌型不再清零(仅衰减一半)", "打出同花/葫芦/四条也可维持连胜并{X:mult,C:white}+X0.18{}" },
            },
            umax_awake_prog_donna = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携带贵妇人击败Boss盲注", "累计#2#次" },
            },
            umax_awake_done_donna = {
                name = "已觉醒 · 决胜服形态",
                text = { "吞噬几率翻倍至{C:green}1/2{}；未吞噬时过关仍", "永久{X:mult,C:white}+X0.08{}(限+0.5)，每队友{C:chips}+15{}筹" },
            },
            umax_awake_prog_casino = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分≥4张不同点数(高命中抽牌)", "累计#2#回合" },
            },
            umax_awake_done_casino = {
                name = "已觉醒 · 决胜服形态",
                text = { "牌组≥16张时保底额外命中1格：", "每手{C:chips}+25{}筹码与{X:mult,C:white}X1.25{}倍率" },
            },
            umax_awake_prog_rickey = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分/留手幸运或黄金牌(+2)或触发概率", "/持有≥$15过关(+1)，累计#2#点" },
            },
            umax_awake_done_rickey = {
                name = "已觉醒 · 决胜服形态",
                text = { "手牌首尾的{C:attention}幸运/黄金牌{}同样重触发！", "回合末额外获{C:money}+$2{}开运金" },
            },
            umax_awake_prog_desire = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "有牌被摧毁(+2)或以三条/顺子/同花/葫芦", "过关(+1)，累计#2#点" },
            },
            umax_awake_done_desire = {
                name = "已觉醒 · 决胜服形态",
                text = { "被摧毁复制回牌组的牌自带{C:chips}+25{}永久筹", "本卡额外提供{X:mult,C:white}X1.22{}倍率" },
            },
            umax_awake_prog_creek = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携≥2张普通稀有度小丑过关(+2)", "或携≥1张普通小丑过关(+1)，累计#2#点" },
            },
            umax_awake_done_creek = {
                name = "已觉醒 · 决胜服形态",
                text = { "场上每张{C:common}普通{}小丑额外给予", "{C:chips}+20{}筹码与{C:mult}+4{}倍率" },
            },
            umax_awake_prog_bouquetd = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分≥3张{C:attention}人头牌{}", "累计#2#回合" },
            },
            umax_awake_done_bouquetd = {
                name = "已觉醒 · 决胜服形态",
                text = { "计分≥3张人头牌时最左人头牌重触发1次", "所有计分人头牌额外{C:chips}+15{}筹码" },
            },
            umax_awake_prog_transcend = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分≥2张{C:attention}人头牌{}(含玻璃人头+2)", "累计#2#点" },
            },
            umax_awake_done_transcend = {
                name = "已觉醒 · 决胜服形态",
                text = { "碎裂补回的K自带{C:chips}+20{}永久筹码", "计分玻璃人头牌额外给予{X:mult,C:white}X1.12{}" },
            },
            umax_awake_prog_curren = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "玻璃牌碎裂(+2)或单手计分≥2张", "{C:attention}人头牌{}(+1)，累计#2#点" },
            },
            umax_awake_done_curren = {
                name = "已觉醒 · 决胜服形态",
                text = { "玻璃碎裂时倍率不再减半且额外{C:mult}+10{}倍！", "计分人头牌给予{X:mult,C:white}X1.10{}倍率" },
            },
            umax_awake_prog_nishino = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分草地/樱花牌(+2)或打出同花(+1)", "累计#2#点" },
            },
            umax_awake_done_nishino = {
                name = "已觉醒 · 决胜服形态",
                text = { "计分≥3张草/樱时将手牌1张白板铺为草地", "计分草/樱额外{C:chips}+15{}筹与{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_laurel = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分樱花/草地牌(+2)或单手计分≥3红桃(+1)", "累计#2#点" },
            },
            umax_awake_done_laurel = {
                name = "已觉醒 · 决胜服形态",
                text = { "手牌草地绽放几率升至{C:green}必定(100%){}！", "计分樱花牌额外{X:mult,C:white}X1.14{}倍率" },
            },
            umax_awake_prog_inari = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分泥地/青苔牌(+2)或三条/葫芦(+1)", "累计#2#点" },
            },
            umax_awake_done_inari = {
                name = "已觉醒 · 决胜服形态",
                text = { "计分含泥地时额外转化手牌1张白板为泥地", "每张计分泥地牌额外{C:chips}+15{}筹与{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_seiun = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "首手零弃牌过关(+2)或首手未弃牌", "打出≥4张牌(+1)，累计#2#点" },
            },
            umax_awake_done_seiun = {
                name = "已觉醒 · 决胜服形态",
                text = { "第1手每剩余1次弃牌额外{X:mult,C:white}+X0.10{}", "(上限X1.40)，且首张计分牌重触发1次" },
            },
            umax_awake_prog_cafe = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "弃掉黑桃/梅花牌(+1，单回合≥3张+2)", "累计#2#点" },
            },
            umax_awake_done_cafe = {
                name = "已觉醒 · 决胜服形态",
                text = { "弃掉黑桃/梅花同时永久{C:chips}+6{}筹(上限+90)", "手牌含黑桃/梅花计分时主计分{X:mult,C:white}X1.15{}" },
            },
            umax_awake_prog_cb = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "在末手出牌(+2)或首手控低分后过关(+1)", "累计#2#点" },
            },
            umax_awake_done_cb = {
                name = "已觉醒 · 决胜服形态",
                text = { "末手除最左马娘外，最右可复制马娘", "也额外触发1次！末手额外{X:mult,C:white}X1.35{}" },
            },
            umax_awake_prog_fuji = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "首手计分含草/樱(+2)或首手出牌", "铺设草地(+1)，累计#2#点" },
            },
            umax_awake_done_fuji = {
                name = "已觉醒 · 决胜服形态",
                text = { "首手即使已有增强牌仍将1张白板铺草地", "首手首张计分牌重触发1次且{X:mult,C:white}X1.15{}" },
            },
            umax_awake_prog_bamboo = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分泥地/石头牌(+2)或打出两对/葫芦(+1)", "累计#2#点" },
            },
            umax_awake_done_bamboo = {
                name = "已觉醒 · 决胜服形态",
                text = { "击败Boss将手牌1张白板化为{C:attention}石头牌{}", "计分泥地/石头牌额外{C:chips}+15{}筹码" },
            },
            umax_awake_prog_akebono = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分5张牌(+1，含地形牌+2)", "累计#2#点" },
            },
            umax_awake_done_akebono = {
                name = "已觉醒 · 决胜服形态",
                text = { "计分≥3张牌含地形时额外永久{C:chips}+15{}筹", "手牌含石头或泥地时下回合手牌上限+1" },
            },
            umax_awake_prog_tarumae = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分泥地牌(+2)或打出顺子/同花(+1)", "累计#2#点" },
            },
            umax_awake_done_tarumae = {
                name = "已觉醒 · 决胜服形态",
                text = { "击败Boss赠1张{C:umax_track}赛道牌{}并{C:money}+$2{}", "每张计分泥地牌额外给予{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_taiki = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "同手计分混合地形(+2)或计分任意增强牌", "/打出顺子(+1)，累计#2#点" },
            },
            umax_awake_done_taiki = {
                name = "已觉醒 · 决胜服形态",
                text = { "混搭草/泥时首张计分牌重触发1次", "计分任意增强牌额外{X:mult,C:white}X1.08{}(混搭{X:mult,C:white}X1.15{})" },
            },
            umax_awake_prog_biko = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "触发蔓延/绽放(+2)或打出顺子/同花(+1)", "累计#2#点" },
            },
            umax_awake_done_biko = {
                name = "已觉醒 · 决胜服形态",
                text = { "打出顺子时全场计分牌永久{C:chips}+8{}筹码", "草/樱计分牌额外永久{C:chips}+8{}筹码" },
            },
            umax_awake_prog_biwa = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "手牌人头与数字张数相等(+2)", "或同手兼计分人头与数字牌(+1)，累计#2#点" },
            },
            umax_awake_done_biwa = {
                name = "已觉醒 · 决胜服形态",
                text = { "均衡判定放宽至相差≤1张即生效！", "满足均衡时本手额外给予{X:mult,C:white}X1.30{}倍率" },
            },
            umax_awake_prog_sweep = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用塔罗/消耗牌或摧毁卡牌(+2)", "或计分人头牌(+1)，累计#2#点" },
            },
            umax_awake_done_sweep = {
                name = "已觉醒 · 决胜服形态",
                text = { "每使用1张消耗牌永久{C:mult}+3{}倍率(限+45)", "胜Boss赠1张{C:tarot}塔罗牌{}且主计分{X:mult,C:white}X1.22{}" },
            },
            umax_awake_prog_fine = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分或留手{C:attention}Q/K{}(+1，同手含Q与K+2)", "累计#2#点" },
            },
            umax_awake_done_fine = {
                name = "已觉醒 · 决胜服形态",
                text = { "离店增幅门槛放宽至<$15！", "留手每张Q/K额外{X:mult,C:white}X1.10{}并回合末{C:money}+$1{}" },
            },
            umax_awake_prog_sirius = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "恰好打出3张牌(+2)或单手仅计分3张(+1)", "累计#2#点" },
            },
            umax_awake_done_sirius = {
                name = "已觉醒 · 决胜服形态",
                text = { "3张牌计分时额外{X:mult,C:white}X1.28{}倍率", "且左二牌额外永久获得{C:chips}+10{}筹码" },
            },
            umax_awake_prog_ramonu = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分{C:attention}Q{}或玻璃牌碎裂(+1，≥2张Q+2)", "累计#2#点" },
            },
            umax_awake_done_ramonu = {
                name = "已觉醒 · 决胜服形态",
                text = { "所有计分{C:attention}Q{}重触发1次！", "玻璃碎裂化作的红桃Q自带{C:chips}+20{}永久筹" },
            },
            umax_awake_prog_katsuragi = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "首手击败盲注(+2)或首手零弃牌", "打出≥4张牌(+1)，累计#2#点" },
            },
            umax_awake_done_katsuragi = {
                name = "已觉醒 · 决胜服形态",
                text = { "首手即使本回合弃过牌也不再减半！", "首手出牌额外给予{X:mult,C:white}X1.25{}倍率" },
            },
            umax_awake_prog_ikuno = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "非首手且非末手赢下盲注(+2)", "或≥2手赢下盲注(+1)，累计#2#点" },
            },
            umax_awake_done_ikuno = {
                name = "已觉醒 · 决胜服形态",
                text = { "中段过关额外永久{C:chips}+20{}筹并{C:money}+$2{}", "(稳健续航永不缺席)" },
            },
            umax_awake_prog_ryan = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "未过关且计分≥4张牌(+2)或单手计分", "≥4张牌(+1)，累计#2#点" },
            },
            umax_awake_done_ryan = {
                name = "已觉醒 · 决胜服形态",
                text = { "每多打1手除临时加成外永久{C:mult}+2{}倍(限+30)", "本回合第2手起额外给予{X:mult,C:white}X1.20{}" },
            },
            umax_awake_prog_ayabe = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "连续两手打出相同张数(+2)", "或末手过关(+1)，累计#2#点" },
            },
            umax_awake_done_ayabe = {
                name = "已觉醒 · 决胜服形态",
                text = { "同张数判定放宽至相差≤1张即触发！", "满足条件时主计分{X:mult,C:white}X1.20{}(末手{X:mult,C:white}X1.42{})" },
            },
            umax_awake_prog_kitasan = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "触发第3拍祭典高潮(出牌或弃牌)", "累计#2#次" },
            },
            umax_awake_done_kitasan = {
                name = "已觉醒 · 决胜服形态",
                text = { "第3拍出牌获{C:money}+$3{}且首牌永久{C:chips}+15{}筹", "第3拍弃牌使下1手额外{X:mult,C:white}X1.28{}倍率" },
            },
            umax_awake_prog_shakur = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手≥3张计分牌且相邻花色均不同", "累计#2#回合" },
            },
            umax_awake_done_shakur = {
                name = "已觉醒 · 决胜服形态",
                text = { "每次花色交替额外{C:chips}+15{}筹码", "5张全错开(4次交替)主计分{X:mult,C:white}X1.35{}" },
            },
            umax_awake_prog_palmer = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "打出纯红花色手牌(+2)或计分≥4张", "红桃/方片(+1)，累计#2#点" },
            },
            umax_awake_done_palmer = {
                name = "已觉醒 · 决胜服形态",
                text = { "纯单色同花额外转化2张杂色牌为该花色", "计分纯红桃/方片手牌额外{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_cheval = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "弃红桃/方片后同回合计分黑桃(+2)", "或单手计分≥3黑桃(+1)，累计#2#点" },
            },
            umax_awake_done_cheval = {
                name = "已觉醒 · 决胜服形态",
                text = { "弃红后计分黑桃永久获得{C:chips}+8{}筹码", "每张计分黑桃额外给予{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_bright = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "仅打1~2张牌(+2)或出牌后留手≥4张(+1)", "累计#2#点" },
            },
            umax_awake_done_bright = {
                name = "已觉醒 · 决胜服形态",
                text = { "1~2张出牌时手牌所有留手牌{C:chips}+12{}筹", "且主计分额外给予{X:mult,C:white}X1.25{}倍率" },
            },
            umax_awake_prog_ardan = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分红桃玻璃牌(+2)或单手计分≥3张", "{C:hearts}红桃{}(+1)，累计#2#点" },
            },
            umax_awake_done_ardan = {
                name = "已觉醒 · 决胜服形态",
                text = { "红桃玻璃碎裂有{C:green}1/2{}几率免碎！", "计分红桃玻璃牌额外给予{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_dream = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "打出隐藏牌型(+2)或以同花/顺子/两对", "过关(+1)，累计#2#点" },
            },
            umax_awake_done_dream = {
                name = "已觉醒 · 决胜服形态",
                text = { "4张成花/顺门槛放宽至牌组≤48张！", "首张计分牌重触发1次且{X:mult,C:white}X1.22{}" },
            },
            umax_awake_prog_jordan = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "商店刷新(+2)或回合末持有≥$15(+1)", "累计#2#点" },
            },
            umax_awake_done_jordan = {
                name = "已觉醒 · 决胜服形态",
                text = { "本底注每次商店刷新额外{X:mult,C:white}+X0.06{}", "(上限X1.36)，且每次刷新再永久{C:chips}+10{}筹" },
            },
            umax_awake_prog_yukino = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携≥2张普通小丑过关(+2)或携≥1张", "普通小丑过关(+1)，累计#2#点" },
            },
            umax_awake_done_yukino = {
                name = "已觉醒 · 决胜服形态",
                text = { "每张{C:common}普通{}小丑给予{X:mult,C:white}+X0.08{}(上限X1.40)", "全员普通或胜Boss回合末额外{C:money}+$2{}" },
            },
            umax_awake_prog_yaeno = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携带八重无敌打出≥4张计分牌", "累计#2#回合" },
            },
            umax_awake_done_yaeno = {
                name = "已觉醒 · 决胜服形态",
                text = { "无视槽位限制：同时获得边缘与中间加成", "(额外{C:chips}+40{}筹、{C:mult}+8{}倍与{X:mult,C:white}X1.18{})" },
            },
            umax_awake_prog_crown = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "卖出赛马娘(+2)或回合末持有≥$18(+1)", "累计#2#点" },
            },
            umax_awake_done_crown = {
                name = "已觉醒 · 决胜服形态",
                text = { "卖马娘改为{C:attention}全额{}售价转永久倍率！", "且主计分额外{X:mult,C:white}X1.22{}，胜Boss{C:money}+$2{}" },
            },
            umax_awake_prog_kriss = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携≥2名高前三率马娘过关(+2)", "或队友被削弱时过关(+2)，累计#2#点" },
            },
            umax_awake_done_kriss = {
                name = "已觉醒 · 决胜服形态",
                text = { "门槛放宽至前三率≥65%即计入加成！", "Boss战视作存在削弱队友自动重触发1次" },
            },
            umax_awake_prog_duramente = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携带大鸣大放击败Boss盲注", "累计#2#次" },
            },
            umax_awake_done_duramente = {
                name = "已觉醒 · 决胜服形态",
                text = { "左右马娘筹/倍上限翻倍(倍+24/筹+80)！", "击败Boss后下1手额外获得{X:mult,C:white}X1.28{}" },
            },
            umax_awake_prog_marvelous = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单回合概率成功或触发零成功赏金", "累计#2#回合" },
            },
            umax_awake_done_marvelous = {
                name = "已觉醒 · 决胜服形态",
                text = { "零成功赏金同时给予一半成长({C:chips}+5{}/{C:mult}+1{})", "单回合有概率成功时主计分{X:mult,C:white}X1.15{}" },
            },
            umax_awake_prog_messiah = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "击败Boss盲注(+1)或带削弱牌过关(+1)", "累计#2#点" },
            },
            umax_awake_done_messiah = {
                name = "已觉醒 · 决胜服形态",
                text = { "Boss战视作额外+2张削弱牌并{X:mult,C:white}X1.30{}", "击败Boss盲注额外获{C:money}+$2{}" },
            },
            umax_awake_prog_ksmiracle = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "在末手出牌(+2)或剩≤1手惊险过关(+1)", "累计#2#点" },
            },
            umax_awake_done_ksmiracle = {
                name = "已觉醒 · 决胜服形态",
                text = { "进入Boss盲注自动净化全场小丑削弱", "主计分{X:mult,C:white}X1.20{}(末手升至{X:mult,C:white}X1.40{})" },
            },
            umax_awake_prog_chrono = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "触发概率失败蓄能(+2)或单回合发生", "概率判定/胜Boss(+1)，累计#2#点" },
            },
            umax_awake_done_chrono = {
                name = "已觉醒 · 决胜服形态",
                text = { "每次概率失败改为蓄能+2次(双倍)！", "消耗蓄能时该牌永久{C:chips}+12{}筹，无蓄能{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_brian = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "承受+50%血量击败Boss盲注", "累计#2#次" },
            },
            umax_awake_done_brian = {
                name = "已觉醒 · 决胜服形态",
                text = { "盲注增血副作用减半(+50%→{C:attention}+25%{})！", "Boss战期间本卡额外给予{X:mult,C:white}X1.22{}倍率" },
            },
            umax_awake_prog_calstone = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分含≥3张连续点数牌", "累计#2#回合" },
            },
            umax_awake_done_calstone = {
                name = "已觉醒 · 决胜服形态",
                text = { "连续点数链每张计分牌额外{C:chips}+12{}筹", "打出顺子时主计分给予{X:mult,C:white}X1.32{}倍率" },
            },
            umax_awake_prog_durandal = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分含≤6点牌且含A或2(+2)", "或计分≥2张≤6点牌(+1)，累计#2#点" },
            },
            umax_awake_done_durandal = {
                name = "已觉醒 · 决胜服形态",
                text = { "≤6点计分牌永久获得{C:chips}+8{}筹并{X:mult,C:white}X1.08{}", "同时含A与2时首张计分牌重触发1次" },
            },
            umax_awake_prog_gimlet = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "打出顺子或葫芦(+2)或两对/三条(+1)", "累计#2#点" },
            },
            umax_awake_done_gimlet = {
                name = "已觉醒 · 决胜服形态",
                text = { "不再摧毁带增强的牌！吸收倍率翻倍", "(上限+20)，且主计分额外{X:mult,C:white}X1.22{}" },
            },
            umax_awake_prog_tapdance = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "打出顺子/跳格顺子(+2)或含≥3连续点数(+1)", "累计#2#点" },
            },
            umax_awake_done_tapdance = {
                name = "已觉醒 · 决胜服形态",
                text = { "顺子每跳过1格额外{C:chips}+20{}筹码", "打出顺子时首张计分牌重触发1次" },
            },
            umax_awake_prog_noreason = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手点数极差≥8或极差为0(纯同点)", "累计#2#回合" },
            },
            umax_awake_done_noreason = {
                name = "已觉醒 · 决胜服形态",
                text = { "极差≥8时乘区额外{X:mult,C:white}+X0.30{}", "极差为0时永久筹翻倍且主计分{C:mult}+8{}倍" },
            },
            umax_awake_prog_lovesonly = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "打出顺子/葫芦/隐藏牌型(+2)或同花(+1)", "累计#2#点" },
            },
            umax_awake_done_lovesonly = {
                name = "已觉醒 · 决胜服形态",
                text = { "连段时每张计分牌永久获得{C:chips}+6{}筹码", "同回合连段≥2次本手额外{X:mult,C:white}X1.25{}" },
            },
            umax_awake_prog_cesario = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用星球/塔罗/消耗牌(+2)或打≥2级牌型(+1)", "累计#2#点" },
            },
            umax_awake_done_cesario = {
                name = "已觉醒 · 决胜服形态",
                text = { "每用1张消耗牌同时永久{C:mult}+2{}倍(限+36)", "同商店用过不同类别消耗牌额外{C:money}+$2{}" },
            },
            umax_awake_prog_pandora = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用消耗牌后过关(+2)或持消耗牌过关(+1)", "累计#2#点" },
            },
            umax_awake_done_pandora = {
                name = "已觉醒 · 决胜服形态",
                text = { "末张计分牌额外永久{C:chips}+10{}筹(双倍)", "击败Boss盲注必额外赠1张随机消耗牌" },
            },
            umax_awake_prog_espoir = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用消耗牌(+2)或满消耗品栏过关(+1)", "累计#2#点" },
            },
            umax_awake_done_espoir = {
                name = "已觉醒 · 决胜服形态",
                text = { "消耗品槽位再+1！击败Boss赠1张{C:umax_track}赛道牌{}", "本关用过消耗牌时主计分额外{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_furioso = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "留手触发增强/蜡封(+2)或出牌后留手", "≥5张牌(+1)，累计#2#点" },
            },
            umax_awake_done_furioso = {
                name = "已觉醒 · 决胜服形态",
                text = { "留手触发的增强/蜡封牌永久{C:chips}+8{}筹", "留手≥4张牌时主计分额外{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_winvar = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用消耗牌(+2)或持有负片/珍珠过关(+2)", "或持消耗牌(+1)，累计#2#点" },
            },
            umax_awake_done_winvar = {
                name = "已觉醒 · 决胜服形态",
                text = { "每持1张任意消耗牌额外{X:mult,C:white}+X0.08{}(限X1.32)", "击败Boss盲注赠1张{C:tarot}塔罗牌{}" },
            },
            umax_awake_prog_zephyr = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "天象激活时过关(+2)或打出同花/顺子(+1)", "累计#2#点" },
            },
            umax_awake_done_zephyr = {
                name = "已觉醒 · 决胜服形态",
                text = { "天象激活时每张计分牌额外{C:chips}+12{}筹", "切换/叠加天象或打顺/花给予{X:mult,C:white}X1.25{}" },
            },
            umax_awake_prog_chitose = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分樱花/草地牌(+2)或计分≥3张红花色(+1)", "累计#2#点" },
            },
            umax_awake_done_chitose = {
                name = "已觉醒 · 决胜服形态",
                text = { "有樱花计分时多铺1张手牌白板为草地", "计分樱花牌永久{C:mult}+4{}倍并给予{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_blast = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分泥地/青苔牌(+2)或计分≥3张黑花色(+1)", "累计#2#点" },
            },
            umax_awake_done_blast = {
                name = "已觉醒 · 决胜服形态",
                text = { "降雨/台风/太阳雨下泥苔牌永久{C:chips}+12{}筹", "计分泥地/青苔牌额外给予{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_believe = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "首手打出≥3连续点数(+2)或任意手", "≥3连续点数(+1)，累计#2#点" },
            },
            umax_awake_done_believe = {
                name = "已觉醒 · 决胜服形态",
                text = { "首手连续点数额外赏金{C:money}+$3{}", "连续点数链每张计分牌给予{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_genuine = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "玻璃牌未碎裂(+2)或单手计分≥3张", "{C:hearts}红桃{}(+1)，累计#2#点" },
            },
            umax_awake_done_genuine = {
                name = "已觉醒 · 决胜服形态",
                text = { "玻璃未碎裂永久倍率翻倍！且玻璃有{C:green}1/2{}免碎", "计分红桃额外给予{X:mult,C:white}X1.08{}" },
            },
            umax_awake_prog_daringheart = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分牌红黑花色数量相等", "累计#2#回合" },
            },
            umax_awake_done_daringheart = {
                name = "已觉醒 · 决胜服形态",
                text = { "2红2黑升级为额外{X:mult,C:white}X1.32{}倍率", "且本手首红与首黑牌各永久{C:chips}+10{}筹" },
            },
            umax_awake_prog_meek = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分/留手带蜡封牌(+2)或首手打出", "≥4张牌(+1)，累计#2#点" },
            },
            umax_awake_done_meek = {
                name = "已觉醒 · 决胜服形态",
                text = { "击败Boss为1张无封手牌贴1★随机因子", "带蜡封计分牌永久{C:chips}+10{}筹并{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_glasse = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "摧毁/繁育消耗卡牌(+2)或以对子/两对", "/三条/葫芦过关(+1)，累计#2#点" },
            },
            umax_awake_done_glasse = {
                name = "已觉醒 · 决胜服形态",
                text = { "每摧毁或繁育1张牌额外永久{X:mult,C:white}+X0.05{}", "(上限X1.40)，过关永久{C:chips}+10{}筹" },
            },
            umax_awake_prog_cocon = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分因子蜡封牌(+2)或携苦涩糖霜/打同花", "过关(+1)，累计#2#点" },
            },
            umax_awake_done_cocon = {
                name = "已觉醒 · 决胜服形态",
                text = { "因子蜡封每1★额外给予{X:mult,C:white}X1.06{}倍率", "与苦涩糖霜同场时再加{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_rigantona = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "以高牌/对子出牌且留手≥4张(+2)", "或留手≥4张出牌(+1)，累计#2#点" },
            },
            umax_awake_done_rigantona = {
                name = "已觉醒 · 决胜服形态",
                text = { "高牌/对子/两对时每留手1张牌{C:chips}+10{}筹", "留手≥5张时主计分额外{X:mult,C:white}X1.25{}" },
            },
            umax_awake_prog_sonon = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "本回合弃牌蓄力后打出计分牌", "累计#2#回合" },
            },
            umax_awake_done_sonon = {
                name = "已觉醒 · 决胜服形态",
                text = { "出牌消耗蓄力后保留一半层数至下手！", "蓄力≥2层时首张计分牌重触发1次且{X:mult,C:white}X1.24{}" },
            },
            umax_awake_prog_sugarlights = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用场地/训练/星球牌(+2)或任意消耗牌", "/胜Boss(+1)，累计#2#点" },
            },
            umax_awake_done_sugarlights = {
                name = "已觉醒 · 决胜服形态",
                text = { "触发首用增幅时额外获{C:money}+$2{}并{X:mult,C:white}X1.22{}", "击败Boss免费赠1张{C:umax_training}训练牌{}" },
            },
            umax_awake_prog_saintlite = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用训练/星球/塔罗(+2)或以≥4张计分牌", "过关(+1)，累计#2#点" },
            },
            umax_awake_done_saintlite = {
                name = "已觉醒 · 决胜服形态",
                text = { "每用1张消耗牌同时永久{C:mult}+2{}倍(限+36)", "携带满关数增速翻倍且主计分{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_speedsymboli = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "首手打出≥4张牌(+1，首手直接过关+2)", "累计#2#点" },
            },
            umax_awake_done_speedsymboli = {
                name = "已觉醒 · 决胜服形态",
                text = { "首手≥4张牌时首张计分牌重触发1次", "且首手{X:mult,C:white}X1.25{}，零概率过关再{C:money}+$2{}" },
            },
            umax_awake_prog_northflight = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "晴天/烈日/太阳雨下过关(+2)或计分草/樱", "/打同花(+1)，累计#2#点" },
            },
            umax_awake_done_northflight = {
                name = "已觉醒 · 决胜服形态",
                text = { "晴天系天象下{C:attention}全部{}计分草/樱重触发！", "计分草/樱额外给予{X:mult,C:white}X1.10{}倍率" },
            },
            umax_awake_prog_ruby = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分红桃/方片人头牌(+2)或≥3张纯单花色(+1)", "累计#2#点" },
            },
            umax_awake_done_ruby = {
                name = "已觉醒 · 决胜服形态",
                text = { "纯单花色赏金额外{C:money}+$2{}！", "计分红桃/方片人头牌额外给予{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_royce = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "3~5张计分牌首尾同点数或同花色", "累计#2#回合" },
            },
            umax_awake_done_royce = {
                name = "已觉醒 · 决胜服形态",
                text = { "满足首尾同点/同花时首尾牌各重触发1次！", "兼同点数与花色时首尾永久{C:chips}+12{}筹" },
            },
            umax_awake_prog_bubblegum = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分/留手因子蜡封(+2)或手牌≥5张过关(+1)", "累计#2#点" },
            },
            umax_awake_done_bubblegum = {
                name = "已觉醒 · 决胜服形态",
                text = { "白因子留手筹码改为{C:attention}100%{}转倍率！", "胜Boss升1张1★因子至2★，因子牌{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_kiseki = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "雨/台风/太阳雨下过关(+2)或打泥苔/顺子(+1)", "累计#2#点" },
            },
            umax_awake_done_kiseki = {
                name = "已觉醒 · 决胜服形态",
                text = { "雨系叠加倍率在本底注内保留一半至下关！", "计分泥/苔额外{C:chips}+15{}筹，主计分{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_marche = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分泥地牌(+2)或末手/Boss关击败盲注(+1)", "累计#2#点" },
            },
            umax_awake_done_marche = {
                name = "已觉醒 · 决胜服形态",
                text = { "Boss或末手时首张计分泥地牌重触发1次", "并额外{C:money}+$1{}，计分泥地牌{X:mult,C:white}X1.12{}" },
            },
            umax_awake_prog_logotype = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "打出顺子(+2)或单手含≥4张连续点数(+1)", "累计#2#点" },
            },
            umax_awake_done_logotype = {
                name = "已觉醒 · 决胜服形态",
                text = { "改为{C:attention}每次{}顺子都直接升级顺子+1级！", "顺子最大/最小牌写入翻倍且{X:mult,C:white}X1.25{}" },
            },
            umax_awake_prog_rosekingdom = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分红桃蜡封/玻璃(+2)或单手≥3红桃(+1)", "累计#2#点" },
            },
            umax_awake_done_rosekingdom = {
                name = "已觉醒 · 决胜服形态",
                text = { "红桃玻璃免碎几率升至{C:green}2/3{}！", "计分红桃蜡封/玻璃永久{C:mult}+4{}倍并{X:mult,C:white}X1.10{}" },
            },
            umax_awake_prog_rulership = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分因子蜡封(+2)或击败Boss盲注(+2)", "累计#2#点" },
            },
            umax_awake_done_rulership = {
                name = "已觉醒 · 决胜服形态",
                text = { "胜Boss也可将1张2★因子升至{C:attention}3★{}！", "所有计分因子蜡封牌额外给予{X:mult,C:white}X1.12{}" },
            },
            umax_awake_prog_phala = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "留手含草/樱(+2)或出牌留手≥4张(+1)", "累计#2#点" },
            },
            umax_awake_done_phala = {
                name = "已觉醒 · 决胜服形态",
                text = { "每关首手必自动铺1张手牌白板为草地", "留手草/樱牌各额外{C:chips}+15{}筹，主计分{X:mult,C:white}X1.18{}" },
            },
            umax_awake_prog_marilyn = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "用过消耗牌且留手人头(+2)或单手计分", "≥2张人头牌(+1)，累计#2#点" },
            },
            umax_awake_done_marilyn = {
                name = "已觉醒 · 决胜服形态",
                text = { "未用消耗牌时留手人头也给予{X:mult,C:white}X1.10{}", "用过消耗牌时留手人头额外{C:chips}+20{}筹" },
            },
            umax_awake_prog_venus = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携带维纳斯帕克击败Boss盲注", "累计#2#次" },
            },
            umax_awake_done_venus = {
                name = "已觉醒 · 决胜服形态",
                text = { "进入Boss生成的消耗牌自带{C:dark_edition}负片{}！", "Boss战额外{X:mult,C:white}X1.30{}且胜Boss{C:money}+$3{}" },
            },
            umax_awake_prog_godolphin = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "触发留手增强/蜡封(+2)或出牌后留手", "≥5张牌(+1)，累计#2#点" },
            },
            umax_awake_done_godolphin = {
                name = "已觉醒 · 决胜服形态",
                text = { "留手加成每关保留25%永久留存(限+120筹)", "每关末为1张手牌贴1★蓝/白因子并{X:mult,C:white}X1.12{}" },
            },
            umax_awake_prog_byerley = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "携≥3名赛马娘过关(+2)或携已觉醒马娘", "过关(+2)，累计#2#点" },
            },
            umax_awake_done_byerley = {
                name = "已觉醒 · 决胜服形态",
                text = { "已觉醒马娘按双倍计入({X:mult,C:white}+X0.10{}/名限X1.5)", "胜Boss令最左未觉醒马娘进度直接+1！" },
            },
            umax_awake_prog_samson = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分青苔/石头牌(+2)或打葫芦/四条(+1)", "累计#2#点" },
            },
            umax_awake_done_samson = {
                name = "已觉醒 · 决胜服形态",
                text = { "青苔复制比例升至50%(上限80筹)！", "计分青苔/石头牌额外{C:chips}+15{}筹与{X:mult,C:white}X1.12{}" },
            },
            umax_awake_prog_gran = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "混搭地形/太阳雨出牌(+2)或打同花/顺子(+1)", "累计#2#点" },
            },
            umax_awake_done_gran = {
                name = "已觉醒 · 决胜服形态",
                text = { "太阳雨或混搭地形时前2张计分牌重触发！", "且主计分额外给予{X:mult,C:white}X1.18{}倍率" },
            },
            umax_awake_prog_epiphaneia = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分/留手因子蜡封(+2)或击败Boss(+2)", "累计#2#点" },
            },
            umax_awake_done_epiphaneia = {
                name = "已觉醒 · 决胜服形态",
                text = { "所有{C:attention}1★{}因子蜡封同样享受额外重触发！", "且所有计分因子牌额外给予{X:mult,C:white}X1.12{}" },
            },
            umax_awake_prog_victoire = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分含≥3种花色(+1，4种花色+2)", "累计#2#点" },
            },
            umax_awake_done_victoire = {
                name = "已觉醒 · 决胜服形态",
                text = { "4花色改为{C:attention}全部{}计分牌永久{C:chips}+10{}筹", "3花色也使首张计分牌永久{C:chips}+10{}筹" },
            },
            umax_awake_prog_efforia = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单盲注打出≥2种不同牌型(+1，3种+2)", "累计#2#点" },
            },
            umax_awake_done_efforia = {
                name = "已觉醒 · 决胜服形态",
                text = { "第2种牌型起每张计分牌{C:chips}+15{}筹", "打出第3种不同牌型获{C:money}+$4{}并{X:mult,C:white}X1.22{}" },
            },
            umax_awake_prog_titleholder = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "首手打出5张牌(+1，首手直接过关+2)", "累计#2#点" },
            },
            umax_awake_done_titleholder = {
                name = "已觉醒 · 决胜服形态",
                text = { "首手5张牌即使弃过1次仍永久{X:mult,C:white}+X0.08{}", "且首手首张计分牌重触发1次并{X:mult,C:white}X1.22{}" },
            },
            umax_awake_prog_haiseiko = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "使用消耗牌/商店刷新(+2)或击败Boss(+2)", "累计#2#点" },
            },
            umax_awake_done_haiseiko = {
                name = "已觉醒 · 决胜服形态",
                text = { "叠乘门槛由3次降至{C:attention}2次{}消费/刷新！", "击败Boss额外{C:money}+$3{}且Boss战{X:mult,C:white}X1.24{}" },
            },
            umax_awake_prog_maurice = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "单手计分5张点数全不相同的牌(+2)", "或计分5张牌(+1)，累计#2#点" },
            },
            umax_awake_done_maurice = {
                name = "已觉醒 · 决胜服形态",
                text = { "5张不同点数时中间第3张牌也重触发1次！", "且首尾两张计分牌各永久{C:chips}+10{}筹码" },
            },
            umax_awake_prog_darley = {
                name = "觉醒进度 (#1#/#2#)",
                text = { "计分带因子蜡封牌(+2)或集齐≥2色因子(+2)", "累计#2#点" },
            },
            umax_awake_done_darley = {
                name = "已觉醒 · 决胜服形态",
                text = { "每关首张自动贴的因子直接升为{C:attention}2★{}！", "集齐≥3色因子时首张因子牌重触发并{X:mult,C:white}X1.08{}" },
            },

            -- V3 Spark Seals (1* / 2* / 3*) & Training Packs
            umax_blue_spark = {
                name = "蓝因子封 #1#",
                text = {
                    "计分永久{C:chips}+#2#{}筹码",
                    "{C:inactive}(1★+4 / 2★+8 / 3★+15)",
                },
            },
            umax_blue_spark_seal = {
                name = "蓝因子封 #1#",
                text = {
                    "计分永久{C:chips}+#2#{}筹码",
                    "{C:inactive}(1★+4 / 2★+8 / 3★+15)",
                },
            },
            umax_red_spark = {
                name = "红因子封 #1#",
                text = {
                    "计分{C:mult}#2#{}倍率；3★{C:green}#3#/#4#{}几率",
                    "将增强复制给右侧白板牌",
                    "{C:inactive}(1★+4 / 2★+4X1.15 / 3★+6X1.3)",
                },
            },
            umax_red_spark_seal = {
                name = "红因子封 #1#",
                text = {
                    "计分{C:mult}#2#{}倍率；3★{C:green}#3#/#4#{}几率",
                    "将增强复制给右侧白板牌",
                    "{C:inactive}(1★+4 / 2★+4X1.15 / 3★+6X1.3)",
                },
            },
            umax_green_spark = {
                name = "绿因子封 #1#",
                text = {
                    "计分{C:green}#2#/#3#{}几率令最左可复制",
                    "赛马娘额外触发{C:attention}1{}次",
                    "{C:inactive}(1★1/4 / 2★1/3 / 3★1/2)",
                },
            },
            umax_green_spark_seal = {
                name = "绿因子封 #1#",
                text = {
                    "计分{C:green}#2#/#3#{}几率令最左可复制",
                    "赛马娘额外触发{C:attention}1{}次",
                    "{C:inactive}(1★1/4 / 2★1/3 / 3★1/2)",
                },
            },
            umax_white_spark = {
                name = "白因子封 #1#",
                text = {
                    "留手{C:chips}+#2#{}筹；弃置/摧毁将增强",
                    "与版本传给手牌另1张牌",
                    "{C:inactive}(2★+传半筹 / 3★摧毁升星)",
                },
            },
            umax_white_spark_seal = {
                name = "白因子封 #1#",
                text = {
                    "留手{C:chips}+#2#{}筹；弃置/摧毁将增强",
                    "与版本传给手牌另1张牌",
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

            -- Top-3 Rate Live Hints, Roster Tooltips & Keyword Explanations
            umax_top3_info = {
                name = "史实战绩 · 前三率 #1#",
                text = {
                    "{C:attention}#2#{}冠 {C:attention}#3#{}亚 {C:attention}#4#{}季 / 共{C:attention}#5#{}战",
                    "{C:inactive}#6#{}",
                },
            },
            umax_top3_info_renamed = {
                name = "史实战绩 · 前三率 #1#",
                text = {
                    "(#6#) {C:attention}#2#{}冠 {C:attention}#3#{}亚 {C:attention}#4#{}季 / {C:attention}#5#{}战",
                    "{C:inactive}#7#{}",
                },
            },
            umax_top3_info_none = {
                name = "史实战绩 · 无记录",
                text = {
                    "无史实赛绩记录",
                    "{C:inactive}#1#{}",
                },
            },
            umax_top3_roster_empty = {
                name = "#1#",
                text = { "{C:inactive}当前场上暂无赛马娘{}" },
            },
            umax_top3_roster_1 = {
                name = "#1#",
                text = {
                    "{C:green}#2#(#3#){}：#4#",
                    "{C:inactive}#5#(#6#)：#7#{}",
                },
            },
            umax_top3_roster_2 = {
                name = "#1#",
                text = {
                    "{C:green}#2#(#3#){}：#4#",
                    "  #5#",
                    "{C:inactive}#6#(#7#)：#8#{}",
                },
            },
            umax_top3_orfevre = {
                name = "场上前三率分档",
                text = {
                    "{X:mult,C:white}100%{} (+X1.3)：#2# {C:inactive}(#1#){}",
                    "{C:mult}50~99%{} (+6倍)：#4# {C:inactive}(#3#){}",
                    "{C:chips}<50%{} (+25筹)：#6# {C:inactive}(#5#){}",
                },
            },
            umax_top3_duramente = {
                name = "当前读取目标",
                text = {
                    "最左：#1# ({C:attention}#2#{}冠 → {C:mult}+#3#{}倍)",
                    "最右：#4# ({C:attention}#5#{}战 → {C:chips}+#6#{}筹)",
                },
            },
            uma_race_stats = {
                name = "史实战绩",
                text = { "1着:{C:attention}#1#{} 2着:{C:attention}#2#{} 3着:{C:attention}#3#{} / 共{C:attention}#4#{}战" },
            },
            uma_race_stats_renamed = {
                name = "史实战绩 (#5#)",
                text = { "1着:{C:attention}#1#{} 2着:{C:attention}#2#{} 3着:{C:attention}#3#{} / 共{C:attention}#4#{}战" },
            },
            uma_race_stats_no_record = {
                name = "史实战绩",
                text = { "无史实赛绩记录" },
            },
            uma_scare = {
                name = "{X:uma_feno,C:white}威慑{}",
                text = { "仅持续{C:attention}1手{}的削弱效果" },
            },
            uma_wealth = {
                name = "{C:uma_wealth}财富贴纸{}",
                text = {
                    "计分或留手时获{C:money}$#1#{}",
                    "{C:inactive}(若未续期，下回合末消失)",
                },
            },
            uma_X_in_52 = {
                name = "{C:green}X/52{}几率",
                text = {
                    "{C:green}X{}为牌组中{C:attention}J/Q/K{}总数",
                    "{C:inactive}(当前：{C:green}#1#/#2#{C:inactive})",
                },
            },
            uma_turf_related = {
                name = "赛道增强牌",
                text = {
                    "含以下随机一种地形增强：",
                    "{C:uma_turf}草地{}、泥地、青苔、{C:uma_blossom}樱花{}",
                },
            },
            p_uma_turf_normal = {
                name = "赛道牌包",
                text = {
                    "从最多{C:attention}#2#{}张{C:uma_turf}赛道{}游戏牌中",
                    "选{C:attention}#1#{}张加入牌组",
                },
            },
            p_uma_turf_jumbo = {
                name = "大型赛道牌包",
                text = {
                    "从最多{C:attention}#2#{}张{C:uma_turf}赛道{}游戏牌中",
                    "选{C:attention}#1#{}张加入牌组",
                },
            },
            p_uma_turf_mega = {
                name = "超级赛道牌包",
                text = {
                    "从最多{C:attention}#2#{}张{C:uma_turf}赛道{}游戏牌中",
                    "选{C:attention}#1#{}张加入牌组",
                },
            },
        },

        Enhanced = {
            m_uma_turf = {
                name = "草地牌",
                text = {
                    "{X:chips,C:white}X#1#{}筹码；同手计分时向1张",
                    "白板牌{C:uma_turf}蔓延{}草地 {C:inactive}(每手限1次)",
                },
            },
            m_uma_blossom = {
                name = "樱花牌",
                text = {
                    "{X:chips,C:white}X#1#{}筹码；同手计分时向1张",
                    "白板牌{C:uma_turf}蔓延{}草地 {C:inactive}(每手限1次)",
                },
            },
            m_uma_mossy = {
                name = "青苔牌",
                text = {
                    "{C:chips}+#1#{}筹码",
                    "无点数且无花色",
                },
            },
            m_uma_dirt = {
                name = "泥地牌",
                text = {
                    "总是计分；本手每计分1张",
                    "{C:uma_dirt}泥地牌{}均递增{C:mult}+倍率{}",
                },
            },
        },

        uma_ccs = {
            c_uma_pearl = {
                name = "珍珠",
                text = { "留在消耗品栏时{C:mult}+#1#{}倍率" },
            },
            c_uma_golden_pearl = {
                name = "黄金珍珠",
                text = { "留在消耗品栏时{X:mult,C:white}X#1#{}倍率" },
            },
            c_uma_posterity = {
                name = "后代传承",
                text = {
                    "合并{C:attention}2{}张手牌，叠加其点数",
                    "与所有{C:attention}修饰{} {C:inactive}(A算作1点)",
                },
            },
            c_uma_pedigree = {
                name = "血统分化",
                text = {
                    "将{C:attention}1{}张手牌拆为{C:attention}2{}张，",
                    "拆分点数并分配{C:attention}修饰{} {C:inactive}(A算作14点)",
                },
            },
            c_uma_ssr_ticket = {
                name = "SSR 兑换券",
                text = {
                    "任选{C:attention}1{}张{C:uma_rainbow}赛马娘{}小丑生成",
                    "{C:inactive}(需有空位)",
                },
            },
            c_uma_mambo_boots = {
                name = "诗歌剧的靴子",
                text = { "归还{C:uma_col_mambo2}待兼诗歌剧{}，永久{C:chips}+#1#{}筹" },
            },
            c_uma_mambo_hat = {
                name = "诗歌剧的帽子",
                text = { "归还{C:uma_col_mambo2}待兼诗歌剧{}，永久{C:mult}+#1#{}倍" },
            },
            c_uma_mambo_plushie = {
                name = "诗歌剧的玩偶",
                text = { "归还{C:uma_col_mambo2}待兼诗歌剧{}，永久{X:mult,C:white}X#1#{}倍" },
            },
        },

        Back = {
            b_umax_tracen_season = {
                name = "马娘育成牌组",
                text = {
                    "{C:red}-1{}小丑槽；开局{C:umax_awake}3选1{}与{C:umax_train}速训{}",
                    "特训永久涨属性，底注2起推进觉醒",
                    "觉醒门槛≥5时{C:attention}-1{}",
                    "觉醒1/2人：{C:attention}+1耗/+1小丑槽{}",
                    "觉醒3人：已觉醒者{X:mult,C:white}X1.10{}(上限3)",
                },
            },
            b_umax_dual_track = {
                name = "双赛道·气象牌组",
                text = {
                    "开局转化{C:umax_track}2草/2泥{}，赠{C:umax_track}气象仪{}",
                    "与1张随机{C:umax_sun}晴天{}/{C:umax_rain}暴雨{}",
                    "每底注随机刮晴/雨，逆天仅{C:red}-5{}筹",
                    "{C:umax_gold}太阳雨{}免阻力且同手草+泥{X:mult,C:white}X1.5{}",
                },
            },
            b_umax_four_styles = {
                name = "作战赏金牌组",
                text = {
                    "{C:red}无利息{}；4张作战契约选1张",
                    "锁定为{C:attention}常驻战术令{}",
                    "商店同跑法马娘出现率{C:attention}X2{}",
                    "达成赏金升级战术令",
                    "每2次赏金令觉醒进度{C:attention}+1{}",
                },
            },
            b_umax_spark_bloodline = {
                name = "血脉因子牌组",
                text = {
                    "开局{C:money}+$5{}，4色{C:attention}1★{}因子({C:chips}+45{}筹)",
                    "赠{C:attention}后代传承{}与{C:attention}血统分化{}(出现率X2)",
                    "计分因子牌每★额外{C:chips}+1{}筹",
                    "摧毁/合拆继承筹码并令因子{C:attention}1★→3★{}",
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
                    "另1张白板手牌；底注2+令最左",
                    "未觉醒马娘进度{C:attention}+1{}(底注1获{C:money}$4{})",
                },
            },
        },

        umax_tactic = {
            c_umax_tactic_front = {
                name = "逃·大逃战术令",
                text = {
                    "{C:attention}锁定常驻{}并提升逃马权重：",
                    "首手零弃前{C:attention}#1#{}牌重触发且{X:mult,C:white}X#2#{}",
                    "后续手牌稳态{C:chips}+25{}筹{C:mult}+3{}倍",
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
                    "{C:attention}锁定常驻{}并提升差马权重：",
                    "每弃1牌下首手获{C:chips}+#1#{}筹与",
                    "{X:mult,C:white}+X#2#{}倍率(单手上限4张)",
                    "赏金：弃≥4张过关获{C:money}$#3#{}",
                    "(Boss{C:money}$#4#{}) {C:inactive}(成#5#次)",
                },
            },
            c_umax_tactic_end = {
                name = "追·绝杀战术令",
                text = {
                    "{C:attention}锁定常驻{}并提升追马权重：",
                    "末2手{X:mult,C:white}X#1#{}，末手{X:mult,C:white}X#2#{}",
                    "未过关最左留手牌+20筹",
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
                    "{C:umax_awake}已觉醒{}或{C:attention}前三率≥#1#%{}的马娘",
                    "计分时各自提供{X:mult,C:white}X#2#{}倍率",
                    "{C:inactive}(当前生效：{C:attention}#3#{C:inactive}张)",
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
            umax_weather_eff_heatwave = "草/樱+28筹X1.2；3手-1上限",
            umax_weather_eff_rain = "泥+4倍且免削弱；苔+28筹",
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
            umax_badge_top3_prefix = "前三率",
            umax_badge_top3_none = "无战绩",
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
            umax_cfg_pure_pool = "纯净马娘小丑池（仅刷新165位赛马娘）",
            umax_cfg_awake_voice = "觉醒官网原版CV语音（147位马娘）",
            umax_cfg_anim_ssr = "觉醒SSR风格：开=高清闪光动态 / 关=复古像素静态",
        },
    },
}
