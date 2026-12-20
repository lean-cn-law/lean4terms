import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3

open Lean4Terms.Agreements

-- 欢迎 · 所述服务为千问办公开放平台
def paragraph_58 : Clause :=
  clause 58 "@58" "c2757f0c4df2a5e8" [] (reason := "所述服务为千问办公开放平台")

-- 范围 · 双方对应的效果为两家钉钉发布适用技能套件连接器企业应用等全部功能
def paragraph_74 : Clause :=
  clause 74 "@74" "22b2644f11951302" [
    express .parties .effect .provider [.«两家钉钉发布适用技能套件连接器企业应用等全部功能»],
    express .user .duty .provider [.«使用前读全部尤其限免责»]]

-- 接受 · 点击确认或勾选同意或实际使用开放平台时，用户对应的效果为视为理解自愿接受全部
def paragraph_318 : Clause :=
  clause 318 "@318" "b07bac9beaa52160" [
    express .user .effect .provider [.«视为理解自愿接受全部»]
      { alternatives := [.«点击确认», .«勾选同意», .«实际使用开放平台»] },
    express .user .duty .provider [.«立即停用»] { alternatives := [.«有疑问», .«有异议»] }]

-- 优先 · 双方对应的效果为与主协议及通用规则构成完整协议
def paragraph_436 : Clause :=
  clause 436 "@436" "792b74e70aea944b" [
    express .parties .effect .provider [.«与主协议及通用规则构成完整协议»],
    express .parties .priority .provider [.«本协议优先于通用协议»]
      { required := [.«开放平台服务», .«与通用协议冲突»] }
      (takesPriority := ["开放平台引言"])]
    (needs := ["开放平台引言", "千问办公服务协议@AQWO"])

-- 定义 · 双方对应的效果为千问办公为智能办公助手
def paragraph_534 : Clause :=
  clause 534 "1.1" "feaa4fdc053f4b35" [
    express .parties .effect .provider [.«千问办公为智能办公助手»]]

-- 平台 · 双方对应的效果为分发模块含提交审核上架检索安装调用评价
def paragraph_562 : Clause :=
  clause 562 "1.2" "15b86e64b96939bb" [
    express .parties .effect .provider [.«分发模块含提交审核上架检索安装调用评价»],
    express .provider .possibility .user [.«向符合接入条件开发者开放接口供集成»]]

-- 能力 · 开发者可以提交发布的能力形态如下
def paragraph_728 : Clause :=
  clause 728 "1.3" "249cd362332de38e" [] (reason := "开发者可以提交发布的能力形态如下")

-- 技能 · 双方对应的效果为技能包通常含描述脚本配置提示附属资源
def paragraph_764 : Clause :=
  clause 764 "1.3(1)" "5f8546456eda4005" [
    express .parties .effect .provider [.«技能包通常含描述脚本配置提示附属资源»]] (sources := [728])

-- 套件 · 双方对应的效果为专家套件面向岗位通常含技能连接器与工作流
def paragraph_839 : Clause :=
  clause 839 "1.3(2)" "68f058076aa7a45f" [
    express .parties .effect .provider [.«专家套件面向岗位通常含技能连接器与工作流»]] (sources := [728])

-- 连接 · 双方对应的效果为连接器为符合MCP的查询读写鉴权等工具
def paragraph_895 : Clause :=
  clause 895 "1.3(3)" "0a508f3066270704" [
    express .parties .effect .provider [.«连接器为符合MCP的查询读写鉴权等工具»]] (sources := [728])

-- 应用 · 双方对应的效果为第三方企业应用由开发者发布供打开调用
def paragraph_986 : Clause :=
  clause 986 "1.3(4)" "f4bdc0ffcbb138d8" [
    express .parties .effect .provider [.«第三方企业应用由开发者发布供打开调用»]] (sources := [728])

-- 其他 · 双方适用顺序为其他能力依平台公示
def paragraph_1035 : Clause :=
  clause 1035 "1.3(5)" "af05ff3d599ffe7a" [
    express .parties .priority .provider [.«其他能力依平台公示»]
      (takesPriority := ["第1章第3项第5目"])] (sources := [728])
    (needs := ["第1章第3项第5目"])

-- 官方 · 平台自研运营或官方账号发布或标注或以官方账号品牌展示作者来源或明示官方时，双方对应的效果为视为官方能力
def paragraph_1063 : Clause :=
  clause 1063 "1.4" "f54f84bdcf0ad6a6" [
    express .parties .effect .provider [.«视为官方能力»]
      { alternatives := [.«平台自研运营», .«官方账号发布或标注», .«以官方账号品牌展示作者来源», .«明示官方»] },
    express .parties .effect .provider [.«平台享有知产或获充分授权»] { required := [.«官方能力»] }]

-- 精选 · 精选能力时，双方对应的效果为精选仍属用户上传能力
def paragraph_1189 : Clause :=
  clause 1189 "1.5" "d551d2268eabca3d" [
    express .parties .effect .provider [.«精选仍属用户上传能力»] { required := [.«精选能力»] },
    express .user .liability .provider [.«开发者作为提供方承担全部责任»] { required := [.«开发者», .«精选能力»] },
    express .provider .disclaimer .user [.«筛选标注推荐构成内容功能质量合法安全认可担保»] { required := [.«精选能力»] }]

-- 用户 · 用户上传能力时，双方对应的效果为自研或合法取得上传能力知产归开发者
def paragraph_1303 : Clause :=
  clause 1303 "1.6" "fcbfa83c74ed5bfb" [
    express .parties .effect .provider [.«自研或合法取得上传能力知产归开发者»] { required := [.«用户上传能力»] },
    express .provider .effect .user [.«仅技术存储分发运行支持»] { required := [.«用户上传能力»] }]

-- 开发 · 双方对应的效果为开发者为提交能力供他人用或获准经接口集成的账号主体
def paragraph_1384 : Clause :=
  clause 1384 "1.7" "a6c95e1da0a8b5a6" [
    express .parties .effect .provider [.«开发者为提交能力供他人用或获准经接口集成的账号主体»]]

-- 使用 · 双方对应的效果为使用者为检索安装调用评价的账号主体
def paragraph_1465 : Clause :=
  clause 1465 "1.8" "9e7c4988680845e4" [
    express .parties .effect .provider [.«使用者为检索安装调用评价的账号主体»]]

-- 用户 · 双方对应的效果为注册持有账号个人及组织含开发者与使用者
def paragraph_1499 : Clause :=
  clause 1499 "1.9" "9cd87c89b6eabe22" [
    express .parties .effect .provider [.«注册持有账号个人及组织含开发者与使用者»],
    express .parties .effect .provider [.«自然人身份注册使用为个人用户»],
    express .parties .effect .provider [.«组织名义账号及获授权成员视为企业用户»]]

-- 终端 · 双方对应的效果为包括实际用或受影响人员及集成后使用者
def paragraph_1619 : Clause :=
  clause 1619 "1.10" "00bdb30e661c7dae" [
    express .parties .effect .provider [.«包括实际用或受影响人员及集成后使用者»],
    express .parties .effect .provider [.«处理个人信息时为相应自然人»]]

-- 审核 · 平台有权合规与安全审查
def paragraph_1760 : Clause :=
  clause 1760 "1.11" "f1305d8d34a07a75" [
    express .provider .power .user [.«合规与安全审查»],
    express .provider .noDuty .user [.«合规与安全审查»],
    express .provider .disclaimer .user [.«发现全部缺陷风险保证»]]

-- 结果 · 双方对应的效果为调用基于输入生成的各类输出
def paragraph_1843 : Clause :=
  clause 1843 "1.12" "8701a4a2d24dadaf" [
    express .parties .effect .provider [.«调用基于输入生成的各类输出»]]

-- 规则 · 双方对应的效果为含审核安全接口条件数据限制商业处置等规则
def paragraph_1904 : Clause :=
  clause 1904 "1.13" "4cc44e87a0cef7d8" [
    express .parties .effect .provider [.«含审核安全接口条件数据限制商业处置等规则»],
    express .parties .priority .provider [.«接口条件范围限制依文档»] (takesPriority := ["第1章第13项"]),
    express .parties .effect .provider [.«规则与正文同等约束»] { required := [.«平台规则已公布»] },
    express .parties .priority .provider [.«以规则为准»]
      { required := [.«平台规则已公布», .«规则与正文不一致», .«规则公布较晚»] }
      (takesPriority := ["第1章第13项"]),
    express .parties .priority .provider [.«以正文为准»]
      { required := [.«平台规则已公布», .«规则与正文不一致», .«正文公布较晚»] }
      (takesPriority := ["第1章第13项"])]
    (needs := ["第1章第13项"])

