import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3

open Lean4Terms.Agreements

-- 更新 · 调整表述的提示
def paragraph_19 : Clause :=
  clause 19 "@19" "c30f93ccdf30826d" [] (reason := "调整表述的提示")

-- 欢迎 · 天猫精灵商城服务
def paragraph_88 : Clause :=
  clause 88 "@88" "7d722c0185d8fe0d" [] (reason := "天猫精灵商城服务")

-- 阅读 · 用户应注册登录使用前理解全部条款并关注责任限制收费争议等
def paragraph_112 : Clause :=
  clause 112 "@112" "aebd5afa10c68dc1" [
    express .user .duty .provider [.«注册登录使用前理解全部条款并关注责任限制收费争议等»],
    express .provider .possibility .user [.«加粗下划线或单独提示»]]

-- 监护 · 未满十八岁或因智力精神健康不具完全能力时，用户应监护指导陪同阅读并获同意陪同使用
def paragraph_234 : Clause :=
  clause 234 "@234" "37c35c573b8242fd" [
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 同意 · 点击同意或其他接受行为时，用户对应的效果为视为已读理解同意协议及更新
def paragraph_323 : Clause :=
  clause 323 "@323" "ef202f9696117a2f" [
    express .user .effect .provider [.«视为已读理解同意协议及更新»] { alternatives := [.«点击同意», .«其他接受行为»] },
    express .user .permission .provider [.«向旗舰店电话或人工客服咨询»] { alternatives := [.«政策服务疑问», .«意见建议»] },
    express .user .ban .provider [.«继续操作»] { alternatives := [.«不同意条款更新», .«不能准确理解解释»] },
    express .user .permission .provider [.«退出服务»]
      { required := [.«符合退出条件»],
        alternatives := [.«不同意条款更新», .«不能准确理解解释»] }]

-- 主体 · 双方对应的效果为本人与精灵及或关联方就商城购买使用签约、附件及现有未来规则公告纳入且同效
def paragraph_619 : Clause :=
  clause 619 "@619" "0405a58a3104537e" [
    express .parties .effect .provider [.«本人与精灵及或关联方就商城购买使用签约», .«附件及现有未来规则公告纳入且同效»]]
    (needs := ["附件", "服务条款及业务活动规则"])

-- 修订 · 平台有权按发展运营需要修订
def paragraph_858 : Clause :=
  clause 858 "@858" "ecbbd7a0cc8b67fd" [
    express .provider .power .user [.«按发展运营需要修订»],
    express .provider .duty .user [.«公示等公告通知»] { required := [.«有修订»], excluded := [.«法规另定»] },
    express .parties .effect .provider [.«更新公布后于法定生效日期后自动生效并纳入协议»] { required := [.«已公布修订»] },
    express .user .permission .provider [.«立即停用»] { required := [.«不同意变更»] },
    express .user .permission .provider [.«退出服务»] { required := [.«不同意变更», .«符合退出条件»] },
    express .user .effect .provider [.«视为无异议同意遵守»] { required := [.«变更后继续用»] }]

-- 范围 · 注册登录或使用浏览时，用户对应的效果为个人组织为用户
def paragraph_1197 : Clause :=
  clause 1197 "1.1" "8c14cb5c6a254049" [
    express .user .effect .provider [.«个人组织为用户»] { alternatives := [.«注册登录», .«使用浏览»] }]

-- 外部 · 平台对应的效果为内置非直接提供服务属第三方服务
def paragraph_1243 : Clause :=
  clause 1243 "1.2" "1f8b224f8a4ed805" [
    express .provider .effect .user [.«内置非直接提供服务属第三方服务»]]

-- 关联 · 相关主体对应的效果为控制被控共同受控为关联
def paragraph_1354 : Clause :=
  clause 1354 "1.3" "3a972c7ef5d33a00" [
    express .group .effect .provider [.«控制被控共同受控为关联»],
    express .group .effect .provider [.«属控制»]
      { alternatives := [.«股权过半», .«投票权过半», .«协议等实质控制经营交易»] }]

-- 定义 · 排除商城另定时，双方适用顺序为未定义术语
def paragraph_1477 : Clause :=
  clause 1477 "1.4" "cbdc2d4ee2c55dd9" [
    express .parties .priority .provider [.«未定义术语»]
      { excluded := [.«商城另定»] }
      (takesPriority := ["精灵用户协议@ATJ"])]
    (needs := ["精灵用户协议@ATJ"])

-- 浏览 · 用户可不注册浏览商城
def paragraph_1545 : Clause :=
  clause 1545 "2.1.1" "b89bd53006ee91b3" [
    express .user .permission .provider [.«不注册浏览商城»],
    express .provider .effect .user [.«部分功能需登录»],
    express .user .duty .provider [.«具有适当民事能力»] { required := [.«注册登录或使用商城»] },
    express .minor .advice .provider [.«监护人阅读同意后使用»] { required := [.«未成年»] },
    express .user .permission .provider [.«按说明随时停用账号»],
    express .provider .power .user [.«依约保留或终止账号»]]

-- 关联 · 首次注册商城时，平台对应的效果为关联同号码精灵账号
def paragraph_1748 : Clause :=
  clause 1748 "2.1.2" "fcf79c98d6368c34" [
    express .provider .effect .user [.«关联同号码精灵账号»] { required := [.«首次注册商城»] },
    express .provider .effect .user [.«自动注册精灵账号»]
      { required := [.«首次注册商城»],
        excluded := [.«同号码已有精灵账号»] }]

-- 归属 · 完成注册时，用户对应的效果为仅初始注册者有使用权
def paragraph_1834 : Clause :=
  clause 1834 "2.1.3" "6c6460d43d0bf6ca" [
    express .user .effect .provider [.«仅初始注册者有使用权»] { required := [.«完成注册»] },
    express .user .ban .provider [.«赠借租转卖账号»],
    express .provider .effect .user [.«拥有账号所有权»],
    express .provider .power .user [.«回收账号»] { required := [.«经营需要»] }]

-- 安全 · 用户不得用他人手机号或精灵号注册商城
def paragraph_1932 : Clause :=
  clause 1932 "2.1.4" "3503c59f99354a8e" [
    express .user .ban .provider [.«用他人手机号或精灵号注册商城»]]

-- 登录 · 用户可凭账号名手机号与密码或精灵号登录
def paragraph_1988 : Clause :=
  clause 1988 "2.2.1" "f525b979ac57d765" [
    express .user .permission .provider [.«凭账号名手机号与密码或精灵号登录»],
    express .user .duty .provider [.«仅本人使用账号»],
    express .user .effect .provider [.«第三方使用或取信息授权无效»]
      { required := [.«直接或间接授权»],
        excluded := [.«平台同意»] },
    express .provider .power .user [.«拒服或终止协议»]
      { required := [.«依程序标准判断账户使用危及账号或信息安全可能»] }]
    (needs := ["商城规则"])

-- 资料 · 用户应保证注册信息真实合法有效并安全保管
def paragraph_2239 : Clause :=
  clause 2239 "2.2.2" "1d8212f918e71497" [
    express .user .duty .provider [.«保证注册信息真实合法有效并安全保管»],
    express .user .liability .provider [.«账户所有行为事件含支付和披露»]]

-- 冒用 · 用户不得使用他人账号密码或冒名发布或恶意误导
def paragraph_2378 : Clause :=
  clause 2378 "2.2.3" "a14636f1ee48aa8d" [
    express .user .ban .provider [.«使用他人账号密码或冒名发布或恶意误导»],
    express .provider .power .user [.«立即停服»] { required := [.«冒用或恶意误导»] },
    express .user .liability .provider [.«一切法律责任»] { required := [.«冒用或恶意误导»] },
    express .user .ban .provider [.«设置违法违规名称»],
    express .provider .power .user [.«回收账号名称»] { required := [.«名称违规»] },
    express .user .effect .provider [.«不影响手机号登录使用»] { required := [.«名称被回收»] },
    express .user .duty .provider [.«立即通知»] { required := [.«怀疑他人使用账号密码»] }]

-- 找回 · 个人原因遗失账号信息且申请找回时，用户应依要求提供合法真实有效资料
def paragraph_2602 : Clause :=
  clause 2602 "2.2.4" "5b76e5e3120cb51e" [
    express .user .duty .provider [.«依要求提供合法真实有效资料»] { required := [.«个人原因遗失账号信息», .«申请找回»] },
    express .provider .power .user [.«拒绝找回»] { required := [.«信息不符要求», .«未通过安全验证»] },
    express .provider .power .user [.«拒绝找回»] { required := [.«唯一凭证失效»] }]

-- 信息 · 使用商城时，用户对应的效果为同意接收信息及显示广告活动
def paragraph_2765 : Clause :=
  clause 2765 "2.3" "130b32bf73dfbbb5" [
    express .user .effect .provider [.«同意接收信息及显示广告活动»] { required := [.«使用商城»] }]

-- 通知 · 平台可向注册用户收货人经预留渠道应用及公众号等推送订单营销等信息
def paragraph_2869 : Clause :=
  clause 2869 "2.4" "2b55bc3f66420438" [
    express .provider .permission .user [.«向注册用户收货人经预留渠道应用及公众号等推送订单营销等信息»]]

-- 产品 · 平台适用顺序为价格优惠等全部产品信息
def paragraph_3039 : Clause :=
  clause 3039 "2.5" "ff60ea6bbf7690eb" [
    express .provider .priority .user [.«价格优惠等全部产品信息»] (takesPriority := ["商城官网"]),
    express .provider .power .user [.«解释说明产品信息»] { required := [.«法律允许»] }] (needs := ["商城官网"])

-- 能力 · 下单时，用户对应的效果为承认购买能力
def paragraph_3132 : Clause :=
  clause 3132 "3.1.1" "8725b9136bdee3c5" [
    express .user .effect .provider [.«承认购买能力»] { required := [.«下单»] },
    express .user .liability .provider [.«全部订单信息真实»] { required := [.«下单»] }]

-- 收货人 · 下单时，用户应核对商品规格价量和收件信息
def paragraph_3197 : Clause :=
  clause 3197 "3.1.2" "78dd47612af06c97" [
    express .user .duty .provider [.«核对商品规格价量和收件信息»] { required := [.«下单»] },
    express .user .effect .provider [.«收件人行为及意思视为本人»] { required := [.«收件人非本人»] },
    express .user .liability .provider [.«收件人行为及意思法律后果连带责任»] { required := [.«收件人非本人»] }]

-- 付款 · 订单成立时，用户应订单成立后按页面限时支付
def paragraph_3316 : Clause :=
  clause 3316 "3.1.3" "19887b537a8e4558" [
    express .user .duty .provider [.«订单成立后按页面限时支付»] { required := [.«订单成立»] },
    express .provider .effect .user [.«关闭订单»] { required := [.«超时未付»] }]

-- 按件 · 平台对应的效果为信息展示为要约邀请
def paragraph_3353 : Clause :=
  clause 3353 "3.1.4" "e09d7e58456baf54" [
    express .provider .effect .user [.«信息展示为要约邀请»],
    express .user .duty .provider [.«填写商品履行收件及支付详情»] { required := [.«下单»] },
    express .user .effect .provider [.«生成订单仅为要约»] { required := [.«生成订单»] },
    express .user .effect .provider [.«就该件与精灵或商家成立合同»] { required := [.«商城收到订单», .«该件实际出库直接发运»] }]

-- 配送 · 下单时，用户应准确填写姓名地址联系方式
def paragraph_3728 : Clause :=
  clause 3728 "3.1.5" "e9d513c68106afca" [
    express .user .duty .provider [.«准确填写姓名地址联系方式»] { required := [.«下单»] }]

-- 地址 · 错误信息和不详地址致配送问题时，平台声明免于承担迟延或无法配送责任
def paragraph_3791 : Clause :=
  clause 3791 "3.1.5(1)" "46a21bed007f272b" [
    express .provider .disclaimer .user [.«迟延或无法配送责任»]
      { required := [.«错误信息和不详地址致配送问题»] }] (sources := [3728])

-- 无人 · 无人签收致配送问题时，平台声明免于承担迟延或无法配送责任
def paragraph_3810 : Clause :=
  clause 3810 "3.1.5(2)" "d1a0ad28a560c70a" [
    express .provider .disclaimer .user [.«迟延或无法配送责任»]
      { required := [.«无人签收致配送问题»] }] (sources := [3728])

-- 不可抗力 · 不可抗力致配送问题时，平台声明免于承担迟延或无法配送责任
def paragraph_3824 : Clause :=
  clause 3824 "3.1.5(3)" "bc90610545b9a6a7" [
    express .provider .disclaimer .user [.«迟延或无法配送责任»] { required := [.«不可抗力致配送问题»] },
    express .user .liability .provider [.«重复配送费用及后果»]
      { required := [.«发生重复配送»],
        alternatives := [.«错误信息和不详地址致配送问题», .«无人签收致配送问题»] }] (sources := [3728, 3791, 3810])

-- 缺货 · 用户可能订单缺货
def paragraph_3900 : Clause :=
  clause 3900 "3.2" "d962c27ff428e0de" [
    express .user .possibility .provider [.«订单缺货»],
    express .user .power .provider [.«取消订单»] { required := [.«缺货»] },
    express .provider .power .user [.«自行取消订单»] { required := [.«缺货»] },
    express .provider .duty .user [.«办理退款»]
      { required := [.«缺货», .«已付款»] } (reading := .paidShortage),
    express .provider .duty .user [.«办理退款»]
      { required := [.«缺货», .«已付款», .«订单取消»] } (reading := .uponCancellation)]

-- 异常 · 技术人为错误致价格数量或券配置异常或恶意刷单刷券等时，平台有权判订单无效
def paragraph_4028 : Clause :=
  clause 4028 "3.3" "3bca92d1c8ac8249" [
    express .provider .power .user [.«判订单无效»]
      { alternatives := [.«技术人为错误致价格数量或券配置异常», .«恶意刷单刷券等»] },
    express .provider .power .user [.«惩戒»] { required := [.«恶意刷单刷券等»] },
    express .provider .effect .user [.«列为异常订单»]
      { alternatives := [.«技术人为错误致价格数量或券配置异常», .«恶意刷单刷券等»] },
    express .provider .effect .user [.«含合意超出正常消费需求的购买»] { required := [.«属恶意刷单定义»] }]

-- 处置 · 用户被建议购物前阅读异常规则
def paragraph_4220 : Clause :=
  clause 4220 "3.4" "edb79048305d9dc6" [
    express .user .advice .provider [.«购物前阅读异常规则»],
    express .provider .power .user [.«认定异常»] { required := [.«符合法规», .«符合异常情形»] },
    express .provider .power .user [.«单方取消并退款到支付账户»] { required := [.«符合法规», .«符合异常情形», .«尚未妥投»] }]

-- 多号 · 符合法规且同人多号购同品时，平台有权认定异常
def paragraph_4352 : Clause :=
  clause 4352 "3.4.1" "286d7118c5bb0451" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«同人多号购同品»] }] (sources := [4220])

