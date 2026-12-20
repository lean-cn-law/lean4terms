import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3

open Lean4Terms.Agreements

-- 欢迎 · 造点入口
def paragraph_60 : Clause :=
  clause 60 "@60" "a9a2c9f981e07420" [] (reason := "造点入口")

-- 产品 · 平台对应的效果为经应用官网提供图视频特效生成修图发布和交流
def paragraph_70 : Clause :=
  clause 70 "@70" "650e8271afe97aad" [
    express .provider .effect .user [.«经应用官网提供图视频特效生成修图发布和交流»]]

-- 主体 · 注册登录使用均属协议所称使用
def paragraph_237 : Clause :=
  clause 237 "1" "e84c39cb403e8aba" [] (reason := "注册登录使用均属协议所称使用")

-- 并入 · 双方对应的效果为隐私及历次和未来相关约定活动规则公告说明站内信同等有效
def paragraph_343 : Clause :=
  clause 343 "2" "c73f0e35b1323406" [
    express .parties .effect .provider [.«隐私及历次和未来相关约定活动规则公告说明站内信同等有效»]]
    (needs := ["造点隐私政策@AZDP", "平台规则"])

-- 提示 · 用户应使用前读懂免责许可信息专项服务和争议条款
def paragraph_454 : Clause :=
  clause 454 "3" "e269ae9740ea8e86" [
    express .user .duty .provider [.«使用前读懂免责许可信息专项服务和争议条款»],
    express .minor .duty .provider [.«由法定监护人陪同审阅»] { required := [.«未满十八岁»] },
    express .provider .duty .user [.«重要内容加粗提示»]]