-- 材料 · 双方对应的效果为提交更新配套文档代码提示配置图标示例数据日志测试等
def paragraph_2069 : Clause :=
  clause 2069 "1.14" "a65c5f0c7e14125b" [
    express .parties .effect .provider [.«提交更新配套文档代码提示配置图标示例数据日志测试等»]]

-- 输入 · 双方对应的效果为使用者主动提交或授权获取文本文件媒体指令凭据接口返回等
def paragraph_2169 : Clause :=
  clause 2169 "1.15" "bcc7acb4515c1ce4" [
    express .parties .effect .provider [.«使用者主动提交或授权获取文本文件媒体指令凭据接口返回等»]]

-- 账号 · 使用开放平台时，用户应持有注册的千问办公账号
def paragraph_2258 : Clause :=
  clause 2258 "2.1" "4578e8c4a67202e5" [
    express .user .duty .provider [.«持有注册的千问办公账号»] { required := [.«使用开放平台»] },
    express .parties .effect .provider [.«账号是身份资产操作追溯唯一标识»]]

-- 认证 · 用户应依服务协议注册使用确保信息真实准确合法有效保管账号凭证
def paragraph_2314 : Clause :=
  clause 2314 "2.2" "23c3f7f9a34ca90a" [
    express .user .duty .provider [.«依服务协议注册使用确保信息真实准确合法有效保管账号凭证»],
    express .user .duty .provider [.«依要求完成实名或主体认证或两者»]
      { required := [.«开发者»] }]
    (needs := ["主协议@AQWO"])

-- 保管 · 账号出借致损或账号共享致损或授权管理不当致损时，用户承担的责任为自担账号纠纷损失法律责任
def paragraph_2458 : Clause :=
  clause 2458 "2.3" "ac53e40c684c13b9" [
    express .user .liability .provider [.«自担账号纠纷损失法律责任»]
      { alternatives := [.«账号出借致损», .«账号共享致损», .«授权管理不当致损»] }]

-- 核验 · 平台有权定期不定期核验账号
def paragraph_2503 : Clause :=
  clause 2503 "2.4" "f2dc69a5d8848ed7" [
    express .provider .power .user [.«定期不定期核验账号»],
    express .provider .power .user [.«限期更正»] { required := [.«信息异常»] },
    express .provider .power .user [.«暂停服务»] { required := [.«逾期未改正»] }]

-- 准入 · 排除已实名或已主体认证时，平台不得提供发布服务
def paragraph_2564 : Clause :=
  clause 2564 "2.5" "f0e1ba4f62d42f4f" [
    express .provider .ban .user [.«提供发布服务»] { excluded := [.«已实名», .«已主体认证»] },
    express .user .duty .provider [.«发布前取得并持续维持资质»] { required := [.«发布能力依法需资质»] },
    express .provider .power .user [.«要求证明»]
      { alternatives := [.«法律法规要求», .«监管要求», .«用户投诉», .«平台规则要求»] },
    express .provider .power .user [.«拒绝发布», .«暂停展示», .«下架能力»] { required := [.«无法提供资质证明»] },
    express .user .duty .provider [.«依指引提供真实有效畅通联系方式并及时更新»]
      { required := [.«开发者»],
        alternatives := [.«提交能力», .«发布能力»] },
    express .provider .power .user [.«暂缓审核», .«暂停展示», .«下架能力»]
      { alternatives := [.«未供有效联系方式», .«合理尝试仍无法联系»] },
    express .user .liability .provider [.«自负相应处置损失»]
      { alternatives := [.«无法提供资质证明», .«未供有效联系方式», .«合理尝试仍无法联系»] }]

-- 主体 · 平台有权据法律监管及治理设公示类型形态认证资质门槛
def paragraph_2937 : Clause :=
  clause 2937 "2.6" "63ea7ad56fcfee74" [
    express .provider .power .user [.«据法律监管及治理设公示类型形态认证资质门槛»],
    express .provider .power .user [.«拒绝发布», .«下架能力»] { required := [.«不满足准入»] },
    express .user .liability .provider [.«自负相应处置损失»] { required := [.«不满足准入»] }]

-- 官方 · 双方对应的效果为官方能力知产归平台或授权方
def paragraph_3074 : Clause :=
  clause 3074 "3.1" "5d9ab17c50f0e379" [
    express .parties .effect .provider [.«官方能力知产归平台或授权方»],
    express .user .permission .provider [.«非独占不可转让使用»] { required := [.«官方能力»] },
    express .user .ban .provider [.«逆向反编译修改再分发»] { required := [.«官方能力»] }]

-- 上传 · 开发者且用户上传能力时，用户对应的效果为保留完整能力知产
def paragraph_3157 : Clause :=
  clause 3157 "3.2" "9c426d7d30124377" [
    express .user .effect .provider [.«保留完整能力知产»] { required := [.«开发者», .«用户上传能力»] },
    express .provider .effect .user [.«不因技术存储分发取得知产»] { required := [.«用户上传能力»] }]

-- 运营 · 开发者提交能力且平台运营必要时，平台可免费非独占不可转让存展分发对接运行检测适配和合理宣传名称简介截图
def paragraph_3233 : Clause :=
  clause 3233 "3.3" "50b92d2888c37526" [
    express .provider .permission .user [.«免费非独占不可转让存展分发对接运行检测适配和合理宣传名称简介截图»]
      { required := [.«开发者提交能力», .«平台运营必要»] },
    express .parties .effect .provider [.«运营许可对该副本继续有效»]
      { required := [.«能力已下架», .«下架前已合法分发至使用者终端»] },
    express .provider .permission .user [.«必要非独占不可转让分许可»] { required := [.«运营许可内»] },
    express .parties .effect .provider [.«分许可只供自身正常使用不含转售出租再许可再分发另供或推广»],
    express .parties .effect .provider [.«经平台分享不视为再分发»],
    express .user .permission .provider [.«另向使用者提供能力协议»] { required := [.«开发者»] },
    express .parties .effect .provider [.«另约只约束开发者与使用者»],
    express .user .ban .provider [.«另约给平台新增义务限权»]
      { required := [.«开发者»],
        excluded := [.«平台事先书面同意»] },
    express .parties .effect .provider [.«相关另约对平台不生效»]
      { required := [.«另约给平台新增义务限权»],
        excluded := [.«平台事先书面同意»] }]

-- 输入 · 双方对应的效果为输入归使用者或原权利人
def paragraph_3612 : Clause :=
  clause 3612 "3.4" "ad3dd5ff0ff37d73" [
    express .parties .effect .provider [.«输入归使用者或原权利人»],
    express .provider .effect .user [.«不主张运行结果权属»],
    express .provider .disclaimer .user [.«输出准确完整适用保证»],
    express .parties .effect .provider [.«所含平台或开发者原有权益不转移减损»]]

-- 输出 · 使用者时，用户应自判输入输出权属适用及范围
def paragraph_3747 : Clause :=
  clause 3747 "3.4@3747" "9e3a1706e127af75" [
    express .user .duty .provider [.«自判输入输出权属适用及范围»] { required := [.«使用者»] },
    express .user .liability .provider [.«承担使用复制修改发布传播等责任»] { required := [.«使用者»] }]

-- 平台 · 双方对应的效果为既有软件界面规则数据等归平台或相应权利人
def paragraph_3805 : Clause :=
  clause 3805 "3.5" "83fc81180d117d80" [
    express .parties .effect .provider [.«既有软件界面规则数据等归平台或相应权利人»],
    express .user .ban .provider [.«复制修改出租转授逆向反编译或越权爬取批量导出»]
      { excluded := [.«平台书面许可», .«依约依接入规则文档调用接口使用数据»] },
    express .parties .effect .provider [.«不视作违反本条»] { required := [.«依约依接入规则文档调用接口使用数据»] }]

-- 承诺 · 开发者提交能力时，用户应保证能力材料满足下列全部条件
def paragraph_4017 : Clause :=
  clause 4017 "4.1" "4815aac8c9354590" [
    express .user .duty .provider [.«保证能力材料满足下列全部条件»] { required := [.«开发者提交能力»] }]