-- 批量 · 符合法规且大量购买同品且收件支付或下单信息等相同近似时，平台有权认定异常
def paragraph_4376 : Clause :=
  clause 4376 "3.4.2" "5c45ccc35746a98a" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«大量购买同品», .«收件支付或下单信息等相同近似»] }] (sources := [4220])

-- 占用 · 符合法规且多人或一人多账号占库存，不支付或选择延迟发货时，平台有权认定异常
def paragraph_4430 : Clause :=
  clause 4430 "3.4.3" "da8e1321a0c18a90" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«多人或一人多账号占库存»],
        alternatives := [.«不支付», .«选择延迟发货»] }] (sources := [4220])

-- 拒收 · 符合法规且同一用户无正当理由拒收，多次拒收或大量拒收时，平台有权认定异常
def paragraph_4468 : Clause :=
  clause 4468 "3.4.4" "f15e152c35449cc9" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«同一用户无正当理由拒收»],
        alternatives := [.«多次拒收», .«大量拒收»] }] (sources := [4220])

-- 渠道 · 符合法规且进行所列或类似活动，软件注册账号或注册或订单信息虚假或未经认可方式访问登录时，平台有权认定异常
def paragraph_4499 : Clause :=
  clause 4499 "3.4.5" "d8129dcc7b3513ca" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«进行所列或类似活动»],
        alternatives := [.«软件注册账号», .«注册或订单信息虚假», .«未经认可方式访问登录»] }] (sources := [4220])

