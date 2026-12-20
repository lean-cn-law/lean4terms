import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.ReturnsReference.Effective20200527He76cfcfc

open Lean4Terms.Agreements

-- 入口 · 平台对应的效果为使用淘宝支付宝账户或标识服务
def paragraph_35 : Clause :=
  clause 35 "@35" "0b235d30c34645ac" [
    express .provider .effect .user [.«使用淘宝支付宝账户或标识服务»],
    express .user .duty .provider [.«读懂接受整套用户协议再使用»]] (needs := ["淘宝平台服务协议", "法律声明", "支付宝及客户端服务协议"])

-- 提示 · 用户应重点阅读免责限制适用法争议等
def paragraph_175 : Clause :=
  clause 175 "@175" "bb51e558c80f6936" [
    express .user .duty .provider [.«重点阅读免责限制适用法争议等»],
    express .user .permission .provider [.«客服咨询»] { required := [.«有疑问»] }]

-- 同意 · 按提示阅读确认同意且登录使用时，用户对应的效果为视为接受整套协议
def paragraph_260 : Clause :=
  clause 260 "@260" "6f442f0a720bd7d1" [
    express .user .effect .provider [.«视为接受整套协议»] { required := [.«按提示阅读确认同意», .«登录使用»] },
    express .user .duty .provider [.«立即停止操作»] { required := [.«不同意任一项»] }]

-- 签约 · 用户与淘票票经营者签署
def paragraph_425 : Clause :=
  clause 425 "@425" "deac7283d6abcbe7" [] (reason := "用户与淘票票经营者签署")

-- 范围 · 网站应用手淘及支付宝电影演出频道等，具体取本入口枚举
def paragraph_483 : Clause :=
  clause 483 "1" "bdabdaf59123efe6" [] (reason := "网站应用手淘及支付宝电影演出频道等，具体取本入口枚举")

-- 主体 · 上海淘票票影视文化有限公司
def paragraph_647 : Clause :=
  clause 647 "2" "14b30893b9e95457" [] (reason := "上海淘票票影视文化有限公司")

-- 用户 · 用户对应的效果为注册登录并使用者属用户
def paragraph_672 : Clause :=
  clause 672 "3" "f5670831f3c5579b" [
    express .user .effect .provider [.«注册登录并使用者属用户»],
    express .user .effect .provider [.«视为同一用户»]
      { alternatives := [.«任一身份关联信息相同», .«任一身份关联信息相似», .«标记形成批量信息», .«身份信息其他不真实有效», .«排查合理判断淘支账户同一实控人»] }]

-- 权属 · 排除另行声明时，平台对应的效果为产品技术软件数据等权利归经营者或权利人
def paragraph_860 : Clause :=
  clause 860 "1@860" "ef4c074c3f5da933" [
    express .provider .effect .user [.«产品技术软件数据等权利归经营者或权利人»] { excluded := [.«另行声明»] },
    express .user .ban .provider [.«擅自复制发行改编翻译上传等使用内容»] { excluded := [.«经营者或权利人许可»] },
    express .user .liability .provider [.«未获许可使用责任»] { required := [.«擅自使用»] }]

-- 用户内容 · 上传内容或发布内容时，相关主体可全球免费可转授分授使用
def paragraph_1080 : Clause :=
  clause 1080 "2@1080" "076bda2708837072" [
    express .group .permission .provider [.«全球免费可转授分授使用»] { alternatives := [.«上传内容», .«发布内容»] },
    express .group .permission .provider [.«自行或委托专业第三方独立维权», .«独立决策实施并取得全部赔偿»]
      { required := [.«发布上传内容遭侵害»] },
    express .user .liability .provider [.«发布内容侵权全部责任»] { required := [.«内容侵权»] },
    express .user .duty .provider [.«赔偿经营者关联方或授权第三方损失»] { required := [.«发布上传致侵权损失»] }]