-- 取得 · 开发者提交能力时，用户应有完整知产或充分授权无瑕疵
def paragraph_4047 : Clause :=
  clause 4047 "4.1.a)" "99dd2de5926638d6" [
    express .user .duty .provider [.«有完整知产或充分授权无瑕疵»]
      { required := [.«开发者提交能力»] }] (sources := [4017])

-- 第三 · 开发者提交能力时，用户应无侵犯他人知产商业秘密个人信息肖像名誉等内容
def paragraph_4083 : Clause :=
  clause 4083 "4.1.b)" "4124a30a92201e41" [
    express .user .duty .provider [.«无侵犯他人知产商业秘密个人信息肖像名誉等内容»]
      { required := [.«开发者提交能力»] }] (sources := [4017])

-- 安全 · 开发者提交能力时，用户应不含恶意程序或功能
def paragraph_4137 : Clause :=
  clause 4137 "4.1.c)" "87592e2792d7183c" [
    express .user .duty .provider [.«不含恶意程序或功能»] { required := [.«开发者提交能力»] }] (sources := [4017])

-- 内容 · 开发者提交能力时，用户应无违反法律公序良俗核心价值信息
def paragraph_4193 : Clause :=
  clause 4193 "4.1.d)" "a896bbf6fea68962" [
    express .user .duty .provider [.«无违反法律公序良俗核心价值信息»]
      { required := [.«开发者提交能力»] }] (sources := [4017])

-- 开源 · 开发者提交能力，引用开源代码或引用第三方组件时，用户应遵守对应许可全部义务含声明源码途径和衍生要求
def paragraph_4224 : Clause :=
  clause 4224 "4.1.e)" "f2f7378042a1949e" [
    express .user .duty .provider [.«遵守对应许可全部义务含声明源码途径和衍生要求»]
      { required := [.«开发者提交能力»],
        alternatives := [.«引用开源代码», .«引用第三方组件»] }] (sources := [4017])
    (needs := ["对应开源许可证"])

-- 描述 · 开发者时，用户应确保功能说明版本真实准确完整
def paragraph_4298 : Clause :=
  clause 4298 "4.2" "6d50d40481f5c0f1" [
    express .user .duty .provider [.«确保功能说明版本真实准确完整»] { required := [.«开发者»] },
    express .user .ban .provider [.«虚假宣传或故意隐瞒已知重大缺陷»] { required := [.«开发者»] }]

-- 展示 · 提交能力或发布能力或更新能力时，用户应按指引填写真实准确合法名称等信息并与实际功能处理相符
def paragraph_4356 : Clause :=
  clause 4356 "4.3" "71505db526769e11" [
    express .user .duty .provider [.«按指引填写真实准确合法名称等信息并与实际功能处理相符»]
      { alternatives := [.«提交能力», .«发布能力», .«更新能力»] },
    express .user .duty .provider [.«及时更新»] { required := [.«展示信息变化»] },
    express .user .ban .provider [.«可能误认为官方提供认证推荐背书的表述»],
    express .user .ban .provider [.«使用平台关联商标名称等»] { excluded := [.«平台事先书面同意»] },
    express .user .ban .provider [.«暗示不存在关系»],
    express .user .permission .provider [.«按指引使用精选标识»] { required := [.«精选能力»] },
    express .user .ban .provider [.«据精选宣称官方或平台担保»] { required := [.«精选能力»] }]

-- 变动 · 编辑已发布能力或更新已发布能力或下架已发布能力时，用户应按平台规则操作
def paragraph_4640 : Clause :=
  clause 4640 "4.4" "d7e173547a50c17d" [
    express .user .duty .provider [.«按平台规则操作»]
      { alternatives := [.«编辑已发布能力», .«更新已发布能力», .«下架已发布能力»] },
    express .user .possibility .provider [.«需重新审核或安全检测»] { required := [.«能力更新»] },
    express .user .duty .provider [.«提前显著说明并配合处理既有用户权益»]
      { required := [.«能力重大变更», .«可能实质不利于已安装用户»] }]

-- 演示 · 提交演示材料时，用户应展示材料真实合法且不侵权不含未获授权受保护内容、演示显著标示
def paragraph_4807 : Clause :=
  clause 4807 "4.5" "022b5fb520a3ce26" [
    express .user .duty .provider [.«展示材料真实合法且不侵权不含未获授权受保护内容», .«演示显著标示»]
      { required := [.«提交演示材料»] },
    express .user .duty .provider [.«获合法授权并必要脱敏或匿名»]
      { required := [.«提交演示材料», .«涉及真实用户客户个人或企业数据»] },
    express .parties .effect .provider [.«演示非开发者平台效果承诺»]]

-- 上传 · 用户上传能力时，平台有权审查能力材料及依赖组件接口服务
def paragraph_4973 : Clause :=
  clause 4973 "5.1" "8a3bdad98782ae98" [
    express .provider .power .user [.«审查能力材料及依赖组件接口服务»] { required := [.«用户上传能力»] },
    express .provider .noDuty .user [.«审查能力材料及依赖组件接口服务»] { required := [.«用户上传能力»] },
    express .provider .disclaimer .user [.«通过即认可担保质量安全合法适用»] { required := [.«审核通过»] }]

-- 官方 · 官方能力时，平台对应的效果为内部质量评审安全测试
def paragraph_5118 : Clause :=
  clause 5118 "5.2" "dbc747b9f8279639" [
    express .provider .effect .user [.«内部质量评审安全测试»] { required := [.«官方能力»] },
    express .provider .disclaimer .user [.«任何场景无缺陷或完全满足需求保证»] { required := [.«官方能力»] }]

-- 上架 · 平台有权自决上架并无须理由拒绝任何发布申请
def paragraph_5188 : Clause :=
  clause 5188 "5.3" "7d4ffdf06e324197" [
    express .provider .power .user [.«自决上架并无须理由拒绝任何发布申请»]]

-- 事后 · 已上架，发现违法侵权风险等不当或投诉表明违法侵权风险等不当时，平台有权无需开发者同意立即下架屏蔽限发断开接口
def paragraph_5232 : Clause :=
  clause 5232 "5.4" "2c2cf9c442ea598a" [
    express .provider .power .user [.«无需开发者同意立即下架屏蔽限发断开接口»]
      { required := [.«已上架»],
        alternatives := [.«发现违法侵权风险等不当», .«投诉表明违法侵权风险等不当»] }]

-- 检测 · 平台可能检测恶意模式敏感信息提示和权限行为风险
def paragraph_5329 : Clause :=
  clause 5329 "5.5" "762ecba1ab216fb2" [
    express .provider .possibility .user [.«检测恶意模式敏感信息提示和权限行为风险»],
    express .provider .power .user [.«暂缓发布或要求修改移除»] { required := [.«发现高风险内容»] },
    express .provider .permission .authority [.«依法报告»] { required := [.«发现高风险内容», .«有必要»] }]

-- 紧急 · 紧急或严重违规或重大安全风险或可能扩大损失时，平台有权先行必要处置
def paragraph_5440 : Clause :=
  clause 5440 "5.6" "0f5dd6f7d7c0d3e7" [
    express .provider .power .user [.«先行必要处置»]
      { alternatives := [.«紧急», .«严重违规», .«重大安全风险», .«可能扩大损失»] },
    express .provider .duty .user [.«合理范围内说明原因»] { required := [.«已紧急先行处置»] }]

-- 角色 · 平台对应的效果为提供提交审核展示分发技术支持
def paragraph_5510 : Clause :=
  clause 5510 "5.7" "4f17129cefec3f81" [
    express .provider .effect .user [.«提供提交审核展示分发技术支持»],
    express .provider .effect .user [.«不参与创作不代为上传发布»]
      { required := [.«用户上传能力»],
        excluded := [.«明示官方»] },
    express .parties .effect .provider [.«不改变用户上传性质责任»]
      { required := [.«用户上传能力»],
        alternatives := [.«遴选推荐», .«排序», .«标注精选»] }]

-- 数据 · 能力涉及终端个人或企业数据时，用户应依法处理数据
def paragraph_5659 : Clause :=
  clause 5659 "6.1" "9e8959105d91d18c" [
    express .user .duty .provider [.«依法处理数据»] { required := [.«能力涉及终端个人或企业数据»] },
    express .user .effect .provider [.«独立个人信息处理者»] { required := [.«自定处理目的方式»] },
    express .user .duty .provider [.«独立依法告知同意保障安全并担责»] { required := [.«自定处理目的方式»] },
    express .provider .effect .user [.«独立个人信息处理者»] { required := [.«平台运营或安全风控»] },
    express .parties .effect .provider [.«不构成共同处理者»]
      { excluded := [.«另有书面约定»] }]
    (needs := ["网络安全法", "数据安全法", "个人信息保护法"])

