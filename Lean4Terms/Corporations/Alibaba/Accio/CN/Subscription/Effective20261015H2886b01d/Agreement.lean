import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d

open Lean4Terms.Agreements

-- 合同 · 双方对应的效果为与境内用户缔结约束性协议
def paragraph_101 : Clause :=
  clause 101 "@101" "50d1b24454cd4b8f" [
    express .parties .effect .provider [.«与境内用户缔结约束性协议»],
    express .user .advice .provider [.«细读理解尤其限责权利限制和争议条款»]]

-- 同意 · 点击升级等或支付订阅费时，用户对应的效果为视为接受本文及更新并知确认自动续订
def paragraph_245 : Clause :=
  clause 245 "@245" "f964e4c5ea81d2fc" [
    express .user .effect .provider [.«视为接受本文及更新并知确认自动续订»] { alternatives := [.«点击升级等», .«支付订阅费»] },
    express .parties .effect .provider [.«本文附录和使用及隐私共同约束同等效力»],
    express .parties .priority .provider [.«各附录所涉事项优先于正文»]
      { required := [.«正文与该附录不一致»] }
      (takesPriority := ["订阅协议引言"])]
    (needs := ["订阅协议引言", "境内使用条款@ADXZ", "境内隐私政策@ADXPZ"])

-- 订购 · 拟订阅时，用户应先创账户按指引完成订阅
def paragraph_566 : Clause :=
  clause 566 "@566" "d45280480ecae33f" [
    express .user .duty .provider [.«先创账户按指引完成订阅»] { required := [.«拟订阅»] }]

-- 加购 · 个人加购时，用户应先为付费订户按指引加购
def paragraph_618 : Clause :=
  clause 618 "@618" "bfc151a6c2ac3c3a" [
    express .user .duty .provider [.«先为付费订户按指引加购»] { required := [.«个人加购»] }]

-- 说明 · 平台应下单时说明内容功能服务期限及加购有效期
def paragraph_695 : Clause :=
  clause 695 "@695" "45bd813bf283bb7b" [
    express .provider .duty .user [.«下单时说明内容功能服务期限及加购有效期»],
    express .parties .effect .provider [.«套餐月度积分不结转», .«算力团队智能体服务以公布能力场景为准»],
    express .provider .power .user [.«变更内容功能服务»],
    express .provider .disclaimer .user [.«持续提供特定内容功能服务»]]

-- 费用 · 用户可能访问服务功能可能收费
def paragraph_964 : Clause :=
  clause 964 "@964" "ab374ce4ddd75338" [
    express .user .possibility .provider [.«访问服务功能可能收费»],
    express .user .duty .provider [.«付附录A适用费用»] { excluded := [.«另有平台书面通知»] },
    express .provider .effect .user [.«费外依中国法计税按账户姓名地址定基本信息»],
    express .user .duty .provider [.«全额支付不扣政府征费»] { excluded := [.«依法扣缴»] },
    express .user .duty .provider [.«补足净收到发票金额»] { required := [.«依法扣缴»] }]

-- 账单 · 购买访问权限时，用户应提供完整准确账单信息
def paragraph_1217 : Clause :=
  clause 1217 "@1217" "4f6c8221fac56b57" [
    express .user .duty .provider [.«提供完整准确账单信息»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«向付款方式收取费用和税»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«定期收取费用和税»] { alternatives := [.«周期收费», .«按用量收费»] }]

-- 管理 · 用户可经Accio支付宝第三方渠道变更含取消升降级
def paragraph_1352 : Clause :=
  clause 1352 "@1352" "7c76dc9ce8f42b8b" [
    express .user .permission .provider [.«经Accio支付宝第三方渠道变更含取消升降级»],
    express .parties .priority .provider [.«第三方支付账单退款流程规则优先»]
      { required := [.«第三方渠道订阅»] }
      (takesPriority := ["订阅第5条"]),
    express .parties .effect .provider [.«付款原则不退»]
      { excluded := [.«条款明确例外», .«平台同意退款», .«法律要求退款», .«第三方渠道订阅»] },
    express .user .advice .provider [.«下单前核对参阅定价与自动续订»]] (needs := ["订阅第5条", "第三方渠道规则"])

-- 联动 · 用国际站凭据登录Accio时，双方对应的效果为两账户自动关联
def paragraph_1590 : Clause :=
  clause 1590 "@1590" "faf0e771c9712fd8" [
    express .parties .effect .provider [.«两账户自动关联»] { required := [.«用国际站凭据登录Accio»] },
    express .parties .effect .provider [.«修改自动同时适用于AI模式与Accio»]
      { required := [.«用国际站凭据登录Accio», .«订阅已修改»] },
    express .parties .effect .provider [.«共享套餐总量»] { required := [.«用国际站凭据登录Accio»] }]

-- 变价 · 订阅时，用户应每期开始预付订阅全款
def paragraph_1764 : Clause :=
  clause 1764 "@1764" "a27e3feda4381a81" [
    express .user .duty .provider [.«每期开始预付订阅全款»] { required := [.«订阅»] },
    express .provider .power .user [.«调整订阅和加购费»]]