-- 券 · 符合法规且领取兑换优惠券，软件注册账号或注册或订单信息虚假或未经认可方式访问登录时，平台有权认定异常
def paragraph_4604 : Clause :=
  clause 4604 "3.4.5(1)" "a0ae6b560c9855a2" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«领取兑换优惠券»],
        alternatives := [.«软件注册账号», .«注册或订单信息虚假», .«未经认可方式访问登录»] }] (sources := [4499])

-- 抽奖 · 符合法规且抽奖，软件注册账号或注册或订单信息虚假或未经认可方式访问登录时，平台有权认定异常
def paragraph_4616 : Clause :=
  clause 4616 "3.4.5(2)" "98994d123f7a3b3b" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«抽奖»],
        alternatives := [.«软件注册账号», .«注册或订单信息虚假», .«未经认可方式访问登录»] }] (sources := [4499])

-- 购买 · 符合法规且购买商品，软件注册账号或注册或订单信息虚假或未经认可方式访问登录时，平台有权认定异常
def paragraph_4624 : Clause :=
  clause 4624 "3.4.5(3)" "c3b3e551670c60c9" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«购买商品»],
        alternatives := [.«软件注册账号», .«注册或订单信息虚假», .«未经认可方式访问登录»] }] (sources := [4499])

-- 优惠 · 符合法规且参加优惠活动，软件注册账号或注册或订单信息虚假或未经认可方式访问登录时，平台有权认定异常
def paragraph_4632 : Clause :=
  clause 4632 "3.4.5(4)" "3de7b8f21da02808" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«参加优惠活动»],
        alternatives := [.«软件注册账号», .«注册或订单信息虚假», .«未经认可方式访问登录»] }] (sources := [4499])