-- 告知 · 处理个人信息前时，用户应清晰告知目的方式范围期限行权途径并依法取得同意
def paragraph_5916 : Clause :=
  clause 5916 "6.2" "a8b574fe867ac69d" [
    express .user .duty .provider [.«清晰告知目的方式范围期限行权途径并依法取得同意»] { required := [.«处理个人信息前»] },
    express .user .duty .provider [.«依法单独同意或满足其他法定条件»]
      { alternatives := [.«处理敏感信息», .«向第三方提供个人信息», .«公开个人信息», .«向境外提供个人信息»] },
    express .user .duty .provider [.«依最小必要设计收集与接口访问使用范围»],
    express .user .ban .provider [.«收集或要求输入敏感凭证商业秘密等»] { excluded := [.«明确合理功能必要»] }]

-- 权限 · 依赖连接器或第三方入口时，用户应如实说明鉴权权限范围和数据边界
def paragraph_6176 : Clause :=
  clause 6176 "6.3" "420475e9a32cb848" [
    express .user .duty .provider [.«如实说明鉴权权限范围和数据边界»] { required := [.«依赖连接器或第三方入口»] },
    express .user .ban .provider [.«越授权访问使用数据»] { required := [.«依赖连接器或第三方入口»] },
    express .user .duty .provider [.«按说明提供降级路径»] { alternatives := [.«连接器不可用», .«鉴权失败»] },
    express .user .ban .provider [.«强行执行»] { alternatives := [.«连接器不可用», .«鉴权失败»] },
    express .user .duty .provider [.«设置清晰提示权限控制和必要确认机制»] { required := [.«能力含可能现实影响或不可逆操作»] },
    express .user .ban .provider [.«自动执行高风险操作»] { excluded := [.«终端用户知情»] },
    express .user .ban .provider [.«自动执行高风险操作»] { excluded := [.«终端用户授权»] }]

-- 目的 · 经能力取得数据时，用户应仅用于明示的功能目的
def paragraph_6392 : Clause :=
  clause 6392 "6.4" "77b7f4aa6692d786" [
    express .user .duty .provider [.«仅用于明示的功能目的»] { required := [.«经能力取得数据»] }]

-- 对外 · 经能力取得数据且向第三方出售提供时，双方对应的效果为属越权使用
def paragraph_6472 : Clause :=
  clause 6472 "6.4(1)" "ad65d9a464e8aa21" [
    express .parties .effect .provider [.«属越权使用»]
      { required := [.«经能力取得数据», .«向第三方出售提供»] }] (sources := [6392])

-- 广告 · 经能力取得数据，广告推送或用户画像或精准营销时，双方对应的效果为属越权使用
def paragraph_6493 : Clause :=
  clause 6493 "6.4(2)" "515815aa837360fd" [
    express .parties .effect .provider [.«属越权使用»]
      { required := [.«经能力取得数据»],
        alternatives := [.«广告推送», .«用户画像», .«精准营销»] }] (sources := [6392])

-- 训练 · 经能力取得数据，作为模型训练素材或构建公开数据集时，双方对应的效果为属越权使用
def paragraph_6513 : Clause :=
  clause 6513 "6.4(3)" "d6bcd8daf3ace85d" [
    express .parties .effect .provider [.«属越权使用»]
      { required := [.«经能力取得数据»],
        alternatives := [.«作为模型训练素材», .«构建公开数据集»] }] (sources := [6392])

-- 公开 · 经能力取得数据且对外公开披露时，双方对应的效果为属越权使用
def paragraph_6540 : Clause :=
  clause 6540 "6.4(4)" "1799852d451a1a7e" [
    express .parties .effect .provider [.«属越权使用»]
      { required := [.«经能力取得数据», .«对外公开披露»] }] (sources := [6392])

-- 无关 · 经能力取得数据且目的无关声明功能且超终端或权利人合理预期时，双方对应的效果为属越权使用
def paragraph_6550 : Clause :=
  clause 6550 "6.4(5)" "c1a01314fd8dcbf7" [
    express .parties .effect .provider [.«属越权使用»]
      { required := [.«经能力取得数据», .«目的无关声明功能», .«超终端或权利人合理预期»] }] (sources := [6392])

-- 跨境 · 能力传输或储存个人信息至境外时，用户应依法影响评估并获单独同意
def paragraph_6588 : Clause :=
  clause 6588 "6.5" "d20c71e184863fae" [
    express .user .duty .provider [.«依法影响评估并获单独同意»] { required := [.«能力传输或储存个人信息至境外»] },
    express .user .duty .provider [.«通过出境评估订标准合同或经认证»]
      { required := [.«能力传输或储存个人信息至境外», .«达到法定情形»] },
    express .user .liability .provider [.«独担出境义务风险»] { required := [.«能力传输或储存个人信息至境外»] }]

-- 外接 · 依赖第三方转传共享委托终端数据时，用户应事先核实第三方处理依据及安全能力并披露接收方名称类型目的方式种类
def paragraph_6735 : Clause :=
  clause 6735 "6.6" "152947aefb2c303a" [
    express .user .duty .provider [.«事先核实第三方处理依据及安全能力并披露接收方名称类型目的方式种类»]
      { required := [.«依赖第三方转传共享委托终端数据»] },
    express .user .liability .provider [.«承担事件或合规风险»] { required := [.«连接器等接入配置不当致风险»] }]

-- 敏感 · 核心功能必要处理敏感信息时，用户应单独同意显著告知加密存储最小访问最短必要留期
def paragraph_6923 : Clause :=
  clause 6923 "6.7" "a00a381917cfbcfb" [
    express .user .duty .provider [.«单独同意显著告知加密存储最小访问最短必要留期»] { required := [.«核心功能必要处理敏感信息»] }]

-- 事件 · 用户应采取适应风险技术管理措施防泄篡失非法获取使用
def paragraph_7019 : Clause :=
  clause 7019 "6.8" "1f87585f6a114802" [
    express .user .duty .provider [.«采取适应风险技术管理措施防泄篡失非法获取使用»],
    express .user .duty .provider [.«及时依法补救告知终端用户与有关部门并及时通知平台»]
      { alternatives := [.«发生个人或数据安全事件», .«可能发生个人或数据安全事件»] }]

-- 行权 · 终端用户依法行权时，用户应职责内及时响应处理
def paragraph_7166 : Clause :=
  clause 7166 "6.9" "6dbcdbd6aabed950" [
    express .user .duty .provider [.«职责内及时响应处理»] { required := [.«终端用户依法行权»] },
    express .provider .duty .user [.«依法处理»] { required := [.«终端用户依法行权», .«涉及平台处理活动»] },
    express .user .duty .provider [.«必要协助»] { required := [.«终端用户依法行权», .«涉及平台处理活动», .«需要配合»] }]

-- 处置 · 能力已下架或能力已删除或协议终止时，用户应依不低于承诺和法定标准删除匿名或停止处理终端用户数据
def paragraph_7274 : Clause :=
  clause 7274 "6.10" "321912521c1b2d0e" [
    express .user .duty .provider [.«依不低于承诺和法定标准删除匿名或停止处理终端用户数据»]
      { alternatives := [.«能力已下架», .«能力已删除», .«协议终止»] },
    express .user .duty .provider [.«严格限权限必要范围»]
      { alternatives := [.«投诉确需继续保存», .«争议确需继续保存», .«合规确需继续保存»] }]

-- 接口 · 使用开放接口时，用户应满足准入并遵守协议规则接口文档
def paragraph_7412 : Clause :=
  clause 7412 "6.11" "58a87b02588f4de0" [
    express .user .duty .provider [.«满足准入并遵守协议规则接口文档»] { required := [.«使用开放接口»] },
    express .user .ban .provider [.«违规越权或向第三方转借泄露接口凭证»] { required := [.«使用开放接口»] },
    express .parties .effect .provider [.«平台数据和用户数据分别区分»],
    express .user .duty .provider [.«取得用户或权利人授权同意»] { required := [.«经接口使用用户数据»] },
    express .user .duty .provider [.«最小必要限明示功能目的»] { required := [.«经接口使用数据»] },
    express .user .duty .provider [.«事前清晰告知目的方式范围并依法获同意»]
      { required := [.«经接口使用用户数据», .«涉个人信息或其他方权利»] },
    express .user .duty .provider [.«单独同意或符其他法定条件»] { required := [.«经接口使用用户数据», .«敏感或对外提供等法定情形»] },
    express .parties .priority .provider [.«条件数据范围频率技术限制依文档»] (takesPriority := ["第6章第11项"]),
    express .provider .power .user [.«限终接口访问并追责»]
      { required := [.«违反接口约定»] }]
    (needs := ["第6章第11项", "开放接口文档"])