-- 能力 · 无或限制民事行为能力时，用户被建议请监护人阅读并征同意使用
def paragraph_1383 : Clause :=
  clause 1383 "1@1383" "26ac4e2e5e866317" [
    express .user .advice .provider [.«请监护人阅读并征同意使用»] { required := [.«无或限制民事行为能力»] },
    express .user .liability .provider [.«依法承担后果»] { required := [.«缺乏相应行为能力»] },
    express .guardian .liability .provider [.«依法承担后果»] { required := [.«缺乏相应行为能力»] }]

-- 注册 · 用户应保证注册信息真实准确
def paragraph_1515 : Clause :=
  clause 1515 "2@1515" "4e06d8cbdae7c734" [
    express .user .duty .provider [.«保证注册信息真实准确»],
    express .user .duty .provider [.«及时提供更新»] { required := [.«注册信息变动»] }]

-- 账号 · 平台应提供最大限度安全保障
def paragraph_1598 : Clause :=
  clause 1598 "3@1598" "129c141ea940faf3" [
    express .provider .duty .user [.«提供最大限度安全保障»],
    express .user .duty .provider [.«保管账户密码本人使用»],
    express .user .ban .provider [.«转让赠与出借等处分账号»] { excluded := [.«淘票票同意»] },
    express .user .duty .provider [.«立即联系»] { alternatives := [.«发现非法使用», .«发现安全漏洞»] },
    express .provider .power .user [.«立即停服或销号»]
      { alternatives := [.«发现并非初始注册人使用», .«合理认为并非初始注册人使用»] },
    express .provider .disclaimer .user [.«账号损失»]
      { alternatives := [.«主动泄露而受损», .«遭攻击诈骗而受损», .«自身原因无法正常使用»],
        excluded := [.«法律明确规定»] },
    express .user .duty .external [.«向侵权人追偿»] { alternatives := [.«主动泄露而受损», .«遭攻击诈骗而受损»] },
    express .user .liability .provider [.«账号损失»] { required := [.«自身原因无法正常使用»] }]

-- 登录 · 用户不得用他人淘宝支付宝账户登录、盗用账号、泄露他人信息
def paragraph_1938 : Clause :=
  clause 1938 "4" "8cab5f91cccce047" [
    express .user .ban .provider [.«用他人淘宝支付宝账户登录», .«盗用账号», .«泄露他人信息»]]

-- 隐私 · 使用淘票票时，平台可依公示政策收集存储使用披露保护个人信息
def paragraph_2000 : Clause :=
  clause 2000 "@2000" "154a584631bf491c" [
    express .provider .permission .user [.«依公示政策收集存储使用披露保护个人信息»] { required := [.«使用淘票票»] },
    express .user .advice .provider [.«完整阅读政策»]] (needs := ["淘票票隐私权政策"])

-- 资料 · 用户可随时查询修改删除个人资料
def paragraph_2151 : Clause :=
  clause 2151 "1@2151" "a125d2011f73bf03" [
    express .user .permission .provider [.«随时查询修改删除个人资料»]]

-- 使用 · 用户可按约使用、随时停止使用
def paragraph_2173 : Clause :=
  clause 2173 "2@2173" "85507f6542ebc401" [
    express .user .permission .provider [.«按约使用», .«随时停止使用»],
    express .user .liability .provider [.«使用中全部行为后果»]]

-- 发布 · 用户应确保发布不含所列内容
def paragraph_2276 : Clause :=
  clause 2276 "3@2276" "da207fd0851aa46e" [
    express .user .duty .provider [.«确保发布不含所列内容»]]

-- 法规 · 用户不得发布违法禁止内容
def paragraph_2304 : Clause :=
  clause 2304 "3(1)" "286eeeeadab54eed" [
    express .user .ban .provider [.«发布违法禁止内容»]] (sources := [2276])

-- 有害 · 用户不得发布政治宣传迷信色情赌博暴力恐怖教唆等内容
def paragraph_2323 : Clause :=
  clause 2323 "3(2)" "2558334b4097215d" [
    express .user .ban .provider [.«发布政治宣传迷信色情赌博暴力恐怖教唆等内容»]] (sources := [2276])