-- 名称 · 原句写百度账号，保留字面与假设系商城账号的两种解释
def paragraph_4645 : Clause :=
  clause 4645 "3.4.6" "16b3a4c1fba6ce3f" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«以技术拆单等套取利益», .«注册使用或合意使用百度账号»] } (reading := .literalBaidu),
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«以技术拆单等套取利益», .«注册使用或合意使用商城账号»] } (reading := .storeAccount)] (sources := [4220])

-- 兜底 · 符合法规且其他可认定为异常情形时，平台有权认定异常
def paragraph_4740 : Clause :=
  clause 4740 "3.4.7" "6204ffed8350c145" [
    express .provider .power .user [.«认定异常»]
      { required := [.«符合法规», .«其他可认定为异常情形»] }] (sources := [4220])

-- 物流 · 平台应经第三方配送至所填地址
def paragraph_4773 : Clause :=
  clause 4773 "3.5.1" "5cb3bd54fd914979" [
    express .provider .duty .user [.«经第三方配送至所填地址»],
    express .external .effect .provider [.«配送方决定时间»],
    express .provider .disclaimer .user [.«保证配送时间»],
    express .provider .effect .user [.«所列时间为估计参考», .«配送费依方式而异»]]

-- 运费 · 平台实物下单时，平台对应的效果为包邮
def paragraph_4941 : Clause :=
  clause 4941 "3.5.2" "ea5157b3fcc68d39" [
    express .provider .effect .user [.«包邮»] { required := [.«平台实物下单»] },
    express .user .possibility .provider [.«无法下单»] { required := [.«配送能力地区限制»] },
    express .user .duty .provider [.«负担寄回费»] { required := [.«收货后七天无理由退货»] },
    express .external .duty .provider [.«由实际销售方承担退货运费»] { required := [.«商品质量退货»] },
    express .provider .priority .user [.«运费政策»]
      { required := [.«政策调整»] }
      (takesPriority := ["商城公示"])]
    (needs := ["商城公示"])

-- 使用 · 用户应遵守两份用户协议和商城规则流程
def paragraph_5108 : Clause :=
  clause 5108 "4.1" "fc2de805707878c5" [
    express .user .duty .provider [.«遵守两份用户协议和商城规则流程»],
    express .user .permission .provider [.«合法使用平台»]] (needs := ["精灵用户协议@ATJ", "商城规则"])

-- 使用 · 所售产品服务且本人所有移动设备时，用户可下载
def paragraph_5168 : Clause :=
  clause 5168 "4.2" "3efb665f59225def" [
    express .user .permission .provider [.«下载»] { required := [.«所售产品服务», .«本人所有移动设备»] },
    express .user .permission .provider [.«安装使用»] { required := [.«所售产品服务», .«本人所有移动设备»] }]

-- 删除 · 用户可更改删除个人资料注册信息及发布内容
def paragraph_5211 : Clause :=
  clause 5211 "4.3" "4635461191183b76" [
    express .user .permission .provider [.«更改删除个人资料注册信息及发布内容»],
    express .provider .effect .user [.«同时删除系统所存文字图片»] { required := [.«删除有关信息»] },
    express .user .liability .provider [.«删除风险»] { required := [.«删除有关信息»] }]

-- 限制 · 商城及产品限制
def paragraph_5290 : Clause :=
  clause 5290 "4.4" "e9628148da3d9274" [] (reason := "商城及产品限制")

-- 商业 · 用户不得许可出售出租转让发行等商用平台内容或所售产品服务
def paragraph_5315 : Clause :=
  clause 5315 "4.4.1" "589b5ec9f19bb701" [
    express .user .ban .provider [.«许可出售出租转让发行等商用平台内容或所售产品服务»]] (sources := [5290])

-- 竞争 · 创建相同或竞争服务目的时，用户不得访问所售产品服务
def paragraph_5392 : Clause :=
  clause 5392 "4.4.2" "1f051040a625eba0" [
    express .user .ban .provider [.«访问所售产品服务»] { required := [.«创建相同或竞争服务目的»] }] (sources := [5290])

-- 下载 · 分别读为包括整件下载和排除自有设备许可安装所需正常下载，原文没有明示后者
def paragraph_5426 : Clause :=
  clause 5426 "4.4.3" "920509bfedfcbec9" [
    express .user .ban .provider [.«复制发行再版显示张贴修改翻译合并利用分解等»] { required := [.«平台或所售产品服务的部分»] },
    express .user .ban .provider [.«下载»] { required := [.«所售产品服务»] } (reading := .allDownloads),
    express .user .ban .provider [.«下载»]
      { required := [.«所售产品服务»],
        excluded := [.«本人所有移动设备»] } (reading := .licensedInstall),
    express .user .ban .provider [.«下载»]
      { required := [.«所售产品服务»],
        excluded := [.«正常安装所必需»] } (reading := .licensedInstall),
    express .user .ban .provider [.«下载»] { required := [.«仅平台组成部分»] }] (sources := [5290])

-- 软件 · 用户不得反向工程反汇编反编译或其他方式试图获取源码
def paragraph_5520 : Clause :=
  clause 5520 "4.4.4" "8cc377be6d81417b" [
    express .user .ban .provider [.«反向工程反汇编反编译或其他方式试图获取源码»]] (sources := [5290])

-- 复制 · 用户不得租借复制修改链接转载出版镜像平台权利内容等
def paragraph_5571 : Clause :=
  clause 5571 "4.4.5" "238a258c98270c01" [
    express .user .ban .provider [.«租借复制修改链接转载出版镜像平台权利内容等»]] (sources := [5290])