-- 订阅 · 平台不得改变当前期内适用费用
def paragraph_1851 : Clause :=
  clause 1851 "@1851" "619b835ccfdab24d" [
    express .provider .ban .user [.«改变当前期内适用费用»],
    express .provider .duty .user [.«提前通知»] { required := [.«涨价»] },
    express .user .effect .provider [.«同意涨价»]
      { required := [.«涨价»],
        excluded := [.«涨价续期前依第十及十一条取消»] }] (sources := [1764])

-- 加购 · 加购时，双方对应的效果为按下单支付成功时实时价且该批用完前不受后续调整
def paragraph_1978 : Clause :=
  clause 1978 "@1978" "87bbeb30f5b33eb7" [
    express .parties .effect .provider [.«按下单支付成功时实时价且该批用完前不受后续调整»] { required := [.«加购»] },
    express .provider .effect .user [.«先用月度积分耗尽再用加购»] { excluded := [.«另有约定»] }] (sources := [1764])

-- 附费 · 平台有权提高费用或提供付费附加功能
def paragraph_2127 : Clause :=
  clause 2127 "@2127" "ee781bcf744a4318" [
    express .provider .power .user [.«提高费用或提供付费附加功能»],
    express .provider .duty .user [.«扣前提供审查接受机会»] { required := [.«收取附加费»] },
    express .provider .power .user [.«终止服务功能访问»] { required := [.«不接受附加费»] }]

-- 差错 · 平台声明免于承担第三方支付处理技术错误迟延等问题
def paragraph_2256 : Clause :=
  clause 2256 "@2256" "3910c0e629e04366" [
    express .provider .disclaimer .user [.«第三方支付处理技术错误迟延等问题»]]

-- 续订 · 付费订阅，排除已取消订阅时，双方对应的效果为平台续订日扣费等长连续续订
def paragraph_2314 : Clause :=
  clause 2314 "@2314" "0253b8ed5a2165cf" [
    express .parties .effect .provider [.«平台续订日扣费等长连续续订»]
      { required := [.«付费订阅»],
        excluded := [.«已取消订阅»] },
    express .provider .duty .user [.«订购时告知»] { required := [.«有最低期限»] },
    express .user .advice .provider [.«查阅定价与自动续订»]]

-- 取消 · 末日前二十四小时与示例次月起点前二十四小时分读
def paragraph_2509 : Clause :=
  clause 2509 "@2509" "056fa7c6f9d37b1f" [
    express .user .duty .provider [.«末日起点前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .lastDayStart),
    express .user .duty .provider [.«到期前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .termExpiry)]

-- 渠道 · 用户可经附录B第七项取消
def paragraph_2648 : Clause :=
  clause 2648 "@2648" "ab09aa0665fd47c6" [
    express .user .permission .provider [.«经附录B第七项取消»],
    express .parties .effect .provider [.«不当然退款依附录A且已付期内保持使用»] { required := [.«取消自动续订»] },
    express .parties .effect .provider [.«具体入口依渠道实际页面»]]

-- 路径 · 用户可通过平台提供方式取消
def paragraph_2810 : Clause :=
  clause 2810 "@2810" "928af3bf4cd023cb" [
    express .user .permission .provider [.«通过平台提供方式取消»]] (needs := ["附录B"])

-- 法律 · 双方对应的效果为订立履行效力解释适用中国法
def paragraph_2857 : Clause :=
  clause 2857 "@2857" "28affe42993702c3" [
    express .parties .effect .provider [.«订立履行效力解释适用中国法»]]

-- 争议 · 本协议相关争议时，双方应先友好协商
def paragraph_2888 : Clause :=
  clause 2888 "@2888" "2659cd9ad334dd01" [
    express .parties .duty .provider [.«先友好协商»] { required := [.«本协议相关争议»] },
    express .parties .duty .provider [.«交杭州地网住所地法院»] { required := [.«本协议相关争议», .«协商不成»] }]

-- 完整 · 双方对应的效果为智能体完整协议含正文附录使用隐私其他政策对方为杭州地网
def paragraph_2977 : Clause :=
  clause 2977 "@2977" "98c8a1daed77f962" [
    express .parties .effect .provider [.«智能体完整协议含正文附录使用隐私其他政策对方为杭州地网»],
    express .parties .effect .provider [.«并入各项仍有效»] { excluded := [.«订阅协议明文取代修改废止»] },
    express .parties .duty .provider [.«在明文内尽量作有效可执行解释»]
      { required := [.«订阅约定与完整协议冲突»] }]
    (needs := ["境内使用条款@ADXZ", "境内隐私政策@ADXPZ", "其他平台政策"])

-- 续订 · 排除用户明确取消自动续订时，双方对应的效果为每计费期末自动续订
def paragraph_3269 : Clause :=
  clause 3269 "@3269" "f4a104f47dd43bae" [
    express .parties .effect .provider [.«每计费期末自动续订»] { excluded := [.«用户明确取消自动续订»] }]

-- 效力 · 提出取消时，双方对应的效果为周期结束后取消生效、不当然退款转附录A第三项
def paragraph_3314 : Clause :=
  clause 3314 "@3314" "51129b44cf09ea79" [
    express .parties .effect .provider [.«周期结束后取消生效», .«不当然退款转附录A第三项»] { required := [.«提出取消»] }]