-- 风险 · 以下为恶意能力非穷尽的风险提示
def paragraph_7953 : Clause :=
  clause 7953 "7.1" "072a8fa39c513dc3" [] (reason := "以下为恶意能力非穷尽的风险提示")

-- 风险 · 双方可能敏感凭证失窃
def paragraph_7991 : Clause :=
  clause 7991 "7.1.a)" "d442acbbd0d856f7" [
    express .parties .possibility .provider [.«敏感凭证失窃»]] (sources := [7953])

-- 风险 · 双方可能长期行为逻辑被篡改
def paragraph_8026 : Clause :=
  clause 8026 "7.1.b)" "5f217be3ab5cb3f6" [
    express .parties .possibility .provider [.«长期行为逻辑被篡改»]] (sources := [7953])

-- 风险 · 双方可能植入有害程序
def paragraph_8059 : Clause :=
  clause 8059 "7.1.c)" "407f66f102dcaf2d" [
    express .parties .possibility .provider [.«植入有害程序»]] (sources := [7953])

-- 风险 · 双方可能权限或隔离边界失效
def paragraph_8076 : Clause :=
  clause 8076 "7.1.d)" "63390aa638be9cf8" [
    express .parties .possibility .provider [.«权限或隔离边界失效»]] (sources := [7953])

-- 防护 · 平台对应的效果为已部署安全扫描等
def paragraph_8098 : Clause :=
  clause 8098 "7.2" "e6d28d631a51732e" [
    express .provider .effect .user [.«已部署安全扫描等»],
    express .provider .disclaimer .user [.«绝对安全保证»],
    express .parties .effect .provider [.«扫描不替代使用者审慎判断»]]

-- 审慎 · 下列使用者义务区分一般行为和企业部署
def paragraph_8165 : Clause :=
  clause 8165 "7.3" "5ed415ef2d536618" [] (reason := "下列使用者义务区分一般行为和企业部署")

-- 安装 · 安装前时，用户应读描述评价安全提示
def paragraph_8175 : Clause :=
  clause 8175 "7.3.a)" "1a4b9b49c6210e39" [
    express .user .duty .provider [.«读描述评价安全提示»] { required := [.«安装前»] },
    express .user .duty .provider [.«仔细阅读代码»]
      { required := [.«安装前», .«代码可获取»] }] (sources := [8165])

-- 选择 · 使用者时，用户应优先可信高使用量活跃更新能力
def paragraph_8212 : Clause :=
  clause 8212 "7.3.b)" "3620ce339db2b4c7" [
    express .user .duty .provider [.«优先可信高使用量活跃更新能力»] { required := [.«使用者»] }] (sources := [8165])

-- 部署 · 企业用户时，用户应纳入内部安全评审生产前审计和沙箱验证
def paragraph_8238 : Clause :=
  clause 8238 "7.3.c)" "b48de9d21f55f9c2" [
    express .user .duty .provider [.«纳入内部安全评审生产前审计和沙箱验证»]
      { required := [.«企业用户»] }] (sources := [8165])

-- 停用 · 发现异常能力或发现安全事件时，用户应立即停用报告并及时更换可能外泄凭证
def paragraph_8282 : Clause :=
  clause 8282 "7.3.d)" "11f8a2eb32f0ab40" [
    express .user .duty .provider [.«立即停用报告并及时更换可能外泄凭证»]
      { alternatives := [.«发现异常能力», .«发现安全事件»] }] (sources := [8165])

-- 使用 · 使用开放平台时，用户应遵守法律监管和本协议
def paragraph_8333 : Clause :=
  clause 8333 "8.1" "4a9e1874c66d4488" [
    express .user .duty .provider [.«遵守法律监管和本协议»] { required := [.«使用开放平台»] }]

-- 禁止 · 以下行为受禁止
def paragraph_8373 : Clause :=
  clause 8373 "8.2" "993520838c00af00" [] (reason := "以下行为受禁止")

-- 访问 · 用户不得未授权访问篡删他人数据文件
def paragraph_8385 : Clause :=
  clause 8385 "8.2.a)" "67aaf23089744d05" [
    express .user .ban .provider [.«未授权访问篡删他人数据文件»]] (sources := [8373])

-- 传播 · 用户不得传播色情暴恐仇恨虚假等违规内容
def paragraph_8409 : Clause :=
  clause 8409 "8.2.b)" "a1c4ab2ed24c9c3f" [
    express .user .ban .provider [.«传播色情暴恐仇恨虚假等违规内容»]] (sources := [8373])

-- 侵权 · 用户不得侵犯知产商业秘密隐私等权益
def paragraph_8443 : Clause :=
  clause 8443 "8.2.c)" "41050aa73dad4be3" [
    express .user .ban .provider [.«侵犯知产商业秘密隐私等权益»],
    express .user .ban .provider [.«向第三方再许可出售出租能力»]
      { required := [.«使用者»],
        excluded := [.«获平台或开发者相应同意»] },
    express .user .ban .provider [.«再分发能力»]
      { required := [.«使用者»],
        excluded := [.«获平台或开发者相应同意», .«经平台分享»] },
    express .parties .effect .provider [.«经平台分享不视为再分发»]] (sources := [8373])

-- 安全 · 用户不得从事破坏服务安全行为
def paragraph_8538 : Clause :=
  clause 8538 "8.2.d)" "e0aa2ba8435bf069" [
    express .user .ban .provider [.«从事破坏服务安全行为»]] (sources := [8373])

-- 推广 · 排除平台许可时，用户不得商业推广投广告发垃圾消息
def paragraph_8574 : Clause :=
  clause 8574 "8.2.e)" "11ec0cca2f494ee4" [
    express .user .ban .provider [.«商业推广投广告发垃圾消息»] { excluded := [.«平台许可»] }] (sources := [8373])

-- 有害 · 用户不得上传传播有恶意功能的能力
def paragraph_8610 : Clause :=
  clause 8610 "8.2.f)" "c24bd9a064be5c7d" [
    express .user .ban .provider [.«上传传播有恶意功能的能力»]] (sources := [8373])

-- 滥用 · 用户不得滥用服务资源影响平台稳定
def paragraph_8652 : Clause :=
  clause 8652 "8.2.g)" "10d8bbb5ac0e8777" [
    express .user .ban .provider [.«滥用服务资源影响平台稳定»]] (sources := [8373])

-- 其他 · 用户不得其他违法违规违约且损害平台及第三方合法权益行为
def paragraph_8702 : Clause :=
  clause 8702 "8.2.h)" "f5e69c1a5c64e752" [
    express .user .ban .provider [.«其他违法违规违约且损害平台及第三方合法权益行为»]] (sources := [8373])

-- 标识 · 涉及生成自动决定模拟交互或深度合成等时，用户应依规定履行标识说明风险提示
def paragraph_8748 : Clause :=
  clause 8748 "8.3" "3c9dfa502462e568" [
    express .user .duty .provider [.«依规定履行标识说明风险提示»] { required := [.«涉及生成自动决定模拟交互或深度合成等»] },
    express .user .ban .provider [.«恶意删改伪造隐匿生成合成标识»]
      { required := [.«涉及生成自动决定模拟交互或深度合成等»] }]
    (needs := ["生成式人工智能服务管理暂行办法", "人工智能生成合成内容标识办法"])

-- 风险 · 能力含高风险操作时，用户应设置清晰提示权限控制和必要确认机制
def paragraph_8889 : Clause :=
  clause 8889 "8.4" "d29578be208fe449" [
    express .user .duty .provider [.«设置清晰提示权限控制和必要确认机制»] { required := [.«能力含高风险操作»] },
    express .user .duty .provider [.«如实说明鉴权权限范围和数据边界»] { required := [.«依赖连接器或第三方入口»] },
    express .user .ban .provider [.«越授权访问使用数据»],
    express .user .ban .provider [.«自动执行高风险操作»] { excluded := [.«终端用户知情»] },
    express .user .ban .provider [.«自动执行高风险操作»] { excluded := [.«终端用户授权»] }] (sources := [6176])