-- 真实性 · 用户不得发布欺诈虚假不准误导信息
def paragraph_2359 : Clause :=
  clause 2359 "3(3)" "ee1f0149e34b95c9" [
    express .user .ban .provider [.«发布欺诈虚假不准误导信息»]] (sources := [2276])

-- 权利 · 用户不得发布侵权或涉及他人商业秘密专有权利内容
def paragraph_2380 : Clause :=
  clause 2380 "3(4)" "b85782d6a0de1412" [
    express .user .ban .provider [.«发布侵权或涉及他人商业秘密专有权利内容»]] (sources := [2276])

-- 侵权 · 用户不得发布侮辱诽谤恐吓隐私侵权信息
def paragraph_2411 : Clause :=
  clause 2411 "3(5)" "681526b715334ea1" [
    express .user .ban .provider [.«发布侮辱诽谤恐吓隐私侵权信息»]] (sources := [2276])

-- 恶意代码 · 用户不得发布可能破坏系统或秘密获取资料的恶意代码
def paragraph_2441 : Clause :=
  clause 2441 "3(6)" "0439f2e5fb37a5b0" [
    express .user .ban .provider [.«发布可能破坏系统或秘密获取资料的恶意代码»]] (sources := [2276])

-- 其他 · 用户不得发布违背公益道德或依协议公示不适宜信息
def paragraph_2517 : Clause :=
  clause 2517 "3(7)" "5eafe440bbb57e41" [
    express .user .ban .provider [.«发布违背公益道德或依协议公示不适宜信息»]] (sources := [2276])

-- 安全 · 用户不得危害国家安全泄密侵害集体公民等权益
def paragraph_2568 : Clause :=
  clause 2568 "4@2568" "4d911a326c4d9fb3" [
    express .user .ban .provider [.«危害国家安全泄密侵害集体公民等权益»]]