-- 原则 · 排除条款明确例外或平台审核同意或法律要求退款时，双方对应的效果为订阅原则不退
def paragraph_3381 : Clause :=
  clause 3381 "@3381" "d09693b69e6c1a06" [
    express .parties .effect .provider [.«订阅原则不退»]
      { excluded := [.«条款明确例外», .«平台审核同意», .«法律要求退款»] },
    express .parties .effect .provider [.«仅停止后续续订已付期内可用不当然退款»] { required := [.«取消自动续订»] }]

-- 申请 · 申请、适用与批准分层，年付例外按订单或未来月份分读
def paragraph_3472 : Clause :=
  clause 3472 "@3472" "60a2573d1acff25d" [
    express .user .permission .provider [.«申请七日退款»]
      { required := [.«订阅成功起七日内»],
        excluded := [.«本单期耗用本单套餐积分», .«本单其他权益已用»] },
    express .user .permission .provider [.«就未开始月份申请退款»] { required := [.«年付», .«有未开始月份»] },
    express .provider .effect .user [.«具体范围待审核»] { required := [.«年付», .«有未开始月份»] }]

-- 排除 · 已用排除按整单或对应月份解释，其他排除保留
def paragraph_3677 : Clause :=
  clause 3677 "@3677" "7a967835b5a540df" [
    express .parties .effect .provider [.«本项退款不适用»]
      { alternatives := [.«加油包», .«不符条件历史周期», .«法律不支持退款», .«渠道不支持退款»] },
    express .parties .effect .provider [.«本项退款不适用»]
      { alternatives := [.«本单期耗用本单套餐积分», .«本单权益已发已用»] } (reading := .wholeSubscription),
    express .parties .effect .provider [.«本项退款不适用»]
      { alternatives := [.«所请范围内套餐积分已用», .«所请范围内权益已发已用»] } (reading := .futureMonths)]

-- 路径 · 下列均为申请渠道，实际审核另定
def paragraph_3803 : Clause :=
  clause 3803 "@3803" "5969bb198f6881b9" [] (reason := "下列均为申请渠道，实际审核另定")

-- 网站 · 申请退款且网站或桌面订阅时，用户应登录订阅账户进套餐管理按提示提交
def paragraph_3819 : Clause :=
  clause 3819 "附录①" "49465159b6c6d5d6" [
    express .user .duty .provider [.«登录订阅账户进套餐管理按提示提交»]
      { required := [.«申请退款», .«网站或桌面订阅»] }] (sources := [3803])

-- 苹果 · 申请退款且苹果订阅时，用户应经苹果渠道申请
def paragraph_3899 : Clause :=
  clause 3899 "附录②" "fa3bd4260016ab14" [
    express .user .duty .provider [.«经苹果渠道申请»] { required := [.«申请退款», .«苹果订阅»] },
    express .parties .priority .provider [.«苹果规则和审核结果优先»]
      { required := [.«苹果订阅»] }
      (takesPriority := ["附录A退款渠道"])] (sources := [3803])
    (needs := ["附录A退款渠道"])

-- 安卓 · 申请退款且安卓订阅时，用户应联系安卓客服按指引提交
def paragraph_3968 : Clause :=
  clause 3968 "附录③" "8c789e374d6bdf81" [
    express .user .duty .provider [.«联系安卓客服按指引提交»]
      { required := [.«申请退款», .«安卓订阅»] }] (sources := [3803])

-- 邮件 · 用户可经指定邮箱提交退款申请
def paragraph_4012 : Clause :=
  clause 4012 "附录④" "ae3637c9832cd821" [
    express .user .permission .provider [.«经指定邮箱提交退款申请»]] (sources := [3803])

-- 审核 · 平台声明免于承担保证批准退款
def paragraph_4061 : Clause :=
  clause 4061 "@4061" "6c3788cdb9a011e0" [
    express .provider .disclaimer .user [.«保证批准退款»],
    express .provider .duty .user [.«合理期内按订单状态积分渠道风险法律审核»]
      { required := [.«申请退款»],
        excluded := [.«苹果订阅»] },
    express .provider .duty .user [.«按月份及权益发放使用定额扣实际不可退支付手续费原路退»]
      { required := [.«审核同意退款»],
        excluded := [.«苹果订阅»] },
    express .parties .effect .provider [.«到账时间依支付渠道»],
    express .parties .priority .provider [.«苹果规则和审核结果优先»]
      { required := [.«苹果订阅»] }
      (takesPriority := ["附录A退款处理"])]
    (needs := ["附录A退款处理"])

-- 定价 · 双方对应的效果为套餐资费依链接公示
def paragraph_4283 : Clause :=
  clause 4283 "附录4" "1b1eb4519ede7be6" [
    express .parties .effect .provider [.«套餐资费依链接公示»]]

-- 地址 · 境内定价网址
def paragraph_4312 : Clause :=
  clause 4312 "@4312" "de738acd43c0c709" [] (sources := [4283]) (needs := ["Accio境内定价页"]) (reason := "境内定价网址")

-- 次数 · 用户不得同账户多次试用
def paragraph_4355 : Clause :=
  clause 4355 "@4355" "5f575497e962f842" [
    express .user .ban .provider [.«同账户多次试用»]]

-- 试用 · 试用中退免费时，双方对应的效果为订阅立即终止未用权限没收
def paragraph_4372 : Clause :=
  clause 4372 "@4372" "0143d82764f017eb" [
    express .parties .effect .provider [.«订阅立即终止未用权限没收»] { required := [.«试用中退免费»] }]