-- 数据 · 用户不得复制增删改挂接运行数据和交互系统数据或制作衍生作品
def paragraph_5629 : Clause :=
  clause 5629 "4.4.6" "ee9ecd85cd1fa748" [
    express .user .ban .provider [.«复制增删改挂接运行数据和交互系统数据或制作衍生作品»]] (sources := [5290])

-- 修改 · 用户不得篡改指令数据改变运行效果、运营传播对应软件方法无论商用
def paragraph_5775 : Clause :=
  clause 5775 "4.4.7" "a579b9699d4dd070" [
    express .user .ban .provider [.«篡改指令数据改变运行效果», .«运营传播对应软件方法无论商用»]] (sources := [5290])

-- 非授权 · 用户不得通过非开发授权工具登录使用、制作发布传播该类工具
def paragraph_5860 : Clause :=
  clause 5860 "4.4.8" "8a7b9b7a3f63e6f5" [
    express .user .ban .provider [.«通过非开发授权工具登录使用», .«制作发布传播该类工具»]] (sources := [5290])

-- 干扰 · 用户不得干扰商城软件及组件数据
def paragraph_5923 : Clause :=
  clause 5923 "4.4.9" "58435a1c318f973e" [
    express .user .ban .provider [.«干扰商城软件及组件数据»] (ways := [.direct, .authorize])] (sources := [5290])

-- 其他 · 排除天猫精灵明示授权时，用户不得其他未明示授权行为
def paragraph_5972 : Clause :=
  clause 5972 "4.4.10" "6cf9fa08295d32ca" [
    express .user .ban .provider [.«其他未明示授权行为»] { excluded := [.«天猫精灵明示授权»] }] (sources := [5290])

-- 信息 · 用户不得下载传送发布传播敏感或违法违规信息
def paragraph_5998 : Clause :=
  clause 5998 "4.5" "f29c447513732528" [
    express .user .ban .provider [.«下载传送发布传播敏感或违法违规信息»]]