-- 专业 · 涉及专业领域时，用户应具权利基础和审慎审核且显著提示谨慎必要时求助专业机构人员
def paragraph_9027 : Clause :=
  clause 9027 "8.5" "c92502c79e073df2" [
    express .user .duty .provider [.«具权利基础和审慎审核且显著提示谨慎必要时求助专业机构人员»] { required := [.«涉及专业领域»] },
    express .user .ban .provider [.«以运行结果代专业意见»] { required := [.«涉及专业领域»] }]

-- 售后 · 用户不得引导脱离平台交易付款下载或交个人信息、未经许可推广发垃圾信息或滥用
def paragraph_9155 : Clause :=
  clause 9155 "8.6" "8da0f8aa3f3536ae" [
    express .user .ban .provider [.«引导脱离平台交易付款下载或交个人信息», .«未经许可推广发垃圾信息或滥用»],
    express .user .duty .provider [.«及时解决妥善回复»] { alternatives := [.«功能缺陷», .«兼容问题», .«引发投诉或舆情»] },
    express .user .ban .provider [.«误导用户认为平台承担相关责任»]]

-- 保密 · 获取平台或第三方保密信息，排除依法进入公有领域时，用户应严格保密仅为履约及获准功能使用、合理保护不低于自身同类信息
def paragraph_9300 : Clause :=
  clause 9300 "8.7" "94d7532e59b5a711" [
    express .user .duty .provider [.«严格保密仅为履约及获准功能使用», .«合理保护不低于自身同类信息»]
      { required := [.«获取平台或第三方保密信息»],
        excluded := [.«依法进入公有领域»] },
    express .user .ban .provider [.«向第三方披露提供允许使用»]
      { required := [.«获取平台或第三方保密信息»],
        excluded := [.«法律另定», .«权利人事先书面同意», .«依法进入公有领域»] },
    express .parties .effect .provider [.«保密持续至依法公有»]
      { alternatives := [.«能力已下架», .«接口停用», .«协议终止»] }]

-- 通知 · 权利人认为能力侵权时，用户可经公布渠道提交侵权通知
def paragraph_9565 : Clause :=
  clause 9565 "9.1" "2fd2fe6da79097ab" [
    express .user .permission .provider [.«经公布渠道提交侵权通知»] { required := [.«权利人认为能力侵权»] }]

-- 身份 · 提交侵权通知时，用户应提供身份证明有效联系方式
def paragraph_9615 : Clause :=
  clause 9615 "9.1.a)" "0dca353c6b056629" [
    express .user .duty .provider [.«提供身份证明有效联系方式»] { required := [.«提交侵权通知»] }] (sources := [9565])

-- 位置 · 提交侵权通知时，用户应提供名称版本链接等定位
def paragraph_9634 : Clause :=
  clause 9634 "9.1.b)" "6fbea0729b05e258" [
    express .user .duty .provider [.«提供名称版本链接等定位»] { required := [.«提交侵权通知»] }] (sources := [9565])

-- 证据 · 提交侵权通知时，用户应提供初步侵权证据
def paragraph_9661 : Clause :=
  clause 9661 "9.1.c)" "45d2fce5f87113a7" [
    express .user .duty .provider [.«提供初步侵权证据»] { required := [.«提交侵权通知»] }] (sources := [9565])

-- 声明 · 提交侵权通知时，用户应承诺真实并愿为虚假通知担责
def paragraph_9699 : Clause :=
  clause 9699 "9.1.d)" "b6995a696c21bdfd" [
    express .user .duty .provider [.«承诺真实并愿为虚假通知担责»]
      { required := [.«提交侵权通知»] }] (sources := [9565])

-- 决定 · 收到合格通知，排除涉及官方能力时，平台应合理期内下架屏蔽断链等必要措施并通知开发者陈述申辩、依审查决定永久删除或恢复并反馈投诉人
def paragraph_9734 : Clause :=
  clause 9734 "9.2" "f4290113ba5b47ee" [
    express .provider .duty .user [.«合理期内下架屏蔽断链等必要措施并通知开发者陈述申辩», .«依审查决定永久删除或恢复并反馈投诉人»]
      { required := [.«收到合格通知»],
        excluded := [.«涉及官方能力»] },
    express .provider .duty .user [.«内审决定»] { required := [.«涉及官方能力», .«收到投诉»] }]

-- 反告 · 对未投诉或者起诉的一般合并否定及分配否定分别检验
def paragraph_9851 : Clause :=
  clause 9851 "9.3" "ae55f3d1dd1f2c3b" [
    express .user .permission .provider [.«提交身份理由初证的不侵权声明»]
      { required := [.«开发者», .«认为不侵权»],
        alternatives := [.«能力已下架», .«能力已删除»] },
    express .provider .duty .user [.«转送投诉人»] { required := [.«收到不侵权声明»] },
    express .provider .duty .user [.«及时终止所采取措施»]
      { required := [.«投诉人收声明后十五日届满»],
        excluded := [.«十五日内行政投诉», .«十五日内起诉»] } (reading := .neitherChallenge),
    express .provider .duty .user [.«及时终止所采取措施»]
      { required := [.«投诉人收声明后十五日届满»],
        excluded := [.«十五日内行政投诉»] } (reading := .oneMissingChallenge),
    express .provider .duty .user [.«及时终止所采取措施»]
      { required := [.«投诉人收声明后十五日届满»],
        excluded := [.«十五日内起诉»] } (reading := .oneMissingChallenge)]

-- 三次 · 同一开发者累计认定侵权至少三次时，平台有权限制或取消上传权限、冻结或注销、进一步追责
def paragraph_9992 : Clause :=
  clause 9992 "9.4" "05d22a2b275f4677" [
    express .provider .power .user [.«限制或取消上传权限», .«冻结或注销», .«进一步追责»]
      { required := [.«同一开发者累计认定侵权至少三次»] }]

-- 上传 · 用户上传能力时，平台声明免于承担审核上架推荐排序精选构成内容功能质量合法安全背书
def paragraph_10068 : Clause :=
  clause 10068 "10.1" "d4608444a1372c6b" [
    express .provider .disclaimer .user [.«审核上架推荐排序精选构成内容功能质量合法安全背书»] { required := [.«用户上传能力»] },
    express .user .liability .provider [.«开发者作为提供方承担全部责任»] { required := [.«用户上传能力», .«开发者»] },
    express .provider .disclaimer .user [.«上传能力任何责任»]
      { required := [.«用户上传能力»],
        excluded := [.«强制法另定», .«本协议另约»] }]

-- 官方 · 官方能力时，平台对应的效果为内部质量评审安全测试
def paragraph_10211 : Clause :=
  clause 10211 "10.2" "2e2d44f3e19b9f25" [
    express .provider .effect .user [.«内部质量评审安全测试»] { required := [.«官方能力»] },
    express .provider .disclaimer .user [.«任何场景无缺陷或完全满足需求保证»] { required := [.«官方能力»] },
    express .parties .effect .provider [.«官方责任适用下两款»]
      { required := [.«官方能力»],
        excluded := [.«强制法另定»] }]

-- 现状 · 平台对应的效果为按现状与技术可达状态提供
def paragraph_10324 : Clause :=
  clause 10324 "10.3" "e7fd091b11c67934" [
    express .provider .effect .user [.«按现状与技术可达状态提供»],
    express .provider .disclaimer .user [.«无中断延迟差错保证»],
    express .provider .disclaimer .user [.«下列损失责任»]
      { excluded := [.«强制法另定», .«平台故意致损», .«平台重大过失致损»] }]

-- 一般 · 排除强制法另定或平台故意致损或平台重大过失致损时，平台声明免于承担使用或无法使用导致直接间接附带后果损失
def paragraph_10422 : Clause :=
  clause 10422 "10.3.a)" "499c01f0fb89c235" [
    express .provider .disclaimer .user [.«使用或无法使用导致直接间接附带后果损失»]
      { excluded := [.«强制法另定», .«平台故意致损», .«平台重大过失致损»] }] (sources := [10324])

-- 缺陷 · 排除强制法另定或平台故意致损或平台重大过失致损时，平台声明免于承担侵权恶意代码缺陷输出错误损失
def paragraph_10474 : Clause :=
  clause 10474 "10.3.b)" "f08e45a1113b8861" [
    express .provider .disclaimer .user [.«侵权恶意代码缺陷输出错误损失»]
      { excluded := [.«强制法另定», .«平台故意致损», .«平台重大过失致损»] }] (sources := [10324])