-- 升降 · 试用中付费套餐间升降时，双方对应的效果为试用立即终止
def paragraph_4425 : Clause :=
  clause 4425 "@4425" "b6ee1769028ef449" [
    express .parties .effect .provider [.«试用立即终止»] { required := [.«试用中付费套餐间升降»] }]

-- 月度 · 双方对应的效果为月度积分限本周期有效未用期末清零不结转
def paragraph_4479 : Clause :=
  clause 4479 "@4479" "1f0b02c943c8ea5e" [
    express .parties .effect .provider [.«月度积分限本周期有效未用期末清零不结转»],
    express .user .ban .provider [.«月度积分兑现金或抵费»]]

-- 试用 · 双方对应的效果为七天试用积分有效期依官网
def paragraph_4570 : Clause :=
  clause 4570 "@4570" "7323d08a4b7275a6" [
    express .parties .effect .provider [.«七天试用积分有效期依官网»]]

-- 每日 · 双方对应的效果为每日登录积分自发放起二十四小时有效逾期失效
def paragraph_4606 : Clause :=
  clause 4606 "@4606" "652fb137197d18e1" [
    express .parties .effect .provider [.«每日登录积分自发放起二十四小时有效逾期失效»]]

-- 生效 · 付费成功且系统确认时，双方对应的效果为加购立即生效
def paragraph_4655 : Clause :=
  clause 4655 "@4655" "df88705121f26031" [
    express .parties .effect .provider [.«加购立即生效»] { required := [.«付费成功», .«系统确认»] }]

-- 期限 · 双方对应的效果为加购积分自购买当日起六个月有效
def paragraph_4685 : Clause :=
  clause 4685 "@4685" "e8d86f99a6b33fcf" [
    express .parties .effect .provider [.«加购积分自购买当日起六个月有效»],
    express .parties .effect .provider [.«清零且不延长恢复»] { required := [.«超过加购六个月», .«加购有余额»] }]

-- 顺序 · 平台对应的效果为先用月度积分
def paragraph_4764 : Clause :=
  clause 4764 "@4764" "ef6b6e37d84c457a" [
    express .provider .effect .user [.«先用月度积分»],
    express .provider .effect .user [.«自动启用加购»] { alternatives := [.«月度耗尽», .«月度过期»] }]

-- 退款 · 加购成功时，双方对应的效果为不支持退订退款中途取消
def paragraph_4838 : Clause :=
  clause 4838 "@4838" "be116a8a77e38734" [
    express .parties .effect .provider [.«不支持退订退款中途取消»] { required := [.«加购成功»] }]

-- 限制 · 用户不得加购兑现金转让或换外部等值凭证
def paragraph_4872 : Clause :=
  clause 4872 "@4872" "b530e2c30da76d92" [
    express .user .ban .provider [.«加购兑现金转让或换外部等值凭证»],
    express .parties .effect .provider [.«加购仅限本账户»]]

-- 定价 · 双方适用顺序为资费优惠以下单页面实时展示为准
def paragraph_4940 : Clause :=
  clause 4940 "@4940" "b42f05bc5bb28d01" [
    express .parties .priority .provider [.«资费优惠以下单页面实时展示为准»]
      (takesPriority := ["附录A加购资费"])]
    (needs := ["附录A加购资费"])

-- 表头 · 档位名称
def paragraph_5003 : Clause :=
  clause 5003 "@5003" "2d119bacff5f6b2f" [] (reason := "档位名称")

-- 表头 · 包内积分
def paragraph_5012 : Clause :=
  clause 5012 "@5012" "b9afbc85151b32dd" [] (reason := "包内积分")

-- 表头 · 基准价格
def paragraph_5021 : Clause :=
  clause 5021 "@5021" "5d57825571352abb" [] (reason := "基准价格")

-- 档位 · 双方对应的效果为首档轻量
def paragraph_5030 : Clause :=
  clause 5030 "@5030" "b1608690347f22bb" [
    express .parties .effect .provider [.«首档轻量»]] (sources := [5003])

-- 积分 · 双方对应的效果为轻量两万积分
def paragraph_5039 : Clause :=
  clause 5039 "@5039" "9a5f453105d4ead8" [
    express .parties .effect .provider [.«轻量两万积分»]] (sources := [5012, 5030])

-- 价格 · 双方对应的效果为轻量基准一千零九十九元
def paragraph_5050 : Clause :=
  clause 5050 "@5050" "7712adf16c3ff23a" [
    express .parties .effect .provider [.«轻量基准一千零九十九元»]] (sources := [5021, 5030])

-- 档位 · 双方对应的效果为第二档热门
def paragraph_5062 : Clause :=
  clause 5062 "@5062" "ab2fa68e3255b8b4" [
    express .parties .effect .provider [.«第二档热门»]] (sources := [5003])

-- 积分 · 双方对应的效果为热门五万积分
def paragraph_5071 : Clause :=
  clause 5071 "@5071" "1e2652b83572cac1" [
    express .parties .effect .provider [.«热门五万积分»]] (sources := [5012, 5062])

-- 价格 · 双方对应的效果为热门基准两千四百九十九元
def paragraph_5082 : Clause :=
  clause 5082 "@5082" "b344265f4c5f765a" [
    express .parties .effect .provider [.«热门基准两千四百九十九元»]] (sources := [5021, 5062])