-- 实施 · 用户不得煽动破坏宪法法律法规实施信息
def paragraph_2634 : Clause :=
  clause 2634 "4(1)" "4c020f80e17c468c" [
    express .user .ban .provider [.«煽动破坏宪法法律法规实施信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 政权 · 用户不得煽动颠覆政权制度信息
def paragraph_2659 : Clause :=
  clause 2659 "4(2)" "4c6f1f8a275db55c" [
    express .user .ban .provider [.«煽动颠覆政权制度信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 统一 · 用户不得煽动分裂破坏统一信息
def paragraph_2682 : Clause :=
  clause 2682 "4(3)" "a59156dabb0f5b77" [
    express .user .ban .provider [.«煽动分裂破坏统一信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_2701 : Clause :=
  clause 2701 "4(4)" "89c43779fa84807d" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 秩序 · 用户不得捏造歪曲谣言扰序信息
def paragraph_2725 : Clause :=
  clause 2725 "4(5)" "96bcc47c837ac651" [
    express .user .ban .provider [.«捏造歪曲谣言扰序信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 有害 · 用户不得迷信淫秽色情赌博暴力凶杀恐怖教唆信息
def paragraph_2751 : Clause :=
  clause 2751 "4(6)" "bedb4bb27ee7123b" [
    express .user .ban .provider [.«迷信淫秽色情赌博暴力凶杀恐怖教唆信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 人身 · 用户不得侮辱诽谤恶意攻击信息
def paragraph_2786 : Clause :=
  clause 2786 "4(7)" "680e840b73918c2c" [
    express .user .ban .provider [.«侮辱诽谤恶意攻击信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 信誉 · 用户不得损害国家机关信誉信息
def paragraph_2820 : Clause :=
  clause 2820 "4(8)" "74f73f0509372f4c" [
    express .user .ban .provider [.«损害国家机关信誉信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 违法 · 用户不得其他违反宪法法律行政法规信息
def paragraph_2834 : Clause :=
  clause 2834 "4(9)" "af5e3272d68ace7e" [
    express .user .ban .provider [.«其他违反宪法法律行政法规信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 广告 · 用户不得商业广告信息
def paragraph_2853 : Clause :=
  clause 2853 "4(10)" "e66c68e7f564279d" [
    express .user .ban .provider [.«商业广告信息»] (ways := [.make, .copy, .transmit])] (sources := [2568])

-- 商业 · 排除淘票票授权许可时，用户不得以淘票票名义或为媒介进行商业活动
def paragraph_2868 : Clause :=
  clause 2868 "5" "354964a9961f7dcb" [
    express .user .ban .provider [.«以淘票票名义或为媒介进行商业活动»] { excluded := [.«淘票票授权许可»] },
    express .user .ban .provider [.«以平台为非法活动媒介»]]

-- 活动 · 不当使用和用权益营利另列为例
def paragraph_2973 : Clause :=
  clause 2973 "6" "32560890c08d245c" [
    express .user .duty .provider [.«正当合理参与优惠活动»],
    express .provider .power .user [.«合理酌处»] { required := [.«拥堵延时等问题»] },
    express .group .power .provider [.«取消参与及收回已用未用权益», .«取消订单冻结限用终止销号追责»]
      { required := [.«发现不当参与活动»] },
    express .user .effect .provider [.«同人限参与一次»]
      { required := [.«参与平台合作方相关优惠活动»],
        excluded := [.«活动另约»] }]
    (needs := ["活动规则"])

-- 订单 · 用户应阅读核对并完全同意后提交付款、妥善保管票券
def paragraph_3359 : Clause :=
  clause 3359 "7" "d2e4da108aec77ba" [
    express .user .duty .provider [.«阅读核对并完全同意后提交付款», .«妥善保管票券»],
    express .user .effect .provider [.«接受全部内容并与合作影院成立购买合同»] { required := [.«确认订单», .«完成付款»] },
    express .user .liability .provider [.«自负遗失损失»] { required := [.«保管不当致票券遗失»] },
    express .user .duty .external [.«向实际观影影院索要发票»] { required := [.«需开发票»] }]

-- 交易 · 用户应真实消费
def paragraph_3599 : Clause :=
  clause 3599 "8" "156f27cf1a51e242" [
    express .user .duty .provider [.«真实消费»],
    express .user .ban .provider [.«交易»] { alternatives := [.«转售目的», .«其他商业目的», .«非法目的»] }]

-- 退改 · 事前已购电影票，自身原因无法前往或不可抗力无法前往或拟调整安排时，平台适用顺序为电影退改
def paragraph_3648 : Clause :=
  clause 3648 "9" "2ed7377a0212dcff" [
    express .provider .priority .user [.«电影退改»]
      { required := [.«事前已购电影票»],
        alternatives := [.«自身原因无法前往», .«不可抗力无法前往», .«拟调整安排»] }
      (takesPriority := ["相应订单展示信息"])]
    (needs := ["相应订单展示信息", "影院退改规则"])

-- 使用 · 用户不得侵害平台或第三方合法权益、非法活动干扰运行恶意诋毁
def paragraph_3762 : Clause :=
  clause 3762 "10" "3b97de41bc38dbec" [
    express .user .ban .provider [.«侵害平台或第三方合法权益», .«非法活动干扰运行恶意诋毁»]]

-- 第三方 · 排除淘票票事先同意时，用户不得自行授权第三方使用发布内容
def paragraph_3864 : Clause :=
  clause 3864 "11" "c9c7adf3d45c4099" [
    express .user .ban .provider [.«自行授权第三方使用发布内容»] { excluded := [.«淘票票事先同意»] }]

-- 抓取 · 排除事先书面许可时，用户不得未认可程序等非正常技术抓取
def paragraph_3942 : Clause :=
  clause 3942 "12" "84bbf06ebc430556" [
    express .user .ban .provider [.«未认可程序等非正常技术抓取»]
      { excluded := [.«事先书面许可»] } (ways := [.direct, .authorize, .assist])]

-- 公示 · 用户对应的效果为认可规则按规则享权履责
def paragraph_4026 : Clause :=
  clause 4026 "13" "7860c246551db32e" [
    express .user .effect .provider [.«认可规则按规则享权履责»]] (needs := ["公示规则"])

-- 运行 · 平台应按约提供良好服务并采取必要技术管理措施
def paragraph_4079 : Clause :=
  clause 4079 "1@4079" "5cc3bb6f5f000586" [
    express .provider .duty .user [.«按约提供良好服务并采取必要技术管理措施»],
    express .provider .effort .user [.«事先通告»] { required := [.«系统维护升级需暂停»] }]

-- 删除 · 内容违法或内容违反协议或内容违反公示规则时，平台有权随时删除用户评价等
def paragraph_4171 : Clause :=
  clause 4171 "2@4171" "ae2e7f68f37a8a1e" [
    express .provider .power .user [.«随时删除用户评价等»]
      { alternatives := [.«内容违法», .«内容违反协议», .«内容违反公示规则»] }]

-- 服务费 · 在线购票时，平台应披露总票价和包含的服务费等具体构成
def paragraph_4228 : Clause :=
  clause 4228 "3@4228" "ab6f1ccad552f57c" [
    express .provider .duty .user [.«披露总票价和包含的服务费等具体构成»] { required := [.«在线购票»] },
    express .provider .effect .user [.«服务费是平台影院系统等在线选座及附属服务打包费用»],
    express .user .permission .provider [.«在线购券»],
    express .provider .priority .user [.«其他商品规则»] (takesPriority := ["商品页面"])] (needs := ["商品页面"])

-- 变更 · 业务需要或合作方变更或其他相似变化时，平台有权相应变更
def paragraph_4536 : Clause :=
  clause 4536 "4@4536" "12615f9c4dd76eae" [
    express .provider .power .user [.«相应变更»] { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }]

-- 合作 · 业务需要或合作方变更或其他相似变化时，平台有权中止终止合作
def paragraph_4576 : Clause :=
  clause 4576 "4(1)@4576" "4e2637bd79de8f66" [
    express .provider .power .user [.«中止终止合作»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [4536])

-- 费用 · 业务策略调整，业务需要或合作方变更或其他相似变化时，平台有权调整自收服务费
def paragraph_4592 : Clause :=
  clause 4592 "4(2)@4592" "2ef161f7bb4be3eb" [
    express .provider .power .user [.«调整自收服务费»]
      { required := [.«业务策略调整»],
        alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [4536])

-- 流程 · 业务需要或合作方变更或其他相似变化时，平台有权变更购票取票流程方式
def paragraph_4616 : Clause :=
  clause 4616 "4(3)@4616" "1f527d3dbf8c144c" [
    express .provider .power .user [.«变更购票取票流程方式»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [4536])

-- 使用 · 业务需要或合作方变更或其他相似变化时，平台有权修改票券积分规则
def paragraph_4637 : Clause :=
  clause 4637 "4(4)@4637" "a2319350e9b3b3f7" [
    express .provider .power .user [.«修改票券积分规则»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [4536])

-- 换座 · 影院系统服务器故障等特殊情况时，平台有权调换座位场次影院
def paragraph_4657 : Clause :=
  clause 4657 "4(5)@4657" "d2da984a58d62225" [
    express .provider .power .user [.«调换座位场次影院»]
      { required := [.«影院系统服务器故障等特殊情况»] }] (sources := [4536])

-- 退票 · 业务需要或合作方变更或其他相似变化时，平台有权按平台及合作方原则为用户退票
def paragraph_4695 : Clause :=
  clause 4695 "4(6)@4695" "08192aa7abcaa1d8" [
    express .provider .power .user [.«按平台及合作方原则为用户退票»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [4536])
    (needs := ["平台合作方退票原则"])

-- 票券 · 平台适用顺序为兑换代金券使用
def paragraph_4722 : Clause :=
  clause 4722 "5@4722" "e251a9525ea9b40a" [
    express .provider .priority .user [.«兑换代金券使用»] (takesPriority := ["平台公示"]),
    express .user .duty .provider [.«规定日期范围正当合理使用»]] (needs := ["平台公示"])

-- 争议 · 实际消费发生问题时，用户应与影院协商
def paragraph_4789 : Clause :=
  clause 4789 "6@4789" "446f9d08fcc0b024" [
    express .user .duty .external [.«与影院协商»] { required := [.«实际消费发生问题»] },
    express .provider .permission .user [.«提供必要信息协助解决争议»] { required := [.«实际消费发生问题»] }]

-- 资料 · 平台有权查阅用户资料
def paragraph_4863 : Clause :=
  clause 4863 "7@4863" "6811395f768d31c3" [
    express .provider .power .user [.«查阅用户资料»],
    express .provider .power .user [.«要求解释改正»] { required := [.«有合理怀疑»] },
    express .provider .power .user [.«中止终止服务或注销»] { alternatives := [.«无法合理解释», .«拒绝修改»] },
    express .provider .claim .user [.«相应赔偿»] { required := [.«资料问题致平台损失»] }]

-- 服务 · 业务需要时，平台有权修改中止终止服务
def paragraph_4988 : Clause :=
  clause 4988 "8@4988" "b84d32f29c9c8f82" [
    express .provider .power .user [.«修改中止终止服务»] { required := [.«业务需要»] },
    express .provider .duty .user [.«按法定程序方式告知»] { required := [.«修改中止终止服务»] }]

-- 更正 · 发现显示错误时，平台有权更正错误
def paragraph_5039 : Clause :=
  clause 5039 "9@5039" "79b507b2bfa7d9ee" [
    express .provider .power .user [.«更正错误»] { required := [.«发现显示错误»] }]

-- 系统 · 系统或不可抗力致中断延时终止无法正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_5081 : Clause :=
  clause 5081 "1@5081" "3b0ec08cc58c90f8" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«系统或不可抗力致中断延时终止无法正常用»],
        excluded := [.«法律明确规定»] }]
    (needs := ["其他法定免责"])

-- 维护 · 公告维护致服务不能正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_5183 : Clause :=
  clause 5183 "1(1)" "c196a6d5938639f3" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«公告维护致服务不能正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5081])

-- 第三人 · 公共服务或第三人致服务不能正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_5200 : Clause :=
  clause 5200 "1(2)" "9bec8b500ce98dcb" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«公共服务或第三人致服务不能正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5081])

-- 不可抗力 · 不可抗力致系统故障不能正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_5243 : Clause :=
  clause 5243 "1(3)" "bd15e91b0c9ddfc6" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«不可抗力致系统故障不能正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5081])

-- 其他 · 攻击电信调整故障网站升级银行等致中断延迟无法正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_5347 : Clause :=
  clause 5347 "1(4)" "f5495b6316e63c9f" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«攻击电信调整故障网站升级银行等致中断延迟无法正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5081])

-- 换座 · 用户致异常换座或合作方致异常换座或系统商致异常换座，排除法律明确规定时，平台声明免于承担异常换座
def paragraph_5398 : Clause :=
  clause 5398 "2@5398" "31d1dbf1e76df05f" [
    express .provider .disclaimer .user [.«异常换座»]
      { alternatives := [.«用户致异常换座», .«合作方致异常换座», .«系统商致异常换座»],
        excluded := [.«法律明确规定»] }]

-- 响应 · 平台对应的效果为采取行动需合理时间
def paragraph_5459 : Clause :=
  clause 5459 "3@5459" "4b49f2bd0e3acf58" [
    express .provider .effect .user [.«采取行动需合理时间»],
    express .provider .possibility .user [.«未能阻止损害发生扩大»] { required := [.«响应请求»] },
    express .provider .disclaimer .user [.«响应请求未避免损害»]
      { required := [.«响应请求»],
        excluded := [.«法律明确规定»] }]

-- 支付 · 用户致支付异常或第三方支付平台致异常，排除法律明确规定时，平台声明免于承担支付异常致账号不能用或损失
def paragraph_5544 : Clause :=
  clause 5544 "4@5544" "64ab525dd5671f92" [
    express .provider .disclaimer .user [.«支付异常致账号不能用或损失»]
      { alternatives := [.«用户致支付异常», .«第三方支付平台致异常»],
        excluded := [.«法律明确规定»] },
    express .user .liability .provider [.«支付异常损失»] { alternatives := [.«用户致支付异常», .«第三方支付平台致异常»] }]

-- 信息 · 平台适用顺序为展示信息仅供参考
def paragraph_5625 : Clause :=
  clause 5625 "5@5625" "29b2ae8dc118ffd8" [
    express .provider .priority .user [.«展示信息仅供参考»] (takesPriority := ["实际情况"])] (needs := ["实际情况"])

-- 违约 · 违反协议或违反公示规则时，平台有权采取必要措施追责
def paragraph_5682 : Clause :=
  clause 5682 "1@5682" "1246a6fc28403792" [
    express .provider .power .user [.«采取必要措施追责»] { alternatives := [.«违反协议», .«违反公示规则»] },
    express .provider .power .user [.«处置同一用户其他账号»]
      { required := [.«同一用户多个淘票票账号»],
        alternatives := [.«违反协议», .«违反公示规则»] }]

-- 赔偿 · 违法或违反协议公示规则且造成相应损失时，用户应赔偿平台关联方及第三方相应损失
def paragraph_5794 : Clause :=
  clause 5794 "2@5794" "c11eee74dd5e6ab4" [
    express .user .duty .provider [.«赔偿平台关联方及第三方相应损失»] { required := [.«违法或违反协议公示规则», .«造成相应损失»] }]

-- 追偿 · 用户行为引起第三方主张且已向第三方履行给付等义务时，相关主体可请求追偿相应损失
def paragraph_5886 : Clause :=
  clause 5886 "3@5886" "e245c5bbf2c576e8" [
    express .group .claim .provider [.«追偿相应损失»] { required := [.«用户行为引起第三方主张», .«已向第三方履行给付等义务»] }]

-- 联系 · 用户应保持真实有效可联系且及时更新、及时关注通知
def paragraph_5964 : Clause :=
  clause 5964 "1@5964" "0d2400acc321b87e" [
    express .user .duty .provider [.«保持真实有效可联系且及时更新», .«及时关注通知»],
    express .provider .permission .user [.«系统消息联系»],
    express .provider .duty .user [.«通过一项或多项联系方式通知»] { required := [.«发送通知»] }]

-- 通知 · 电子书面通知发送成功时，平台对应的效果为发送成功视为送达
def paragraph_6164 : Clause :=
  clause 6164 "2@6164" "4529c931129b9338" [
    express .provider .effect .user [.«发送成功视为送达»] { required := [.«电子书面通知发送成功»] },
    express .provider .effect .user [.«交邮后第五个自然日视为送达»] { required := [.«按所供地址交邮»] }]

-- 司法 · 因使用淘票票争议时，有权机关可短信邮件等或邮寄一种或多种送达
def paragraph_6323 : Clause :=
  clause 6323 "3@6323" "5d940a093bd749ee" [
    express .authority .permission .user [.«短信邮件等或邮寄一种或多种送达»] { required := [.«因使用淘票票争议»] },
    express .authority .effect .provider [.«向指定联系方式发出视为送达»] { required := [.«向注册或更新联系方式发法律文书»] },
    express .authority .effect .provider [.«以最先送达为准»] { required := [.«多种文书送达方式»] },
    express .authority .effect .provider [.«覆盖各司法阶段»],
    express .user .duty .provider [.«保证联系方式准确有效并实时更新»],
    express .user .liability .provider [.«误送迟送可能后果»] { required := [.«联系不确或未及时更新致送达问题»] }]

-- 修改 · 业务需要且必要时时，平台有权修改协议
def paragraph_6742 : Clause :=
  clause 6742 "1@6742" "46a03688be1a3f9f" [
    express .provider .power .user [.«修改协议»] { required := [.«业务需要», .«必要时»] },
    express .provider .duty .user [.«法定程序方式公告»] { required := [.«修改协议»] }]

-- 选择 · 不接受变更时，用户可主动停止使用
def paragraph_6793 : Clause :=
  clause 6793 "2@6793" "f90beb89cbb6f24c" [
    express .user .permission .provider [.«主动停止使用»] { required := [.«不接受变更»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«生效后继续使用»] }]

-- 终止 · 违反法律法规或违反协议或违反公示规则时，平台有权终止协议
def paragraph_6868 : Clause :=
  clause 6868 "3@6868" "7793b43e80f2d925" [
    express .provider .power .user [.«终止协议»]
      { alternatives := [.«违反法律法规», .«违反协议», .«违反公示规则»] } (reading := .anyViolation),
    express .provider .power .user [.«终止协议»]
      { required := [.«违反法律法规», .«违反协议», .«违反公示规则»] } (reading := .jointViolation)]

-- 后果 · 协议终止时，用户对应的效果为无权要求续服履行或保留披露账户信息
def paragraph_6912 : Clause :=
  clause 6912 "4@6912" "113492dad15aa8fd" [
    express .user .effect .provider [.«无权要求续服履行或保留披露账户信息»] { required := [.«协议终止»] },
    express .parties .effect .provider [.«不影响守约方向违约方追责»] { required := [.«协议终止»] }]

-- 法律 · 双方对应的效果为适用中国大陆法律
def paragraph_7026 : Clause :=
  clause 7026 "1@7026" "95d12aaeb428b8cf" [
    express .parties .effect .provider [.«适用中国大陆法律»]]

-- 争议 · 出现协议争议时，双方尽力友好协商
def paragraph_7075 : Clause :=
  clause 7075 "2@7075" "4d6833c59277b224" [
    express .parties .effort .provider [.«友好协商»] { required := [.«出现协议争议»] },
    express .parties .permission .provider [.«向被告所在地有管辖权法院起诉»] { required := [.«协商不成»] }]

-- 可分 · 废止或无效或不可执行时，双方对应的效果为其余条款效力可执行性不受影响
def paragraph_7156 : Clause :=
  clause 7156 "1@7156" "4cb23603ce76727d" [
    express .parties .effect .provider [.«其余条款效力可执行性不受影响»]
      { alternatives := [.«废止», .«无效», .«不可执行»] }]

-- 解释 · 法律允许时，平台有权解释协议条款
def paragraph_7210 : Clause :=
  clause 7210 "2@7210" "6acdf19a08e1c7a9" [
    express .provider .power .user [.«解释协议条款»] { required := [.«法律允许»] }]

def agreement : Agreement where
  version := "alibaba-taopiaopiao-returnsreference-cn-e76cfcfc97cf43d7"
  operator := "上海淘票票影视文化有限公司"
  clauses := [
    paragraph_35, paragraph_175, paragraph_260, paragraph_425,
    paragraph_483, paragraph_647, paragraph_672, paragraph_860,
    paragraph_1080, paragraph_1383, paragraph_1515, paragraph_1598,
    paragraph_1938, paragraph_2000, paragraph_2151, paragraph_2173,
    paragraph_2276, paragraph_2304, paragraph_2323, paragraph_2359,
    paragraph_2380, paragraph_2411, paragraph_2441, paragraph_2517,
    paragraph_2568, paragraph_2634, paragraph_2659, paragraph_2682,
    paragraph_2701, paragraph_2725, paragraph_2751, paragraph_2786,
    paragraph_2820, paragraph_2834, paragraph_2853, paragraph_2868,
    paragraph_2973, paragraph_3359, paragraph_3599, paragraph_3648,
    paragraph_3762, paragraph_3864, paragraph_3942, paragraph_4026,
    paragraph_4079, paragraph_4171, paragraph_4228, paragraph_4536,
    paragraph_4576, paragraph_4592, paragraph_4616, paragraph_4637,
    paragraph_4657, paragraph_4695, paragraph_4722, paragraph_4789,
    paragraph_4863, paragraph_4988, paragraph_5039, paragraph_5081,
    paragraph_5183, paragraph_5200, paragraph_5243, paragraph_5347,
    paragraph_5398, paragraph_5459, paragraph_5544, paragraph_5625,
    paragraph_5682, paragraph_5794, paragraph_5886, paragraph_5964,
    paragraph_6164, paragraph_6323, paragraph_6742, paragraph_6793,
    paragraph_6868, paragraph_6912, paragraph_7026, paragraph_7075,
    paragraph_7156, paragraph_7210]

end Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.ReturnsReference.Effective20200527He76cfcfc