-- 宪法 · 用户不得传播反对宪法基本原则信息
def paragraph_6081 : Clause :=
  clause 6081 "4.5.1" "e4aa7d34249aa1b1" [
    express .user .ban .provider [.«传播反对宪法基本原则信息»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 安全 · 用户不得传播危害国安泄密颠覆破坏统一信息
def paragraph_6102 : Clause :=
  clause 6102 "4.5.2" "6f6a2b1aec3145f2" [
    express .user .ban .provider [.«传播危害国安泄密颠覆破坏统一信息»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 利益 · 用户不得传播损害国家荣誉利益信息
def paragraph_6138 : Clause :=
  clause 6138 "4.5.3" "7c64b3c461db593d" [
    express .user .ban .provider [.«传播损害国家荣誉利益信息»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 民族 · 用户不得传播煽动民族仇恨歧视破坏团结信息
def paragraph_6156 : Clause :=
  clause 6156 "4.5.4" "3d11dc483453a65c" [
    express .user .ban .provider [.«传播煽动民族仇恨歧视破坏团结信息»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 宗教 · 用户不得传播破坏宗教政策宣传邪教迷信信息
def paragraph_6183 : Clause :=
  clause 6183 "4.5.5" "3eb118783a41afc7" [
    express .user .ban .provider [.«传播破坏宗教政策宣传邪教迷信信息»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 谣言 · 用户不得传播谣言扰乱秩序破坏稳定
def paragraph_6210 : Clause :=
  clause 6210 "4.5.6" "154f6cc2aedbae37" [
    express .user .ban .provider [.«传播谣言扰乱秩序破坏稳定»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 暴力 · 用户不得传播淫秽赌博暴力恐怖教唆犯罪信息
def paragraph_6237 : Clause :=
  clause 6237 "4.5.7" "41849e176f4453ce" [
    express .user .ban .provider [.«传播淫秽赌博暴力恐怖教唆犯罪信息»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 人格 · 用户不得传播侮辱诽谤侵害权益内容
def paragraph_6271 : Clause :=
  clause 6271 "4.5.8" "fe6c1bf5490ba2fb" [
    express .user .ban .provider [.«传播侮辱诽谤侵害权益内容»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 不良 · 用户不得传播虚假欺诈胁迫侵私骚扰等反感内容
def paragraph_6297 : Clause :=
  clause 6297 "4.5.9" "3780bbace11de3bb" [
    express .user .ban .provider [.«传播虚假欺诈胁迫侵私骚扰等反感内容»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 权利 · 用户不得传播侵害名誉肖像知识产权商业秘密等内容
def paragraph_6351 : Clause :=
  clause 6351 "4.5.10" "3f5f42793ff73a6a" [
    express .user .ban .provider [.«传播侵害名誉肖像知识产权商业秘密等内容»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 营销 · 用户不得传播骚扰广告过度营销垃圾或性暗示内容
def paragraph_6391 : Clause :=
  clause 6391 "4.5.11" "331c40f9aab4e92b" [
    express .user .ban .provider [.«传播骚扰广告过度营销垃圾或性暗示内容»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 其他 · 用户不得传播其他违法违策悖公德扰运营侵权信息
def paragraph_6434 : Clause :=
  clause 6434 "4.5.12" "657829e3b99d9500" [
    express .user .ban .provider [.«传播其他违法违策悖公德扰运营侵权信息»] (ways := [.download, .transmit, .publish, .direct])] (sources := [5998])

-- 侵害 · 用户不得侵害或可能损害平台及关联方利益
def paragraph_6493 : Clause :=
  clause 6493 "4.6" "a735d487edeaa60e" [
    express .user .ban .provider [.«侵害或可能损害平台及关联方利益»],
    express .user .duty .group [.«全额赔偿支出损失含合理律师费»] { required := [.«使用商城使平台关联方或第三方担责»] }]

-- 结算 · 排除另有约定时，用户应通过合作银行或支付机构结算
def paragraph_6674 : Clause :=
  clause 6674 "5.1" "35be109d4dc2033d" [
    express .user .duty .provider [.«通过合作银行或支付机构结算»] { excluded := [.«另有约定»] }]

-- 迟付 · 本人未按时付款等致迟发时，用户承担的责任为发货不及时相应责任损失
def paragraph_6726 : Clause :=
  clause 6726 "5.2" "fca4cba6227cbbb8" [
    express .user .liability .provider [.«发货不及时相应责任损失»] { required := [.«本人未按时付款等致迟发»] }]

-- 发票 · 指定商品时，用户可经平台申请电子普票或纸质专票
def paragraph_6785 : Clause :=
  clause 6785 "5.3.1" "fe0cdfe1bcd4674b" [
    express .user .permission .provider [.«经平台申请电子普票或纸质专票»] { required := [.«指定商品»] }]

-- 开票 · 需开发票时，用户应订单完成后三十日内在订单勾选填写
def paragraph_6839 : Clause :=
  clause 6839 "5.3.2" "d97dd15eaa7d130f" [
    express .user .duty .provider [.«订单完成后三十日内在订单勾选填写»] { required := [.«需开发票»] },
    express .user .duty .provider [.«先交审核资料»] { required := [.«需要专票»] },
    express .user .permission .provider [.«勾选开专票»] { required := [.«专票审核通过»] },
    express .provider .effect .user [.«专票审核通常三工作日»] { required := [.«提交专票审核»] },
    express .user .permission .provider [.«开普票»] { required := [.«已勾选普通», .«填写抬头税号»] },
    express .provider .effect .user [.«默认不予补开»] { required := [.«未勾选填写»] }]

-- 票面 · 平台对应的效果为仅开商品明细不支持大类
def paragraph_6996 : Clause :=
  clause 6996 "5.3.4" "e95e53ba48ad96dc" [
    express .provider .effect .user [.«仅开商品明细不支持大类»]]

-- 修改 · 发票信息变化，开票前或收票未核验时，用户可联系客服修改
def paragraph_7027 : Clause :=
  clause 7027 "5.3.5" "d81dfee645c5f190" [
    express .user .permission .provider [.«联系客服修改»]
      { required := [.«发票信息变化»],
        alternatives := [.«开票前», .«收票未核验»] }]

-- 后果 · 未及时准确供更发票信息致损时，用户承担的责任为无法正常获用发票的全部责任损失
def paragraph_7076 : Clause :=
  clause 7076 "5.4" "9eed00b41bd84e25" [
    express .user .liability .provider [.«无法正常获用发票的全部责任损失»] { required := [.«未及时准确供更发票信息致损»] }]

-- 更换 · 已开发票不能抵扣，排除另有约定或平台原因时，平台无须更换发票
def paragraph_7168 : Clause :=
  clause 7168 "5.5" "661ff163235bee1d" [
    express .provider .noDuty .user [.«更换发票»]
      { required := [.«已开发票不能抵扣»],
        excluded := [.«另有约定», .«平台原因»] },
    express .user .duty .provider [.«负担重开费用»] { required := [.«用户过错需换», .«平台同意协助»] },
    express .user .duty .provider [.«收到发票十天内通知寄回»] { required := [.«平台过错致不能抵扣»] },
    express .provider .effect .user [.«逾期不换»] { required := [.«平台过错致不能抵扣», .«十日内未通知寄回»] },
    express .user .duty .external [.«与商家协商»] { required := [.«商家交易发票争议»] },
    express .provider .disclaimer .user [.«发票纠纷责任»] { required := [.«商家交易发票争议»] }]

-- 售后 · 欲了解售后时，用户被建议阅读首页售后政策
def paragraph_7391 : Clause :=
  clause 7391 "6.1" "d07b1b9d9510c07e" [
    express .user .advice .provider [.«阅读首页售后政策»] { required := [.«欲了解售后»] }] (needs := ["商城售后政策"])

-- 隐私 · 平台应按政策收集使用存储分享个人信息
def paragraph_7451 : Clause :=
  clause 7451 "7.1" "1d8a81d038d1c783" [
    express .provider .duty .user [.«按政策收集使用存储分享个人信息»],
    express .parties .effect .provider [.«隐私政策同效不可分割»],
    express .user .duty .provider [.«仔细阅读隐私政策»]] (needs := ["商城隐私政策@ATJMP"])

-- 平台内容 · 平台对应的效果为享有自创委托内容权利、享有第三方许可使用权
def paragraph_7569 : Clause :=
  clause 7569 "8.1" "203d71c5c91e175f" [
    express .provider .effect .user [.«享有自创委托内容权利», .«享有第三方许可使用权»],
    express .user .ban .provider [.«保存备份使用相关内容»]
      { required := [.«平台自创委托或获许可内容»],
        excluded := [.«平台事先书面授权»] } (ways := [.direct, .authorize])]

-- 运营 · 平台对应的效果为全部运营数据权利归平台
def paragraph_7722 : Clause :=
  clause 7722 "8.2" "378f383acd5ca78e" [
    express .provider .effect .user [.«全部运营数据权利归平台»],
    express .user .ban .provider [.«利用列表关系发送信息»] { excluded := [.«平台事先书面同意»] },
    express .user .ban .provider [.«保存备份使用运营数据»]
      { required := [.«属运营数据»],
        excluded := [.«平台事先书面同意»] } (ways := [.direct, .authorize])]

-- 监视 · 排除平台事先书面同意时，任何人不得抓取复制监视服务及内容
def paragraph_7850 : Clause :=
  clause 7850 "8.3" "5b108fe769e6379c" [
    express .anyone .ban .provider [.«抓取复制监视服务及内容»] { excluded := [.«平台事先书面同意»] },
    express .provider .power .user [.«依法追责»] { required := [.«违反抓取复制监视限制»] }]

-- 违规 · 违规时，平台有权依严重性选择一项或多项措施
def paragraph_7980 : Clause :=
  clause 7980 "9.1" "480d875eedb3e855" [
    express .provider .power .user [.«依严重性选择一项或多项措施»] { required := [.«违规»] },
    express .provider .duty .user [.«一并追究法律责任»] { required := [.«违规情节严重»] }]

-- 删除 · 违规时，平台有权删除违规信息
def paragraph_8043 : Clause :=
  clause 8043 "9.1.1" "7163443bc55f6044" [
    express .provider .power .user [.«删除违规信息»] { required := [.«违规»] }] (sources := [7980])

-- 限制 · 违规时，平台有权限制中止使用含下线收资源及账号限制
def paragraph_8057 : Clause :=
  clause 8057 "9.1.2" "b8769d25b6a93e86" [
    express .provider .power .user [.«限制中止使用含下线收资源及账号限制»]
      { required := [.«违规»] }] (sources := [7980])

-- 终止 · 违规时，平台有权终止使用及协议
def paragraph_8120 : Clause :=
  clause 8120 "9.1.3" "812ecc46f01473cd" [
    express .provider .power .user [.«终止使用及协议»] { required := [.«违规»] }] (sources := [7980])

-- 法律 · 违规时，平台有权追究法律责任
def paragraph_8147 : Clause :=
  clause 8147 "9.1.4" "6536ac737eb0960c" [
    express .provider .power .user [.«追究法律责任»] { required := [.«违规»] }] (sources := [7980])

-- 其他 · 违规时，平台有权其他认为合适措施
def paragraph_8163 : Clause :=
  clause 8163 "9.1.5" "d499afac66dad8c0" [
    express .provider .power .user [.«其他认为合适措施»] { required := [.«违规»] }] (sources := [7980])

-- 审查 · 平台有权以普通非专业标准单方认定并依规处理或中止终止
def paragraph_8186 : Clause :=
  clause 8186 "9.2" "006083cc3c88b211" [
    express .provider .power .user [.«以普通非专业标准单方认定并依规处理或中止终止»],
    express .provider .noDuty .user [.«先征同意或通知»] { required := [.«据认定处理»] },
    express .user .effect .provider [.«不免除责任»] { required := [.«平台处理后»] },
    express .user .effect .provider [.«不可撤销认可单方认定及证据»]]

-- 赔偿 · 违法或违反协议规则，致平台受损或致平台遭索赔或致平台受罚时，用户应全额赔偿各方实际损失含合理律师费
def paragraph_8377 : Clause :=
  clause 8377 "9.3" "fa58f27a833cce01" [
    express .user .duty .group [.«全额赔偿各方实际损失含合理律师费»]
      { required := [.«违法或违反协议规则»],
        alternatives := [.«致平台受损», .«致平台遭索赔», .«致平台受罚»] }]

-- 保证 · 用户承担的责任为使用商城风险
def paragraph_8499 : Clause :=
  clause 8499 "10.1" "3862795190ca7e5b" [
    express .user .liability .provider [.«使用商城风险»],
    express .provider .disclaimer .user [.«各类明示暗示保证含服务满足要求及时安全无错及交易»]]

-- 损失 · 不当非法使用网络服务或网购交易或传送信息变动时，平台声明免于承担直接间接等各类损害
def paragraph_8635 : Clause :=
  clause 8635 "10.2" "fdd1135875b0f16d" [
    express .provider .disclaimer .user [.«直接间接等各类损害»]
      { alternatives := [.«不当非法使用网络服务», .«网购交易», .«传送信息变动»] }]

-- 终止 · 任一事由依分项处理
def paragraph_8787 : Clause :=
  clause 8787 "11.1" "1e452806d22ab8f2" [] (reason := "任一事由依分项处理")

-- 通知 · 提前十五天书面通知时，平台有权终止协议
def paragraph_8810 : Clause :=
  clause 8810 "11.1.1" "93413cc9d445b220" [
    express .provider .power .user [.«终止协议»] { required := [.«提前十五天书面通知»] },
    express .provider .disclaimer .user [.«终止违约责任»]
      { required := [.«提前十五天书面通知»] }] (sources := [8787])

-- 法规 · 法规政策或机关要求时，平台可能中止终止且无义务或不能提前通知
def paragraph_8858 : Clause :=
  clause 8858 "11.1.2" "a1ca8d23f2a258fa" [
    express .provider .possibility .user [.«中止终止且无义务或不能提前通知»] { required := [.«法规政策或机关要求»] },
    express .user .ban .provider [.«据此要求违约责任»] { required := [.«法规政策或机关要求»] }] (sources := [8787])

-- 单方 · 违反承诺保证或其他约定终止事由时，平台有权立即终止协议并依规处罚
def paragraph_8935 : Clause :=
  clause 8935 "11.1.3" "4c590afcc789076d" [
    express .provider .power .user [.«立即终止协议并依规处罚»]
      { alternatives := [.«违反承诺保证», .«其他约定终止事由»] }] (sources := [8787])

-- 保证 · 违反任何约定时，平台有权立即终止协议并依规处罚
def paragraph_8986 : Clause :=
  clause 8986 "11.1.3(1)" "b1f9456972b384d4" [
    express .provider .power .user [.«立即终止协议并依规处罚»] { required := [.«违反任何约定»] }] (sources := [8935])

-- 其他 · 其他约定终止事由时，平台有权立即终止协议并依规处罚
def paragraph_9023 : Clause :=
  clause 9023 "11.1.3(2)" "4dade5249656cfcd" [
    express .provider .power .user [.«立即终止协议并依规处罚»]
      { required := [.«其他约定终止事由»] }] (sources := [8935])

-- 终止后 · 协议终止时，用户承担的责任为独立承担此前行为责任后果
def paragraph_9054 : Clause :=
  clause 9054 "11.2" "e479a2f1e67acb48" [
    express .user .liability .provider [.«独立承担此前行为责任后果»] { required := [.«协议终止»] },
    express .provider .effect .user [.«不再提供服务»] { required := [.«协议终止»] }]

-- 转让 · 平台有权向关联方转让全部权义
def paragraph_9124 : Clause :=
  clause 9124 "11.3" "28dccc0288f4368a" [
    express .provider .power .user [.«向关联方转让全部权义»],
    express .provider .noDuty .user [.«事先征得用户同意»] { required := [.«转让关联方»] },
    express .provider .duty .user [.«邮件站内信公告等通知»] { required := [.«转让关联方»] }]

-- 通知 · 平台可站内公告邮件短信或信件等通知
def paragraph_9225 : Clause :=
  clause 9225 "12.1.1" "4ceef3789f57ca78" [
    express .provider .permission .user [.«站内公告邮件短信或信件等通知»]]

-- 送达 · 依约发出商城通知时，平台对应的效果为发送日视为送达
def paragraph_9282 : Clause :=
  clause 9282 "12.1.2" "6d374add48a1a8eb" [
    express .provider .effect .user [.«发送日视为送达»] { required := [.«依约发出商城通知»] }] (sources := [9225])

-- 反向 · 向平台通知时，用户应通过公布联系方式送达通知
def paragraph_9316 : Clause :=
  clause 9316 "12.1.3" "2b90f49b7c8296fb" [
    express .user .duty .provider [.«通过公布联系方式送达通知»] { required := [.«向平台通知»] }]

-- 反馈 · 提交建议时，用户对应的效果为视为转让反馈全部权利
def paragraph_9370 : Clause :=
  clause 9370 "12.2.1" "62bbd0a7af717bb6" [
    express .user .effect .provider [.«视为转让反馈全部权利»] { required := [.«提交建议»] },
    express .provider .permission .user [.«合理使用反馈及相关信息»] { required := [.«提交建议»] },
    express .provider .effect .user [.«视为非保密非专有»] { required := [.«提交建议»] }]

-- 保密 · 用户不得提供自认保密专有的信息
def paragraph_9465 : Clause :=
  clause 9465 "12.2.2" "2d7e1083db089e73" [
    express .user .ban .provider [.«提供自认保密专有的信息»]]

-- 内容 · 平台有权检查用户内容、随时以任何理由删除或移动内容
def paragraph_9501 : Clause :=
  clause 9501 "12.2.3" "97089456c29e5673" [
    express .provider .power .user [.«检查用户内容», .«随时以任何理由删除或移动内容»],
    express .provider .noDuty .user [.«检查用户内容», .«删移前通知»],
    express .provider .power .user [.«依第二条保留或终止账号»]] (sources := [1545])

-- 法律 · 双方对应的效果为适用中国大陆法
def paragraph_9607 : Clause :=
  clause 9607 "13.1" "94d1dee93c5e1515" [
    express .parties .effect .provider [.«适用中国大陆法»]]

-- 管辖 · 签订履行解释争议时，双方尽力友好协商
def paragraph_9632 : Clause :=
  clause 9632 "13.2" "63b431bf9998fba0" [
    express .parties .effort .provider [.«友好协商»] { required := [.«签订履行解释争议»] },
    express .parties .permission .provider [.«向天猫精灵所在地法院起诉»] { required := [.«签订履行解释争议», .«协商不成»] }]

-- 优先 · 修订后与单行规则之间未排先后
def paragraph_9714 : Clause :=
  clause 9714 "14.1" "401b4c28fa6a6fd2" [
    express .parties .priority .provider [.«约定冲突处理»]
      { alternatives := [.«单行规则及修订冲突», .«单行规则及修订另约»] }
      (takesPriority := ["修订后或单行规则条款"])]
    (needs := ["修订后或单行规则条款"])

-- 标题 · 双方对应的效果为标题不作解释依据
def paragraph_9824 : Clause :=
  clause 9824 "14.2" "3001cca9dd8828e3" [
    express .parties .effect .provider [.«标题不作解释依据»]]

def agreement : Agreement where
  version := "alibaba-tmallgenie-store-cn-9dc189d3f77c81fb"
  operator := "浙江艾克斯精灵人工智能科技有限公司及或其关联公司"
  clauses := [
    paragraph_19, paragraph_88, paragraph_112, paragraph_234,
    paragraph_323, paragraph_619, paragraph_858, paragraph_1197,
    paragraph_1243, paragraph_1354, paragraph_1477, paragraph_1545,
    paragraph_1748, paragraph_1834, paragraph_1932, paragraph_1988,
    paragraph_2239, paragraph_2378, paragraph_2602, paragraph_2765,
    paragraph_2869, paragraph_3039, paragraph_3132, paragraph_3197,
    paragraph_3316, paragraph_3353, paragraph_3728, paragraph_3791,
    paragraph_3810, paragraph_3824, paragraph_3900, paragraph_4028,
    paragraph_4220, paragraph_4352, paragraph_4376, paragraph_4430,
    paragraph_4468, paragraph_4499, paragraph_4604, paragraph_4616,
    paragraph_4624, paragraph_4632, paragraph_4645, paragraph_4740,
    paragraph_4773, paragraph_4941, paragraph_5108, paragraph_5168,
    paragraph_5211, paragraph_5290, paragraph_5315, paragraph_5392,
    paragraph_5426, paragraph_5520, paragraph_5571, paragraph_5629,
    paragraph_5775, paragraph_5860, paragraph_5923, paragraph_5972,
    paragraph_5998, paragraph_6081, paragraph_6102, paragraph_6138,
    paragraph_6156, paragraph_6183, paragraph_6210, paragraph_6237,
    paragraph_6271, paragraph_6297, paragraph_6351, paragraph_6391,
    paragraph_6434, paragraph_6493, paragraph_6674, paragraph_6726,
    paragraph_6785, paragraph_6839, paragraph_6996, paragraph_7027,
    paragraph_7076, paragraph_7168, paragraph_7391, paragraph_7451,
    paragraph_7569, paragraph_7722, paragraph_7850, paragraph_7980,
    paragraph_8043, paragraph_8057, paragraph_8120, paragraph_8147,
    paragraph_8163, paragraph_8186, paragraph_8377, paragraph_8499,
    paragraph_8635, paragraph_8787, paragraph_8810, paragraph_8858,
    paragraph_8935, paragraph_8986, paragraph_9023, paragraph_9054,
    paragraph_9124, paragraph_9225, paragraph_9282, paragraph_9316,
    paragraph_9370, paragraph_9465, paragraph_9501, paragraph_9607,
    paragraph_9632, paragraph_9714, paragraph_9824]

end Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Store.Effective20250715H9dc189d3