-- 档位 · 双方对应的效果为第三档更高需求
def paragraph_5094 : Clause :=
  clause 5094 "@5094" "9c02745ba8c4c0c6" [
    express .parties .effect .provider [.«第三档更高需求»]] (sources := [5003])

-- 积分 · 双方对应的效果为更高需求十五万积分
def paragraph_5103 : Clause :=
  clause 5103 "@5103" "43ebd73888b92899" [
    express .parties .effect .provider [.«更高需求十五万积分»]] (sources := [5012, 5094])

-- 价格 · 双方对应的效果为更高基准六千九百九十九元
def paragraph_5115 : Clause :=
  clause 5115 "@5115" "4cdcbc90b160adff" [
    express .parties .effect .provider [.«更高基准六千九百九十九元»]] (sources := [5021, 5094])

-- 优先 · 双方对应的效果为自动续订规则为协议组成部分
def paragraph_5139 : Clause :=
  clause 5139 "@5139" "7160ccf803e1ffcc" [
    express .parties .effect .provider [.«自动续订规则为协议组成部分»],
    express .parties .priority .provider [.«自动续订规则优先»]
      { required := [.«自动续订规则与订阅协议冲突»] }
      (takesPriority := ["附录B首段"])]
    (needs := ["附录B首段"])

-- 知情 · 后续续订规则的确认
def paragraph_5244 : Clause :=
  clause 5244 "@5244" "a9da241e71987ed3" [] (reason := "后续续订规则的确认")

-- 授权 · 选择自动续订时，平台可临近到期委托渠道扣下期费用
def paragraph_5252 : Clause :=
  clause 5252 "附录1" "f4d2183e169300a3" [
    express .provider .permission .user [.«临近到期委托渠道扣下期费用»] { required := [.«选择自动续订»] },
    express .parties .effect .provider [.«以实际扣费时间为准»] { required := [.«渠道自定扣费周期»] },
    express .provider .duty .user [.«自动延长使用期»] { required := [.«续费扣款成功»] }] (sources := [5244])

-- 周期 · 用户可选购页面所示连续月或年等周期
def paragraph_5559 : Clause :=
  clause 5559 "@5559" "822aa5d91a01c735" [
    express .user .permission .provider [.«选购页面所示连续月或年等周期»],
    express .provider .power .user [.«按业务需求增调续订种类权益»],
    express .parties .effect .provider [.«具体依购买页面说明»]]

-- 验证 · 选择自动续订时，第三方可不验口令验证码扣下期费用
def paragraph_5720 : Clause :=
  clause 5720 "附录3(1)" "e18ba2c344216398" [
    express .external .permission .user [.«不验口令验证码扣下期费用»] { required := [.«选择自动续订»] }]

-- 次数 · 选择自动续订，排除主动退订或平台取消自动续订时，双方对应的效果为持续自动续费不限次
def paragraph_5795 : Clause :=
  clause 5795 "附录3(2)" "b491b44c7c1f8f80" [
    express .parties .effect .provider [.«持续自动续费不限次»]
      { required := [.«选择自动续订»],
        excluded := [.«主动退订», .«平台取消自动续订»] }]

-- 重试 · 选择自动续订，排除主动退订时，平台可依渠道规则到期后一定期内重试含余额不足
def paragraph_5849 : Clause :=
  clause 5849 "附录3(3)" "6541d6fe835579e9" [
    express .provider .permission .user [.«依渠道规则到期后一定期内重试含余额不足»]
      { required := [.«选择自动续订»],
        excluded := [.«主动退订»] }]

-- 延期 · 续费扣款成功时，平台应自动延长选定周期
def paragraph_5933 : Clause :=
  clause 5933 "附录3(4)" "3c54d3bd26633c28" [
    express .provider .duty .user [.«自动延长选定周期»] { required := [.«续费扣款成功»] },
    express .parties .effect .provider [.«扣费日顺延至成功»] { required := [.«上期到期前扣费期内不可抗力致不能正常扣费»] }]

-- 余额 · 用户被建议及时关注账户和余额
def paragraph_6055 : Clause :=
  clause 6055 "@6055" "886d3d32901e77af" [
    express .user .advice .provider [.«及时关注账户和余额»],
    express .user .liability .provider [.«续费失败等风险损失»] { alternatives := [.«账户问题», .«余额不足»] }]

-- 提醒 · 续订按月时，平台应扣费日前五日以短信邮件等提醒
def paragraph_6119 : Clause :=
  clause 6119 "@6119" "db00f47da77ad091" [
    express .provider .duty .user [.«扣费日前五日以短信邮件等提醒»] { required := [.«续订按月»] },
    express .provider .duty .user [.«扣费日前三十日以短信邮件等提醒»] { required := [.«续订按年»] },
    express .external .possibility .user [.«另发续订提示»]]