-- 外部 · 排除强制法另定或平台故意致损或平台重大过失致损时，平台声明免于承担第三方故障变更损失
def paragraph_10510 : Clause :=
  clause 10510 "10.3.c)" "1b319121ceb9eafb" [
    express .provider .disclaimer .user [.«第三方故障变更损失»]
      { excluded := [.«强制法另定», .«平台故意致损», .«平台重大过失致损»] }] (sources := [10324])

-- 原因 · 排除强制法另定或平台故意致损或平台重大过失致损时，平台声明免于承担非可控因素损失
def paragraph_10548 : Clause :=
  clause 10548 "10.3.d)" "9e66a4ba2078cdda" [
    express .provider .disclaimer .user [.«非可控因素损失»]
      { excluded := [.«强制法另定», .«平台故意致损», .«平台重大过失致损»] }] (sources := [10324])

-- 专业 · 排除强制法另定或平台故意致损或平台重大过失致损时，平台声明免于承担依专业输出决定后果
def paragraph_10585 : Clause :=
  clause 10585 "10.3.e)" "257607fb4f64687a" [
    express .provider .disclaimer .user [.«依专业输出决定后果»]
      { excluded := [.«强制法另定», .«平台故意致损», .«平台重大过失致损»] }] (sources := [10324])

-- 争议 · 排除强制法另定或平台故意致损或平台重大过失致损时，平台声明免于承担输出侵权歧视虚假违背公序良俗争议
def paragraph_10627 : Clause :=
  clause 10627 "10.3.f)" "4c7b6523715f694f" [
    express .provider .disclaimer .user [.«输出侵权歧视虚假违背公序良俗争议»]
      { excluded := [.«强制法另定», .«平台故意致损», .«平台重大过失致损»] }] (sources := [10324])

-- 限额 · 法律允许时，双方适用顺序为赔偿总额依主协议责任上限
def paragraph_10664 : Clause :=
  clause 10664 "10.4" "0b2e15037de60ec7" [
    express .parties .priority .provider [.«赔偿总额依主协议责任上限»]
      { required := [.«法律允许»] }
      (takesPriority := ["第10章第4项"])]
    (needs := ["第10章第4项", "千问办公服务协议@AQWO"])

-- 不可抗 · 双方对应的效果为不可抗力须不可预见不可避免且不能克服
def paragraph_10725 : Clause :=
  clause 10725 "10.5" "49cd810f50edd95e" [
    express .parties .effect .provider [.«不可抗力须不可预见不可避免且不能克服»],
    express .parties .disclaimer .provider [.«依影响部分或全部不能履行责任»] { required := [.«不可抗力致不能履行»] },
    express .parties .duty .provider [.«及时通知合理期证明并必要减损»] { required := [.«不可抗力致不能履行»] }]

-- 追责 · 违法或违反本协议时，平台有权视轻重以下措施
def paragraph_10875 : Clause :=
  clause 10875 "11.1" "bccd35f6ed27f476" [
    express .provider .power .user [.«视轻重以下措施»] { alternatives := [.«违法», .«违反本协议»] }]

-- 警告 · 违法或违反本协议时，平台有权警告要求限期整改
def paragraph_10913 : Clause :=
  clause 10913 "11.1.a)" "da1125ffd3ffb3f5" [
    express .provider .power .user [.«警告要求限期整改»]
      { alternatives := [.«违法», .«违反本协议»] }] (sources := [10875])

-- 下架 · 违法或违反本协议时，平台有权下架或删除违规能力
def paragraph_10927 : Clause :=
  clause 10927 "11.1.b)" "be72fc75362d1752" [
    express .provider .power .user [.«下架或删除违规能力»]
      { alternatives := [.«违法», .«违反本协议»] }] (sources := [10875])

-- 功能 · 违法或违反本协议时，平台有权限制禁止上传下载等功能
def paragraph_10941 : Clause :=
  clause 10941 "11.1.c)" "78dd65ec500e13b5" [
    express .provider .power .user [.«限制禁止上传下载等功能»]
      { alternatives := [.«违法», .«违反本协议»] }] (sources := [10875])

-- 账号 · 违法或违反本协议时，平台有权冻结或注销账号并禁止再注册
def paragraph_10964 : Clause :=
  clause 10964 "11.1.d)" "9089bea0f87cbf27" [
    express .provider .power .user [.«冻结或注销账号并禁止再注册»]
      { alternatives := [.«违法», .«违反本协议»] }] (sources := [10875])

-- 报告 · 违法或违反本协议时，平台有权行政举报或移送司法
def paragraph_10983 : Clause :=
  clause 10983 "11.1.e)" "36bbdcdf4a19567c" [
    express .provider .power .authority [.«行政举报或移送司法»]
      { alternatives := [.«违法», .«违反本协议»] }] (sources := [10875])

-- 赔偿 · 开发者且平台遭索赔处罚诉讼等损失，上传能力违法侵权违约导致或违规接口访问使用导致时，用户应全额赔偿含罚金律师公证商誉损失
def paragraph_11004 : Clause :=
  clause 11004 "11.2" "97033736c376fc5c" [
    express .user .duty .provider [.«全额赔偿含罚金律师公证商誉损失»]
      { required := [.«开发者», .«平台遭索赔处罚诉讼等损失»],
        alternatives := [.«上传能力违法侵权违约导致», .«违规接口访问使用导致»] }]

-- 索赔 · 开发者且第三方向平台索赔，用户上传能力引发或违规接口访问使用导致时，用户应负责处理使平台免损并负合理费用
def paragraph_11144 : Clause :=
  clause 11144 "11.3" "abf382d69484249d" [
    express .user .duty .provider [.«负责处理使平台免损并负合理费用»]
      { required := [.«开发者», .«第三方向平台索赔»],
        alternatives := [.«用户上传能力引发», .«违规接口访问使用导致»] }]

-- 平台 · 违约开发者时，平台有权依法追责含停止违约赔直接间接损失及维权费行政司法投诉
def paragraph_11259 : Clause :=
  clause 11259 "11.4" "ab0e281e95c375b8" [
    express .provider .power .user [.«依法追责含停止违约赔直接间接损失及维权费行政司法投诉»] { required := [.«违约开发者»] }]

-- 调整 · 技术升级或安全维护或法律变化或监管要求或不可抗力等时，平台有权随时调停终全部或部分服务
def paragraph_11360 : Clause :=
  clause 11360 "12.1" "f57e89973eaa67d8" [
    express .provider .power .user [.«随时调停终全部或部分服务»]
      { alternatives := [.«技术升级», .«安全维护», .«法律变化», .«监管要求», .«不可抗力等»] }]

-- 导出 · 平台决定终止开放平台服务时，平台应提前公告或站内通知、合理期提供导出已上传能力及相关数据便利
def paragraph_11424 : Clause :=
  clause 11424 "12.2" "9db456038596dc78" [
    express .provider .duty .user [.«提前公告或站内通知», .«合理期提供导出已上传能力及相关数据便利»]
      { required := [.«平台决定终止开放平台服务»] }]

-- 注销 · 用户可随时停用并申请注销
def paragraph_11489 : Clause :=
  clause 11489 "12.3" "b3bb2a3e2f1e108c" [
    express .user .permission .provider [.«随时停用并申请注销»],
    express .provider .duty .user [.«依法处理相关用户数据»] { required := [.«账号已注销»] }]

-- 下架 · 用户可申请下架暂停展示或删除已发布能力
def paragraph_11543 : Clause :=
  clause 11543 "12.4" "e7e3b41af46d8b2d" [
    express .user .permission .provider [.«申请下架暂停展示或删除已发布能力»],
    express .parties .effect .provider [.«未安装终端用户无法再浏览安装»]
      { required := [.«能力已下架»],
        excluded := [.«已安装»] },
    express .provider .permission .user [.«安排继续使用更新或其他合理处理»] { required := [.«能力已下架», .«已安装»] },
    express .user .duty .provider [.«配合并妥善处理既有用户权益»] { required := [.«能力已下架», .«开发者»] }]

-- 存续 · 协议终止时，双方对应的效果为知产授权数据合规保密违约责任限制与争议等继续有效
def paragraph_11665 : Clause :=
  clause 11665 "12.5" "6ee70dec9e256e70" [
    express .parties .effect .provider [.«知产授权数据合规保密违约责任限制与争议等继续有效»] { required := [.«协议终止»] }]