-- 变更 · 下载或安装或打开或注册或登录或使用时，用户对应的效果为视为已读懂同意受约束
def paragraph_610 : Clause :=
  clause 610 "4" "910d6ae38bf14d04" [
    express .user .effect .provider [.«视为已读懂同意受约束»]
      { alternatives := [.«下载», .«安装», .«打开», .«注册», .«登录», .«使用»] },
    express .provider .power .user [.«不定期更新协议»]
      { alternatives := [.«法规变化», .«维护交易秩序», .«保护消费者», .«业务变化»] },
    express .provider .effort .user [.«至少提前七日公告或其他合理通知»] { required := [.«实质影响用户权义的变更»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受最新约束»] { required := [.«继续使用»] }]

-- 年龄 · 成年人为主，未成年人适用附加条件
def paragraph_852 : Clause :=
  clause 852 "5" "dec2c85cceb0b08a" [
    express .minor .duty .provider [.«监护人陪同审阅»] { required := [.«未满十八岁»] },
    express .minor .ban .provider [.«使用充值消费服务»]
      { required := [.«未满十八岁»],
        excluded := [.«监护人明示同意»] },
    express .guardian .duty .provider [.«切实履行监护职责»]]

-- 咨询 · 有协议疑问意见建议时，用户可经客户端意见反馈页联系
def paragraph_952 : Clause :=
  clause 952 "6" "4a91e0f070c3469c" [
    express .user .permission .provider [.«经客户端意见反馈页联系»] { required := [.«有协议疑问意见建议»] }]

-- 范围 · 双方对应的效果为适用于造点产品服务功能
def paragraph_1013 : Clause :=
  clause 1013 "1@1013" "380826618002bf69" [
    express .parties .effect .provider [.«适用于造点产品服务功能»]]

-- 标题 · 双方对应的效果为标题不影响或限制解释
def paragraph_1040 : Clause :=
  clause 1040 "2@1040" "eda3f6778bbc9b76" [
    express .parties .effect .provider [.«标题不影响或限制解释»],
    express .user .advice .provider [.«细读具体表述»]]

-- 可分 · 条款全部或部分无效或不可执行时，双方对应的效果为其余有效且有约束力
def paragraph_1114 : Clause :=
  clause 1114 "3@1114" "a7f2d77ffda479dc" [
    express .parties .effect .provider [.«其余有效且有约束力»] { required := [.«条款全部或部分无效或不可执行»] }]

-- 第三方 · 因产品服务运营需要时，平台有权单方交第三方提供运营
def paragraph_1165 : Clause :=
  clause 1165 "4@1165" "5e1c1b2ae22bb94b" [
    express .provider .power .user [.«单方交第三方提供运营»] { required := [.«因产品服务运营需要»] },
    express .user .duty .provider [.«遵守本协议及第三方条款并阅读所示文件»] { required := [.«使用第三方服务»] },
    express .user .effect .provider [.«与关联方第三方权义亦受本协议平台规则约束»] { required := [.«接受相关服务»] },
    express .provider .duty .user [.«要求关联方和第三方依法保护权益»]] (needs := ["第三方规则"])

-- 功能 · 平台对应的效果为以AI模型生成图片视频特效并供编辑发布互动
def paragraph_1394 : Clause :=
  clause 1394 "1@1394" "13248b4f197d298d" [
    express .provider .effect .user [.«以AI模型生成图片视频特效并供编辑发布互动»]] (needs := ["造点隐私政策@AZDP"])

-- 许可 · 为使用本服务时，用户可以客户端官网或夸克模块个人可撤销不可转让非独占非商业使用
def paragraph_1518 : Clause :=
  clause 1518 "2@1518" "88b17fee57d4124f" [
    express .user .permission .provider [.«以客户端官网或夸克模块个人可撤销不可转让非独占非商业使用»]
      { required := [.«为使用本服务»] },
    express .user .ban .provider [.«为服务外目的使用造点»]]

-- 保留 · 排除事先书面授权许可时，用户不得商业复制散发销售预装捆绑等
def paragraph_1622 : Clause :=
  clause 1622 "3@1622" "6d9d5b7b170d7912" [
    express .user .ban .provider [.«商业复制散发销售预装捆绑等»] { excluded := [.«事先书面授权许可»] },
    express .provider .effect .user [.«保留未明授权且未行使不放弃»],
    express .user .duty .provider [.«另取书面许可»] { required := [.«行使保留权利»] },
    express .user .ban .provider [.«未授权改编复制传播爬虫镜像等»] { excluded := [.«事先明示书面授权»] }]

-- 更新 · 平台尽力开发新服务并更新含替换中止终止
def paragraph_1817 : Clause :=
  clause 1817 "4@1817" "140e0e97e21fbea0" [
    express .provider .effort .user [.«开发新服务并更新含替换中止终止»],
    express .provider .possibility .user [.«更新服务改变限制部分功能»]
      { alternatives := [.«安全稳定需要», .«合法经营需要», .«整体运营需要»] },
    express .provider .disclaimer .user [.«最新服务保证»] { required := [.«选择不更新»] },
    express .user .liability .provider [.«不更新带来的损失»] { required := [.«选择不更新»] }]

-- 渠道 · 用户应经授权市场官网或夸克模块获取服务
def paragraph_2021 : Clause :=
  clause 2021 "5@2021" "8feaa40ee46a8c4b" [
    express .user .duty .provider [.«经授权市场官网或夸克模块获取服务»],
    express .provider .disclaimer .user [.«正版及正常使用保证»] { required := [.«非正规下载»] },
    express .provider .disclaimer .user [.«赔偿补偿责任»]
      { required := [.«非官方版本使用致损»],
        excluded := [.«法律明确规定»] }]

-- 登录 · 使用造点时，用户应用手机号注册核验登录夸克并遵守账号规则
def paragraph_2216 : Clause :=
  clause 2216 "1@2216" "668b79bde28f9839" [
    express .user .duty .provider [.«用手机号注册核验登录夸克并遵守账号规则»] { required := [.«使用造点»] },
    express .user .permission .provider [.«以夸克账号登录使用»]
      { required := [.«已完成夸克账号注册»] }]
    (needs := ["夸克用户协议@AKK"])

-- 信息 · 用户应保证真实有效及时更新
def paragraph_2384 : Clause :=
  clause 2384 "2@2384" "49725089257bed44" [
    express .user .duty .provider [.«保证真实有效及时更新»],
    express .provider .duty .user [.«依法适时核实»] { required := [.«法律明示要求核实»] },
    express .user .duty .provider [.«提供最新真实完成有效信息»] { required := [.«法律明示要求核实»] }]

-- 保管 · 用户应保管账号及造点使用权
def paragraph_2490 : Clause :=
  clause 2490 "3@2490" "ca6900778818cd44" [
    express .user .duty .provider [.«保管账号及造点使用权»],
    express .user .liability .provider [.«账号及产品项下一切活动全部责任»]]

-- 自用 · 用户不得赠借租转售或许可他人使用账号
def paragraph_2538 : Clause :=
  clause 2538 "4@2538" "c1b3445143ffdf6f" [
    express .user .ban .provider [.«赠借租转售或许可他人使用账号»],
    express .provider .power .user [.«暂停或终止账号服务»] { required := [.«有合理理由认为非注册者使用»] },
    express .user .liability .provider [.«自身原因致被盗损失»],
    express .user .duty .provider [.«立即通知»] { required := [.«发现他人未许可使用»] }]

-- 销号 · 本人账号时，用户可在手机我的账号与安全在线申请注销
def paragraph_2720 : Clause :=
  clause 2720 "5@2720" "320a89a07dbcbf87" [
    express .user .permission .provider [.«在手机我的账号与安全在线申请注销»] { required := [.«本人账号»] },
    express .user .duty .provider [.«依流程核验权属»] { required := [.«申请注销»] },
    express .provider .duty .user [.«及时处理»] { required := [.«收到注销申请»] },
    express .provider .duty .user [.«删除或匿名化账号内信息»]
      { required := [.«账号注销删除»],
        excluded := [.«法规或规范另定保存时间或处理方式»] },
    express .user .effect .provider [.«无法登录找回内容信息»] { required := [.«账号注销删除»] },
    express .user .liability .provider [.«注销前行为相应责任»]
      { required := [.«账号注销删除»] }]
    (needs := ["夸克账号注销协议@AKX"])

-- 输入 · 使用造点时，用户应尊重隐私道德注意安全确保合法自有或已授权不侵权益
def paragraph_3028 : Clause :=
  clause 3028 "1@3028" "14bc2527888bcbda" [
    express .user .duty .provider [.«尊重隐私道德注意安全确保合法自有或已授权不侵权益»] { required := [.«使用造点»] },
    express .user .ban .provider [.«未授权个人信息保密资料或其他内容»]
      { required := [.«使用造点»] } (ways := [.input, .share])]

-- 制作 · 已完成实名时，用户可制作发布视频图片特效等
def paragraph_3217 : Clause :=
  clause 3217 "2@3217" "0f66b53634d9d6dd" [
    express .user .permission .provider [.«制作发布视频图片特效等»] { required := [.«已完成实名»] },
    express .user .duty .provider [.«确保发布内容无论公开与否均合法»] { required := [.«发布内容»] }]

-- 违法 · 用户不得下列违法违规内容
def paragraph_3313 : Clause :=
  clause 3313 "3@3313" "f05ad4d04b28c10f" [
    express .user .ban .provider [.«下列违法违规内容»] (ways := [.input, .output, .make, .copy, .publish, .distribute])]

-- 原则 · 用户不得反对宪法基本原则
def paragraph_3351 : Clause :=
  clause 3351 "3(1)" "7d333d2df518d40a" [
    express .user .ban .provider [.«反对宪法基本原则»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 安全 · 用户不得危害国家安全泄密颠覆分裂
def paragraph_3368 : Clause :=
  clause 3368 "3(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«危害国家安全泄密颠覆分裂»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 国家 · 用户不得损害国家荣誉利益
def paragraph_3401 : Clause :=
  clause 3401 "3(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 英烈 · 用户不得歪曲丑化亵渎否定英烈事迹精神或侵害其姓名肖像名誉荣誉
def paragraph_3416 : Clause :=
  clause 3416 "3(4)" "3642e9319d00876d" [
    express .user .ban .provider [.«歪曲丑化亵渎否定英烈事迹精神或侵害其姓名肖像名誉荣誉»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 恐怖 · 用户不得宣扬恐怖极端主义或煽动相关活动
def paragraph_3473 : Clause :=
  clause 3473 "3(5)" "771180e53520e6f2" [
    express .user .ban .provider [.«宣扬恐怖极端主义或煽动相关活动»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 民族 · 用户不得宣扬民族仇恨歧视破坏民族团结
def paragraph_3507 : Clause :=
  clause 3507 "3(6)" "d572db0553bc3905" [
    express .user .ban .provider [.«宣扬民族仇恨歧视破坏民族团结»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教迷信
def paragraph_3531 : Clause :=
  clause 3531 "3(7)" "c65db3a8e137f72c" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 虚假 · 用户不得编造散布谣言虚假信息扰乱经济社会秩序破坏稳定
def paragraph_3555 : Clause :=
  clause 3555 "3(8)" "a5d0241dc79869d7" [
    express .user .ban .provider [.«编造散布谣言虚假信息扰乱经济社会秩序破坏稳定»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 违法 · 用户不得散布淫秽色情赌博暴力凶杀恐怖或教唆犯罪
def paragraph_3592 : Clause :=
  clause 3592 "3(9)" "59c7212cb65087cf" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖或教唆犯罪»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 侵权 · 用户不得侮辱诽谤侵害名誉隐私肖像知识产权等
def paragraph_3626 : Clause :=
  clause 3626 "3(10)" "d26fe40254b054f5" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私肖像知识产权等»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 广告 · 用户不得违反互联网广告法规的商业广告
def paragraph_3669 : Clause :=
  clause 3669 "3(11)" "52231192b49d3b5c" [
    express .user .ban .provider [.«违反互联网广告法规的商业广告»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 其他 · 用户不得法律行政法规禁止的其他内容
def paragraph_3693 : Clause :=
  clause 3693 "3(12)" "b6d318776181f61a" [
    express .user .ban .provider [.«法律行政法规禁止的其他内容»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [3313])

-- 不良 · 用户不得下列不良内容
def paragraph_3713 : Clause :=
  clause 3713 "4@3713" "3023f0d56fc40c5a" [
    express .user .ban .provider [.«下列不良内容»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«主动抵制下列不良内容»]]

-- 标题 · 用户不得夸张标题与内容严重不符
def paragraph_3759 : Clause :=
  clause 3759 "4(1)" "84b1dac153a22414" [
    express .user .ban .provider [.«夸张标题与内容严重不符»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«夸张标题与内容严重不符»] (ways := [.resistSpread])] (sources := [3713])

-- 炒作 · 用户不得炒作绯闻丑闻劣迹等
def paragraph_3781 : Clause :=
  clause 3781 "4(2)" "592c6ea11dfff5e5" [
    express .user .ban .provider [.«炒作绯闻丑闻劣迹等»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«炒作绯闻丑闻劣迹等»] (ways := [.resistSpread])] (sources := [3713])

-- 灾难 · 用户不得自然灾害重大事故等虚假信息
def paragraph_3798 : Clause :=
  clause 3798 "4(3)" "043c66866030b584" [
    express .user .ban .provider [.«自然灾害重大事故等虚假信息»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«自然灾害重大事故等虚假信息»] (ways := [.resistSpread])] (sources := [3713])

-- 暗示 · 用户不得易致性联想内容
def paragraph_3820 : Clause :=
  clause 3820 "4(4)" "3925e0f6884bcbe8" [
    express .user .ban .provider [.«易致性联想内容»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«易致性联想内容»] (ways := [.resistSpread])] (sources := [3713])

-- 不适 · 用户不得血腥惊悚残忍等致身心不适
def paragraph_3844 : Clause :=
  clause 3844 "4(5)" "fc98e3f52b9885c0" [
    express .user .ban .provider [.«血腥惊悚残忍等致身心不适»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«血腥惊悚残忍等致身心不适»] (ways := [.resistSpread])] (sources := [3713])

-- 歧视 · 用户不得煽动人群地域等歧视
def paragraph_3867 : Clause :=
  clause 3867 "4(6)" "1bbacc40b5d6b000" [
    express .user .ban .provider [.«煽动人群地域等歧视»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«煽动人群地域等歧视»] (ways := [.resistSpread])] (sources := [3713])

-- 低俗 · 用户不得宣扬低俗庸俗媚俗
def paragraph_3885 : Clause :=
  clause 3885 "4(7)" "1983741db3482ca8" [
    express .user .ban .provider [.«宣扬低俗庸俗媚俗»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«宣扬低俗庸俗媚俗»] (ways := [.resistSpread])] (sources := [3713])

-- 诱导 · 用户不得可能引发未成年人模仿不安全不道德行为或诱导不良嗜好
def paragraph_3903 : Clause :=
  clause 3903 "4(8)" "d750902b8567874e" [
    express .user .ban .provider [.«可能引发未成年人模仿不安全不道德行为或诱导不良嗜好»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«可能引发未成年人模仿不安全不道德行为或诱导不良嗜好»] (ways := [.resistSpread])] (sources := [3713])

-- 网暴 · 用户不得暴力恐吓威胁和网络暴力
def paragraph_3945 : Clause :=
  clause 3945 "4(9)" "6648123e49f0c5b6" [
    express .user .ban .provider [.«暴力恐吓威胁和网络暴力»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«暴力恐吓威胁和网络暴力»] (ways := [.resistSpread])] (sources := [3713])

-- 秽语 · 用户不得散布污言秽语损害公序良俗
def paragraph_3972 : Clause :=
  clause 3972 "4(10)" "8a0c9e8aeb41ed91" [
    express .user .ban .provider [.«散布污言秽语损害公序良俗»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«散布污言秽语损害公序良俗»] (ways := [.resistSpread])] (sources := [3713])

-- 其他 · 用户不得其他违反法律政策公序或可能干扰运营侵害他人权益内容
def paragraph_3994 : Clause :=
  clause 3994 "4(11)" "70d8b4f9bd6c6f2e" [
    express .user .ban .provider [.«其他违反法律政策公序或可能干扰运营侵害他人权益内容»] (ways := [.input, .output, .make, .copy, .publish]),
    express .user .duty .provider [.«其他违反法律政策公序或可能干扰运营侵害他人权益内容»] (ways := [.resistSpread])] (sources := [3713])

-- 危险 · 用户不得高危及危害表演者或他人身心健康内容
def paragraph_4048 : Clause :=
  clause 4048 "5@4048" "6514937c049c1bac" [
    express .user .ban .provider [.«高危及危害表演者或他人身心健康内容»] (ways := [.input, .output, .make, .copy, .publish, .distribute])]

-- 暴力 · 用户不得暴力或自残内容
def paragraph_4100 : Clause :=
  clause 4100 "5(1)" "ef3ca9d527eba68a" [
    express .user .ban .provider [.«暴力或自残内容»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [4048])

-- 表演 · 用户不得威胁生命健康危险器械表演或危及人身财产
def paragraph_4119 : Clause :=
  clause 4119 "5(2)" "97ebf332544c7b8f" [
    express .user .ban .provider [.«威胁生命健康危险器械表演或危及人身财产»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [4048])

-- 诱导 · 用户不得怂恿诱导参加可能致伤亡危险活动
def paragraph_4167 : Clause :=
  clause 4167 "5(3)" "ef1f314f5aae864f" [
    express .user .ban .provider [.«怂恿诱导参加可能致伤亡危险活动»] (ways := [.input, .output, .make, .copy, .publish, .distribute])] (sources := [4048])

-- 技术 · 用户承担的责任为使用造点的行为责任
def paragraph_4201 : Clause :=
  clause 4201 "6@4201" "0e556bb6fcb7815f" [
    express .user .liability .provider [.«使用造点的行为责任»],
    express .user .effect .provider [.«后列禁令有例外»] { alternatives := [.«法律允许», .«造点事先书面许可»] }]

-- 插件 · 排除法律允许或造点事先书面许可时，用户不得以未授权插件外挂等影响正常运行
def paragraph_4276 : Clause :=
  clause 4276 "6(1)" "3fd7195c1028554b" [
    express .user .ban .provider [.«以未授权插件外挂等影响正常运行»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 网络 · 排除法律允许或造点事先书面许可时，用户不得危害计算机网络安全
def paragraph_4346 : Clause :=
  clause 4346 "6(2)" "ccecb973b6c669e4" [
    express .user .ban .provider [.«危害计算机网络安全»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 侵入 · 排除法律允许或造点事先书面许可时，用户不得非法侵入干扰他网窃取网络数据
def paragraph_4389 : Clause :=
  clause 4389 "6@4389" "958e02731b33a127" [
    express .user .ban .provider [.«非法侵入干扰他网窃取网络数据»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 工具 · 排除法律允许或造点事先书面许可时，用户不得提供专用危害网络安全程序工具
def paragraph_4432 : Clause :=
  clause 4432 "6@4432" "c61331484c972bac" [
    express .user .ban .provider [.«提供专用危害网络安全程序工具»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 帮助 · 排除法律允许或造点事先书面许可时，用户不得明知危害网络安全仍提供技术推广支付等帮助
def paragraph_4487 : Clause :=
  clause 4487 "6@4487" "049c701a313bfd1f" [
    express .user .ban .provider [.«明知危害网络安全仍提供技术推广支付等帮助»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 访问 · 排除法律允许或造点事先书面许可时，用户不得未许可使用数据进入服务器账号
def paragraph_4532 : Clause :=
  clause 4532 "6@4532" "8121e044d12f49d9" [
    express .user .ban .provider [.«未许可使用数据进入服务器账号»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 改动 · 排除法律允许或造点事先书面许可时，用户不得未经允许进入网络系统增删修改存储信息
def paragraph_4561 : Clause :=
  clause 4561 "6@4561" "6e3bb5a565a457e2" [
    express .user .ban .provider [.«未经允许进入网络系统增删修改存储信息»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 探测 · 排除法律允许或造点事先书面许可时，用户不得未许可探查扫描测试破坏系统或网络安全
def paragraph_4602 : Clause :=
  clause 4602 "6@4602" "a85912a2a6038ab0" [
    express .user .ban .provider [.«未许可探查扫描测试破坏系统或网络安全»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 干扰 · 排除法律允许或造点事先书面许可时，用户不得试图干扰运行故意传播恶意程序病毒等
def paragraph_4639 : Clause :=
  clause 4639 "6@4639" "8f0893494a9ecd42" [
    express .user .ban .provider [.«试图干扰运行故意传播恶意程序病毒等»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 数据 · 排除法律允许或造点事先书面许可时，用户不得伪造网络数据包全部或部分名称
def paragraph_4693 : Clause :=
  clause 4693 "6@4693" "f678518a8b64ca28" [
    express .user .ban .provider [.«伪造网络数据包全部或部分名称»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 注册 · 排除法律允许或造点事先书面许可时，用户不得恶意频繁批量注册
def paragraph_4718 : Clause :=
  clause 4718 "6@4718" "5f3083d64b9d32ea" [
    express .user .ban .provider [.«恶意频繁批量注册»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4346])

-- 逆向 · 排除法律允许或造点事先书面许可时，用户不得逆向汇编编译尝试发现源代码
def paragraph_4749 : Clause :=
  clause 4749 "6(3)" "582a4fb393b79211" [
    express .user .ban .provider [.«逆向汇编编译尝试发现源代码»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 系统 · 排除法律允许或造点事先书面许可时，用户不得获取复制修改增删挂接交互或系统数据创作衍生品
def paragraph_4787 : Clause :=
  clause 4787 "6(4)" "06399a615e39fc75" [
    express .user .ban .provider [.«获取复制修改增删挂接交互或系统数据创作衍生品»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 保护 · 排除法律允许或造点事先书面许可时，用户不得删知识产权信息或改删避开保护措施
def paragraph_4904 : Clause :=
  clause 4904 "6(5)" "6510804b90899bbd" [
    express .user .ban .provider [.«删知识产权信息或改删避开保护措施»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 作品 · 排除法律允许或造点事先书面许可时，用户不得使用租借复制修改链接转载汇编发表出版镜像平台享权或他人发布内容
def paragraph_4950 : Clause :=
  clause 4950 "6(6)" "e05feceefb59bcf3" [
    express .user .ban .provider [.«使用租借复制修改链接转载汇编发表出版镜像平台享权或他人发布内容»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 交易 · 排除法律允许或造点事先书面许可时，用户不得以账号参与非法或可能非法活动交易
def paragraph_5019 : Clause :=
  clause 5019 "6(7)" "1b333666d68c52eb" [
    express .user .ban .provider [.«以账号参与非法或可能非法活动交易»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 其他 · 排除法律允许或造点事先书面许可时，用户不得其他违反法律协议平台规则及侵权行为
def paragraph_5080 : Clause :=
  clause 5080 "6(8)" "a3187ffa4b0ca5d6" [
    express .user .ban .provider [.«其他违反法律协议平台规则及侵权行为»]
      { excluded := [.«法律允许», .«造点事先书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [4201])

-- 信息 · 排除造点书面许可时，任何人不得下列信息内容行为
def paragraph_5119 : Clause :=
  clause 5119 "7" "64a7281ad712611a" [
    express .anyone .ban .provider [.«下列信息内容行为»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])]

-- 竞争 · 排除造点书面许可时，任何人不得为推广获客混淆等不正当竞争目的使用造点信息
def paragraph_5167 : Clause :=
  clause 5167 "7(1)" "f275555c8f226243" [
    express .anyone .ban .provider [.«为推广获客混淆等不正当竞争目的使用造点信息»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 站外 · 排除造点书面许可时，任何人不得擅自编辑整理改编后在源页外展示
def paragraph_5224 : Clause :=
  clause 5224 "7(2)" "204e0d14c32dd3cb" [
    express .anyone .ban .provider [.«擅自编辑整理改编后在源页外展示»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 劫持 · 排除造点书面许可时，任何人不得以技术手段修改劫持导流遮挡插入弹窗妨碍使用等
def paragraph_5269 : Clause :=
  clause 5269 "7(3)" "33a1d9cb204a6e58" [
    express .anyone .ban .provider [.«以技术手段修改劫持导流遮挡插入弹窗妨碍使用等»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 取得 · 排除造点书面许可时，任何人不得以不正当方式盗取监视复制传播展示镜像上传下载使用信息
def paragraph_5336 : Clause :=
  clause 5336 "7(4)" "81763c6c5e9d12a6" [
    express .anyone .ban .provider [.«以不正当方式盗取监视复制传播展示镜像上传下载使用信息»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 隐藏 · 排除造点书面许可时，任何人不得隐改标识或用户信息使用传播内容
def paragraph_5412 : Clause :=
  clause 5412 "7(5)" "eddac47626f4cacb" [
    express .anyone .ban .provider [.«隐改标识或用户信息使用传播内容»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 统计 · 排除造点书面许可时，任何人不得以未授权获取信息统计热词分类点击阅读等
def paragraph_5451 : Clause :=
  clause 5451 "7(6)" "3697c67592e4bb77" [
    express .anyone .ban .provider [.«以未授权获取信息统计热词分类点击阅读等»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 商用 · 排除造点书面许可时，任何人不得书面授权外销售商用或提供允许第三方使用
def paragraph_5496 : Clause :=
  clause 5496 "7(7)" "8ce7f14e8764a5e6" [
    express .anyone .ban .provider [.«书面授权外销售商用或提供允许第三方使用»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 干扰 · 排除造点书面许可时，任何人不得影响使用量篡改等干扰数据
def paragraph_5557 : Clause :=
  clause 5557 "7(8)" "a6dacd10c57b6380" [
    express .anyone .ban .provider [.«影响使用量篡改等干扰数据»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 兜底 · 排除造点书面许可时，任何人不得其他非法获取使用造点信息内容
def paragraph_5596 : Clause :=
  clause 5596 "7(9)" "ee2fe37e5842bc92" [
    express .anyone .ban .provider [.«其他非法获取使用造点信息内容»]
      { excluded := [.«造点书面许可»] } (ways := [.direct, .assist])] (sources := [5119])

-- 审核 · 平台有权技术或人工安全审核输入输出等
def paragraph_5621 : Clause :=
  clause 5621 "8" "8070d8134d0b0bc1" [
    express .provider .power .user [.«技术或人工安全审核输入输出等»],
    express .user .liability .provider [.«账号一切法律行为含发布内容和后果全部责任»],
    express .user .ban .provider [.«违反中国法律法规规章条例等有效规范»]]

-- 参考 · 用户不得将输出作为专业意见商业用途或其他目的
def paragraph_5772 : Clause :=
  clause 5772 "9" "a476ebc9039fc5cc" [
    express .user .ban .provider [.«将输出作为专业意见商业用途或其他目的»] (reading := .directReference),
    express .user .ban .provider [.«将输出作为专业意见商业用途或其他目的»]
      { excluded := [.«其他条款明确允许该用途»] } (reading := .limitedUse),
    express .user .advice .provider [.«咨询专业人士»] { required := [.«可能有重大影响»] },
    express .user .liability .provider [.«根据输出判断选择和操作一切后果风险»]]

-- 承诺 · 使用造点时，用户应确保自有或获同意授权且指令处理生成不侵权
def paragraph_5945 : Clause :=
  clause 5945 "10" "a065b851ad7a0925" [
    express .user .duty .provider [.«确保自有或获同意授权且指令处理生成不侵权»]
      { required := [.«使用造点»] } (ways := [.upload, .make, .distribute]),
    express .user .duty .provider [.«积极采取一切可能措施避免平台及伙伴损失»] { required := [.«造点用户侵权致平台或伙伴面临投诉等损失»] }]

-- 标志 · 排除造点书面许可时，任何人不得直接间接盗取造点信息、删除改编电子权利信息、删除隐匿改编专利商标标识权属声明
def paragraph_6202 : Clause :=
  clause 6202 "11" "1f25a42e26363f01" [
    express .anyone .ban .provider [.«直接间接盗取造点信息», .«删除改编电子权利信息», .«删除隐匿改编专利商标标识权属声明»]
      { excluded := [.«造点书面许可»] }]

-- 处理 · 有合理理由认为违反或可能违反约定时，平台有权不预告终止全部或部分服务并追责
def paragraph_6403 : Clause :=
  clause 6403 "12" "51a992473abc7a76" [
    express .provider .power .user [.«不预告终止全部或部分服务并追责»] { required := [.«有合理理由认为违反或可能违反约定»] }]

-- 用途 · 用户可生图结果供个人学习交流和非商业使用
def paragraph_6488 : Clause :=
  clause 6488 "13" "59b539703710f84c" [
    express .user .permission .provider [.«生图结果供个人学习交流和非商业使用»],
    express .user .ban .provider [.«生图结果用于商业»] { excluded := [.«取得造点同意»] }]

-- 模型 · 排除造点及相关权利方同意时，用户不得利用造点开发竞争产品服务、用生成内容优化训练模型
def paragraph_6562 : Clause :=
  clause 6562 "14" "72db8460bbae41a1" [
    express .user .ban .provider [.«利用造点开发竞争产品服务», .«用生成内容优化训练模型»] { excluded := [.«造点及相关权利方同意»] }]

-- 隐私 · 平台应采取合理措施保护隐私
def paragraph_6642 : Clause :=
  clause 6642 "@6642" "b8b588460c768eef" [
    express .provider .duty .user [.«采取合理措施保护隐私»],
    express .provider .ban .user [.«向第三方提供个人隐私信息»] { excluded := [.«用户同意», .«法规另有规定»] },
    express .user .possibility .provider [.«需提供个人信息»]
      { required := [.«使用造点»] }]
    (needs := ["造点隐私政策@AZDP"])

-- 三方 · 平台可能嵌入第三方产品服务入口
def paragraph_6798 : Clause :=
  clause 6798 "1@6798" "7d10ba3d898897d1" [
    express .provider .possibility .user [.«嵌入第三方产品服务入口»],
    express .user .duty .provider [.«遵守第三方服务规则»] { required := [.«使用第三方服务»] },
    express .provider .disclaimer .user [.«第三方产品及任何内容责任»]] (needs := ["第三方服务规则"])

-- 风险 · 平台声明免于承担第三方服务产品的安全准确有效及时等保证、使用第三方软件服务引发争议损害责任
def paragraph_6879 : Clause :=
  clause 6879 "2@6879" "92434495143268b7" [
    express .provider .disclaimer .user [.«第三方服务产品的安全准确有效及时等保证», .«使用第三方软件服务引发争议损害责任»]]

-- 标识 · 平台应对生成内容添加相应标识
def paragraph_6990 : Clause :=
  clause 6990 "@6990" "dd509251f8d75ac2" [
    express .provider .duty .user [.«对生成内容添加相应标识»],
    express .user .advice .provider [.«仔细阅读并理解标识规则»]] (needs := ["人工智能生成合成内容标识办法", "国家标准GB45438"])

-- 默认 · 默认设置时，平台应为所有生成内容添加显隐标识
def paragraph_7155 : Clause :=
  clause 7155 "@7155" "86906c458e5e938f" [
    express .provider .duty .user [.«为所有生成内容添加显隐标识»] { required := [.«默认设置»] }]

-- 显式 · 图片或视频且适用默认显式标识时，平台应左上角加清晰AI生成水印且字高不低于最短边百分之五
def paragraph_7199 : Clause :=
  clause 7199 "@7199" "6f5a4f2d253c6539" [
    express .provider .duty .user [.«左上角加清晰AI生成水印且字高不低于最短边百分之五»]
      { required := [.«图片或视频», .«适用默认显式标识»] }] (sources := [7155])

-- 隐式 · 生成图片或视频且保存内容时，平台应文件元数据嵌入隐式标识
def paragraph_7338 : Clause :=
  clause 7338 "@7338" "8fff8a9cfbb550ab" [
    express .provider .duty .user [.«文件元数据嵌入隐式标识»]
      { required := [.«生成图片或视频», .«保存内容»] }]
    (needs := ["生成合成内容标识服务提供者编码规则"])

-- 保护 · 造点默认标识时，用户不得移除遮挡篡改隐藏或试图规避默认显隐标识
def paragraph_7500 : Clause :=
  clause 7500 "@7500" "77bc4f98d1c06023" [
    express .user .ban .provider [.«移除遮挡篡改隐藏或试图规避默认显隐标识»] { required := [.«造点默认标识»] },
    express .user .possibility .provider [.«承担相应法律责任»] { required := [.«破坏造点标识»] }]

-- 选项 · 特定合法应用场景且同意特殊约定时，用户可申请无显式标识内容
def paragraph_7592 : Clause :=
  clause 7592 "@7592" "9d2315bbd2eb2228" [
    express .user .permission .provider [.«申请无显式标识内容»] { required := [.«特定合法应用场景», .«同意特殊约定»] },
    express .user .duty .provider [.«遵守特殊约定»] { required := [.«申请无显式标识内容»] }]

-- 转责 · 申请无显式标识内容且取得无显式标识内容时，用户对应的效果为成为后续使用传播责任主体
def paragraph_7690 : Clause :=
  clause 7690 "@7690" "8062a76456bb776c" [
    express .user .effect .provider [.«成为后续使用传播责任主体»]
      { required := [.«申请无显式标识内容», .«取得无显式标识内容»] }] (sources := [7592])

-- 使用 · 申请无显式标识内容且取得无显式标识内容时，用户承担的责任为使用输出的全部法律责任
def paragraph_7735 : Clause :=
  clause 7735 "3.1(1)" "fdf8ae042f45a11f" [
    express .user .liability .provider [.«使用输出的全部法律责任»]
      { required := [.«申请无显式标识内容», .«取得无显式标识内容»] }] (sources := [7690])

-- 自标 · 申请无显式标识内容且取得无显式标识内容，法规要求标识或行业规范要求标识或平台场景要求标识时，用户应自行按要求加标识使最终用户知晓AI生成
def paragraph_7761 : Clause :=
  clause 7761 "3.1(2)" "345363545873b688" [
    express .user .duty .provider [.«自行按要求加标识使最终用户知晓AI生成»]
      { required := [.«申请无显式标识内容», .«取得无显式标识内容»],
        alternatives := [.«法规要求标识», .«行业规范要求标识», .«平台场景要求标识»] }] (sources := [7690])

-- 限制 · 无显式标识内容时，用户不得误导欺骗公众侵权等非法不当使用
def paragraph_7860 : Clause :=
  clause 7860 "@7860" "4887ee926701c228" [
    express .user .ban .provider [.«误导欺骗公众侵权等非法不当使用»]
      { required := [.«无显式标识内容»] }] (sources := [7592])

-- 赔偿 · 无显式内容使用传播或漏标致投诉索赔诉讼处罚调查时，用户承担的责任为独担全部法律责任
def paragraph_7948 : Clause :=
  clause 7948 "@7948" "43298c415e8d29f7" [
    express .user .liability .provider [.«独担全部法律责任»] { required := [.«无显式内容使用传播或漏标致投诉索赔诉讼处罚调查»] },
    express .user .duty .provider [.«赔偿平台全部损失»]
      { required := [.«无显式内容使用传播或漏标致投诉索赔诉讼处罚调查»] }] (sources := [7592])

-- 留存 · 申请无显式标识内容时，平台应依法记录申请人信息与相关操作日志并至少保存六个月
def paragraph_8067 : Clause :=
  clause 8067 "@8067" "0893de478823f7a5" [
    express .provider .duty .user [.«依法记录申请人信息与相关操作日志并至少保存六个月»]
      { required := [.«申请无显式标识内容»] }] (sources := [7592])
    (needs := ["人工智能生成合成内容标识办法第九条"])

-- 保留 · 取得无显式标识内容时，平台对应的效果为文件元数据仍含溯源隐式标识
def paragraph_8155 : Clause :=
  clause 8155 "@8155" "a2667092b0496e59" [
    express .provider .effect .user [.«文件元数据仍含溯源隐式标识»]
      { required := [.«取得无显式标识内容»] }] (sources := [7592])

-- 费用 · 平台可能提供免费和付费服务
def paragraph_8207 : Clause :=
  clause 8207 "@8207" "8ac3e1df7c4f884b" [
    express .provider .possibility .user [.«提供免费和付费服务»],
    express .user .permission .provider [.«按需选择免费或付费服务»],
    express .parties .effect .provider [.«以展示页面及公示付费约定为准»]] (needs := ["页面及付费协议"])

-- 权源 · 排除相关权利人依法享有时，平台对应的效果为自有或获许造点程序软件含智能体文档等知识产权
def paragraph_8311 : Clause :=
  clause 8311 "1@8311" "bab9b5c8fbe531fb" [
    express .provider .effect .user [.«自有或获许造点程序软件含智能体文档等知识产权»] { excluded := [.«相关权利人依法享有»] },
    express .user .ban .provider [.«侵犯上述知识产权»]
      { excluded := [.«造点或相关权利人书面许可»] } (ways := [.direct, .allow])]

-- 品牌 · 首句无否定词，保留照字面请求和联系下句补否定两读
def paragraph_8449 : Clause :=
  clause 8449 "2@8449" "94a937fe1ad1e192" [
    express .user .advice .provider [.«使用造点品牌标识»]
      { excluded := [.«造点书面同意或授权»] } (reading := .literalRequest),
    express .user .ban .provider [.«使用造点品牌标识»]
      { excluded := [.«造点书面同意或授权»] } (reading := .omittedNegation),
    express .user .ban .provider [.«单独组合使用标识或申请商标域名», .«明示暗示有权展示使用处理标识»] { excluded := [.«造点允许»] },
    express .user .liability .provider [.«违反品牌要求致损全部法律责任»]]

-- 归属 · 用户可提交文本图片等输入
def paragraph_8656 : Clause :=
  clause 8656 "3@8656" "d14df5d3614058d7" [
    express .user .permission .provider [.«提交文本图片等输入»],
    express .user .duty .provider [.«确保输入发布内容原创获权且合法不侵权不违公序»],
    express .user .effect .provider [.«输出知识产权及其他财产权益归用户»] { required := [.«法律允许», .«存在相应权益»] },
    express .provider .effect .user [.«输入输出含本方权利仍归本方»] { required := [.«含造点权益»] },
    express .user .effect .provider [.«上传发布内容知识产权归用户或原始作者»]]

-- 授权 · 提供约定服务或优化产品服务及模型或确保安全稳定时，平台可免费全球永久非独占可转让分许可再许可使用信息
def paragraph_9077 : Clause :=
  clause 9077 "4@9077" "0b692f8dc78f5147" [
    express .provider .permission .user [.«免费全球永久非独占可转让分许可再许可使用信息»]
      { alternatives := [.«提供约定服务», .«优化产品服务及模型», .«确保安全稳定»] } (ways := [.input, .output, .publish])]

-- 他用 · 特定功能且上传且发布时，其他用户可用上传发布内容在造点创作发布
def paragraph_9234 : Clause :=
  clause 9234 "5@9234" "2f9e69b22eda37e2" [
    express .otherUser .permission .user [.«用上传发布内容在造点创作发布»] { required := [.«特定功能», .«上传且发布»] },
    express .otherUser .possibility .user [.«转发复制下载分享»] { required := [.«依功能设定», .«上传且发布»] },
    express .provider .duty .user [.«依协议或规则要求他人不侵权»] { required := [.«其他用户使用内容»] },
    express .user .permission .provider [.«经侵权投诉渠道投诉»] { required := [.«发现其他用户使用侵权»] }]

-- 推广 · 上传发布并读或将上传作为独立触发两读
def paragraph_9400 : Clause :=
  clause 9400 "6@9400" "b5d43d8b4411c866" [
    express .provider .permission .user [.«全球免费非排他多层再许可复制翻译汇编传播改编衍生表演展示», .«跨产品自行或许可第三方宣传营销研究使用开发», .«使用复制展示植入的有权肖像商标等素材»]
      { required := [.«上传且发布»] } (reading := .postedOnly),
    express .provider .permission .user [.«全球免费非排他多层再许可复制翻译汇编传播改编衍生表演展示», .«跨产品自行或许可第三方宣传营销研究使用开发», .«使用复制展示植入的有权肖像商标等素材»]
      { alternatives := [.«已上传», .«已发布»] } (reading := .followsUpload)]

-- 维权 · 上传且发布且用户享有知识产权且依据上述授权时，平台有权自行或委托监测发函诉讼仲裁调解和解决策实施
def paragraph_9745 : Clause :=
  clause 9745 "7@9745" "aec62763f051a5eb" [
    express .provider .power .user [.«自行或委托监测发函诉讼仲裁调解和解决策实施»]
      { required := [.«上传且发布», .«用户享有知识产权», .«依据上述授权»] }]

-- 同意 · 未满十八岁时，未成年人应监护人指导下阅读
def paragraph_9875 : Clause :=
  clause 9875 "1@9875" "80d3c1aef4cff415" [
    express .minor .duty .provider [.«监护人指导下阅读»] { required := [.«未满十八岁»] },
    express .minor .permission .provider [.«使用造点»] { required := [.«未满十八岁», .«监护人同意本协议»] },
    express .guardian .permission .provider [.«经公示渠道通知处理账号»]
      { required := [.«未满十八岁»],
        excluded := [.«监护人同意本协议»] },
    express .provider .power .user [.«限制账号功能»]
      { required := [.«未满十八岁»],
        excluded := [.«监护人同意本协议»] }]

-- 保护 · 用户被建议谨慎填写使用发布未成年人信息素材
def paragraph_9984 : Clause :=
  clause 9984 "2@9984" "b9cffbf5371225c1" [
    express .user .advice .provider [.«谨慎填写使用发布未成年人信息素材»],
    express .user .duty .provider [.«取得全部合法授权同意并允许依约处理»] { required := [.«使用展示未成年人肖像声音等»] },
    express .provider .power .user [.«处理内容并酌情通知用户»]
      { required := [.«侵害未成年人权利»],
        alternatives := [.«收到权利人通知», .«保护未成年人考虑»] }]

-- 监护 · 平台尽力与监护人共同保护未成年人健康
def paragraph_10175 : Clause :=
  clause 10175 "3@10175" "eda694f9b42c2bec" [
    express .provider .effort .user [.«与监护人共同保护未成年人健康»],
    express .guardian .duty .provider [.«履行监护关注安全并指导合理使用»],
    express .minor .duty .provider [.«监督指导下合理使用防沉迷»]]

-- 文明 · 青少年用户时，未成年人应遵守青少年网络文明公约
def paragraph_10306 : Clause :=
  clause 10306 "4@10306" "402a92db72ede67f" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»]
      { required := [.«青少年用户»] }]
    (needs := ["全国青少年网络文明公约"])

-- 学习 · 青少年用户时，未成年人应善用网络学习不浏览不良信息
def paragraph_10333 : Clause :=
  clause 10333 "4(1)@10333" "310ee11307810c96" [
    express .minor .duty .provider [.«善用网络学习不浏览不良信息»]
      { required := [.«青少年用户»] }] (sources := [10306])

-- 交流 · 青少年用户时，未成年人应诚实友好不侮辱欺诈
def paragraph_10353 : Clause :=
  clause 10353 "4(2)@10353" "f6d5869718fa0e06" [
    express .minor .duty .provider [.«诚实友好不侮辱欺诈»] { required := [.«青少年用户»] }] (sources := [10306])

-- 自护 · 青少年用户时，未成年人应增强自护不随意见网友
def paragraph_10373 : Clause :=
  clause 10373 "4(3)@10373" "ad81ae8447cdac35" [
    express .minor .duty .provider [.«增强自护不随意见网友»] { required := [.«青少年用户»] }] (sources := [10306])

-- 秩序 · 青少年用户时，未成年人应维护安全不破坏秩序
def paragraph_10393 : Clause :=
  clause 10393 "4(4)@10393" "95bb1cff0dbb39ff" [
    express .minor .duty .provider [.«维护安全不破坏秩序»] { required := [.«青少年用户»] }] (sources := [10306])

-- 健康 · 青少年用户时，未成年人应有益身心不沉溺
def paragraph_10413 : Clause :=
  clause 10413 "4(5)@10413" "bc2fa151c9b165ce" [
    express .minor .duty .provider [.«有益身心不沉溺»] { required := [.«青少年用户»] }] (sources := [10306])

-- 指导 · 被监护人使用造点时，监护人应监督指导注册使用
def paragraph_10444 : Clause :=
  clause 10444 "5(1)@10444" "a54c6d33823a00b8" [
    express .guardian .duty .provider [.«监督指导注册使用»] { required := [.«被监护人使用造点»] },
    express .provider .power .user [.«认为已获监护人同意»] { alternatives := [.«被监护人申请注册», .«被监护人登录»] }]

-- 支付 · 使用造点时，未成年人可能使用充值等功能
def paragraph_10520 : Clause :=
  clause 10520 "5(2)@10520" "a4766e770b02a8ac" [
    express .minor .possibility .provider [.«使用充值等功能»] { required := [.«使用造点»] },
    express .guardian .duty .provider [.«保管支付设备账号密码防止擅自充值»]]

-- 违法 · 合理判断可能违法违规或违约时，平台有权制止或处罚
def paragraph_10620 : Clause :=
  clause 10620 "1@10620" "5fd8e87f3ff5c5db" [
    express .provider .power .user [.«制止或处罚»] { required := [.«合理判断可能违法违规或违约»] },
    express .provider .duty .user [.«依法保存违法相关信息并报告»] { required := [.«发生违法行为»] }]

-- 赔偿 · 违约或侵权致第三方损失或维权时，用户承担的责任为第三方损失或投诉索赔维权责任
def paragraph_10691 : Clause :=
  clause 10691 "2@10691" "fa7e625443e3ff99" [
    express .user .liability .provider [.«第三方损失或投诉索赔维权责任»] { required := [.«违约或侵权致第三方损失或维权»] },
    express .user .duty .provider [.«赔偿公司或关联公司含和解律师诉讼等一切损失»]
      { required := [.«违约或侵权致第三方损失或维权», .«公司或关联公司先行赔偿或担责»] }]

-- 失当 · 不当行为致公司被投诉索赔或行政处罚时，用户应赔偿公司或关联公司含和解律师诉讼等一切损失
def paragraph_10879 : Clause :=
  clause 10879 "3@10879" "e04e32ccdcc8dc53" [
    express .user .duty .provider [.«赔偿公司或关联公司含和解律师诉讼等一切损失»] { required := [.«不当行为致公司被投诉索赔或行政处罚»] }]

-- 风险 · 平台对应的效果为按现状提供服务
def paragraph_10997 : Clause :=
  clause 10997 "1@10997" "b615af1175de741b" [
    express .provider .effect .user [.«按现状提供服务»],
    express .provider .effort .user [.«尽最大努力确保连贯安全»],
    express .provider .disclaimer .user [.«随时预见防范全部风险保证»]]

-- 运营 · 为整体运营及系统安全时，平台有权决定功能服务设置范围修改中断中止终止全部或部分
def paragraph_11149 : Clause :=
  clause 11149 "2@11149" "9172159f6ca4ed45" [
    express .provider .power .user [.«决定功能服务设置范围修改中断中止终止全部或部分»] { required := [.«为整体运营及系统安全»] }]

-- 终止 · 满足所列任一情形时，用户有权以下任一方式终止协议
def paragraph_11225 : Clause :=
  clause 11225 "3@11225" "c55970827b915587" [
    express .user .power .provider [.«以下任一方式终止协议»] { required := [.«满足所列任一情形»] }]

-- 销号 · 符合注销条件且从造点页面注销账户时，用户有权终止本协议
def paragraph_11246 : Clause :=
  clause 11246 "3(1)@11246" "597c96924c81a6b8" [
    express .user .power .provider [.«终止本协议»]
      { required := [.«符合注销条件», .«从造点页面注销账户»] }] (sources := [11225])

-- 变更 · 变更生效前且停止使用且明示不接受变更时，用户有权终止本协议
def paragraph_11276 : Clause :=
  clause 11276 "3(2)@11276" "d42c9b29d80a458a" [
    express .user .power .provider [.«终止本协议»]
      { required := [.«变更生效前», .«停止使用», .«明示不接受变更»] }] (sources := [11225])

-- 自退 · 明示不愿继续使用且符合使用终止条件时，用户有权终止本协议
def paragraph_11308 : Clause :=
  clause 11308 "3(3)@11308" "c31c2becea86ee1f" [
    express .user .power .provider [.«终止本协议»]
      { required := [.«明示不愿继续使用», .«符合使用终止条件»] }] (sources := [11225])

-- 终止 · 满足下列任一情形时，平台有权以下任一情形终止协议
def paragraph_11341 : Clause :=
  clause 11341 "4@11341" "59f9980933e3c4a0" [
    express .provider .power .user [.«以下任一情形终止协议»] { required := [.«满足下列任一情形»] }]

-- 违约 · 用户违约且依据违约条款时，平台有权终止本协议
def paragraph_11365 : Clause :=
  clause 11365 "4(1)@11365" "5d11622cacdedffc" [
    express .provider .power .user [.«终止本协议»]
      { required := [.«用户违约», .«依据违约条款»] }] (sources := [11341])

-- 严重 · 发布虚假信息或侵害他人合法权益或其他严重违法时，平台有权终止本协议
def paragraph_11392 : Clause :=
  clause 11392 "4(2)@11392" "888661591cef9cab" [
    express .provider .power .user [.«终止本协议»]
      { alternatives := [.«发布虚假信息», .«侵害他人合法权益», .«其他严重违法»] }] (sources := [11341])

-- 兜底 · 其他应终止情形时，平台有权终止本协议
def paragraph_11425 : Clause :=
  clause 11425 "4(3)@11425" "a80d08c4a88ab767" [
    express .provider .power .user [.«终止本协议»] { required := [.«其他应终止情形»] }] (sources := [11341])

-- 披露 · 协议终止，排除法律明确规定时，平台无须向用户或指定第三方披露账户信息
def paragraph_11441 : Clause :=
  clause 11441 "5@11441" "601a3d1b956b215e" [
    express .provider .noDuty .user [.«向用户或指定第三方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法律明确规定»] }]

-- 存续 · 协议终止时，用户对应的效果为不当然免除有效期内应履义务
def paragraph_11489 : Clause :=
  clause 11489 "6@11489" "e5a9b8b765f4b7d2" [
    express .user .effect .provider [.«不当然免除有效期内应履义务»] { required := [.«协议终止»] },
    express .provider .power .user [.«追究违约责任»] { required := [.«协议终止», .«终止前违约»] }]

-- 保证 · 平台对应的效果为按现状可得状态提供
def paragraph_11579 : Clause :=
  clause 11579 "1@11579" "ef2e645de1f46b53" [
    express .provider .effect .user [.«按现状可得状态提供»],
    express .provider .disclaimer .user [.«适用无疏漏持续准确可靠特定用途等明暗示保证承诺»]]

-- 期望 · 平台声明免于承担完全适合要求用途或符合期望保证
def paragraph_11671 : Clause :=
  clause 11671 "1(1)" "8ad065a7b4d10433" [
    express .provider .disclaimer .user [.«完全适合要求用途或符合期望保证»]] (sources := [11579])

-- 可用 · 平台声明免于承担不受干扰及时安全可靠无错永久可用保证
def paragraph_11726 : Clause :=
  clause 11726 "1(2)" "216a9cd195d3073b" [
    express .provider .disclaimer .user [.«不受干扰及时安全可靠无错永久可用保证»]] (sources := [11579])

-- 更正 · 平台声明免于承担所有错误更正保证
def paragraph_11764 : Clause :=
  clause 11764 "1(3)" "0e48059afc52e745" [
    express .provider .disclaimer .user [.«所有错误更正保证»]] (sources := [11579])

-- 风险 · 平台声明免于承担使用无风险保证
def paragraph_11788 : Clause :=
  clause 11788 "1(4)" "91fff99fc6aa3ddf" [
    express .provider .disclaimer .user [.«使用无风险保证»]] (sources := [11579])

-- 中断 · 平台尽力尽最大努力确保连贯安全
def paragraph_11814 : Clause :=
  clause 11814 "2@11814" "05c19968a2241068" [
    express .provider .effort .user [.«尽最大努力确保连贯安全»],
    express .provider .disclaimer .user [.«所列原因中止终止或损失责任»]
      { required := [.«法规允许», .«因下述情形暂停中止终止或损失»] }]

-- 不可抗力 · 法规允许且不可抗力导致停服或损失时，平台声明免于承担政府自然战争罢工骚乱疫情等不可抗力所致停服或损失责任
def paragraph_11914 : Clause :=
  clause 11914 "2(1)" "e3f5fd479aaf6826" [
    express .provider .disclaimer .user [.«政府自然战争罢工骚乱疫情等不可抗力所致停服或损失责任»]
      { required := [.«法规允许», .«不可抗力导致停服或损失»] }] (sources := [11814])

-- 不可控 · 法规允许且不可控原因导致停服或损失时，平台声明免于承担电力网络故障攻击病毒第三方瑕疵等所致停服或损失责任
def paragraph_11968 : Clause :=
  clause 11968 "2(2)" "89e625b6341addee" [
    express .provider .disclaimer .user [.«电力网络故障攻击病毒第三方瑕疵等所致停服或损失责任»]
      { required := [.«法规允许», .«不可控原因导致停服或损失»] }] (sources := [11814])

-- 维护 · 法规允许且维护升级导致停服或损失时，平台声明免于承担维护升级所致停服或损失责任
def paragraph_12018 : Clause :=
  clause 12018 "2(3)" "5f2d61e36486c0b6" [
    express .provider .disclaimer .user [.«维护升级所致停服或损失责任»]
      { required := [.«法规允许», .«维护升级导致停服或损失»] },
    express .provider .effort .user [.«尽最大努力事先通知»]
      { required := [.«系统设备检修维护升级保养»] }] (sources := [11814])

-- 风险 · 选择使用造点时，用户应知悉同意理解技术限制与滥用风险
def paragraph_12074 : Clause :=
  clause 12074 "3@12074" "109f87f7e2eedc0e" [
    express .user .duty .provider [.«知悉同意理解技术限制与滥用风险»] { required := [.«选择使用造点»] }]

-- 结果 · 平台声明免于承担输出真实准确可靠保证
def paragraph_12169 : Clause :=
  clause 12169 "3(1)@12169" "c26dd296140ba0f9" [
    express .provider .disclaimer .user [.«输出真实准确可靠保证»],
    express .user .duty .provider [.«按需审慎评估避免依赖输出行动»],
    express .user .advice .provider [.«行动前考虑咨询专业人士尤其重大事项»]] (sources := [12074])

-- 判断 · 用户应理性合法遵约使用并审慎判断验证输出
def paragraph_12383 : Clause :=
  clause 12383 "3(2)@12383" "630b734b2bcab95f" [
    express .user .duty .provider [.«理性合法遵约使用并审慎判断验证输出»],
    express .user .liability .provider [.«违法及据输出决策操作一切责任后果»],
    express .provider .disclaimer .user [.«输出保证»]] (sources := [12074])
    (needs := ["数据安全法", "个人信息保护法", "网络安全法", "生成式人工智能服务管理暂行办法", "互联网信息服务深度合成管理规定"])

-- 安全 · 平台尽力采取合理措施过滤不当有害内容
def paragraph_12669 : Clause :=
  clause 12669 "3(3)@12669" "da980bd7aa5f2fec" [
    express .provider .effort .user [.«采取合理措施过滤不当有害内容»],
    express .user .advice .provider [.«及时反馈»] { required := [.«遇模型失误»] },
    express .provider .effect .user [.«基于反馈持续优化模型»] { required := [.«收到反馈»] }] (sources := [12074])

-- 免责 · 平台对应的效果为按现状提供服务
def paragraph_12789 : Clause :=
  clause 12789 "3(4)@12789" "70af8bf830cbb1c5" [
    express .provider .effect .user [.«按现状提供服务»],
    express .provider .disclaimer .user [.«无瑕疵保证及预见防范全部风险», .«含使用服务或依赖输出所致直接间接等各项损害责任»]] (sources := [12074])

-- 立场 · 平台对应的效果为输出不代表造点立场且可能有瑕疵
def paragraph_12998 : Clause :=
  clause 12998 "3(5)@12998" "10337510259483b3" [
    express .provider .effect .user [.«输出不代表造点立场且可能有瑕疵»],
    express .user .permission .provider [.«客户端意见反馈联系»]
      { required := [.«有疑问或需帮助»] }] (sources := [12074])

-- 分享 · 发布分享信息时，用户可能所发分享信息被复制篡改非法使用
def paragraph_13098 : Clause :=
  clause 13098 "4@13098" "38b3810a1999b1ee" [
    express .user .possibility .provider [.«所发分享信息被复制篡改非法使用»] { required := [.«发布分享信息»] },
    express .user .liability .provider [.«相关全部风险»] { required := [.«发布分享信息»] },
    express .provider .disclaimer .user [.«信息被滥用责任»]]

-- 财产 · 涉财产账号密码推广等信息时，用户应谨慎对待自行判断
def paragraph_13207 : Clause :=
  clause 13207 "5@13207" "682254d6d8a6ad1c" [
    express .user .duty .provider [.«谨慎对待自行判断»] { required := [.«涉财产账号密码推广等信息»] },
    express .provider .disclaimer .user [.«利润商誉资料等有形无形损失的直接间接连带惩罚赔偿»]
      { required := [.«涉财产账号密码推广等信息致损»],
        excluded := [.«法规明确另定»] }]

-- 权力 · 平台有权依法律协议规则审核处理违法违规内容
def paragraph_13330 : Clause :=
  clause 13330 "6@13330" "2963656720d39239" [
    express .provider .power .user [.«依法律协议规则审核处理违法违规内容»],
    express .provider .noDuty .user [.«基于该权力承诺审核处理»],
    express .provider .disclaimer .user [.«及时发现处理保证»]]

-- 判断 · 平台尽力能力内尽最大努力依法判断
def paragraph_13408 : Clause :=
  clause 13408 "7@13408" "10196964fcc21cfe" [
    express .provider .effort .user [.«能力内尽最大努力依法判断»],
    express .provider .disclaimer .user [.«与司法行政判断完全一致保证»]]

-- 上限 · 平台声明免于承担含利润损失等间接后果惩罚偶然特殊刑罚性损害责任
def paragraph_13502 : Clause :=
  clause 13502 "8@13502" "bef3fd8c139f7c35" [
    express .provider .disclaimer .user [.«含利润损失等间接后果惩罚偶然特殊刑罚性损害责任»],
    express .provider .effect .user [.«全部责任不超过使用期间实付费用如有»]
      { excluded := [.«法规明确另定»] } (reading := .zeroCap),
    express .provider .effect .user [.«全部责任不超过使用期间实付费用如有»]
      { required := [.«实付为正»],
        excluded := [.«法规明确另定»] } (reading := .payingOnly)]

-- 投诉 · 认为被侵权或有问题投诉建议时，用户可移动或PC个人中心设置客服及PC积分明细客服反馈
def paragraph_13653 : Clause :=
  clause 13653 "@13653" "557ff6961ed8989d" [
    express .user .permission .provider [.«移动或PC个人中心设置客服及PC积分明细客服反馈»]
      { alternatives := [.«认为被侵权», .«有问题投诉建议»] }]

-- 变更 · 改善服务或法规政策技术功能变化时，平台对应的效果为修订并纳入协议
def paragraph_13759 : Clause :=
  clause 13759 "1@13759" "3c35eeb2f700f315" [
    express .provider .effect .user [.«修订并纳入协议»] { alternatives := [.«改善服务», .«法规政策技术功能变化»] },
    express .provider .duty .user [.«客户端发布更新并生效前以公告等适当提醒»] { required := [.«协议更新»] },
    express .user .permission .provider [.«客户端查阅最新版本»],
    express .user .effect .provider [.«视为接受修订»] { required := [.«更新后继续使用»] },
    express .user .duty .provider [.«立即停止登录或使用»] { required := [.«对修订有异议»] }]

-- 通知 · 平台可能通过系统提示页面弹窗公告站内信短信等通知
def paragraph_13989 : Clause :=
  clause 13989 "2@13989" "38e7539590a97049" [
    express .provider .possibility .user [.«通过系统提示页面弹窗公告站内信短信等通知»],
    express .user .duty .provider [.«及时更新»] { required := [.«预留联系方式变化»] },
    express .user .duty .provider [.«保持可联系及时查阅通知»]]

-- 法律 · 双方对应的效果为适用中国法律
def paragraph_14134 : Clause :=
  clause 14134 "1@14134" "5f84d7b60877ecc0" [
    express .parties .effect .provider [.«适用中国法律»],
    express .parties .effect .provider [.«合法前提下按最接近目的解释适用其余有效»] { required := [.«条款因抵触法规无效»] }]

-- 管辖 · 发生争议时，双方尽力尽量友好协商
def paragraph_14262 : Clause :=
  clause 14262 "2@14262" "76e58fee635f511b" [
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«发生争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«协商不成»] }]

-- 可分 · 部分条款无效或不可执行时，双方对应的效果为其余有效且有约束力
def paragraph_14315 : Clause :=
  clause 14315 "3@14315" "3dfd4e348d582fb2" [
    express .parties .effect .provider [.«其余有效且有约束力»] { required := [.«部分条款无效或不可执行»] }]

def agreement : Agreement where
  version := "alibaba-zaodian-services-cn-238c6fb388b474cf"
  operator := "广州市动悦信息技术有限公司及其关联方"
  clauses := [
    paragraph_60, paragraph_70, paragraph_237, paragraph_343,
    paragraph_454, paragraph_610, paragraph_852, paragraph_952,
    paragraph_1013, paragraph_1040, paragraph_1114, paragraph_1165,
    paragraph_1394, paragraph_1518, paragraph_1622, paragraph_1817,
    paragraph_2021, paragraph_2216, paragraph_2384, paragraph_2490,
    paragraph_2538, paragraph_2720, paragraph_3028, paragraph_3217,
    paragraph_3313, paragraph_3351, paragraph_3368, paragraph_3401,
    paragraph_3416, paragraph_3473, paragraph_3507, paragraph_3531,
    paragraph_3555, paragraph_3592, paragraph_3626, paragraph_3669,
    paragraph_3693, paragraph_3713, paragraph_3759, paragraph_3781,
    paragraph_3798, paragraph_3820, paragraph_3844, paragraph_3867,
    paragraph_3885, paragraph_3903, paragraph_3945, paragraph_3972,
    paragraph_3994, paragraph_4048, paragraph_4100, paragraph_4119,
    paragraph_4167, paragraph_4201, paragraph_4276, paragraph_4346,
    paragraph_4389, paragraph_4432, paragraph_4487, paragraph_4532,
    paragraph_4561, paragraph_4602, paragraph_4639, paragraph_4693,
    paragraph_4718, paragraph_4749, paragraph_4787, paragraph_4904,
    paragraph_4950, paragraph_5019, paragraph_5080, paragraph_5119,
    paragraph_5167, paragraph_5224, paragraph_5269, paragraph_5336,
    paragraph_5412, paragraph_5451, paragraph_5496, paragraph_5557,
    paragraph_5596, paragraph_5621, paragraph_5772, paragraph_5945,
    paragraph_6202, paragraph_6403, paragraph_6488, paragraph_6562,
    paragraph_6642, paragraph_6798, paragraph_6879, paragraph_6990,
    paragraph_7155, paragraph_7199, paragraph_7338, paragraph_7500,
    paragraph_7592, paragraph_7690, paragraph_7735, paragraph_7761,
    paragraph_7860, paragraph_7948, paragraph_8067, paragraph_8155,
    paragraph_8207, paragraph_8311, paragraph_8449, paragraph_8656,
    paragraph_9077, paragraph_9234, paragraph_9400, paragraph_9745,
    paragraph_9875, paragraph_9984, paragraph_10175, paragraph_10306,
    paragraph_10333, paragraph_10353, paragraph_10373, paragraph_10393,
    paragraph_10413, paragraph_10444, paragraph_10520, paragraph_10620,
    paragraph_10691, paragraph_10879, paragraph_10997, paragraph_11149,
    paragraph_11225, paragraph_11246, paragraph_11276, paragraph_11308,
    paragraph_11341, paragraph_11365, paragraph_11392, paragraph_11425,
    paragraph_11441, paragraph_11489, paragraph_11579, paragraph_11671,
    paragraph_11726, paragraph_11764, paragraph_11788, paragraph_11814,
    paragraph_11914, paragraph_11968, paragraph_12018, paragraph_12074,
    paragraph_12169, paragraph_12383, paragraph_12669, paragraph_12789,
    paragraph_12998, paragraph_13098, paragraph_13207, paragraph_13330,
    paragraph_13408, paragraph_13502, paragraph_13653, paragraph_13759,
    paragraph_13989, paragraph_14134, paragraph_14262, paragraph_14315]

end Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3