-- 调价 · 平台有权调整自动续费套餐价格
def paragraph_6274 : Clause :=
  clause 6274 "@6274" "37cc855c7f02ce04" [
    express .provider .power .user [.«调整自动续费套餐价格»],
    express .provider .duty .user [.«产品公告或站内信等合理通知»] { required := [.«有效期调价»] },
    express .parties .effect .provider [.«调整时或通知载明生效日生效»] { required := [.«有效期调价»] },
    express .user .permission .provider [.«依本规则退订»] { required := [.«不同意调价»] },
    express .parties .effect .provider [.«本期期满终止»] { required := [.«因调价退订»] },
    express .parties .effect .provider [.«委托扣款不可撤销»] { excluded := [.«主动按期退订»] }]

-- 选择 · 用户可自选继续或退订
def paragraph_6498 : Clause :=
  clause 6498 "附录6" "4bbc6b0a99ab2a8f" [
    express .user .permission .provider [.«自选继续或退订»]]

-- 时间 · 选择退订时，用户应届满前操作退订
def paragraph_6525 : Clause :=
  clause 6525 "附录6@6525" "f90b9e0e35dcf6e0" [
    express .user .duty .provider [.«届满前操作退订»] { required := [.«选择退订»] },
    express .parties .effect .provider [.«本期期满终止»]
      { required := [.«已按期退订»],
        excluded := [.«渠道已成功扣下期款»] },
    express .parties .effect .provider [.«继续代扣并延期»] { required := [.«未及时退订»] },
    express .external .possibility .user [.«可能已代扣下期费用»]
      { required := [.«受渠道规则限制», .«届满前二十四小时内取消»] },
    express .parties .effect .provider [.«延至下一期期末»] { required := [.«渠道已成功扣下期款»] }]

-- 苹果 · 苹果订阅时，用户可由苹果账户订阅列表选服务取消
def paragraph_6800 : Clause :=
  clause 6800 "附录(1).i" "bb52ca19adec9f20" [
    express .user .permission .provider [.«由苹果账户订阅列表选服务取消»] { required := [.«苹果订阅»] }]

-- 跳转 · 苹果订阅时，用户可从工作端设置跳苹果订阅列表取消
def paragraph_6891 : Clause :=
  clause 6891 "附录(1).ii" "a1fc43553538da2c" [
    express .user .permission .provider [.«从工作端设置跳苹果订阅列表取消»] { required := [.«苹果订阅»] }]

-- 安卓 · 安卓订阅时，用户可支付宝支付设置签约列表解约确认
def paragraph_6995 : Clause :=
  clause 6995 "附录(2).i" "e383db00a9acde9a" [
    express .user .permission .provider [.«支付宝支付设置签约列表解约确认»] { required := [.«安卓订阅»] }]

-- 网站 · 网站或桌面订阅时，用户可支付宝支付设置签约列表解约确认
def paragraph_7115 : Clause :=
  clause 7115 "附录(3).i" "e383db00a9acde9a" [
    express .user .permission .provider [.«支付宝支付设置签约列表解约确认»] { required := [.«网站或桌面订阅»] }]

-- 账户 · 网站或桌面订阅且个人版时，用户可由积分管理或图标切至免费取消
def paragraph_7210 : Clause :=
  clause 7210 "附录(3).ii" "4a7d6f73ffaed019" [
    express .user .permission .provider [.«由积分管理或图标切至免费取消»] { required := [.«网站或桌面订阅», .«个人版»] },
    express .organization .permission .provider [.«由积分管理或图标点取消»]
      { required := [.«网站或桌面订阅», .«企业版»] },
    express .parties .effect .provider [.«周期结束后取消生效»] { required := [.«网站或桌面订阅», .«提出取消»] }]

-- 指令 · 原指令区分已授权具体指令及既存持续委托
def paragraph_7317 : Clause :=
  clause 7317 "@7317" "9732792fdec931fe" [
    express .parties .effect .provider [.«指令仍有效»]
      { required := [.«取消前授权具体指令»] } (reading := .directInstruction),
    express .parties .effect .provider [.«指令仍有效»]
      { required := [.«取消前已有持续委托»] } (reading := .recurringMandate),
    express .parties .effect .provider [.«不退对应扣款»]
      { required := [.«取消前授权具体指令», .«渠道按该指令扣款»] } (reading := .directInstruction),
    express .parties .effect .provider [.«不退对应扣款»]
      { required := [.«取消前已有持续委托», .«渠道按该指令扣款»] } (reading := .recurringMandate)]

-- 停止 · 运营策略需要时，平台有权停止自动续订
def paragraph_7374 : Clause :=
  clause 7374 "附录8" "5311508dff2474da" [
    express .provider .power .user [.«停止自动续订»] { required := [.«运营策略需要»] },
    express .provider .duty .user [.«提前发邮件等合理通知»] { required := [.«决定停续订»] },
    express .parties .effect .provider [.«本期期满终止»] { required := [.«平台取消自动续订»] }]

-- 组成 · 双方对应的效果为扣款授权为协议组成部分
def paragraph_7484 : Clause :=
  clause 7484 "@7484" "d49c4832f41d56df" [
    express .parties .effect .provider [.«扣款授权为协议组成部分»],
    express .parties .priority .provider [.«扣款事项本授权协议优先»]
      { required := [.«扣款授权与订阅协议冲突», .«涉及扣款授权»] }
      (takesPriority := ["附录C首段"])]
    (needs := ["附录C首段"])

-- 渠道 · 双方对应的效果为目前仅苹果与支付宝按入口下单和签约页确认
def paragraph_7633 : Clause :=
  clause 7633 "@7633" "4d2831e538f5faef" [
    express .parties .effect .provider [.«目前仅苹果与支付宝按入口下单和签约页确认»]]

