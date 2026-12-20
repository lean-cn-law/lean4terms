import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637

open Lean4Terms.Agreements

-- 入口 · 平台对应的效果为使用淘宝支付宝账户或标识服务
def paragraph_24 : Clause :=
  clause 24 "@24" "0b235d30c34645ac" [
    express .provider .effect .user [.«使用淘宝支付宝账户或标识服务»],
    express .user .duty .provider [.«读懂接受整套用户协议再使用»]]
    (needs := ["淘宝平台服务协议@T", "法律声明@ATLN", "支付宝及客户端服务协议"])

-- 提示 · 用户应重点阅读免责限制适用法争议等
def paragraph_164 : Clause :=
  clause 164 "@164" "bb51e558c80f6936" [
    express .user .duty .provider [.«重点阅读免责限制适用法争议等»],
    express .user .permission .provider [.«客服咨询»] { required := [.«有疑问»] }]

-- 同意 · 按提示阅读确认同意且登录使用时，用户对应的效果为视为接受整套协议
def paragraph_249 : Clause :=
  clause 249 "@249" "6f442f0a720bd7d1" [
    express .user .effect .provider [.«视为接受整套协议»] { required := [.«按提示阅读确认同意», .«登录使用»] },
    express .user .duty .provider [.«立即停止操作»] { required := [.«不同意任一项»] }]

-- 签约 · 用户与淘票票经营者签署
def paragraph_414 : Clause :=
  clause 414 "@414" "deac7283d6abcbe7" [] (reason := "用户与淘票票经营者签署")

-- 服务范围 · 网站应用手机淘宝支付宝微信等频道，依语境可指经营者
def paragraph_472 : Clause :=
  clause 472 "1" "5ea3cdbe785bd68d" [] (reason := "网站应用手机淘宝支付宝微信等频道，依语境可指经营者")

-- 主体 · 上海淘票票影视文化有限公司
def paragraph_655 : Clause :=
  clause 655 "2" "14b30893b9e95457" [] (reason := "上海淘票票影视文化有限公司")

-- 主办方 · 举办活动并通过演出娱乐页售票的单位
def paragraph_680 : Clause :=
  clause 680 "3" "8bc681b6f57129e9" [] (reason := "举办活动并通过演出娱乐页售票的单位")

-- 演出票 · 包括演出体育赛事和展览等
def paragraph_732 : Clause :=
  clause 732 "4" "2c2dbece40c72f39" [] (reason := "包括演出体育赛事和展览等")

-- 用户 · 用户对应的效果为注册登录并使用者属用户
def paragraph_767 : Clause :=
  clause 767 "5" "174f210f726df707" [
    express .user .effect .provider [.«注册登录并使用者属用户»],
    express .user .effect .provider [.«视为同一用户»]
      { alternatives := [.«任一身份关联信息相同», .«任一身份关联信息相似», .«标记形成批量信息», .«身份信息其他不真实有效», .«排查合理判断淘支账户同一实控人»] }]

-- 权属 · 排除另行声明时，平台对应的效果为产品技术软件数据等权利归经营者或权利人
def paragraph_955 : Clause :=
  clause 955 "1@955" "ef4c074c3f5da933" [
    express .provider .effect .user [.«产品技术软件数据等权利归经营者或权利人»] { excluded := [.«另行声明»] },
    express .user .ban .provider [.«擅自复制发行改编翻译上传等使用内容»] { excluded := [.«经营者或权利人许可»] },
    express .user .liability .provider [.«未获许可使用责任»] { required := [.«擅自使用»] }]

-- 用户内容 · 上传内容或发布内容时，相关主体可全球免费可转授分授使用
def paragraph_1175 : Clause :=
  clause 1175 "2@1175" "076bda2708837072" [
    express .group .permission .provider [.«全球免费可转授分授使用»] { alternatives := [.«上传内容», .«发布内容»] },
    express .group .permission .provider [.«自行或委托专业第三方独立维权», .«独立决策实施并取得全部赔偿»]
      { required := [.«发布上传内容遭侵害»] },
    express .user .liability .provider [.«发布内容侵权全部责任»] { required := [.«内容侵权»] },
    express .user .duty .provider [.«赔偿经营者关联方或授权第三方损失»] { required := [.«发布上传致侵权损失»] }]