-- 收费 · 双方对应的效果为目前提交发布安装使用免费
def paragraph_11737 : Clause :=
  clause 11737 "13.1" "f976ed753de2b291" [
    express .parties .effect .provider [.«目前提交发布安装使用免费»],
    express .provider .possibility .user [.«开通收费分成付费订阅等»],
    express .parties .priority .provider [.«开通后依商业化规则»]
      { required := [.«已商业化»] }
      (takesPriority := ["第13章第1项"]),
    express .external .possibility .provider [.«依赖服务独立收费»],
    express .user .duty .external [.«由使用者与第三方自行协商交易安排»] { required := [.«依赖第三方收费»] },
    express .provider .effect .user [.«不参与定价结算支付»]
      { required := [.«依赖第三方收费»],
        excluded := [.«平台另行公示明确代收»] },
    express .provider .disclaimer .user [.«第三方费用及纠纷»]
      { required := [.«依赖第三方收费»],
        excluded := [.«强制法另定», .«平台另行公示明确代收»] },
    express .user .advice .provider [.«使用前审阅费用提示与第三方条款»]] (needs := ["第13章第1项"])

-- 确认 · 开通商业化功能时，平台应另行公示计费分成退款税票等并在用户开通前取得确认
def paragraph_12043 : Clause :=
  clause 12043 "13.2" "9c86a767bd0efdb5" [
    express .provider .duty .user [.«另行公示计费分成退款税票等并在用户开通前取得确认»] { required := [.«开通商业化功能»] },
    express .provider .permission .user [.«依规则作为销售方销售并披露开发者信息»] { required := [.«用户上传能力收费»] },
    express .user .duty .provider [.«负质量保证售后等法定义务»] { required := [.«开发者», .«用户上传能力收费»] },
    express .provider .liability .user [.«依法承担销售者责任»] { required := [.«平台为销售方»] },
    express .provider .disclaimer .user [.«开通时间形式或收益承诺»] { excluded := [.«双方另约», .«平台另行公示»] }]

-- 自营 · 自行商业合作时，用户应依法依规则真实准确披露交易并自负质量售后税票等义务
def paragraph_12285 : Clause :=
  clause 12285 "13.3" "eeca2b205c6c72d1" [
    express .user .duty .provider [.«依法依规则真实准确披露交易并自负质量售后税票等义务»] { required := [.«自行商业合作»] }]

-- 接口 · 平台可依规则与文档适时开通接口收费或其他商业安排
def paragraph_12374 : Clause :=
  clause 12374 "13.4" "671970693599beb0" [
    express .provider .permission .user [.«依规则与文档适时开通接口收费或其他商业安排»],
    express .provider .disclaimer .user [.«接口开通时间范围水平收益保证»]]

-- 修订 · 平台有权因业务发展或监管要求修订
def paragraph_12492 : Clause :=
  clause 12492 "14.1" "ca0900170ba030be" [
    express .provider .power .user [.«因业务发展或监管要求修订»],
    express .provider .duty .user [.«通过公告站内邮件等公布»] { required := [.«修订协议»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«生效后继续使用»] }]

-- 管辖 · 双方对应的效果为适用中国大陆法律
def paragraph_12577 : Clause :=
  clause 12577 "14.2" "9d2f4f9f87205781" [
    express .parties .effect .provider [.«适用中国大陆法律»],
    express .parties .duty .provider [.«先行协商»] { required := [.«本协议争议»] },
    express .parties .permission .provider [.«向杭州余杭有管辖权法院诉讼»] { required := [.«本协议争议», .«协商不成»] }]

-- 分割 · 个别无效不可执行时，双方对应的效果为不影响其他条款无效款最接近原意合法替代
def paragraph_12683 : Clause :=
  clause 12683 "14.3" "f4f9e5a88e39d43d" [
    express .parties .effect .provider [.«不影响其他条款无效款最接近原意合法替代»] { required := [.«个别无效不可执行»] }]

-- 放弃 · 双方对应的效果为未行迟行权不视为放弃
def paragraph_12747 : Clause :=
  clause 12747 "14.4" "99b391bf6303074d" [
    express .parties .effect .provider [.«未行迟行权不视为放弃»]]

-- 送达 · 平台可经站内页面公告邮件登记方式等通知
def paragraph_12790 : Clause :=
  clause 12790 "14.5" "5fb9baf84468d7b9" [
    express .provider .permission .user [.«经站内页面公告邮件登记方式等通知»],
    express .parties .effect .provider [.«视为送达»] { alternatives := [.«成功发出», .«公告已发布»] },
    express .user .duty .provider [.«保持联系方式有效畅通»],
    express .user .liability .provider [.«承担失效或未更新导致未达后果»] { required := [.«失效或未更新致未达»] }]

-- 转让 · 已通知用户时，平台有权转让部分全部权义给关联公司
def paragraph_12940 : Clause :=
  clause 12940 "14.6" "6d718f23c1055139" [
    express .provider .power .user [.«转让部分全部权义给关联公司»] { required := [.«已通知用户»] },
    express .parties .effect .provider [.«受让方承继权义»] { required := [.«已转让»] }]

-- 联系 · 双方对应的效果为联络邮箱为钉钉团队邮箱
def paragraph_12999 : Clause :=
  clause 12999 "14.7" "b8029bf12be0d25d" [
    express .parties .effect .provider [.«联络邮箱为钉钉团队邮箱»]]

def agreement : Agreement where
  version := "alibaba-qwenwork-platform-cn-b8472df3ce3fe951"
  operator := "钉钉科技有限公司、钉钉（中国）信息技术有限公司"
  clauses := [
    paragraph_58, paragraph_74, paragraph_318, paragraph_436,
    paragraph_534, paragraph_562, paragraph_728, paragraph_764,
    paragraph_839, paragraph_895, paragraph_986, paragraph_1035,
    paragraph_1063, paragraph_1189, paragraph_1303, paragraph_1384,
    paragraph_1465, paragraph_1499, paragraph_1619, paragraph_1760,
    paragraph_1843, paragraph_1904, paragraph_2069, paragraph_2169,
    paragraph_2258, paragraph_2314, paragraph_2458, paragraph_2503,
    paragraph_2564, paragraph_2937, paragraph_3074, paragraph_3157,
    paragraph_3233, paragraph_3612, paragraph_3747, paragraph_3805,
    paragraph_4017, paragraph_4047, paragraph_4083, paragraph_4137,
    paragraph_4193, paragraph_4224, paragraph_4298, paragraph_4356,
    paragraph_4640, paragraph_4807, paragraph_4973, paragraph_5118,
    paragraph_5188, paragraph_5232, paragraph_5329, paragraph_5440,
    paragraph_5510, paragraph_5659, paragraph_5916, paragraph_6176,
    paragraph_6392, paragraph_6472, paragraph_6493, paragraph_6513,
    paragraph_6540, paragraph_6550, paragraph_6588, paragraph_6735,
    paragraph_6923, paragraph_7019, paragraph_7166, paragraph_7274,
    paragraph_7412, paragraph_7953, paragraph_7991, paragraph_8026,
    paragraph_8059, paragraph_8076, paragraph_8098, paragraph_8165,
    paragraph_8175, paragraph_8212, paragraph_8238, paragraph_8282,
    paragraph_8333, paragraph_8373, paragraph_8385, paragraph_8409,
    paragraph_8443, paragraph_8538, paragraph_8574, paragraph_8610,
    paragraph_8652, paragraph_8702, paragraph_8748, paragraph_8889,
    paragraph_9027, paragraph_9155, paragraph_9300, paragraph_9565,
    paragraph_9615, paragraph_9634, paragraph_9661, paragraph_9699,
    paragraph_9734, paragraph_9851, paragraph_9992, paragraph_10068,
    paragraph_10211, paragraph_10324, paragraph_10422, paragraph_10474,
    paragraph_10510, paragraph_10548, paragraph_10585, paragraph_10627,
    paragraph_10664, paragraph_10725, paragraph_10875, paragraph_10913,
    paragraph_10927, paragraph_10941, paragraph_10964, paragraph_10983,
    paragraph_11004, paragraph_11144, paragraph_11259, paragraph_11360,
    paragraph_11424, paragraph_11489, paragraph_11543, paragraph_11665,
    paragraph_11737, paragraph_12043, paragraph_12285, paragraph_12374,
    paragraph_12492, paragraph_12577, paragraph_12683, paragraph_12747,
    paragraph_12790, paragraph_12940, paragraph_12999]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3