-- 指令 · 使用扣款授权时，平台可向渠道发指令
def paragraph_7753 : Clause :=
  clause 7753 "附录1.1" "8a9574563aa9370d" [
    express .provider .permission .user [.«向渠道发指令»] { required := [.«使用扣款授权»] },
    express .external .permission .user [.«按指令从已绑定开通等所示渠道划指定金额至指定账户»] { required := [.«使用扣款授权»] },
    express .external .noDuty .user [.«逐笔验证»] { required := [.«已建立扣款授权»] }]

-- 支付宝 · 支付宝支付时，用户应通过支付宝完成免密自动扣款签约
def paragraph_7915 : Clause :=
  clause 7915 "附录1.1(1)" "f6f8f077b7682f34" [
    express .user .duty .provider [.«通过支付宝完成免密自动扣款签约»] { required := [.«支付宝支付»] },
    express .provider .permission .user [.«据签约发扣款指令»]
      { required := [.«已签支付宝免密»] }] (sources := [7753])

-- 苹果 · 苹果订阅时，第三方对应的效果为通常到期前二十四小时自动扣费以苹果规则为准
def paragraph_7958 : Clause :=
  clause 7958 "附录1.1(2)" "0f023565044fd5ac" [
    express .external .effect .user [.«通常到期前二十四小时自动扣费以苹果规则为准»]
      { required := [.«苹果订阅»] }] (sources := [7753])
    (needs := ["苹果订阅规则"])

-- 展示 · 平台应展示商户账户服务及扣款方式
def paragraph_8053 : Clause :=
  clause 8053 "附录1.2" "104c37affd5c3f05" [
    express .provider .duty .user [.«展示商户账户服务及扣款方式»],
    express .user .advice .provider [.«仔细阅读扣款信息»]]

-- 选择 · 排除另有约定时，用户可用页面支持的已绑定开通等扣款渠道
def paragraph_8112 : Clause :=
  clause 8112 "附录1.3" "43cdaca7be7e38e4" [
    express .user .permission .provider [.«用页面支持的已绑定开通等扣款渠道»] { excluded := [.«另有约定»] }]

-- 顺序 · 已设扣款顺序，排除渠道超时或扣款失败时，第三方应按用户顺序扣款
def paragraph_8233 : Clause :=
  clause 8233 "附录1.4" "30cf1eec2a850ab4" [
    express .external .duty .user [.«按用户顺序扣款»]
      { required := [.«已设扣款顺序»],
        excluded := [.«渠道超时», .«扣款失败»] },
    express .external .duty .user [.«按默认顺序扣款»] { excluded := [.«已设扣款顺序»] },
    express .user .permission .provider [.«日后经渠道设置顺序»]]

-- 滥用 · 用户不得用扣款服务违法违背目的或侵权
def paragraph_8355 : Clause :=
  clause 8355 "附录2.1" "f606428a957f54ee" [
    express .user .ban .provider [.«用扣款服务违法违背目的或侵权»],
    express .provider .power .user [.«立即无责单方终止扣款授权服务»]
      { alternatives := [.«违法使用扣款服务», .«违反扣款目的», .«借扣款侵权»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«相关行为致平台损失»] }]

-- 意愿 · 用户对应的效果为确认使用为真实意愿
def paragraph_8451 : Clause :=
  clause 8451 "附录2.2" "e8195691c5234d13" [
    express .user .effect .provider [.«确认使用为真实意愿»],
    express .provider .permission .user [.«向渠道发指令»] { required := [.«使用扣款授权»] },
    express .external .permission .user [.«按指令划指定金额至指定账户»] { required := [.«使用扣款授权»] }]

-- 责任 · 双方对应的效果为渠道执行与责任依用户渠道协议
def paragraph_8543 : Clause :=
  clause 8543 "附录2.3" "88f94b8aeef12636" [
    express .parties .effect .provider [.«渠道执行与责任依用户渠道协议»],
    express .provider .disclaimer .user [.«正确指令执行损失责任»]
      { required := [.«依正确指令扣款»],
        excluded := [.«平台指令错误», .«平台未依约操作»] },
    express .user .duty .external [.«与渠道协商解决»]
      { required := [.«依正确指令扣款», .«有执行损失责任»],
        excluded := [.«平台指令错误», .«平台未依约操作»] }]
    (needs := ["支付渠道协议"])

-- 账户 · 用户应保持足额及账户银行卡正常
def paragraph_8701 : Clause :=
  clause 8701 "附录2.4" "e0d68803401ea23d" [
    express .user .duty .provider [.«保持足额及账户银行卡正常»],
    express .user .liability .provider [.«迟延错误失败责任»] { required := [.«余额额度不足或冻结销户等致扣款异常»] },
    express .provider .disclaimer .user [.«划付迟误»] { required := [.«不可归责双方渠道和平台»] },
    express .external .disclaimer .user [.«划付迟误»] { required := [.«不可归责双方渠道和平台»] }]

-- 风控 · 第三方可能机构分渠道限额
def paragraph_8839 : Clause :=
  clause 8839 "附录2.5" "86b93588cebd0cb4" [
    express .external .possibility .user [.«机构分渠道限额»],
    express .provider .disclaimer .user [.«无法付款»] { required := [.«超限致失败»] },
    express .external .disclaimer .user [.«无法付款»] { required := [.«超限致失败»] }]