-- 能力 · 无或限制民事行为能力时，用户被建议请监护人阅读并征同意使用
def paragraph_1478 : Clause :=
  clause 1478 "1@1478" "26ac4e2e5e866317" [
    express .user .advice .provider [.«请监护人阅读并征同意使用»] { required := [.«无或限制民事行为能力»] },
    express .user .liability .provider [.«依法承担后果»] { required := [.«缺乏相应行为能力»] },
    express .guardian .liability .provider [.«依法承担后果»] { required := [.«缺乏相应行为能力»] }]

-- 注册 · 用户应保证注册信息真实准确
def paragraph_1610 : Clause :=
  clause 1610 "2@1610" "4e06d8cbdae7c734" [
    express .user .duty .provider [.«保证注册信息真实准确»],
    express .user .duty .provider [.«及时提供更新»] { required := [.«注册信息变动»] }]

-- 账号 · 平台应提供最大限度安全保障
def paragraph_1693 : Clause :=
  clause 1693 "3@1693" "129c141ea940faf3" [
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
def paragraph_2033 : Clause :=
  clause 2033 "4@2033" "8cab5f91cccce047" [
    express .user .ban .provider [.«用他人淘宝支付宝账户登录», .«盗用账号», .«泄露他人信息»]]

-- 隐私 · 使用淘票票时，平台可依公示政策收集存储使用披露保护个人信息
def paragraph_2095 : Clause :=
  clause 2095 "@2095" "154a584631bf491c" [
    express .provider .permission .user [.«依公示政策收集存储使用披露保护个人信息»] { required := [.«使用淘票票»] },
    express .user .advice .provider [.«完整阅读政策»]] (needs := ["淘票票隐私权政策"])

-- 资料 · 用户可随时查询修改删除个人资料
def paragraph_2246 : Clause :=
  clause 2246 "1@2246" "a125d2011f73bf03" [
    express .user .permission .provider [.«随时查询修改删除个人资料»]]

-- 使用 · 用户可按约使用、随时停止使用
def paragraph_2268 : Clause :=
  clause 2268 "2@2268" "85507f6542ebc401" [
    express .user .permission .provider [.«按约使用», .«随时停止使用»],
    express .user .liability .provider [.«使用中全部行为后果»]]

-- 发布 · 用户应确保发布不含所列内容
def paragraph_2371 : Clause :=
  clause 2371 "3@2371" "da207fd0851aa46e" [
    express .user .duty .provider [.«确保发布不含所列内容»]]

-- 法规 · 用户不得发布违法禁止内容
def paragraph_2399 : Clause :=
  clause 2399 "3(1)" "286eeeeadab54eed" [
    express .user .ban .provider [.«发布违法禁止内容»]] (sources := [2371])

-- 有害 · 用户不得发布政治宣传迷信色情赌博暴力恐怖教唆等内容
def paragraph_2418 : Clause :=
  clause 2418 "3(2)" "2558334b4097215d" [
    express .user .ban .provider [.«发布政治宣传迷信色情赌博暴力恐怖教唆等内容»]] (sources := [2371])

-- 真实性 · 用户不得发布欺诈虚假不准误导信息
def paragraph_2454 : Clause :=
  clause 2454 "3(3)" "ee1f0149e34b95c9" [
    express .user .ban .provider [.«发布欺诈虚假不准误导信息»]] (sources := [2371])

-- 权利 · 用户不得发布侵权或涉及他人商业秘密专有权利内容
def paragraph_2475 : Clause :=
  clause 2475 "3(4)" "b85782d6a0de1412" [
    express .user .ban .provider [.«发布侵权或涉及他人商业秘密专有权利内容»]] (sources := [2371])

-- 侵权 · 用户不得发布侮辱诽谤恐吓隐私侵权信息
def paragraph_2506 : Clause :=
  clause 2506 "3(5)" "681526b715334ea1" [
    express .user .ban .provider [.«发布侮辱诽谤恐吓隐私侵权信息»]] (sources := [2371])

-- 恶意代码 · 用户不得发布可能破坏系统或秘密获取资料的恶意代码
def paragraph_2536 : Clause :=
  clause 2536 "3(6)" "0439f2e5fb37a5b0" [
    express .user .ban .provider [.«发布可能破坏系统或秘密获取资料的恶意代码»]] (sources := [2371])

-- 其他 · 用户不得发布违背公益道德或依协议公示不适宜信息
def paragraph_2612 : Clause :=
  clause 2612 "3(7)" "5eafe440bbb57e41" [
    express .user .ban .provider [.«发布违背公益道德或依协议公示不适宜信息»]] (sources := [2371])

-- 安全 · 用户不得危害国家安全泄密侵害集体公民等权益
def paragraph_2663 : Clause :=
  clause 2663 "4@2663" "4d911a326c4d9fb3" [
    express .user .ban .provider [.«危害国家安全泄密侵害集体公民等权益»]]

-- 实施 · 用户不得煽动破坏宪法法律法规实施信息
def paragraph_2729 : Clause :=
  clause 2729 "4(1)" "4c020f80e17c468c" [
    express .user .ban .provider [.«煽动破坏宪法法律法规实施信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 政权 · 用户不得煽动颠覆政权制度信息
def paragraph_2754 : Clause :=
  clause 2754 "4(2)" "4c6f1f8a275db55c" [
    express .user .ban .provider [.«煽动颠覆政权制度信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 统一 · 用户不得煽动分裂破坏统一信息
def paragraph_2777 : Clause :=
  clause 2777 "4(3)" "a59156dabb0f5b77" [
    express .user .ban .provider [.«煽动分裂破坏统一信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结信息
def paragraph_2796 : Clause :=
  clause 2796 "4(4)" "89c43779fa84807d" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 秩序 · 用户不得捏造歪曲谣言扰序信息
def paragraph_2820 : Clause :=
  clause 2820 "4(5)" "96bcc47c837ac651" [
    express .user .ban .provider [.«捏造歪曲谣言扰序信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 有害 · 用户不得迷信淫秽色情赌博暴力凶杀恐怖教唆信息
def paragraph_2846 : Clause :=
  clause 2846 "4(6)" "bedb4bb27ee7123b" [
    express .user .ban .provider [.«迷信淫秽色情赌博暴力凶杀恐怖教唆信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 人身 · 用户不得侮辱诽谤恶意攻击信息
def paragraph_2881 : Clause :=
  clause 2881 "4(7)" "680e840b73918c2c" [
    express .user .ban .provider [.«侮辱诽谤恶意攻击信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 信誉 · 用户不得损害国家机关信誉信息
def paragraph_2915 : Clause :=
  clause 2915 "4(8)" "74f73f0509372f4c" [
    express .user .ban .provider [.«损害国家机关信誉信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 违法 · 用户不得其他违反宪法法律行政法规信息
def paragraph_2929 : Clause :=
  clause 2929 "4(9)" "af5e3272d68ace7e" [
    express .user .ban .provider [.«其他违反宪法法律行政法规信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 广告 · 用户不得商业广告信息
def paragraph_2948 : Clause :=
  clause 2948 "4(10)" "e66c68e7f564279d" [
    express .user .ban .provider [.«商业广告信息»] (ways := [.make, .copy, .transmit])] (sources := [2663])

-- 商业 · 排除淘票票授权许可时，用户不得以淘票票名义或为媒介进行商业活动
def paragraph_2963 : Clause :=
  clause 2963 "5@2963" "354964a9961f7dcb" [
    express .user .ban .provider [.«以淘票票名义或为媒介进行商业活动»] { excluded := [.«淘票票授权许可»] },
    express .user .ban .provider [.«以平台为非法活动媒介»]]

-- 活动 · 用户应正当合理参与优惠活动
def paragraph_3068 : Clause :=
  clause 3068 "6" "0f16d4e2b2f2930d" [
    express .user .duty .provider [.«正当合理参与优惠活动»],
    express .provider .power .user [.«合理酌处»] { required := [.«拥堵延时等问题»] },
    express .group .power .provider [.«取消参与及收回已用未用权益», .«取消订单冻结限用终止销号追责»]
      { required := [.«发现不当参与活动»] },
    express .user .effect .provider [.«同人限参与一次»]
      { required := [.«参与平台合作方相关优惠活动»],
        excluded := [.«活动另约»] }]
    (needs := ["活动规则"])

-- 订单 · 用户应阅读核对并完全同意后提交付款、妥善保管票券
def paragraph_3450 : Clause :=
  clause 3450 "7" "41270caaed63e6a9" [
    express .user .duty .provider [.«阅读核对并完全同意后提交付款», .«妥善保管票券»],
    express .user .effect .provider [.«接受全部内容并与影院或主办方成立购买合同»] { required := [.«确认订单», .«完成付款»] },
    express .user .liability .provider [.«自负遗失损失»] { required := [.«保管不当致票券遗失»] }]

-- 发票 · 消费时时，用户可向相应服务方索取发票及凭证
def paragraph_3684 : Clause :=
  clause 3684 "8" "adf4a34e31e78680" [
    express .user .permission .external [.«向相应服务方索取发票及凭证»] { required := [.«消费时»] },
    express .external .effect .provider [.«以实付价款为发票金额»],
    express .user .permission .provider [.«按大麦或主办方规则开票»]
      { required := [.«演出票开票需求»] }]
    (needs := ["大麦及主办方规则"])

-- 交易 · 用户应真实消费
def paragraph_3813 : Clause :=
  clause 3813 "9" "38833c56f1d6cf38" [
    express .user .duty .provider [.«真实消费»],
    express .user .ban .provider [.«交易»] { alternatives := [.«转售目的», .«其他商业目的», .«非法目的»] }]

-- 退改 · 事前已购票，自身原因无法前往或不可抗力无法前往或拟调整安排时，平台适用顺序为电影或演出退改
def paragraph_3862 : Clause :=
  clause 3862 "10" "51e3cbe044f50ef8" [
    express .provider .priority .user [.«电影或演出退改»]
      { required := [.«事前已购票»],
        alternatives := [.«自身原因无法前往», .«不可抗力无法前往», .«拟调整安排»] }
      (takesPriority := ["相应订单展示信息"]),
    express .user .duty .provider [.«提交前阅读认可全部项目信息»]]
    (needs := ["相应订单展示信息", "电影退改签服务协议@ATPR", "演出订票服务条款@ADE", "购票须知"])

-- 使用 · 用户不得侵害平台或第三方合法权益、非法活动干扰运行恶意诋毁
def paragraph_4083 : Clause :=
  clause 4083 "11" "12b5b6f8d9f045b6" [
    express .user .ban .provider [.«侵害平台或第三方合法权益», .«非法活动干扰运行恶意诋毁»]]

-- 第三方 · 排除淘票票事先同意时，用户不得自行授权第三方使用发布内容
def paragraph_4185 : Clause :=
  clause 4185 "12" "42b7031527b150bd" [
    express .user .ban .provider [.«自行授权第三方使用发布内容»] { excluded := [.«淘票票事先同意»] }]

-- 抓取 · 排除事先书面许可时，用户不得未认可程序等非正常技术抓取
def paragraph_4263 : Clause :=
  clause 4263 "13" "4fb9ae54de7fda46" [
    express .user .ban .provider [.«未认可程序等非正常技术抓取»]
      { excluded := [.«事先书面许可»] } (ways := [.direct, .authorize, .assist])]

-- 公示 · 用户对应的效果为认可规则按规则享权履责
def paragraph_4347 : Clause :=
  clause 4347 "14" "8c5dfe54c5bf5987" [
    express .user .effect .provider [.«认可规则按规则享权履责»]] (needs := ["公示规则"])

-- 交易平台 · 平台对应的效果为提供第三方票务衍生品交易场所
def paragraph_4400 : Clause :=
  clause 4400 "1@4400" "b1b0b1020f6bc8a3" [
    express .provider .effect .user [.«提供第三方票务衍生品交易场所»],
    express .external .duty .user [.«服务方提供所购商品服务»],
    express .external .effect .provider [.«提供制定排期选座价格和交易规则»],
    express .external .permission .provider [.«依市场自主定价调整»] { required := [.«依法依规»] },
    express .provider .priority .user [.«成交价格»]
      { required := [.«结算»] }
      (takesPriority := ["订单结算页价格"]),
    express .user .duty .external [.«与服务方协商»] { required := [.«价格争议»] },
    express .provider .permission .user [.«提供必要信息协商协助»]
      { required := [.«价格争议»] }]
    (needs := ["订单结算页价格", "购买页"])

-- 运行 · 平台应按约提供良好服务并采取必要技术管理措施
def paragraph_4805 : Clause :=
  clause 4805 "2@4805" "d11d7a6d4fb24eee" [
    express .provider .duty .user [.«按约提供良好服务并采取必要技术管理措施»],
    express .provider .effort .user [.«事先通告»] { required := [.«系统维护升级需暂停»] }]

-- 删除 · 内容违法或内容违反协议或内容违反公示规则时，平台有权随时删除用户评价等
def paragraph_4897 : Clause :=
  clause 4897 "3@4897" "49ba80b22d7d6c1f" [
    express .provider .power .user [.«随时删除用户评价等»]
      { alternatives := [.«内容违法», .«内容违反协议», .«内容违反公示规则»] }]

-- 票价 · 在线购票时，平台应披露所付票款情况
def paragraph_4954 : Clause :=
  clause 4954 "4@4954" "9b9d17d79e601fac" [
    express .provider .duty .user [.«披露所付票款情况»] { required := [.«在线购票»] },
    express .provider .possibility .user [.«披露原价所含服务费»] { required := [.«在线购票»] },
    express .user .permission .provider [.«查电影服务费说明»],
    express .provider .possibility .user [.«纸质影票与线上明细不同»] { required := [.«影院系统差异»] },
    express .provider .priority .user [.«线上购票价款与构成»]
      { required := [.«电影票»] }
      (takesPriority := ["购票页面总价实付", "服务费说明@ATPS"]),
    express .user .permission .provider [.«在线购券»],
    express .provider .priority .user [.«其他商品规则»]
      (takesPriority := ["商品页面"])]
    (needs := ["购票页面总价实付", "服务费说明@ATPS", "商品页面"])

-- 演出票 · 演出票销售时，平台对应的效果为向大麦和主办方提供展示交易空间技术
def paragraph_5221 : Clause :=
  clause 5221 "5@5221" "75d309736aa803de" [
    express .provider .effect .user [.«向大麦和主办方提供展示交易空间技术»] { required := [.«演出票销售»] },
    express .external .duty .user [.«大麦和主办方负责发布销售售后»] { required := [.«演出票销售»] },
    express .external .liability .user [.«大麦和主办方负责演出票争议»] { required := [.«演出票交易服务争议»] }]

-- 变更 · 业务需要或合作方变更或其他相似变化时，平台有权相应变更
def paragraph_5394 : Clause :=
  clause 5394 "6@5394" "35d66fb105e5bcc4" [
    express .provider .power .user [.«相应变更»] { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }]

-- 合作 · 业务需要或合作方变更或其他相似变化时，平台有权中止终止合作
def paragraph_5434 : Clause :=
  clause 5434 "6(1)" "4e2637bd79de8f66" [
    express .provider .power .user [.«中止终止合作»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [5394])

-- 费用 · 业务策略调整，业务需要或合作方变更或其他相似变化时，平台有权调整自收服务费
def paragraph_5450 : Clause :=
  clause 5450 "6(2)" "2ef161f7bb4be3eb" [
    express .provider .power .user [.«调整自收服务费»]
      { required := [.«业务策略调整»],
        alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [5394])

-- 流程 · 业务需要或合作方变更或其他相似变化时，平台有权变更购票取票流程方式
def paragraph_5474 : Clause :=
  clause 5474 "6(3)" "1f527d3dbf8c144c" [
    express .provider .power .user [.«变更购票取票流程方式»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [5394])

-- 使用 · 业务需要或合作方变更或其他相似变化时，平台有权修改票券积分规则
def paragraph_5495 : Clause :=
  clause 5495 "6(4)" "a2319350e9b3b3f7" [
    express .provider .power .user [.«修改票券积分规则»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [5394])

-- 换座 · 影院系统服务器故障等特殊情况时，平台有权调换座位场次影院
def paragraph_5515 : Clause :=
  clause 5515 "6(5)" "d2da984a58d62225" [
    express .provider .power .user [.«调换座位场次影院»]
      { required := [.«影院系统服务器故障等特殊情况»] }] (sources := [5394])

-- 退票 · 业务需要或合作方变更或其他相似变化时，平台有权按平台及合作方原则为用户退票
def paragraph_5553 : Clause :=
  clause 5553 "6(6)" "08192aa7abcaa1d8" [
    express .provider .power .user [.«按平台及合作方原则为用户退票»]
      { alternatives := [.«业务需要», .«合作方变更», .«其他相似变化»] }] (sources := [5394])
    (needs := ["平台合作方退票原则"])

-- 票券 · 平台适用顺序为兑换代金券使用
def paragraph_5580 : Clause :=
  clause 5580 "7@5580" "aa61d87c61d12409" [
    express .provider .priority .user [.«兑换代金券使用»] (takesPriority := ["平台公示"]),
    express .user .duty .provider [.«规定日期范围正当合理使用»]] (needs := ["平台公示"])

-- 争议 · 实际消费发生问题时，用户应与影院或主办方协商
def paragraph_5647 : Clause :=
  clause 5647 "8@5647" "7823dbc46b26253d" [
    express .user .duty .external [.«与影院或主办方协商»] { required := [.«实际消费发生问题»] },
    express .provider .permission .user [.«提供必要信息协助解决争议»] { required := [.«实际消费发生问题»] }]

-- 资料 · 第四条第二个第八项，凭位置区分
def paragraph_5733 : Clause :=
  clause 5733 "8@5733" "310ed7315664bf8c" [
    express .provider .power .user [.«查阅用户资料»],
    express .provider .power .user [.«要求解释改正»] { required := [.«有合理怀疑»] },
    express .provider .power .user [.«中止终止服务或注销»] { alternatives := [.«无法合理解释», .«拒绝修改»] },
    express .provider .claim .user [.«相应赔偿»] { required := [.«资料问题致平台损失»] }]

-- 服务 · 业务需要时，平台有权修改中止终止服务
def paragraph_5858 : Clause :=
  clause 5858 "9@5858" "9716df8dd80309f2" [
    express .provider .power .user [.«修改中止终止服务»] { required := [.«业务需要»] },
    express .provider .duty .user [.«按法定程序方式告知»] { required := [.«修改中止终止服务»] }]

-- 更正 · 发现显示错误时，平台有权更正错误
def paragraph_5909 : Clause :=
  clause 5909 "10@5909" "b3c9d7307f4861a1" [
    express .provider .power .user [.«更正错误»] { required := [.«发现显示错误»] }]

-- 系统 · 系统或不可抗力致中断延时终止无法正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_5952 : Clause :=
  clause 5952 "1@5952" "3b0ec08cc58c90f8" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«系统或不可抗力致中断延时终止无法正常用»],
        excluded := [.«法律明确规定»] }]
    (needs := ["其他法定免责"])

-- 维护 · 公告维护致服务不能正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_6054 : Clause :=
  clause 6054 "1(1)" "c196a6d5938639f3" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«公告维护致服务不能正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5952])

-- 第三人 · 公共服务或第三人致服务不能正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_6071 : Clause :=
  clause 6071 "1(2)" "9bec8b500ce98dcb" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«公共服务或第三人致服务不能正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5952])

-- 不可抗力 · 不可抗力致系统故障不能正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_6114 : Clause :=
  clause 6114 "1(3)" "bd15e91b0c9ddfc6" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«不可抗力致系统故障不能正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5952])

-- 其他 · 攻击电信调整故障网站升级银行等致中断延迟无法正常用，排除法律明确规定时，平台声明免于承担服务障碍违约责任
def paragraph_6218 : Clause :=
  clause 6218 "1(4)" "f5495b6316e63c9f" [
    express .provider .disclaimer .user [.«服务障碍违约责任»]
      { required := [.«攻击电信调整故障网站升级银行等致中断延迟无法正常用»],
        excluded := [.«法律明确规定»] }] (sources := [5952])

-- 换座 · 用户致异常换座或合作方致异常换座或系统商致异常换座，排除法律明确规定时，平台声明免于承担异常换座
def paragraph_6269 : Clause :=
  clause 6269 "2@6269" "31d1dbf1e76df05f" [
    express .provider .disclaimer .user [.«异常换座»]
      { alternatives := [.«用户致异常换座», .«合作方致异常换座», .«系统商致异常换座»],
        excluded := [.«法律明确规定»] }]

-- 响应 · 平台对应的效果为采取行动需合理时间
def paragraph_6330 : Clause :=
  clause 6330 "3@6330" "4b49f2bd0e3acf58" [
    express .provider .effect .user [.«采取行动需合理时间»],
    express .provider .possibility .user [.«未能阻止损害发生扩大»] { required := [.«响应请求»] },
    express .provider .disclaimer .user [.«响应请求未避免损害»]
      { required := [.«响应请求»],
        excluded := [.«法律明确规定»] }]

-- 支付 · 用户致支付异常或第三方支付平台致异常，排除法律明确规定时，平台声明免于承担支付异常致账号不能用或损失
def paragraph_6415 : Clause :=
  clause 6415 "4@6415" "64ab525dd5671f92" [
    express .provider .disclaimer .user [.«支付异常致账号不能用或损失»]
      { alternatives := [.«用户致支付异常», .«第三方支付平台致异常»],
        excluded := [.«法律明确规定»] },
    express .user .liability .provider [.«支付异常损失»] { alternatives := [.«用户致支付异常», .«第三方支付平台致异常»] }]

-- 信息 · 平台适用顺序为展示信息仅供参考
def paragraph_6496 : Clause :=
  clause 6496 "5@6496" "29b2ae8dc118ffd8" [
    express .provider .priority .user [.«展示信息仅供参考»] (takesPriority := ["实际情况"])] (needs := ["实际情况"])

-- 违约 · 违反协议或违反公示规则时，平台有权采取必要措施追责
def paragraph_6553 : Clause :=
  clause 6553 "1@6553" "1246a6fc28403792" [
    express .provider .power .user [.«采取必要措施追责»] { alternatives := [.«违反协议», .«违反公示规则»] },
    express .provider .power .user [.«处置同一用户其他账号»]
      { required := [.«同一用户多个淘票票账号»],
        alternatives := [.«违反协议», .«违反公示规则»] }]

-- 赔偿 · 违法或违反协议公示规则且造成相应损失时，用户应赔偿平台关联方及第三方相应损失
def paragraph_6665 : Clause :=
  clause 6665 "2@6665" "c11eee74dd5e6ab4" [
    express .user .duty .provider [.«赔偿平台关联方及第三方相应损失»] { required := [.«违法或违反协议公示规则», .«造成相应损失»] }]

-- 追偿 · 用户行为引起第三方主张且已向第三方履行给付等义务时，相关主体可请求追偿相应损失
def paragraph_6757 : Clause :=
  clause 6757 "3@6757" "e245c5bbf2c576e8" [
    express .group .claim .provider [.«追偿相应损失»] { required := [.«用户行为引起第三方主张», .«已向第三方履行给付等义务»] }]

-- 联系 · 用户应保持真实有效可联系且及时更新、及时关注通知
def paragraph_6835 : Clause :=
  clause 6835 "1@6835" "0d2400acc321b87e" [
    express .user .duty .provider [.«保持真实有效可联系且及时更新», .«及时关注通知»],
    express .provider .permission .user [.«系统消息联系»],
    express .provider .duty .user [.«通过一项或多项联系方式通知»] { required := [.«发送通知»] }]

-- 通知 · 电子书面通知发送成功时，平台对应的效果为发送成功视为送达
def paragraph_7035 : Clause :=
  clause 7035 "2@7035" "4529c931129b9338" [
    express .provider .effect .user [.«发送成功视为送达»] { required := [.«电子书面通知发送成功»] },
    express .provider .effect .user [.«交邮后第五个自然日视为送达»] { required := [.«按所供地址交邮»] }]

-- 司法 · 因使用淘票票争议时，有权机关可短信邮件等或邮寄一种或多种送达
def paragraph_7194 : Clause :=
  clause 7194 "3@7194" "5d940a093bd749ee" [
    express .authority .permission .user [.«短信邮件等或邮寄一种或多种送达»] { required := [.«因使用淘票票争议»] },
    express .authority .effect .provider [.«向指定联系方式发出视为送达»] { required := [.«向注册或更新联系方式发法律文书»] },
    express .authority .effect .provider [.«以最先送达为准»] { required := [.«多种文书送达方式»] },
    express .authority .effect .provider [.«覆盖各司法阶段»],
    express .user .duty .provider [.«保证联系方式准确有效并实时更新»],
    express .user .liability .provider [.«误送迟送可能后果»] { required := [.«联系不确或未及时更新致送达问题»] }]

-- 修改 · 业务需要且必要时时，平台有权修改协议
def paragraph_7613 : Clause :=
  clause 7613 "1@7613" "46a03688be1a3f9f" [
    express .provider .power .user [.«修改协议»] { required := [.«业务需要», .«必要时»] },
    express .provider .duty .user [.«法定程序方式公告»] { required := [.«修改协议»] }]

-- 选择 · 不接受变更时，用户可主动停止使用
def paragraph_7664 : Clause :=
  clause 7664 "2@7664" "f90beb89cbb6f24c" [
    express .user .permission .provider [.«主动停止使用»] { required := [.«不接受变更»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«生效后继续使用»] }]

-- 终止 · 违反法律法规或违反协议或违反公示规则时，平台有权终止协议
def paragraph_7739 : Clause :=
  clause 7739 "3@7739" "7793b43e80f2d925" [
    express .provider .power .user [.«终止协议»]
      { alternatives := [.«违反法律法规», .«违反协议», .«违反公示规则»] } (reading := .anyViolation),
    express .provider .power .user [.«终止协议»]
      { required := [.«违反法律法规», .«违反协议», .«违反公示规则»] } (reading := .jointViolation)]

-- 后果 · 协议终止时，用户对应的效果为无权要求续服履行或保留披露账户信息
def paragraph_7783 : Clause :=
  clause 7783 "4@7783" "113492dad15aa8fd" [
    express .user .effect .provider [.«无权要求续服履行或保留披露账户信息»] { required := [.«协议终止»] },
    express .parties .effect .provider [.«不影响守约方向违约方追责»] { required := [.«协议终止»] }]

-- 法律 · 双方对应的效果为适用中国大陆法律
def paragraph_7897 : Clause :=
  clause 7897 "1@7897" "95d12aaeb428b8cf" [
    express .parties .effect .provider [.«适用中国大陆法律»]]

-- 争议 · 出现协议争议时，双方尽力友好协商
def paragraph_7946 : Clause :=
  clause 7946 "2@7946" "4d6833c59277b224" [
    express .parties .effort .provider [.«友好协商»] { required := [.«出现协议争议»] },
    express .parties .permission .provider [.«向被告所在地有管辖权法院起诉»] { required := [.«协商不成»] }]

-- 可分 · 废止或无效或不可执行时，双方对应的效果为其余条款效力可执行性不受影响
def paragraph_8027 : Clause :=
  clause 8027 "1@8027" "4cb23603ce76727d" [
    express .parties .effect .provider [.«其余条款效力可执行性不受影响»]
      { alternatives := [.«废止», .«无效», .«不可执行»] }]

-- 解释与入口 · 法律允许时，平台有权解释协议条款
def paragraph_8081 : Clause :=
  clause 8081 "2@8081" "ea0a56de7d2a3ad1" [
    express .provider .power .user [.«解释协议条款»] { required := [.«法律允许»] },
    express .user .duty .provider [.«读懂接受整套用户协议再使用»]]
    (needs := ["淘宝平台服务协议@T", "法律声明@ATLN", "支付宝及客户端服务协议"])

-- 重复提示 · 用户应重点阅读免责限制适用法争议等
def paragraph_8249 : Clause :=
  clause 8249 "2@8249" "bb51e558c80f6936" [
    express .user .duty .provider [.«重点阅读免责限制适用法争议等»],
    express .user .permission .provider [.«客服咨询»] { required := [.«有疑问»] }] (sources := [164])

-- 确认 · 按提示阅读确认同意且登录使用时，用户对应的效果为视为接受整套协议
def paragraph_8334 : Clause :=
  clause 8334 "2@8334" "6f442f0a720bd7d1" [
    express .user .effect .provider [.«视为接受整套协议»] { required := [.«按提示阅读确认同意», .«登录使用»] },
    express .user .duty .provider [.«立即停止操作»] { required := [.«不同意任一项»] }] (sources := [249])

-- 旧版 · 指向单独的旧版本查看入口
def paragraph_8457 : Clause :=
  clause 8457 "2@8457" "1943a7be6a5ba5a9" [] (needs := ["旧版链接"]) (reason := "指向单独的旧版本查看入口")

def agreement : Agreement where
  version := "alibaba-taopiaopiao-services-cn-0ab74637773d4bc7"
  operator := "上海淘票票影视文化有限公司"
  clauses := [
    paragraph_24, paragraph_164, paragraph_249, paragraph_414,
    paragraph_472, paragraph_655, paragraph_680, paragraph_732,
    paragraph_767, paragraph_955, paragraph_1175, paragraph_1478,
    paragraph_1610, paragraph_1693, paragraph_2033, paragraph_2095,
    paragraph_2246, paragraph_2268, paragraph_2371, paragraph_2399,
    paragraph_2418, paragraph_2454, paragraph_2475, paragraph_2506,
    paragraph_2536, paragraph_2612, paragraph_2663, paragraph_2729,
    paragraph_2754, paragraph_2777, paragraph_2796, paragraph_2820,
    paragraph_2846, paragraph_2881, paragraph_2915, paragraph_2929,
    paragraph_2948, paragraph_2963, paragraph_3068, paragraph_3450,
    paragraph_3684, paragraph_3813, paragraph_3862, paragraph_4083,
    paragraph_4185, paragraph_4263, paragraph_4347, paragraph_4400,
    paragraph_4805, paragraph_4897, paragraph_4954, paragraph_5221,
    paragraph_5394, paragraph_5434, paragraph_5450, paragraph_5474,
    paragraph_5495, paragraph_5515, paragraph_5553, paragraph_5580,
    paragraph_5647, paragraph_5733, paragraph_5858, paragraph_5909,
    paragraph_5952, paragraph_6054, paragraph_6071, paragraph_6114,
    paragraph_6218, paragraph_6269, paragraph_6330, paragraph_6415,
    paragraph_6496, paragraph_6553, paragraph_6665, paragraph_6757,
    paragraph_6835, paragraph_7035, paragraph_7194, paragraph_7613,
    paragraph_7664, paragraph_7739, paragraph_7783, paragraph_7897,
    paragraph_7946, paragraph_8027, paragraph_8081, paragraph_8249,
    paragraph_8334, paragraph_8457]

end Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.Services.Effective20230728H0ab74637