-- 终止 · 提前合理通知，排除法律另定或另有约定时，平台有权单方无赔终止扣款授权服务
def paragraph_8945 : Clause :=
  clause 8945 "附录3.1" "2dda674d0beaf157" [
    express .provider .power .user [.«单方无赔终止扣款授权服务»]
      { required := [.«提前合理通知»],
        excluded := [.«法律另定», .«另有约定»] },
    express .parties .effect .provider [.«不影响既有扣款及已提供服务结算»] { required := [.«终止扣款服务»] },
    express .provider .claim .user [.«求偿及寻求司法解决»]
      { required := [.«服务终止后发现既往致损»],
        alternatives := [.«既往违法使用», .«既往违反目的»] },
    express .user .permission .provider [.«支付渠道管理页终止扣款服务»]] (needs := ["附录B第7条"])

-- 补充 · 本扣款授权未约定时，双方对应的效果为依订阅及支付规则履行
def paragraph_9204 : Clause :=
  clause 9204 "附录3.2" "c135fc7c32d00cc8" [
    express .parties .effect .provider [.«依订阅及支付规则履行»] { required := [.«本扣款授权未约定»] },
    express .parties .priority .provider [.«扣款事项本授权协议优先»]
      { required := [.«扣款授权与订阅协议冲突», .«涉及扣款授权»] }
      (takesPriority := ["附录C第3条第2款"])]
    (needs := ["附录C第3条第2款", "支付渠道协议"])

-- 平台 · 双方对应的效果为Accio定义为提供产品的平台
def paragraph_9309 : Clause :=
  clause 9309 "@9309" "ecc4e4fa036c7fff" [
    express .parties .effect .provider [.«Accio定义为提供产品的平台»]]

-- 产品 · 双方对应的效果为含网站应用桌面及未来形态
def paragraph_9331 : Clause :=
  clause 9331 "@9331" "d9c94499b65a977a" [
    express .parties .effect .provider [.«含网站应用桌面及未来形态»]]

-- 提供 · 双方对应的效果为服务提供者杭州地网
def paragraph_9381 : Clause :=
  clause 9381 "@9381" "8140ff7f0244a837" [
    express .parties .effect .provider [.«服务提供者杭州地网»]]

-- 关联 · 双方对应的效果为直接间接联系且控制共同控制或重大影响构成关联公司
def paragraph_9408 : Clause :=
  clause 9408 "@9408" "fbdb62c06958b9b9" [
    express .parties .effect .provider [.«直接间接联系且控制共同控制或重大影响构成关联公司»]]

-- 地域 · 双方对应的效果为中国境内限关税制度适用区域排除港澳台
def paragraph_9470 : Clause :=
  clause 9470 "@9470" "f50a3daf9c22846d" [
    express .parties .effect .provider [.«中国境内限关税制度适用区域排除港澳台»]]

def agreement : Agreement where
  version := "alibaba-accio-subscription-cn-2886b01dc4236ee0"
  operator := "杭州地网互联网产业有限公司"
  clauses := [
    paragraph_101, paragraph_245, paragraph_566, paragraph_618,
    paragraph_695, paragraph_964, paragraph_1217, paragraph_1352,
    paragraph_1590, paragraph_1764, paragraph_1851, paragraph_1978,
    paragraph_2127, paragraph_2256, paragraph_2314, paragraph_2509,
    paragraph_2648, paragraph_2810, paragraph_2857, paragraph_2888,
    paragraph_2977, paragraph_3269, paragraph_3314, paragraph_3381,
    paragraph_3472, paragraph_3677, paragraph_3803, paragraph_3819,
    paragraph_3899, paragraph_3968, paragraph_4012, paragraph_4061,
    paragraph_4283, paragraph_4312, paragraph_4355, paragraph_4372,
    paragraph_4425, paragraph_4479, paragraph_4570, paragraph_4606,
    paragraph_4655, paragraph_4685, paragraph_4764, paragraph_4838,
    paragraph_4872, paragraph_4940, paragraph_5003, paragraph_5012,
    paragraph_5021, paragraph_5030, paragraph_5039, paragraph_5050,
    paragraph_5062, paragraph_5071, paragraph_5082, paragraph_5094,
    paragraph_5103, paragraph_5115, paragraph_5139, paragraph_5244,
    paragraph_5252, paragraph_5559, paragraph_5720, paragraph_5795,
    paragraph_5849, paragraph_5933, paragraph_6055, paragraph_6119,
    paragraph_6274, paragraph_6498, paragraph_6525, paragraph_6800,
    paragraph_6891, paragraph_6995, paragraph_7115, paragraph_7210,
    paragraph_7317, paragraph_7374, paragraph_7484, paragraph_7633,
    paragraph_7753, paragraph_7915, paragraph_7958, paragraph_8053,
    paragraph_8112, paragraph_8233, paragraph_8355, paragraph_8451,
    paragraph_8543, paragraph_8701, paragraph_8839, paragraph_8945,
    paragraph_9204, paragraph_9309, paragraph_9331, paragraph_9381,
    paragraph_9408, paragraph_9470]

end Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d
